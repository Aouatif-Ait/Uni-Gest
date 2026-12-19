<?php

namespace App\Http\Controllers;

use Illuminate\Support\Facades\DB;
use App\Services\EnseignantService;

class ModuleController extends Controller{

    protected $enseignantService;

    public function __construct( EnseignantService $enseignantService ) {

        $this->enseignantService = $enseignantService;        
    }

    public function mesModules(){ 
        // Récupérer l'enseignant connecté
        $enseignant = $this->enseignantService->recupererenseignant();

        // Les modules affectés à l'enseignant
        $modules = DB::table('Affectation')
            ->join('Module', 'Affectation.IDMODULE', '=', 'Module.IDMODULE')
            ->join('Anneeuniv', 'Affectation.IDANNEE', '=', 'Anneeuniv.IDANNEE')
            ->join('Semestre', 'Module.IDSEMESTRE', '=', 'Semestre.IDSEMESTRE')
            ->join('Filiere', 'Semestre.IDFILIERE', '=', 'Filiere.IDFILIERE')
            ->where('Affectation.IDENSG', $enseignant->IDENSG)
            ->select(
                'Module.IDMODULE',
                'Module.code_mdl',
                'Module.intitule',
                'Module.volume_horaire',
                'Semestre.libelle as semestre',
                'Filiere.nom as filiere',
                'Anneeuniv.libelle as annee'
            )
            ->orderByDesc('Anneeuniv.IDANNEE')
            ->get();

        return view('Enseignant.modules', compact('modules'));
    }
    
    public function mesfilieresmodules(){

        // Récupérer l'enseignant connecté
        $enseignant = $this->enseignantService->recupererenseignant();

        $filieres = DB::table('Affectation')
            ->join('Module', 'Affectation.IDMODULE', '=', 'Module.IDMODULE')
            ->join('Anneeuniv', 'Affectation.IDANNEE', '=', 'Anneeuniv.IDANNEE')
            ->join('Semestre', 'Module.IDSEMESTRE', '=', 'Semestre.IDSEMESTRE')
            ->join('Filiere', 'Semestre.IDFILIERE', '=', 'Filiere.IDFILIERE')
            ->where('Affectation.IDENSG', $enseignant->IDENSG)
            ->select(
                'Filiere.IDFILIERE',
                'Filiere.nom',
                'Module.IDMODULE',
                'Module.intitule',
                'Semestre.libelle as semestre',
                'Anneeuniv.IDANNEE',
                'Anneeuniv.libelle as année_universetaire'
            )
            ->orderBy('Filiere.IDFILIERE')
            ->get()
            ->groupBy('IDFILIERE')
            ->map(function ($groupe) {
                return $groupe->values();
            });

        return view('Enseignant.Filieresmodules', compact('filieres'));
    }

    public function mesetudiantsModule(int $id, int $annee){

        // Récupérer l'enseignant connecté
        $enseignant = $this->enseignantService->recupererenseignant();

        // Récupérer les étudiants du module
        // pour une année universitaire précise
        $modules = DB::table('Inscription')
            ->join('Etudiant', 'Inscription.IDETUD', '=', 'Etudiant.IDETUD')
            ->join('Utilisateur', 'Etudiant.IDUSER', '=', 'Utilisateur.IDUSER')
            ->join('Anneeuniv', 'Inscription.IDANNEE', '=', 'Anneeuniv.IDANNEE')
            ->join('Filiere', 'Inscription.IDFILIERE', '=', 'Filiere.IDFILIERE')
            ->join('Semestre', 'Filiere.IDFILIERE', '=', 'Semestre.IDFILIERE')
            ->join('Module', 'Semestre.IDSEMESTRE', '=', 'Module.IDSEMESTRE')

            ->join('Affectation', function ($join) {
                $join->on('Affectation.IDMODULE', '=', 'Module.IDMODULE')
                    ->on('Affectation.IDANNEE', '=', 'Inscription.IDANNEE');
            })
            ->select(
                'Utilisateur.nom',
                'Utilisateur.prenom',
                'Etudiant.cne',
                'Anneeuniv.libelle as annee'
            )
            ->where('Module.IDMODULE', $id)
            ->where('Inscription.IDANNEE', $annee)
            ->where('Affectation.IDENSG', $enseignant->IDENSG)

            ->orderBy('Utilisateur.nom')
            ->distinct()
            ->get();

        return view('Enseignant.Modulesetudiants', compact('modules'));
    }
}
