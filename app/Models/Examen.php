<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;
use Illuminate\Database\Eloquent\Relations\HasMany;

class Examen extends Model{
    
    protected $table = 'Examen';
    
    protected $primaryKey = 'IDEXAMEN';

    public $timestamps = false;

    public function note(): BelongsTo{
        return $this -> belongsTo(
            Note :: class,
            'IDNOTE',
            'IDNOTE'
        );
    }

    public function module(): BelongsTo{
        return $this->belongsTo(
            Module::class,
            'IDMODULE',
            'IDMODULE'
        );
    }

    public function sessionexamen(): BelongsTo{
        return $this->belongsTo(
            Sessionexamen::class,
            'IDSX',
            'IDSX'
        );
    }

    public function notesEtudiants(): HasMany{

        return $this->hasMany(
            NoteEtudiant::class,
            'IDEXAMEN',
            'IDEXAMEN'
        );
    }

    
}