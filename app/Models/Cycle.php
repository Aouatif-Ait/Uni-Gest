<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\HasMany;

class Cycle extends Model{

    protected $table = 'Cycle';

    protected $primaryKey = 'IDCYCLE';

    public $timestamps = false;

    public function ensgcycle(): HasMany{
        return $this->hasMany(
            Ensgcycle::class,
            'IDCYCLE',
            'IDCYCLE'
        );
    }

    public function filiere(): HasMany{
        return $this->hasMany(
            Filiere::class,
            'IDCYCLE',
            'IDCYCLE'
        );
    }
}
