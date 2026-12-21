<?php

namespace App\Http\Controllers;

use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Auth;
use Illuminate\Http\Request;

use App\Services\EnseignantService;
use App\Services\AnneeUniversitaireService;
use App\Models\Etudiant;
use App\Models\Utilisateur;
use App\Models\Enseignant;
use App\Models\Affectation;

class EnseignantController extends Controller{

    protected $enseignantService;
    protected $anneeUniversitaireService;

    public function __construct( EnseignantService $enseignantService, AnneeUniversitaireService $anneeUniversitaireService ) {

        $this->enseignantService = $enseignantService;   
        $this->anneeUniversitaireService = $anneeUniversitaireService;     
    }

    public function create(){
        // Afficher le formulaire d'inscription Enseignant
        return view('Enseignant.ajouter-enseignant');
    }

    public function store(Request $request){
        // 1. Validation des données
        $validated = $request->validate([
            'nom' => ['required', 'string', 'max:50'],
            'prenom' => ['required', 'string', 'max:50'],
            'email' => ['required', 'email', 'max:150', 'unique:Utilisateur,email'],
            'password' => ['required', 'string', 'min:8', 'confirmed'],
            'specialite' => ['required', 'string', 'max:100'],
            'grade' => ['required', 'string', 'max:50'],
        ]);

        // 2. Création des deux enregistrements
        $utilisateur = DB::transaction(function () use ($validated) {

            // Création du compte utilisateur
            $utilisateur = new Utilisateur();

            $utilisateur->nom = $validated['nom'];
            $utilisateur->prenom = $validated['prenom'];
            $utilisateur->email = $validated['email'];
            $utilisateur->mtpasse = $validated['password'];
            $utilisateur->role = 'Enseignant';

            $utilisateur->save();

            // Création du profil enseignant
            $enseignant = new Enseignant();

            $enseignant->specialite = $validated['specialite'];
            $enseignant->grade = $validated['grade'];
            $enseignant->encadrant_pfe = 'non';
            $enseignant->IDUSER = $utilisateur->IDUSER;

            $enseignant->save();

            return $utilisateur;
        });

        // 3. Connexion automatique
        Auth::login($utilisateur);

        $request->session()->regenerate();

        // 4. Redirection vers le dashboard
        return redirect()->route('enseignant');
    }

    public function index(){

        // Récupérer l'enseignant connecté
        $enseignant = $this->enseignantService->recupererenseignant();

        // Récupérer l'année universitaire active
        $annee = $this->anneeUniversitaireService->recupererannee();

        // Cours de l'enseignant
        $cours = $enseignant->cours()
            ->orderByDesc('date_pub')
            ->get();

        //les 5 dérirnrs cours
         $cours5 = $enseignant->cours()
            ->orderByDesc('date_pub')
            ->limit(5)
            ->get();

        // PFE encadrés par l'enseignant
        $pfes = $enseignant->pfes()
            ->with('sujet')
            ->orderByDesc('date_affec')
            ->get();

        // Etudiants encadrés par cet enseignant
        $etudiants = Etudiant::with([
            'utilisateur',
            'pfe.sujet',
            'inscriptions.filiere',
            'inscriptions.annee',
        ])
        ->whereHas('pfe', function ($query) use ($enseignant) {
            $query->where('IDENSG', $enseignant->IDENSG);
        })
        ->get();

        // Nombre de modules affectés pendant l'année active
        $modulesAffectes = Affectation::where('IDENSG', $enseignant->IDENSG)
            ->where('IDANNEE', $annee->IDANNEE)
            ->distinct('IDMODULE')
            ->count('IDMODULE');

        // Nombre d'examens des modules affectés pendant l'année active
        $examens = DB::table('Examen as E')
            ->join('Sessionexamen as S', 'E.IDSX', '=', 'S.IDSX')
            ->join('Affectation as A', 'E.IDMODULE', '=', 'A.IDMODULE')
            ->where('A.IDENSG', $enseignant->IDENSG)
            ->where('A.IDANNEE', $annee->IDANNEE)
            ->where('S.IDANNEE', $annee->IDANNEE)
            ->distinct()
            ->count('E.IDEXAMEN');

         // Nombre de notes saisies par cet enseignant
        // uniquement pour ses modules et les examens de l'année active
        $notesSaisies = DB::table('NoteEtudiant as NE')
            ->join('Note as N', 'NE.IDNOTE', '=', 'N.IDNOTE')
            ->join('Examen as E', 'NE.IDEXAMEN', '=', 'E.IDEXAMEN')
            ->join('Sessionexamen as S', 'E.IDSX', '=', 'S.IDSX')
            ->join('Affectation as A', 'E.IDMODULE', '=', 'A.IDMODULE')
            ->where('N.IDENSG', $enseignant->IDENSG)
            ->where('A.IDENSG', $enseignant->IDENSG)
            ->where('A.IDANNEE', $annee->IDANNEE)
            ->where('S.IDANNEE', $annee->IDANNEE)
            ->distinct()
            ->count('N.IDNOTE');

        // Évolution des cours déposés par mois
        $evolutionCours = DB::table('Cours')
            ->selectRaw("DATE_FORMAT(date_pub, '%Y-%m') as mois, COUNT(*) as total")
            ->where('IDENSG', $enseignant->IDENSG)
            ->where('IDANNEE', $annee->IDANNEE)
            ->groupBy('mois')
            ->orderBy('mois')
            ->get();

        // Nombre de notes saisies par examen
        $notesParExamen = DB::table('NoteEtudiant as NE')
            ->join('Note as N', 'NE.IDNOTE', '=', 'N.IDNOTE')
            ->join('Examen as E', 'NE.IDEXAMEN', '=', 'E.IDEXAMEN')
            ->join('Module as M', 'E.IDMODULE', '=', 'M.IDMODULE')
            ->join('Sessionexamen as S', 'E.IDSX', '=', 'S.IDSX')
            ->join('Affectation as A', 'E.IDMODULE', '=', 'A.IDMODULE')
            ->where('N.IDENSG', $enseignant->IDENSG)
            ->where('A.IDENSG', $enseignant->IDENSG)
            ->where('A.IDANNEE', $annee->IDANNEE)
            ->where('S.IDANNEE', $annee->IDANNEE)
            ->select(
                'E.IDEXAMEN',
                'M.intitule',
                'S.type_session'
            )
            ->selectRaw('COUNT(DISTINCT N.IDNOTE) as total')
            ->groupBy(
                'E.IDEXAMEN',
                'M.intitule',
                'S.type_session'
            )
            ->orderBy('M.intitule')
            ->get();

        // Statistiques principales
        $stats = [
            'modules' => $modulesAffectes,
            'examens' => $examens,
            'notes' => $notesSaisies,
            'pfe' => $pfes->count(),
        ];

        return view(
            'Enseignant.enseignant',
            compact(
                'enseignant',
                'annee',
                'cours',
                'cours5',
                'pfes',
                'etudiants',
                'stats',
                'evolutionCours',
                'notesParExamen'
            )
        );   
    }

}
