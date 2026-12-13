<?php

namespace App\Http\Controllers;

use App\Models\Annonce;
use App\Models\Administrateur;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;

class AnnonceController extends Controller
{
    // Récupérer l'administrateur connecté.
    private function recupererAdministrateur()
    {
        return Administrateur::where(
            'IDUSER',
            Auth::id()
        )->firstOrFail();
    }

    // ADMIN : Gestion des annonces
    // Afficher toutes les annonces.
    public function listerAnnonces(){
        $annonces = Annonce::with('administrateur')
            ->orderByDesc('date_pub')
            ->orderByDesc('IDANNONCE')
            ->get();

        return view('Annonces.index', compact('annonces'));
    }

    // Formulaire d'ajout.
    public function creerAnnonce(){
        return view('Annonces.create');
    }

    // Enregistrer une annonce.
    public function enregistrerAnnonce(Request $request){
        
        $validated = $request->validate([
            'titre' => 'required|string|max:200',
            'contenu' => 'required|string',
        ]);

        $administrateur = $this->recupererAdministrateur();

        $annonce = new Annonce();

        $annonce->titre = $validated['titre'];
        $annonce->contenu = $validated['contenu'];
        $annonce->IDADMIN = $administrateur->IDADMIN;

        $annonce->save();

        return redirect()
            ->route('annonces.index')
            ->with('success', 'Annonce ajoutée avec succès.');
    }

    // Formulaire de modification.
    public function formeModifierAnnonce(int $id){
        $annonce = Annonce::findOrFail($id);

        return view('Annonces.edit', compact('annonce'));
    }

    // Modifier une annonce.
    public function modifierAnnonce(Request $request, int $id){

        $validated = $request->validate([
            'titre' => 'required|string|max:200',
            'contenu' => 'required|string',
        ]);

        $annonce = Annonce::findOrFail($id);

        $annonce->titre = $validated['titre'];
        $annonce->contenu = $validated['contenu'];

        $annonce->save();

        return redirect()
            ->route('annonces.index')
            ->with('success', 'Annonce modifiée avec succès.');
    }

    // Supprimer une annonce.
    public function supprimerAnnonce(int $id){

        $annonce = Annonce::findOrFail($id);

        $annonce->delete();

        return redirect()
            ->route('annonces.index')
            ->with('success', 'Annonce supprimée avec succès.');
    }

    // ETUDIANT : Consultation
    public function indexEtudiant(){
        $annonces = Annonce::orderByDesc('date_pub')
            ->orderByDesc('IDANNONCE')
            ->get();

        return view( 'Annonces.liste', compact('annonces') );
    }
}
