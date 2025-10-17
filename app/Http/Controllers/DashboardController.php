<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Models\Barang;
use App\Models\Peminjaman;
use App\Models\User;

class DashboardController extends Controller
{
    public function index()
    {
        // Hitung total data dari masing-masing tabel
        $jumlahBarang = Barang::count();
        $jumlahPeminjaman = Peminjaman::count();
        $jumlahUser = User::count();

        // Kirim ke view
        return view('dashboard', compact('jumlahBarang', 'jumlahPeminjaman', 'jumlahUser'));
    }
}
