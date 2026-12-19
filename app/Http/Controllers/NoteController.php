<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use App\Services\EnseignantService;
use App\Services\AnneeUniversitaireService;

class NoteController extends Controller{

    protected $enseignantService;
    protected $anneeService;

    public function __construct( EnseignantService $enseignantService, AnneeUniversitaireService $anneeService ) {

        $this->enseignantService = $enseignantService;
        $this->anneeService = $anneeService;
        
    }

    //Méthode privée auxiliaire pour recuperer les Filieres 
    private function recupererFilieres( $enseignant, $annee ){

        //récuperer les filères
        return DB::table('Affectation')
            ->join('Module', 'Affectation.IDMODULE', '=', 'Module.IDMODULE')
            ->join('Semestre', 'Module.IDSEMESTRE', '=', 'Semestre.IDSEMESTRE')
            ->join('Filiere', 'Semestre.IDFILIERE', '=', 'Filiere.IDFILIERE')
            ->where('Affectation.IDENSG', $enseignant->IDENSG)
            ->where('Affectation.IDANNEE', $annee->IDANNEE)
            ->select('Filiere.IDFILIERE', 
                    'Filiere.nom')
            ->distinct()
            ->orderBy('Filiere.nom')
            ->get();
    }

    //Charger les filières
    public function getFilieres(){

        // Récupérer l'enseignant connecté
        $enseignant = $this->enseignantService->recupererenseignant();

        //récupirer l'annèe universitaire actuelle
        $annee = $this->anneeService->recupererannee();

        //récuperer les filères
        $filieres = $this->recupererFilieres($enseignant, $annee);

        return view('Enseignant.gestionNotes', compact('filieres'));
    }

    //Charger les semestres
    public function getSemestres(int $idFiliere){

        // Récupérer l'enseignant connecté
        $enseignant = $this->enseignantService->recupererenseignant();

        //récupirer l'annèe universitaire actuelle
        $annee = $this->anneeService->recupererannee();

        //Récupérer les semestres
        $semestres = DB::table('Affectation')
            ->join('Module', 'Affectation.IDMODULE', '=', 'Module.IDMODULE')
            ->join('Semestre', 'Module.IDSEMESTRE', '=', 'Semestre.IDSEMESTRE')
            ->where('Affectation.IDENSG', $enseignant->IDENSG)
            ->where('Affectation.IDANNEE', $annee->IDANNEE)
            ->where('Semestre.IDFILIERE', $idFiliere)
            ->select('Semestre.IDSEMESTRE', 'Semestre.libelle')
            ->distinct()
            ->orderBy('Semestre.libelle')
            ->get();

        return response()->json($semestres);
    }

    //Charger les modules
    public function getModules(int $idSemestre){

        // Récupérer l'enseignant connecté
        $enseignant = $this->enseignantService->recupererenseignant();

        //récupirer l'annèe universitaire actuelle
        $annee = $this->anneeService->recupererannee();

        // Récupérer les modules du semestre choisi
        $modules = DB::table('Affectation')
            ->join('Module', 'Affectation.IDMODULE', '=', 'Module.IDMODULE')
            ->where('Affectation.IDENSG', $enseignant->IDENSG)
            ->where('Affectation.IDANNEE', $annee->IDANNEE)
            ->where('Module.IDSEMESTRE', $idSemestre)
            ->select(
                'Module.IDMODULE',
                'Module.intitule'
            )
            ->distinct()
            ->orderBy('Module.intitule')
            ->get();

        return response()->json($modules);
    }

