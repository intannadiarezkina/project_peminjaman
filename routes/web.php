<?php

use Illuminate\Support\Facades\Route;
use App\Http\Controllers\AuthController;
use App\Http\Controllers\DashboardController;
use App\Http\Controllers\BarangController;
use App\Http\Controllers\PeminjamanController;

/*
|--------------------------------------------------------------------------
| Web Routes
|--------------------------------------------------------------------------
*/

// === AUTH ===
// Halaman Register
Route::get('/register', [AuthController::class, 'showRegister'])->name('register.show');
Route::post('/register', [AuthController::class, 'register'])->name('register.post');

// Halaman Login
Route::get('/login', [AuthController::class, 'showLogin'])->name('login.show');
Route::post('/login', [AuthController::class, 'login'])->name('login.post');

// Logout
Route::post('/logout', [AuthController::class, 'logout'])->name('logout');

// === DASHBOARD ===
// Dashboard hanya bisa diakses setelah login
Route::get('/dashboard', [DashboardController::class, 'index'])
    ->middleware('auth')
    ->name('dashboard');

// === BARANG ===
Route::resource('barang', BarangController::class)->middleware('auth');

// === PEMINJAMAN ===
Route::resource('peminjamans', PeminjamanController::class)->middleware('auth');

// === DEFAULT ROUTE ===
Route::get('/', function () {
    return redirect()->route('login.show');
});
