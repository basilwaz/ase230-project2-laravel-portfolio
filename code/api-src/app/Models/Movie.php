<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Movie extends Model
{
    public $timestamps = false;
    protected $fillable = ['title', 'release_year', 'genre_id'];

    public function genre()
    {
        return $this->belongsTo(Genre::class);
    }
}
