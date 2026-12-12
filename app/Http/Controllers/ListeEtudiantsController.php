<?php

namespace App\Http\Controllers;

use App\Models\Inscription;
use App\Models\Anneeuniv;

class ListeEtudiantsController extends Controller{

    //Récuperer l'années universetaire
    private function recupererAnnee(){
        $annee = Anneeuniv::whereDate('date_debut', '<=', now())
            ->whereDate('date_fin', '>=', now())
            ->first();

        abort_if(!$annee, 404, 'Aucune année universitaire active.');

        return $annee;
    }

    public function listerEtudiants(){
        // Récupérer l'année universitaire actuelle
        $annee = $this->recupererAnnee();

        // Récupérer les inscriptions de l'année actuelle
        $inscriptions = Inscription::with([
            'etudiant.utilisateur',
            'filiere.cycle'
        ])
            ->where('IDANNEE', $annee->IDANNEE)
            ->get();

        // Organiser les étudiants par Cycle puis par Filière
        $cycles = $inscriptions
            ->groupBy(function ($inscription) {
                return $inscription->filiere->cycle->IDCYCLE;
            })
            ->map(function ($inscriptionsCycle) {
                return $inscriptionsCycle->groupBy('IDFILIERE');
            });

        return view('Etudiant.liste', compact('cycles', 'annee'));
    }


}
