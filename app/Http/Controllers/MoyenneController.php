<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use App\Services\MoyenneService;

class MoyenneController extends Controller{

    protected $moyenneService;

    public function __construct( MoyenneService $moyenneService ) {

        $this->moyenneService = $moyenneService;        
    }

    //afficher la page des moyennes.
    public function moyennes(){

        //recuperer les années universetaire
        $annees = DB::table('Anneeuniv')
        ->orderByDesc('date_debut')
        ->get();
        //recuperer les cne des etudiants
        $cne = DB::table('Etudiant')
        ->orderByDesc('cne')
        ->get(); 

        return view('Enseignant.moyennes', compact('annees', 'cne'));
    }

    // Rechercher et calculer les moyennes des étudiants
    public function rechercherMoyennes(Request $request){

        // Validation
        $validated = $request->validate([
            'cne' => 'required|string',
            'idAnnee' => 'required|integer|exists:Anneeuniv,IDANNEE', ]);

        // Liste des années universitaires
        $annees = DB::table('Anneeuniv')
            ->orderByDesc('date_debut')
            ->get();

        // Appel du Service
        $donnees = $this->moyenneService->rechercherMoyennes(
            $validated['cne'],
            $validated['idAnnee'] );

        // Retourner la vue
        return view('Enseignant.moyennes', array_merge(
            ['annees' => $annees],
            $donnees,
            ['idAnnee' => $validated['idAnnee']]
        ));
    }
}
