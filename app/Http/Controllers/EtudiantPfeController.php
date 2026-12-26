<?php

namespace App\Http\Controllers;

use App\Models\Etudiant;
use App\Models\Sujetpfe;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\DB;
use Illuminate\Validation\ValidationException;

class EtudiantPfeController extends Controller
{
    // Récupérer l'étudiant connecté.
    private function recupererEtudiant()
    {
        return Etudiant::where('IDUSER', Auth::id())
            ->firstOrFail();
    }

    // Vérifier que le sujet appartient à l'année universitaire actuelle.
    private function sujetsAnneeActuelle()
    {
        $aujourdhui = now()->toDateString();

        return Sujetpfe::whereHas('anneeuniv', function ($query) use ($aujourdhui) {
            $query->whereDate('date_debut', '<=', $aujourdhui)
                ->whereDate('date_fin', '>=', $aujourdhui);
        });
    }

    // Afficher les sujets PFE et les choix de l'étudiant.
    public function index()
    {
        $etudiant = $this->recupererEtudiant();

        $sujets = $this->sujetsAnneeActuelle()
            ->with(['enseignant.utilisateur', 'pfes'])
            ->orderByDesc('IDSUJET')
            ->get();

        $choix = $etudiant->candidature()
            ->with('sujetpfe.enseignant.utilisateur')
            ->whereHas('sujetpfe', function ($query) {
                $query->whereHas('anneeuniv', function ($q) {
                    $aujourdhui = now()->toDateString();

                    $q->whereDate('date_debut', '<=', $aujourdhui)
                        ->whereDate('date_fin', '>=', $aujourdhui);
                });
            })
            ->get();

        return view('Etudiant.PFE.index', compact(
            'etudiant',
            'sujets',
            'choix'
        ));
    }

    // Enregistrer un choix de sujet PFE.
    public function store(Request $request)
    {
        $request->validate([
            'IDSUJET' => 'required|integer',
        ]);

        $etudiant = $this->recupererEtudiant();

        try {
            DB::transaction(function () use ($request, $etudiant) {

                // Verrouiller l'étudiant pour éviter les choix simultanés.
                $etudiant = Etudiant::where('IDETUD', $etudiant->IDETUD)
                    ->lockForUpdate()
                    ->firstOrFail();

                // Un étudiant déjà affecté à un PFE ne peut plus choisir.
                if ($etudiant->IDPFE !== null) {
                    throw ValidationException::withMessages([
                        'IDSUJET' => 'Vous êtes déjà affecté à un PFE.',
                    ]);
                }

                // Récupérer les choix de l'année universitaire actuelle.
                $choix = $etudiant->candidature()
                    ->whereHas('sujetpfe', function ($query) {
                        $query->whereHas('anneeuniv', function ($q) {
                            $aujourdhui = now()->toDateString();

                            $q->whereDate('date_debut', '<=', $aujourdhui)
                                ->whereDate('date_fin', '>=', $aujourdhui);
                        });
                    })
                    ->with('sujetpfe')
                    ->lockForUpdate()
                    ->get();

                // Bloquer la modification si l'administration a commencé le traitement.
                if ($choix->contains(fn ($c) => $c->statut !== 'en attente')) {
                    throw ValidationException::withMessages([
                        'IDSUJET' => 'Vos choix ne sont plus modifiables car ils sont en cours de traitement.',
                    ]);
                }

                // Maximum de trois choix.
                if ($choix->count() >= 3) {
                    throw ValidationException::withMessages([
                        'IDSUJET' => 'Vous avez déjà sélectionné trois sujets PFE.',
                    ]);
                }

                // Récupérer le sujet proposé pendant l'année actuelle.
                $sujet = $this->sujetsAnneeActuelle()
                    ->where('statut', 'propose')
                    ->whereDoesntHave('pfes')
                    ->where('IDSUJET', $request->IDSUJET)
                    ->first();

                if (!$sujet) {
                    throw ValidationException::withMessages([
                        'IDSUJET' => 'Ce sujet est indisponible ou n’existe pas.',
                    ]);
                }

                // Vérifier que le sujet n'est pas déjà choisi.
                if ($choix->contains('IDSUJET', $sujet->IDSUJET)) {
                    throw ValidationException::withMessages([
                        'IDSUJET' => 'Vous avez déjà sélectionné ce sujet.',
                    ]);
                }

                // Vérifier que chaque sujet appartient à un enseignant différent.
                $enseignantsChoisis = $choix->pluck('sujetpfe.IDENSG');

                if ($enseignantsChoisis->contains($sujet->IDENSG)) {
                    throw ValidationException::withMessages([
                        'IDSUJET' => 'Vous devez choisir des sujets proposés par trois enseignants différents.',
                    ]);
                }

                // Enregistrer la candidature.
                $etudiant->candidature()->create([
                    'IDSUJET' => $sujet->IDSUJET,
                    'statut' => 'en attente',
                    'date_cond' => now()->toDateString(),
                ]);
            });

            return redirect()
                ->route('PFE.sujets')
                ->with('success', 'Votre choix de sujet PFE a été enregistré.');

        } catch (ValidationException $e) {
            throw $e;
        }
    }

    // Supprimer un choix de sujet.
    public function destroy(int $id)
    {
        $etudiant = $this->recupererEtudiant();

        DB::transaction(function () use ($etudiant, $id) {

            $etudiant = Etudiant::where('IDETUD', $etudiant->IDETUD)
                ->lockForUpdate()
                ->firstOrFail();

            if ($etudiant->IDPFE !== null) {
                throw ValidationException::withMessages([
                    'IDSUJET' => 'Vous êtes déjà affecté à un PFE.',
                ]);
            }

            $candidature = $etudiant->candidature()
                ->where('IDSUJET', $id)
                ->whereHas('sujetpfe', function ($query) {
                    $query->whereHas('anneeuniv', function ($q) {
                        $aujourdhui = now()->toDateString();

                        $q->whereDate('date_debut', '<=', $aujourdhui)
                            ->whereDate('date_fin', '>=', $aujourdhui);
                    });
                })
                ->firstOrFail();

            // Seuls les choix en attente peuvent être supprimés.
            if ($candidature->statut !== 'en attente') {
                throw ValidationException::withMessages([
                    'IDSUJET' => 'Ce choix ne peut plus être supprimé.',
                ]);
            }

            $candidature->delete();
        });

        return redirect()
            ->route('PFE.sujets')
            ->with('success', 'Votre choix a été supprimé.');
    }
}
