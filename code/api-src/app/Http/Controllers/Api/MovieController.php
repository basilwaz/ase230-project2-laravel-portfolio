<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Movie;
use Illuminate\Http\Request;

class MovieController extends Controller
{
    public function index()
    {
        return Movie::orderBy('id')->get();
    }

    public function show(Movie $movie)
    {
        return $movie;
    }

    private function movieData(Request $request)
    {
        return $request->validate([
            'title' => 'required|string|max:150',
            'release_year' => 'required|integer:strict|between:1888,2100',
            'genre_id' => 'required|integer:strict|min:1|exists:genres,id',
        ]);
    }

    public function store(Request $request)
    {
        $movie = Movie::create($this->movieData($request));
        return response()->json($movie, 201);
    }

    public function update(Request $request, Movie $movie)
    {
        $movie->update($this->movieData($request));
        return $movie;
    }

    public function destroy(Movie $movie)
    {
        $movie->delete();
        return response()->json(['message' => 'Record deleted.']);
    }
}
