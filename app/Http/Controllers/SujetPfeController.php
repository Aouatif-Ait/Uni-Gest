<?php

namespace App\Http\Controllers;

use App\Models\Sujetpfe;
use App\Services\EnseignantService;
use App\Services\AnneeUniversitaireService;
use Illuminate\Http\Request;

class SujetPfeController extends Controller{
    
    protected $enseignantService;
    protected $anneeService;

    public function __construct( EnseignantService $enseignantService, AnneeUniversitaireService $anneeService ) {

        $this->enseignantService = $enseignantService;
        $this->anneeService = $anneeService;
        
    }

    public function index(){
        // Récupérer l'enseignant connecté
        $enseignant = $this->enseignantService->recupererenseignant();

        $aujourdhui = now()->toDateString();

        $sujets = Sujetpfe::whereHas('anneeuniv', function ($query) use ($aujourdhui) {
                $query->whereDate('date_debut', '<=', $aujourdhui)
                    ->whereDate('date_fin', '>=', $aujourdhui);
            })
            ->with(['pfes', 'enseignant.utilisateur'])
            ->orderByDesc('IDSUJET')
            ->get();

        return view('PFE.index', compact('sujets', 'enseignant'));
    }

    // Formulaire d'ajout d'un sujet.
    public function create(){
        // Récupérer l'enseignant connecté
        $this->enseignantService->recupererenseignant();

        $annee = $this->anneeService->recupererannee();

        if (!$annee) {
            return redirect()
                ->route('Enseignant.PFE.sujets')
                ->with('erreur', 'Aucune année universitaire active n\'est disponible.');
        }

        return view('PFE.create', compact('annee'));
    }

    //Enregistrer un nouveau sujet.
    public function store(Request $request){

        // Récupérer l'enseignant connecté
        $enseignant = $this->enseignantService->recupererenseignant();

        $request->validate([
            'titre' => 'required|string|max:255',
            'description_spfe' => 'nullable|string',
        ]);

        $annee = $this->anneeService->recupererannee();

        if (!$annee) {
            return back()->withInput()->with(
                'error',
                'Aucune année universitaire active n\'est disponible.'
            );
        }

        $sujet = new Sujetpfe();

        $sujet->titre = $request->titre;
        $sujet->description_spfe = $request->description_spfe;
        $sujet->statut = 'propose';
        $sujet->IDENSG = $enseignant->IDENSG;
        $sujet->IDANNEE = $annee->IDANNEE;

        $sujet->save();

        return redirect()
            ->route('Enseignant.PFE.sujets')
            ->with('success', 'Sujet PFE ajouté avec succès.');
    }

    //Formulaire de modification.
    public function formeModifierSujet(int $id){

        // Récupérer l'enseignant connecté
        $enseignant = $this->enseignantService->recupererenseignant();

        $sujet = Sujetpfe::where('IDENSG', $enseignant->IDENSG)
            ->findOrFail($id);

        return view('PFE.modifier', compact('sujet'));
    }

    // Mettre à jour un sujet.
    public function modifierSujet(Request $request, int $id){

        // Récupérer l'enseignant connecté
        $enseignant = $this->enseignantService->recupererenseignant();

        $request->validate([
            'titre' => 'required|string|max:255',
            'description_spfe' => 'nullable|string',
        ]);

        $sujet = Sujetpfe::where('IDENSG', $enseignant->IDENSG)
            ->findOrFail($id);

        $sujet->titre = $request->titre;
        $sujet->description_spfe = $request->description_spfe;

        $sujet->save();

        return redirect()
            ->route('Enseignant.PFE.sujets')
            ->with('success', 'Sujet PFE modifié avec succès.');
    }

    // Supprimer un sujet non affecté.
    public function supprimerSujet(int $id){
        
        // Récupérer l'enseignant connecté
        $enseignant = $this->enseignantService->recupererenseignant();

        $sujet = Sujetpfe::where('IDENSG', $enseignant->IDENSG)
            ->findOrFail($id);

        // Vérifier si le sujet est déjà affecté à un PFE.
        if ($sujet->pfes()->exists()) {
            return back()->with(
                'error',
                'Impossible de supprimer ce sujet : il est déjà affecté à un PFE.'
            );
        }

        $sujet->delete();

        return redirect()
            ->route('Enseignant.PFE.sujets')
            ->with('success', 'Sujet PFE supprimé avec succès.');
    }
}
