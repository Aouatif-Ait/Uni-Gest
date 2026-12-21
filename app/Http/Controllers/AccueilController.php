<?php

namespace App\Http\Controllers;

use Illuminate\Support\Facades\DB;

class AccueilController extends Controller
{
    public function index()
    {
        // 1. Statistiques générales
        $stats = [
            'etudiants' => DB::table('Etudiant')->count(),

            'enseignants' => DB::table('Enseignant')->count(),

            'filieres' => DB::table('Filiere')->count(),

            'pfe' => DB::table('Sujetpfe')->count(),
        ];

        // 2. Récupérer les cinq dernières annonces
        $annonces = DB::table('Annonce')
            ->select('IDANNONCE', 'titre', 'contenu', 'date_pub')
            ->orderByDesc('date_pub')
            ->orderByDesc('IDANNONCE')
            ->limit(5)
            ->get()
            ->map(function ($annonce) {

                return [
                    'id' => $annonce->IDANNONCE,
                    'titre' => $annonce->titre,
                    'contenu' => $annonce->contenu,
                    'auteur' => 'Administration',
                    'date' => \Carbon\Carbon::parse(
                        $annonce->date_pub
                    )->translatedFormat('d F Y'),
                ];

            });

        // 3. Envoyer les données à la vue
        return view('accueil', compact(
            'stats',
            'annonces'
        ));
    }
}
