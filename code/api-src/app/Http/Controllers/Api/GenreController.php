<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Genre;
use Illuminate\Http\Request;
use Illuminate\Validation\Rule;

class GenreController extends Controller
{
    public function index()
    {
        return Genre::orderBy('id')->get();
    }

    public function show(Genre $genre)
    {
        return $genre;
    }

    public function store(Request $request)
    {
        $data = $request->validate(['name' => 'required|string|max:80|unique:genres']);
        return response()->json(Genre::create($data), 201);
    }

    public function update(Request $request, Genre $genre)
    {
        $data = $request->validate([
            'name' => ['required', 'string', 'max:80', Rule::unique('genres')->ignore($genre)],
        ]);
        $genre->update($data);
        return $genre;
    }

    public function destroy(Genre $genre)
    {
        if ($genre->movies()->exists()) {
            return response()->json(['message' => 'This genre is still in use.'], 409);
        }

        $genre->delete();
        return response()->json(['message' => 'Record deleted.']);
    }
}
