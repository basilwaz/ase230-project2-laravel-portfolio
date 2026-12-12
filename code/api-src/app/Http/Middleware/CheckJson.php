<?php

namespace App\Http\Middleware;

use Closure;
use Illuminate\Http\Request;

class CheckJson
{
    public function handle(Request $request, Closure $next)
    {
        if ($request->isMethod('PUT') || $request->isMethod('POST') && !$request->is('api/logout')) {
            if (!$request->isJson()) {
                return response()->json(['message' => 'Use application/json.'], 415);
            }
            if (!is_object(json_decode($request->getContent()))) {
                return response()->json(['message' => 'Send a JSON object.'], 400);
            }
        }

        return $next($request);
    }
}
