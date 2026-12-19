<?php

namespace App\Http\Controllers;

use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Storage;
use Illuminate\Http\Request;
use App\Services\EnseignantService;
use App\Services\AnneeUniversitaireService;
use App\Models\Cours;



class CoursController extends Controller{

    protected $enseignantService;
    protected $anneeService;

    public function __construct( EnseignantService $enseignantService, AnneeUniversitaireService $anneeService ) {

        $this->enseignantService = $enseignantService;
        $this->anneeService = $anneeService;
            
    }

    private function recupererFilieres($enseignant, $annee){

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
    
    public function getModulesCours(int $idFiliere){
        // Récupérer l'enseignant connecté
        $enseignant = $this->enseignantService->recupererenseignant();

        //récuperer l'annèe universitaire actuelle
        $annee = $this->anneeService->recupererannee();

        // Vérifier les modules affectés à l'enseignant
        $modules = DB::table('Affectation')
            ->join('Module', 'Affectation.IDMODULE', '=', 'Module.IDMODULE')
            ->join('Semestre', 'Module.IDSEMESTRE', '=', 'Semestre.IDSEMESTRE')
            ->where('Affectation.IDENSG', $enseignant->IDENSG)
            ->where('Affectation.IDANNEE', $annee->IDANNEE)
            ->where('Semestre.IDFILIERE', $idFiliere)
            ->select('Module.IDMODULE', 'Module.intitule')
            ->distinct()
            ->orderBy('Module.intitule')
            ->get();

        return response()->json($modules);
    }

    public function mesCours(){

        // Récupérer l'enseignant connecté
        $enseignant = $this->enseignantService->recupererenseignant();

        //récuperer l'annèe universitaire actuelle
        $annee = $this->anneeService->recupererannee();

        // Récupérer les filières de l'enseignant
        $filieres = $this->recupererFilieres($enseignant, $annee);

        // Récupérer les choix de l'utilisateur
        $idFiliere = request()->query('idFiliere');
        $idModule = request()->query('idModule');

        $modules = collect();
        $cours = collect();

        // Récupérer les modules de la filière sélectionnée
        if ($idFiliere) {

            $modules = DB::table('Affectation')
                ->join('Module', 'Affectation.IDMODULE', '=', 'Module.IDMODULE')
                ->join('Semestre', 'Module.IDSEMESTRE', '=', 'Semestre.IDSEMESTRE')
                ->where('Affectation.IDENSG', $enseignant->IDENSG)
                ->where('Affectation.IDANNEE', $annee->IDANNEE)
                ->where('Semestre.IDFILIERE', $idFiliere)
                ->select('Module.IDMODULE', 'Module.intitule')
                ->distinct()
                ->orderBy('Module.intitule')
                ->get();
        }
        // Récupérer les documents du module sélectionné
        if ($idFiliere && $idModule) {

            $moduleAutorise = $modules->contains(
                'IDMODULE',
                $idModule
            );

            if ($moduleAutorise) {
                $cours = $enseignant->cours()
                    ->where('IDMODULE', $idModule)
                    ->where('IDANNEE', $annee->IDANNEE)
                    ->orderByDesc('date_pub')
                    ->get();
            }
        }
        return view('Cours.cours', compact(
            'filieres',
            'modules',
            'cours',
            'idFiliere',
            'idModule'
        ));
    }

    public function creerCours(){

        // Récupérer l'enseignant connecté
        $enseignant = $this->enseignantService->recupererenseignant();

        // Récupérer les modules affectés à cet enseignant
        $modules = DB::table('Affectation')
        ->join('Module', 'Affectation.IDMODULE', '=', 'Module.IDMODULE')
        ->where('Affectation.IDENSG', $enseignant->IDENSG)
        ->select(
            'Module.IDMODULE',
            'Module.intitule' )
        ->distinct()
        ->orderBy('Module.intitule')
        ->get();

        // Récupérer les années universitaires de ses affectations
        $annees = DB::table('Affectation')
            ->join('Anneeuniv', 'Affectation.IDANNEE', '=', 'Anneeuniv.IDANNEE')
            ->where('Affectation.IDENSG', $enseignant->IDENSG)
            ->select(
                'Anneeuniv.IDANNEE',
                'Anneeuniv.libelle' )
            ->distinct()
            ->orderByDesc('Anneeuniv.IDANNEE')
            ->get();

        return view('Cours.creerCours', compact('modules', 'annees'));

        
    }

    public function enregistrerCours(Request $request){

        $request->validate([
            'titre' => 'required|string|max:255',
            'type_cours' => 'required|string|max:100',
            'fichier' => 'required|file|mimes:pdf,doc,docx,ppt,pptx',
            'IDMODULE' => 'required|exists:Module,IDMODULE',
            'IDANNEE' => 'required|exists:Anneeuniv,IDANNEE',
        ]);

        // Récupérer l'enseignant connecté
        $enseignant = $this->enseignantService->recupererenseignant();

        // Vérifier que le module appartient à l'enseignant
        $moduleAutorise = DB::table('Affectation')
            ->where('IDENSG', $enseignant->IDENSG)
            ->where('IDMODULE', $request->IDMODULE)
            ->exists();

        if (!$moduleAutorise) {
            abort(403, 'Vous ne pouvez pas déposer un cours pour ce module.');
        }

        // Enregistrer le fichier
        $chemin = $request->file('fichier')
            ->store('cours', 'public');

        // Enregistrer les informations dans la base de données
        Cours::create([
            'titre' => $request->titre,
            'type_cours' => $request->type_cours,
            'chemin_fichier' => $chemin,
            'date_pub' => now(),
            'IDMODULE' => $request->IDMODULE,
            'IDENSG' => $enseignant->IDENSG,
            'IDANNEE' => $request->IDANNEE,
        ]);

        return redirect()
            ->route('Cours.cours')
            ->with('success', 'Le cours a été déposé avec succès.');
    }

    public function consulterCours(int $idcours){

        // Récupérer l'enseignant connecté
        $enseignant = $this->enseignantService->recupererenseignant();

        $cours = Cours::where('IDCOURS', $idcours)
            ->where('IDENSG', $enseignant->IDENSG)
            ->firstOrFail();

        if (!Storage::disk('public')->exists($cours->chemin_fichier)) {
            abort(404, 'Fichier introuvable.');
        }

        return Storage::disk('public')->response(
            $cours->chemin_fichier,
            basename($cours->chemin_fichier),
            [],
            'inline'
        );
    }

    public function telechargerCours(int $idcours){

        // Récupérer l'enseignant connecté
        $enseignant = $this->enseignantService->recupererenseignant();

        $cours = Cours::where('IDCOURS', $idcours)
            ->where('IDENSG', $enseignant->IDENSG)
            ->firstOrFail();

        if (!Storage::disk('public')->exists($cours->chemin_fichier)) {
            abort(404, 'Fichier introuvable.');
        }

        return Storage::disk('public')->download(
            $cours->chemin_fichier
        );
    }

    public function supprimerCours(int $idcours){

        // Récupérer l'enseignant connecté
        $enseignant = $this->enseignantService->recupererenseignant();

        $cours = Cours::where('IDCOURS', $idcours)
            ->where('IDENSG', $enseignant->IDENSG)
            ->firstOrFail();

        // Supprimer le fichier du Storage
        Storage::disk('public')->delete($cours->chemin_fichier);

        // Supprimer l'enregistrement de la base de données
        $cours->delete();

        return redirect()->back()
            ->with('success', 'Document supprimé avec succès.');
    }
}
