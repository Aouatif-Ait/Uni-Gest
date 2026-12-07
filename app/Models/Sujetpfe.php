<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\HasMany;
use Illuminate\Database\Eloquent\Relations\BelongsTo;


class Sujetpfe extends Model{

    protected $table = 'Sujetpfe';

    protected $primaryKey = 'IDSUJET';

    public $timestamps = false;

    protected $fillable = [
        'titre',
        'description_spfe',
        'statut',
        'IDENSG',
        'IDANNEE'
    ];

    public function candidature(): HasMany{
        return $this->hasMany(
            Candidature::class,
            'IDSUJET',
            'IDSUJET'
        );
    }

    public function pfes(): HasMany{
        return $this->hasMany(
            Pfe::class,
            'IDSUJET',
            'IDSUJET'
        );
    }

    public function enseignant(): BelongsTo{
        return $this->belongsTo(
            Enseignant::class,
            'IDENSG',
            'IDENSG'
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