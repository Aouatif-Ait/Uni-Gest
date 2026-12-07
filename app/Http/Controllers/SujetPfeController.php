<?php

namespace App\Http\Controllers;

use App\Models\Sujetpfe;
use App\Models\Enseignant;
use App\Models\Anneeuniv;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;

class SujetPfeController extends Controller{
    
    // Récupérer l'enseignant connecté
    public function recupererenseignant(){
        // Utilisateur connecté
        $utilisateur = auth()->user();

        // Profil enseignant
        $enseignant = $utilisateur->enseignant;

        abort_if( !$enseignant, 403, 'Profil enseignant introuvable.' );

        return $enseignant;
    }

    private function recupererannee(){
        //récupirer l'annèe universitaire actuelle
        $annee = DB::table('Anneeuniv')
            ->whereDate('date_debut', '<=', now())
            ->whereDate('date_fin', '>=', now())
            ->first();

        // Vérifier l'existence de l'année
        abort_if(!$annee, 404, 'Aucune année universitaire active.');

        return $annee;
    }

    public function index(){
        $enseignant = $this->recupererEnseignant();

        $sujets = Sujetpfe::where('IDENSG', $enseignant->IDENSG)
            ->with('pfes')
            ->orderByDesc('IDSUJET')
            ->get();

        return view('Enseignant.PFE.index', compact('sujets'));
    }

    // Formulaire d'ajout d'un sujet.
    public function create(){
        $this->recupererEnseignant();

        $annee = $this->recupererAnnee();

        if (!$annee) {
            return redirect()
                ->route('Enseignant.PFE.sujets')
                ->with('erreur', 'Aucune année universitaire active n\'est disponible.');
        }

        return view('Enseignant.PFE.create', compact('annee'));
    }

    //Enregistrer un nouveau sujet.
    public function store(Request $request){
        $enseignant = $this->recupererEnseignant();

        $request->validate([
            'titre' => 'required|string|max:255',
            'description_spfe' => 'nullable|string',
        ]);

        $annee = $this->recupererAnnee();

        if (!$annee) {
            return back()->withInput()->with(
                'error',
                'Aucune année universitaire active n\'est disponible.'
            );
        }

        $sujet = new Sujetpfe();

        $sujet->titre = $request->titre;
        $sujet->description_spfe = $request->description_spfe;
        $sujet->statut = 'propose';
        $sujet->IDENSG = $enseignant->IDENSG;
        $sujet->IDANNEE = $annee->IDANNEE;

        $sujet->save();

        return redirect()
            ->route('Enseignant.PFE.sujets')
            ->with('success', 'Sujet PFE ajouté avec succès.');
    }

    //Afficher les détails d'un sujet.
    public function afficherSujet(int $id){
        $enseignant = $this->recupererEnseignant();

        $sujet = Sujetpfe::where('IDENSG', $enseignant->IDENSG)
            ->with('pfes')
            ->findOrFail($id);

        return view('Enseignant.PFE.show', compact('sujet'));
    }

    //Formulaire de modification.
    public function formeModifierSujet(int $id){
        $enseignant = $this->recupererEnseignant();

        $sujet = Sujetpfe::where('IDENSG', $enseignant->IDENSG)
            ->findOrFail($id);

        return view('Enseignant.PFE.modifier', compact('sujet'));
    }

    // Mettre à jour un sujet.
    public function modifierSujet(Request $request, int $id){
        $enseignant = $this->recupererEnseignant();

        $request->validate([
            'titre' => 'required|string|max:255',
            'description_spfe' => 'nullable|string',
        ]);

        $sujet = Sujetpfe::where('IDENSG', $enseignant->IDENSG)
            ->findOrFail($id);

        $sujet->titre = $request->titre;
        $sujet->description_spfe = $request->description_spfe;

        $sujet->save();

        return redirect()
            ->route('Enseignant.PFE.sujets')
            ->with('success', 'Sujet PFE modifié avec succès.');
    }

    // Supprimer un sujet non affecté.
    public function supprimerSujet(int $id)
    {
        $enseignant = $this->recupererEnseignant();

        $sujet = Sujetpfe::where('IDENSG', $enseignant->IDENSG)
            ->findOrFail($id);

        // Vérifier si le sujet est déjà affecté à un PFE.
        if ($sujet->pfes()->exists()) {
            return back()->with(
                'error',
                'Impossible de supprimer ce sujet : il est déjà affecté à un PFE.'
            );
        }

        $sujet->delete();

        return redirect()
            ->route('Enseignant.PFE.sujets')
            ->with('success', 'Sujet PFE supprimé avec succès.');
    }
}
