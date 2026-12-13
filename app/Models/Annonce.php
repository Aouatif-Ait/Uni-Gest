<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;
use Illuminate\Database\Eloquent\Relations\HasMany;



class Annonce extends Model{

    protected $table = 'Annonce';

    protected $primaryKey = 'IDANNONCE';

    public $timestamps = false;

    protected $fillable = [
        'titre',
        'contenu',
        'date_pub',
        'IDADMIN',
    ];

    public function administrateur(): BelongsTo{
        return $this->belongsTo(
            Administrateur::class,
            'IDADMIN',
            'IDADMIN'
        );
    }

    public function lire(): HasMany{
        return $this->hasMany(
            Lire::class,
            'IDANNONCE',
            'IDANNONCE'
        );
    }

}
