<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

class Candidature extends Model{

    protected $table = 'Candidature';

    // Clé primaire composée : IDETUD, IDSUJET
    // Ce modèle est utilisé ici pour consulter la relation entre Etudiant et Sujetpfe.

    public $timestamps = false;

    protected $fillable = [
        'IDSUJET',
        'IDETUD',
        'statut',
        'date_cond',
    ];

    public function etudiant(): BelongsTo{
        return $this->belongsTo(
            Etudiant::class,
            'IDETUD',
            'IDETUD'
        );
    }

    public function sujetpfe(): BelongsTo{
        return $this->belongsTo(
            Sujetpfe::class,
            'IDSUJET',
            'IDSUJET'
        );
    }

}
