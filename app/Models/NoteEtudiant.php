<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

class NoteEtudiant extends Model{

    protected $table = 'NoteEtudiant';

    public $timestamps = false;

    public $incrementing = false;

    protected $primaryKey = null;

    public function etudiant(): BelongsTo{

        return $this->belongsTo(
            Etudiant::class,
            'IDETUD',
            'IDETUD'
        );
    }

    public function examen(): BelongsTo{

        return $this->belongsTo(
            Examen::class,
            'IDEXAMEN',
            'IDEXAMEN'
        );
    }

    public function note(): BelongsTo{

        return $this->belongsTo(
            Note::class,
            'IDNOTE',
            'IDNOTE'
        );
    }

}