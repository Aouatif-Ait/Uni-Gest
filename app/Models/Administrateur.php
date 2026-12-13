<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\HasMany;


class Administrateur extends Model{
    
    protected $table = 'Administrateur';

    protected $primaryKey = 'IDADMIN';

    public $timestamps = false;

    public function annonces(): HasMany{
        return $this->hasMany(
            Annonce::class,
            'IDADMIN',
            'IDADMIN'
        );
    }


}
