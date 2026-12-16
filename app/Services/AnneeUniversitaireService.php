<?php

namespace App\Services;

use Illuminate\Support\Facades\DB;

class AnneeUniversitaireService{
    
    public function recupererannee(){

        //récupirer l'annèe universitaire actuelle
        $annee = DB::table('Anneeuniv')
            ->whereDate('date_debut', '<=', now())
            ->whereDate('date_fin', '>=', now())
            ->first();

        // Vérifier l'existence de l'année
        abort_if(!$annee, 404, 'Aucune année universitaire active.');

        return $annee;
    }

}