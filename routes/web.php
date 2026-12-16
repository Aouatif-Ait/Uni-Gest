<?php

use Illuminate\Support\Facades\Route;
use Illuminate\Support\Facades\Auth;
use App\Http\Controllers\AuthController;
use App\Http\Controllers\EnseignantController;
use App\Http\Controllers\ProfileController;
use App\Http\Controllers\EtudiantController;
use App\Http\Controllers\SujetPfeController;
use App\Http\Controllers\ListeEtudiantsController;
use App\Http\Controllers\ListeEnseignantsController;
use App\Http\Controllers\ListeFilieresController;
use App\Http\Controllers\AnnonceController;
use App\Http\Controllers\ExamenController;


// Inscription libre Enseignant
Route::get('/register/enseignant', [
    EnseignantController::class,
    'create'
])->name('enseignant.create');

Route::post('/register/enseignant', [
    EnseignantController::class,
    'store'
])->name('enseignant.store');

// Inscription libre Etudiant
Route::get('/register/etudiant', [EtudiantController::class, 'create'])
    ->name('etudiant.create');

Route::post('/register/etudiant', [EtudiantController::class, 'store'])
    ->name('etudiant.store');


Route::get('/', function () {

    // si l'utilisateur pas authentifié
    if (!Auth::check()) {
        return view('accueil');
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

// Authentification
Route::middleware('guest')->group(function () {
    Route::get('/login', [AuthController::class, 'showLogin'])
        ->name('login');

    Route::post('/login', [AuthController::class, 'login']);
});

Route::post('/logout', [AuthController::class, 'logout'])
    ->middleware('auth')
    ->name('logout');

Route::middleware('auth')->group(function () {
    // Profil
    Route::get('/profil', [ProfileController::class, 'profil'])
        ->name('profil');

    Route::put('/profil', [ProfileController::class, 'update'])
        ->name('profil.update');
    
    //Liste de tout les etudiants 
    Route::get('etudiants', [ListeEtudiantsController::class, 'listerEtudiants'])
            ->name('Etudiant.liste');

    //Liste de tout les enseignants 
    Route::get('enseignants', [ListeEnseignantsController::class, 'listerEnseignants'])
            ->name('Enseignant.liste');

    //Liste de tout les filieres 
    Route::get('filieres', [ListeFilieresController::class, 'listerFilieres'])
            ->name('Filiere.liste');
    
    // Consultation des examens
    Route::get('/examens', [ExamenController::class, 'listerExamens'])
        ->name('Examens.liste');

});

// Espace Administrateur
Route::middleware(['auth', 'role:Administrateur'])
    ->prefix('admin')
    ->group(function () {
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
});

// Espace Enseignant
Route::middleware(['auth', 'role:Enseignant'])
    ->prefix('enseignant')
    ->group(function () {
        Route::get('/', [EnseignantController::class, 'index'])
            ->name('enseignant');

    // Modules affectés à l'enseignant
    Route::get('/mes-modules', [
        EnseignantController::class,
        'mesModules'
    ])->name('Enseignant.modules');

    //Les modules de chaque filière
    Route::get('/Mes_filieresModules', [
        EnseignantController::class,
        'mesfilieresmodules'
    ])->name('Enseignant.Filieresmodules');

    //La listes des étudiants pour chaque modules
    Route::get('/Mes_etudiantsModule/{id}/{annee}', [
        EnseignantController::class,
        'mesetudiantsModule'
    ])->name('Enseignant.Modulesetudiants');
    
    //Les modules de chaque filière
    Route::get('/notes', [
        EnseignantController::class,
        'getFilieres'
    ])->name('Enseignant.gestionNotes');

    //les semestres de de chaque module 
    Route::get(
    '/semestres/{idFiliere}',[
        EnseignantController::class, 
        'getSemestres'
    ])->name('Enseignant.semestres');
    
    //les modules de chaque filieres
    Route::get('/modules/{idSemestre}', [
        EnseignantController::class,
        'getModules'
    ])->name('Enseignant.getModules');

    //affichages des etudiants de chaque modules
    Route::post('/notes/etudiants', [
        EnseignantController::class,
    'afficherEtudiants'
    ])->name('Enseignant.afficherEtudiants');

    //enregister les motes
    Route::post('/notes/enregistrer', [
        EnseignantController::class,
    'enregistrerNotes'
    ])->name('Enseignant.enregistrerNotes');

    //caluler les moyennes
    Route::get('/moyennes', [
        EnseignantController::class,
        'moyennes'
    ])->name('Enseignant.moyennes');

    //rechercher les moyennes des etudiants
    Route::post('/moyennes/rechercher', [
        EnseignantController::class,
        'rechercherMoyennes'
    ])->name('Enseignant.rechercherMoyennes');

    // Charger automatiquement les modules selon la filière
    Route::get('/cours/modules/{idFiliere}', [
        EnseignantController::class,
        'getModulesCours'
    ])->name('Enseignant.cours.modules');

    // Supports de cours
    Route::get('/cours', [
        EnseignantController::class,
        'mesCours'
    ])->name('Enseignant.cours');

    // Formulaire de dépôt
    Route::get('/cours/create', [
        EnseignantController::class,
        'creerCours'
    ])->name('Enseignant.cours.create');

    // Enregistrement du document
    Route::post('/cours', [
        EnseignantController::class,
        'enregistrerCours'
    ])->name('Enseignant.cours.store');

    // Enregistrement du document
    Route::get('/enseignant/cours/{id}/consulter',
        [EnseignantController::class, 'consulterCours']
    )->name('Enseignant.cours.consulter');

    // Suppression du document
    Route::delete('/cours/{id}/supprimer',
        [EnseignantController::class, 
        'supprimerCours']
    )->name('Enseignant.cours.supprimer');

    // Télechargement du document
    Route::get('/cours/{id}/telecharger',
        [EnseignantController::class, 
        'telechargerCours']
    )->name('Enseignant.cours.telecharger');

    // Gestion des sujets PFE
    Route::prefix('pfe')->name('Enseignant.PFE.')->group(function () {

        Route::get('/sujets/create', [SujetPfeController::class, 'create'])
            ->name('sujets.create');

        Route::post('/sujets', [SujetPfeController::class, 'store'])
            ->name('sujets.store');

        Route::get('/sujets', [SujetPfeController::class, 'index'])
            ->name('sujets');

        Route::get('/sujets/{id}/edit', [SujetPfeController::class, 'formeModifierSujet'])
            ->name('sujets.edit');

        Route::put('/sujets/{id}', [SujetPfeController::class, 'modifierSujet'])
            ->name('sujets.update');

        Route::delete('/sujets/{id}', [SujetPfeController::class, 'supprimerSujet'])
            ->name('sujets.destroy');
    });

    

});

// Espace Etudiant
Route::middleware(['auth', 'role:Etudiant'])
    ->prefix('etudiant')
    ->group(function () {

    Route::get('/', function () {
        return view('Etudiant.etudiant');
    })->name('etudiant');

    // Consulter les annonces
    Route::get('/annonces', [ AnnonceController::class, 'afficherAnnonces' ])
        ->name('Annonces.index');

});

/*use Illuminate\Http\Request;

Route::get('/logout', function (Request $request) {

    Auth::logout();

    $request->session()->invalidate();
    $request->session()->regenerateToken();

    return redirect('/');

});*/
Route::get('/test-filieres', function () {
    $controller = app(\App\Http\Controllers\ListeFilieresController::class);

    return response()->json([
        'controller' => get_class($controller),
        'file' => (new ReflectionClass($controller))->getFileName(),
        'method_exists' => method_exists($controller, 'listerFilieres'),
        'methods' => get_class_methods($controller),
    ]);
});