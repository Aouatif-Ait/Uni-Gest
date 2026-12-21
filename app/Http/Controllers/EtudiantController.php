<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Auth;

use App\Models\Etudiant;
use App\Models\Utilisateur;

class EtudiantController extends Controller{

    // Afficher le formulaire d'ajout d'un étudiant
    public function create(){
        return view('Etudiant.ajouter-etudiant');
    }

    public function store(Request $request){
        // 1. Validation des données
        $validated = $request->validate([
            'nom' => 'required|string|max:50',
            'prenom' => 'required|string|max:50',
            'email' => 'required|email|max:150|unique:Utilisateur,email',
            'cne' => 'required|string|max:20|unique:Etudiant,cne',
            'date_naiss' => 'required|date|before:today',
            'password' => 'required|string|min:8|confirmed',
        ]);

        // 2. Transaction pour garantir la cohérence des données
        $utilisateur = DB::transaction(function () use ($validated) {

            $utilisateur = new Utilisateur();
            $utilisateur->nom = $validated['nom'];
            $utilisateur->prenom = $validated['prenom'];
            $utilisateur->email = $validated['email'];
            $utilisateur->mtpasse = $validated['password'];
            $utilisateur->statut = 'actif';
            $utilisateur->role = 'Etudiant';
            $utilisateur->save();

            $etudiant = new Etudiant();
            $etudiant->cne = $validated['cne'];
            $etudiant->date_naiss = $validated['date_naiss'];
            $etudiant->IDUSER = $utilisateur->IDUSER;
            $etudiant->save();

            return $utilisateur;
        });

        // 3. Connexion automatique
        Auth::login($utilisateur);

        $request->session()->regenerate();

        // 4. Redirection après succès
        return redirect()
            ->route('etudiant')
            ->with('success', 'Votre compte a été créé avec succès.');
    }

}
