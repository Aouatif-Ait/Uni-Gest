<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\HasMany;


class Anneeuniv extends Model{
    protected $table = 'Anneeuniv';

    protected $primaryKey = 'IDANNEE';

    public $timestamps = false;

    public function cours(): HasMany{
        return $this->hasMany(
            Cours::class,
            'IDANNEE',
            'IDANNEE'
        );
    }

    public function sujetsPfe(): HasMany{
        return $this->hasMany(
            Sujetpfe::class,
            'IDANNEE',
            'IDANNEE'
        );
    }

    public function sessionexamen(): HasMany{
        return $this->hasMany(
            Sessionexamen::class,
            'IDSX',
            'IDSX'
        );
    }
}