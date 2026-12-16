<?php

namespace App\Http\Controllers;

use App\Models\Cycle;
use App\Models\Filiere;
use Illuminate\Http\Request;
use Illuminate\Validation\Rule;

class FiliereController extends Controller{
    
    public function create()
    {
        return view('Filiere.form', ['filiere' => new Filiere(), 'cycles' => Cycle::all()]);
    }

    public function store(Request $request)
    {
        Filiere::create($this->valider($request));
        return redirect()->route('Filiere.liste')->with('success', 'Filière ajoutée.');
    }

    public function edit(Filiere $filiere)
    {
        return view('Filiere.form', ['filiere' => $filiere, 'cycles' => Cycle::all()]);
    }

    public function update(Request $request, Filiere $filiere)
    {
        $filiere->update($this->valider($request, $filiere));
        return redirect()->route('Filiere.liste')->with('success', 'Filière modifiée.');
    }

    public function destroy(Filiere $filiere)
    {
        $filiere->delete();
        return redirect()->route('Filiere.liste')->with('success', 'Filière supprimée.');
    }

    private function valider(Request $request, ?Filiere $filiere = null): array
    {
        return $request->validate([
            'nom' => ['required', 'max:100', Rule::unique(Filiere::class, 'nom')->ignore($filiere)],
            'IDCYCLE' => ['required'],
            'code' => ['required', 'max:20', Rule::unique(Filiere::class, 'code')->ignore($filiere)],
        ]);
    }
}