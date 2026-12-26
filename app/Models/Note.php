<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;
use Illuminate\Database\Eloquent\Relations\HasMany;
use Illuminate\Database\Eloquent\Relations\HasOne;

class Note extends Model{

    protected $table = 'Note';
    
    protected $primaryKey = 'IDNOTE';

    public $timestamps = false;

    public function examen(): HasMany{
        return $this->hasMany(
            Examen::class,
            'IDNOTE',
            'IDNOTE'
        );
    }

    public function enseignant(): BelongsTo{
        return $this -> belongsTo(
            Enseignant :: class,
            'IDENSG',
            'IDENSG'
        );
    }

    public function noteEtudiant(): HasOne{
        return $this->hasOne(
            NoteEtudiant::class,
            'IDNOTE',
            'IDNOTE'
        );
    }

    
}