    //	Afficher les étudiants
    public function afficherEtudiants(Request $request){

        // Récupérer l'enseignant connecté
        $enseignant = $this->enseignantService->recupererenseignant();

        // 2. Valider les sélections
        $request->validate([
            'idFiliere' => 'required|integer',
            'idSemestre' => 'required|integer',
            'idModule' => 'required|integer',
            'typeSession' => 'required|in:Normale,Rattrapage',
        ]);

        //3. Récuperer l'annèe universitaire actuelle
        $annee = $this->anneeService->recupererannee();

        // 4. Vérifier que le module appartient à l'enseignant et récupérer son examen
        $examen = DB::table('Affectation as A')
            ->join('Module as M', 'A.IDMODULE', '=', 'M.IDMODULE')
            ->join('Semestre as S', 'M.IDSEMESTRE', '=', 'S.IDSEMESTRE')
            ->join('Examen as E', 'M.IDMODULE', '=', 'E.IDMODULE')
            ->join('Sessionexamen as SX', 'E.IDSX', '=', 'SX.IDSX')
            ->where('A.IDENSG', $enseignant->IDENSG)
            ->where('A.IDANNEE', $annee->IDANNEE)
            ->where('M.IDMODULE', $request->idModule)
            ->where('A.IDMODULE', $request->idModule)
            ->where('S.IDSEMESTRE', $request->idSemestre)
            ->where('S.IDFILIERE', $request->idFiliere)
            ->where('SX.IDANNEE', $annee->IDANNEE)
            ->where('SX.IDSEMESTRE', $request->idSemestre)
            ->where('SX.type_session', $request->typeSession)
            ->select('E.IDEXAMEN')
            ->first();

        if (!$examen) {
            return response()->json([
                'message' => 'Aucun examen trouvé pour cette session et ce module.'
            ], 404);
        }

        // 5. Récupérer les étudiants convoqués à cet examen et inscrits dans la filière pendant l'année actuelle
        $etudiants = DB::table('Convocation as C')
                ->join('Etudiant as ET', 'C.IDETUD', '=', 'ET.IDETUD')
                ->join('Utilisateur as U', 'ET.IDUSER', '=', 'U.IDUSER')
                ->join('Inscription as I', function ($join) use ($request, $annee) {
                    $join->on('I.IDETUD', '=', 'ET.IDETUD')
                        ->where('I.IDFILIERE', '=', $request->idFiliere)
                        ->where('I.IDANNEE', '=', $annee->IDANNEE);
                })
                ->leftJoin('NoteEtudiant as NE', function ($join) use ($examen) {
                    $join->on('NE.IDETUD', '=', 'ET.IDETUD')
                        ->where('NE.IDEXAMEN', '=', $examen->IDEXAMEN);
                })
                ->leftJoin('Note as N', 'NE.IDNOTE', '=', 'N.IDNOTE')
                ->where('C.IDEXAMEN', $examen->IDEXAMEN)
                ->select(
                    'ET.IDETUD as IDETUD',
                    'ET.cne as cne',
                    'U.nom as nom',
                    'U.prenom as prenom',
                    'NE.IDNOTE as IDNOTE',
                    'N.valeur as valeur'
                )
                ->orderBy('U.nom')
                ->orderBy('U.prenom')
                ->get();

            return response()->json([
                'etudiants' => $etudiants,
                'examen' => $examen
            ]);
    }
    //Saisire les notes
    public function enregistrerNotes(Request $request){

        // Récupérer l'enseignant connecté
        $enseignant = $this->enseignantService->recupererenseignant();

        //validation des données
        $validated = $request->validate([
            'idFiliere' => 'required|integer',
            'idSemestre' => 'required|integer',
            'idModule' => 'required|integer',
            'idExamen' => 'required|integer',
            'notes' => 'required|array',
            'notes.*' => 'nullable|numeric|min:0|max:20',
            'typeSession' => 'required|in:Normale,Rattrapage',
        ]);

        //récuperer l'annèe universitaire actuelle
        $annee = $this->anneeService->recupererannee();

        //vérifier que l'examen appartient au module et que l'enseignant est affecté à ce module
        $examen = DB::table('Affectation as A')
            ->join('Module as M', 'A.IDMODULE', '=', 'M.IDMODULE')
            ->join('Semestre as S', 'M.IDSEMESTRE', '=', 'S.IDSEMESTRE')
            ->join('Examen as E', 'M.IDMODULE', '=', 'E.IDMODULE')
            ->join('Sessionexamen as SX', 'E.IDSX', '=', 'SX.IDSX')
            ->where('A.IDENSG', $enseignant->IDENSG)
            ->where('A.IDANNEE', $annee->IDANNEE)
            ->where('M.IDMODULE', $validated['idModule'])
            ->where('S.IDSEMESTRE', $validated['idSemestre'])
            ->where('S.IDFILIERE', $validated['idFiliere'])
            ->where('SX.type_session', $validated['typeSession'])
            ->where('SX.IDANNEE', $annee->IDANNEE)
            ->where('SX.IDSEMESTRE', $validated['idSemestre'])
            ->where('E.IDEXAMEN', $validated['idExamen'])
            ->select('E.IDEXAMEN')
            ->first();

        if (!$examen) {
            return response()->json([
                'message' => 'Examen invalide ou non autorisé.'
            ], 403);
        }
        //préparer les notes non vides
        $notes = collect($validated['notes'])
            ->filter(fn ($valeur) => $valeur !== null && $valeur !== '')
            ->all();

        if (empty($notes)) {
            return response()->json([
                'message' => 'Veuillez saisir au moins une note.'
            ], 422);
        }
        //enregistrer les notes dans une transaction
        DB::transaction(function () use (
            $notes,
            $examen,
            $enseignant,
            $annee,
            $validated )
        {
            foreach ($notes as $idEtud => $valeur) {
                //vérifier que l'étudiant est inscrit et convoqué à cet examen
                $etudiantAutorise = DB::table('Convocation as C')
                    ->join('Inscription as I', 'C.IDETUD', '=', 'I.IDETUD')
                    ->where('C.IDEXAMEN', $examen->IDEXAMEN)
                    ->where('C.IDETUD', $idEtud)
                    ->where('I.IDFILIERE', $validated['idFiliere'])
                    ->where('I.IDANNEE', $annee->IDANNEE)
                    ->exists();

                if (!$etudiantAutorise) {
                    throw \Illuminate\Validation\ValidationException::withMessages([
                    'notes' => "L'étudiant ID {$idEtud} n'est pas autorisé pour cet examen."
                ]); }
                //chercher une note déjà enregistrée
                $noteEtudiant = DB::table('NoteEtudiant')
                    ->where('IDETUD', $idEtud)
                    ->where('IDEXAMEN', $examen->IDEXAMEN)
                    ->first();

                if ($noteEtudiant) {
                    //modifier la note existante
                    DB::table('Note')
                        ->where('IDNOTE', $noteEtudiant->IDNOTE)
                        ->update([
                            'valeur' => $valeur,
                            'IDENSG' => $enseignant->IDENSG,
                            'date_saisie' => now()->toDateString(),
                        ]);
                } else {
                    //créer une nouvelle note
                    $idNote = DB::table('Note')->insertGetId([
                        'valeur' => $valeur,
                        'IDENSG' => $enseignant->IDENSG,
                        'date_saisie' => now()->toDateString(),
                    ]);
                    //relier la note à l'étudiant et à l'examen
                    DB::table('NoteEtudiant')->insert([
                        'IDETUD' => $idEtud,
                        'IDEXAMEN' => $examen->IDEXAMEN,
                        'IDNOTE' => $idNote,
                    ]);
                }
            }
        });
        return response()->json([
            'success' => true,
            'message' => 'Les notes ont été enregistrées avec succès.'
        ]);
    }

    
}
