<?php

namespace App\Http\Controllers;

use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Auth;
use App\Services\EnseignantService;
use App\Models\Etudiant;
use App\Models\Utilisateur;
use App\Models\Enseignant;
use Illuminate\Http\Request;

class EnseignantController extends Controller{

    protected $enseignantService;

    public function __construct( EnseignantService $enseignantService ) {

        $this->enseignantService = $enseignantService;        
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

        /// Récupérer l'enseignant connecté
        $enseignant = $this->enseignantService->recupererenseignant();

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

        // Statistiques par filière
        $statsParFiliere = DB::table('Inscription')
            ->join('Etudiant', 'Inscription.IDETUD', '=', 'Etudiant.IDETUD')
            ->join('Filiere', 'Inscription.IDFILIERE', '=', 'Filiere.IDFILIERE')
            ->join('Pfe', 'Etudiant.IDPFE', '=', 'Pfe.IDPFE')
            ->where('Pfe.IDENSG', $enseignant->IDENSG)
            ->select(
                'Filiere.nom',
                DB::raw('COUNT(DISTINCT Etudiant.IDETUD) as total')
            )
            ->groupBy('Filiere.IDFILIERE', 'Filiere.nom')
            ->orderBy('Filiere.nom')
            ->get();

        // Statistiques générales
        $stats = [
            'cours' => $cours->count(),
            'pfe' => $pfes->count(),
            'documents' => $cours
                ->whereNotNull('chemin_fichier')
                ->count(),
            'etudiants' => $etudiants->count(),
        ];

        return view(
            'Enseignant.enseignant',
            compact(
                'enseignant',
                'cours',
                'cours5',
                'pfes',
                'etudiants',
                'stats',
                'statsParFiliere'
            )
        );   
    }

}
