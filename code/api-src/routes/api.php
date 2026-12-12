<?php

use App\Http\Controllers\Api\AuthController;
use App\Http\Controllers\Api\GenreController;
use App\Http\Controllers\Api\MovieController;
use Illuminate\Support\Facades\Route;

Route::pattern('genre', '[1-9][0-9]*');
Route::pattern('movie', '[1-9][0-9]*');

Route::post('/login', [AuthController::class, 'login']);
Route::get('/genres', [GenreController::class, 'index']);
Route::get('/genres/{genre}', [GenreController::class, 'show']);
Route::post('/genres', [GenreController::class, 'store']);
Route::put('/genres/{genre}', [GenreController::class, 'update']);
Route::get('/movies', [MovieController::class, 'index']);
Route::get('/movies/{movie}', [MovieController::class, 'show']);
Route::post('/movies', [MovieController::class, 'store']);
Route::put('/movies/{movie}', [MovieController::class, 'update']);

Route::middleware('auth:sanctum')->group(function () {
    Route::delete('/genres/{genre}', [GenreController::class, 'destroy']);
    Route::delete('/movies/{movie}', [MovieController::class, 'destroy']);
    Route::post('/logout', [AuthController::class, 'logout']);
});
