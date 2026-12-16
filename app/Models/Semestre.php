<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\HasMany;


class Semestre extends Model{

    protected $table = 'Semestre';

    protected $primaryKey = 'IDSEMESTRE';

    public $timestamps = false;

    public function sessionexamen(): HasMany{
        return $this->hasMany(
            Sessionexamen::class,
            'IDSX',
            'IDSX'
        );
    }

    

}
