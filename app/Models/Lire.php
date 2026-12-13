<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;


class Lire extends Model{

    protected $table = 'Lire';
    // Clé primaire composée : IDANNONCE, IDETUD
    // Ce modèle est utilisé ici pour consulter la relation entre Annonce et Etudiant
    public $timestamps = false;

    public function etudiant(): BelongsTo{
        return $this->belongsTo(
            Etudiant::class,
            'IDETUD',
            'IDETUD'
        );
    }

    public function annonces(): BelongsTo{
        return $this->belongsTo(
            Annonce::class,
            'IDANNONCE',
            'IDANNONCE'
        );
    }
}
