<?php

namespace App\Http\Controllers;

use Illuminate\Support\Facades\DB;
use App\Services\EnseignantService;
use App\Services\AnneeUniversitaireService;

class ExamenController extends Controller{

    protected $enseignantService;
    protected $anneeService;

    public function __construct( EnseignantService $enseignantService, AnneeUniversitaireService $anneeService ) {

        $this->enseignantService = $enseignantService;
        $this->anneeService = $anneeService;
        
    }

    // Consultation des examens par l'enseignant
    public function listerExamens(){
        
        // Récupérer l'enseignant connecté
        $enseignant = $this->enseignantService->recupererenseignant();

        // Récupérer les examens de ses modules
        $examens = DB::table('Examen')
            ->join('Module', 'Examen.IDMODULE', '=', 'Module.IDMODULE')
            ->join('Affectation', 'Module.IDMODULE', '=', 'Affectation.IDMODULE')
            ->join('Sessionexamen', 'Examen.IDSX', '=', 'Sessionexamen.IDSX')
            ->join('Anneeuniv', 'Sessionexamen.IDANNEE', '=', 'Anneeuniv.IDANNEE')
            ->join('Semestre', 'Sessionexamen.IDSEMESTRE', '=', 'Semestre.IDSEMESTRE')

            ->where('Affectation.IDENSG', $enseignant->IDENSG)

            ->whereColumn(
                'Affectation.IDANNEE',
                'Sessionexamen.IDANNEE'
            )

            ->whereColumn(
                'Module.IDSEMESTRE',
                'Sessionexamen.IDSEMESTRE'
            )

            ->select(
                'Examen.IDEXAMEN',
                'Examen.date_exam',
                'Examen.heure_debut',
                'Examen.heure_fin',
                'Examen.statut',
                'Module.code_mdl',
                'Module.intitule',
                'Sessionexamen.type_session',
                'Semestre.libelle as semestre',
                'Anneeuniv.libelle as annee'
            )

            ->orderBy('Examen.date_exam')
            ->get();

        return view( 'Examens.liste', compact('examens') );
    }
}
