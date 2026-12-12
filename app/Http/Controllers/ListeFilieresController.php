<?php

namespace App\Http\Controllers;

use App\Models\Cycle;

class ListeFilieresController extends Controller
{
    public function listerFilieres()
    {
        $cycles = Cycle::with('filiere')
            ->orderBy('IDCYCLE')
            ->get();

        return view('Filiere.liste', compact('cycles'));
    }
}