<?php

namespace App\Http\Controllers;

use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\DB;
use App\Models\Etudiant;
use App\Services\MoyenneService;

class NoteEtudiantController extends Controller{

    protected $moyenneService;

    public function __construct(MoyenneService $moyenneService){

        $this->moyenneService = $moyenneService;
    }

    // Afficher le relevé de notes de toutes les années de l'étudiant connecté
    public function index(){

        // Récupérer l'étudiant connecté
        $etudiant = Etudiant::where('IDUSER', Auth::id())
            ->firstOrFail();

        // Récupérer toutes ses années universitaires
        $annees = DB::table('Inscription as I')
            ->join('Anneeuniv as A', 'I.IDANNEE', '=', 'A.IDANNEE')
            ->where('I.IDETUD', $etudiant->IDETUD)
            ->select(
                'A.IDANNEE',
                'A.libelle',
                'A.date_debut'
            )
            ->orderBy('A.date_debut')
            ->get();

        // Calculer les résultats de chaque année
        $releves = [];

        foreach ($annees as $annee) {

            $donnees = $this->moyenneService->rechercherMoyennes(
                $etudiant->cne,
                $annee->IDANNEE
            );

            $releves[] = [
                'annee' => $annee,
                'donnees' => $donnees
            ];
        }

        return view('Notes.NotesEtudiant', compact(
            'etudiant',
            'releves'
        ));
    }

}
