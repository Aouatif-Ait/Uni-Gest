<?php

namespace App\Http\Controllers;

use App\Models\Inscription;
use App\Models\Anneeuniv;
use App\Models\Filiere;
use Illuminate\Http\Request;
use Illuminate\Validation\Rule;

class ListeEtudiantsController extends Controller
{
    public function listerEtudiants(Request $request)
    {
        // Récupérer les années universitaires
        $annees = Anneeuniv::orderBy('date_debut', 'desc')->get();

        // Récupérer les filières
        $filieres = Filiere::with('cycle')->orderBy('nom')->get();

        // Validation
        $request->validate([
            'IDANNEE' => [
                'nullable',
                Rule::exists((new Anneeuniv)->getTable(), 'IDANNEE')
            ],

            'IDFILIERE' => [
                'nullable',
                Rule::exists((new Filiere)->getTable(), 'IDFILIERE')
            ],
        ]);

        // Initialiser la liste
        $etudiants = collect();

        // Filtrer les étudiants
        if ($request->filled('IDANNEE') &&
            $request->filled('IDFILIERE')) {

            $etudiants = Inscription::with([
                'etudiant.utilisateur',
                'filiere.cycle'
            ])
            ->where('IDANNEE', $request->IDANNEE)
            ->where('IDFILIERE', $request->IDFILIERE)
            ->get();
        }

        return view('Etudiant.liste', compact(
            'annees',
            'filieres',
            'etudiants'
        ));
    }
}
