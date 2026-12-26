<?php

use Illuminate\Support\Facades\Route;
use Illuminate\Support\Facades\Auth;

use App\Http\Controllers\AuthController;
use App\Http\Controllers\AccueilController;
use App\Http\Controllers\EnseignantController;
use App\Http\Controllers\ProfileController;
use App\Http\Controllers\EtudiantController;
use App\Http\Controllers\PasswordResetController;
use App\Http\Controllers\ModuleController;
use App\Http\Controllers\NoteController;
use App\Http\Controllers\MoyenneController;
use App\Http\Controllers\CoursController;
use App\Http\Controllers\SujetPfeController;
use App\Http\Controllers\ListeEtudiantsController;
use App\Http\Controllers\ListeEnseignantsController;
use App\Http\Controllers\ListeFilieresController;
use App\Http\Controllers\AnnonceController;
use App\Http\Controllers\ExamenController;
use App\Http\Controllers\NoteEtudiantController;
use App\Http\Controllers\EtudiantPfeController;


// Routes publiques
Route::get('/', function () {

    // si l'utilisateur pas authentifié
    if (!Auth::check()) {
        return app(AccueilController::class)->index();
    }

    // l'utilisateur enregistré
    $utilisateur = Auth::user();

    // redirection selon le role
    switch (trim($utilisateur->role)) {

        case 'Administrateur':
            return redirect('/admin');

        case 'Enseignant':
            return redirect('/enseignant');

        case 'Etudiant':
            return redirect('/etudiant');

        default:
            Auth::logout();
            return redirect('/login');
    }
})->name('accueil');

// Inscription libre Enseignant
Route::get('/register/enseignant', [ EnseignantController::class, 'create' ])
    ->name('enseignant.create');

Route::post('/register/enseignant', [ EnseignantController::class, 'store' ])
    ->name('enseignant.store');

// Inscription libre Etudiant
Route::get('/register/etudiant', [EtudiantController::class, 'create'])
    ->name('etudiant.create');

Route::post('/register/etudiant', [EtudiantController::class, 'store'])
    ->name('etudiant.store');

// Mot de passe oublié
Route::get('/mot-de-passe-oublie', [PasswordResetController::class, 'create'])
    ->name('password.request');

Route::post('/mot-de-passe-oublie', [PasswordResetController::class, 'email'])
    ->name('password.email');

// Réinitialisation du mot de passe
Route::get('/reinitialiser-mot-de-passe/{token}', [PasswordResetController::class, 'showResetForm'])
    ->name('password.reset');

Route::post('/reinitialiser-mot-de-passe', [PasswordResetController::class, 'reset'])
    ->name('password.update');

// Authentification
Route::middleware('guest')->group(function () {

    Route::get('/login', [AuthController::class, 'showLogin'])
        ->name('login');

    Route::post('/login', [AuthController::class, 'login']);
});

// Déconnexion de l'utilisateur connecté
Route::post('/logout', [AuthController::class, 'logout'])
    ->middleware('auth')
    ->name('logout');

//Routes communes aux utilisateurs authentifiés
Route::middleware('auth')->group(function () {

    // Profil
    Route::get('/profil', [ProfileController::class, 'profil'])
        ->name('profil');

    Route::put('/profil', [ProfileController::class, 'update'])
        ->name('profil.update');
        
    // Listes générales
    Route::prefix('')->group(function () {

        //Liste de tout les etudiants 
        Route::get('etudiants', [ListeEtudiantsController::class, 'listerEtudiants'])
                ->name('Etudiant.liste');

        //Liste de tout les enseignants 
        Route::get('enseignants', [ListeEnseignantsController::class, 'listerEnseignants'])
                ->name('Enseignant.liste');

        //Liste de tout les filieres 
        Route::get('filieres', [ListeFilieresController::class, 'listerFilieres'])
                ->name('Filiere.liste');
    });

    // Consultation des examens
    Route::get('/examens', [ExamenController::class, 'listerExamens'])
        ->name('Examens.liste');

});

// Espace Administrateur
Route::middleware(['auth', 'role:Administrateur']) ->prefix('admin') ->group(function () {
    
    // Dashboard
    Route::get('/', function () {
        return view('Administrateur.administrateur');
    })->name('admin');

    // Gestion des annonces
    Route::prefix('annonces')->name('annonces.')->group(function () {

        // Afficher les annonces
        Route::get('/', [AnnonceController::class, 'listerAnnonces'])
            ->name('index');

        // Formulaire d'ajout
        Route::get('/create', [AnnonceController::class, 'creerAnnonce'])
            ->name('create');

        // Enregistrer une annonce
        Route::post('/', [AnnonceController::class, 'enregistrerAnnonce'])
            ->name('store');

        // Formulaire de modification
        Route::get('/{id}/edit', [AnnonceController::class, 'formeModifierAnnonce'])
            ->name('edit');

        // Modifier une annonce
        Route::put('/{id}', [AnnonceController::class, 'modifierAnnonce'])
            ->name('update');

        // Supprimer une annonce
        Route::delete('/{id}', [AnnonceController::class, 'supprimerAnnonce'])
            ->name('destroy');

    });
    // Gestion des filières 
    Route::resource('filieres', \App\Http\Controllers\FiliereController::class)
    ->except(['show', 'index']);
});

