<?php

namespace App\Services;

use Illuminate\Support\Facades\DB;


class EnseignantService{
    
    /// Récupérer l'enseignant connecté
    public function recupererenseignant(){
        // Utilisateur connecté
        $utilisateur = auth()->user();

        // Profil enseignant
        $enseignant = $utilisateur->enseignant;

        abort_if( !$enseignant, 403, 'Profil enseignant introuvable.' );

        return $enseignant;
    }

}
