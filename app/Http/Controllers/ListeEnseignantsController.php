<?php

namespace App\Http\Controllers;

use App\Models\Ensgcycle;

class ListeEnseignantsController extends Controller{

   public function listerEnseignants(){
        $ensgcycles = Ensgcycle::with([
            'enseignant.utilisateur',
            'cycle'
        ])->get();

        $cycles = $ensgcycles
            ->filter(function ($ensgcycle) {
                return $ensgcycle->enseignant
                        && $ensgcycle->enseignant->utilisateur
                        && $ensgcycle->cycle;
                })
            ->groupBy('IDCYCLE');

            return view('Enseignant.liste', compact('cycles'));
        }
}