// Espace Enseignant
Route::middleware(['auth', 'role:Enseignant'])->prefix('enseignant')->group(function () {

    // Dashboard
    Route::get('/', [EnseignantController::class, 'index'])
            ->name('enseignant');

    // Gestion des modules
    Route::prefix('')->group(function () {

        // Modules affectés à l'enseignant
        Route::get('/mes-modules', [ ModuleController::class, 'mesmodules' ])
            ->name('Enseignant.modules');

        //Les modules de chaque filière
        Route::get('/Mes_filieresModules', [ ModuleController::class,'mesfilieres'])
            ->name('Enseignant.Filieresmodules');

        //La listes des étudiants pour chaque modules
        Route::get('/Mes_etudiantsModule/{id}/{annee}', [ ModuleController::class, 'mesetudiants'])
            ->name('Enseignant.Modulesetudiants');
    });

    //Gestion des notes
        //Charger les filières
        Route::get('/notes', [ NoteController::class, 'getFilieres' ])
            ->name('Enseignant.gestionNotes');

        //Charger les semestres
        Route::get('/semestres/{idFiliere}',[ NoteController::class, 'getSemestres'])
            ->name('Enseignant.semestres');
        
        //Charger les modules
        Route::get('/modules/{idSemestre}', [ NoteController::class, 'getModules' ])
            ->name('Enseignant.getModules');

        //affichages des etudiants
        Route::post('/notes/etudiants', [ NoteController::class, 'afficherEtudiants' ])
            ->name('Enseignant.afficherEtudiants');

        //enregister les motes
        Route::post('/notes/enregistrer', [ NoteController::class, 'enregistrerNotes' ])
            ->name('Enseignant.enregistrerNotes');

    //Gestion des moyennes
    Route::prefix('moyennes')->group(function () {
        //Afficher la page des moyennes.
        Route::get('/', [ MoyenneController::class, 'moyennes' ])
            ->name('Enseignant.moyennes');

        //rechercher les moyennes des etudiants
        Route::post('/rechercher', [ MoyenneController::class, 'rechercherMoyennes' ])
            ->name('Enseignant.rechercherMoyennes');
    });

    //Gestion des cours
    Route::prefix('cours')->group(function () {

        // Supports de cours
        Route::get('/', [ CoursController::class, 'mesCours' ])
            ->name('Cours.cours');

        // Charger automatiquement les modules selon la filière
        Route::get('/modules/{idFiliere}', [ CoursController::class, 'getModulesCours'])
            ->name('Cours.cours.modules');

        // Formulaire de dépôt
        Route::get('/create', [ CoursController::class, 'creerCours' ])
            ->name('Cours.cours.create');

        // Enregistrement du document
        Route::post('/', [ CoursController::class, 'enregistrerCours' ])
            ->name('Cours.cours.store');

        // Enregistrement du document
        Route::get('/{id}/consulter', [CoursController::class, 'consulterCours'])
            ->name('Cours.cours.consulter');

        // Suppression du document
        Route::delete('/{id}/supprimer', [CoursController::class, 'supprimerCours'])
            ->name('Cours.cours.supprimer');

        // Télechargement du document
        Route::get('/{id}/telecharger', [CoursController::class, 'telechargerCours'])
            ->name('Cours.cours.telecharger');
    });

    // Gestion des sujets PFE
    Route::prefix('pfe')->name('Enseignant.PFE.')->group(function () {

        Route::prefix('sujets')->group(function () {

            Route::get('/', [SujetPfeController::class, 'index'])
                ->name('sujets');

            Route::get('/create', [SujetPfeController::class, 'create'])
                ->name('sujets.create');

            Route::post('/', [SujetPfeController::class, 'store'])
                ->name('sujets.store');

            Route::get('/{id}/edit', [SujetPfeController::class, 'formeModifierSujet'])
                ->name('sujets.edit');

            Route::put('/{id}', [SujetPfeController::class, 'modifierSujet'])
                ->name('sujets.update');

            Route::delete('/{id}', [SujetPfeController::class, 'supprimerSujet'])
                ->name('sujets.destroy');
        });
    });
});

// Espace Etudiant
Route::middleware(['auth', 'role:Etudiant']) ->prefix('etudiant') ->group(function () {

    Route::get('/', function () {
        return view('Etudiant.etudiant');
    })->name('etudiant');

    //Consulter Relevé des notes
    Route::get('/notes', [NoteEtudiantController::class, 'index'])
    ->name('notes');

    // Consulter les sujets PFE
    Route::get('/pfe/sujets', [EtudiantPfeController::class, 'index'])
        ->name('PFE.sujets');

    // Choisir des sujets PFE
    Route::post('/pfe/sujets', [EtudiantPfeController::class, 'store'])
        ->name('PFE.sujets.store');

    Route::delete('/pfe/sujets/{id}', [EtudiantPfeController::class, 'destroy'])
        ->name('PFE.sujets.destroy');

    // Consulter les annonces
    Route::get('/annonces', [ AnnonceController::class, 'afficherAnnonces' ])
        ->name('Annonces.index');
    

});