<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\HasMany;
use Illuminate\Database\Eloquent\Relations\BelongsTo;


class Sessionexamen extends Model{

    protected $table = 'Sessionexamen';

    protected $primaryKey = 'IDSX';

    public $timestamps = false;

    public function examen(): HasMany{
        return $this->hasMany(
            Examen::class,
            'IDNOTE',
            'IDNOTE'
        );
    }

    public function semestre(): BelongsTo{
        return $this->belongsTo(
            Semestre::class,
            'IDSEMESTRE',
            'IDSEMESTRE'
        );
    }
    
    public function anneeuniv(): BelongsTo{
        return $this->belongsTo(
            Anneeuniv::class,
            'IDANNEE',
            'IDANNEE'
        );
    } 
}
