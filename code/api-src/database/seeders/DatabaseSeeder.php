<?php

namespace Database\Seeders;

use App\Models\Genre;
use App\Models\User;
use Illuminate\Database\Seeder;

class DatabaseSeeder extends Seeder
{
    public function run(): void
    {
        User::firstOrCreate(['email' => 'demo@example.com'], [
            'name' => 'Movie Demo',
            'password' => 'movies123',
        ]);

        $sciFi = Genre::firstOrCreate(['name' => 'Science Fiction']);
        $sciFi->movies()->firstOrCreate(['title' => 'Interstellar', 'release_year' => 2014]);

        $animation = Genre::firstOrCreate(['name' => 'Animation']);
        $animation->movies()->firstOrCreate(['title' => 'Spirited Away', 'release_year' => 2001]);
    }
}
