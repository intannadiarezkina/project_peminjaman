@extends('layouts.app')
@section('title', 'Tambah Peminjaman')

@section('content')
<div class="card">
    <div class="card-header">Tambah Peminjaman</div>
    <div class="card-body">
        <form action="{{ route('peminjamans.store') }}" method="POST">
            @csrf
            <div class="mb-3">
                <label>Nama Peminjam</label>
                <select name="user_id" class="form-control" required>
                    <option value="">-- Pilih User --</option>
                    @foreach($users as $u)
                        <option value="{{ $u->id }}">{{ $u->name }}</option>
                    @endforeach
                </select>
            </div>

            <div class="mb-3">
                <label>Barang</label>
                <select name="barang_id" class="form-control" required>
                    <option value="">-- Pilih Barang --</option>
                    @foreach($barangs as $b)
                        <option value="{{ $b->id }}">{{ $b->nama_barang }} (stok: {{ $b->stok }})</option>
                    @endforeach
                </select>
            </div>

            <div class="mb-3">
                <label>Tanggal Pinjam</label>
                <input type="date" name="tanggal_pinjam" class="form-control" required>
            </div>

            <div class="mb-3">
                <label>Tanggal Kembali</label>
                <input type="date" name="tanggal_kembali" class="form-control">
            </div>

            <div class="mb-3">
                <label>Keterangan</label>
                <textarea name="keterangan" class="form-control"></textarea>
            </div>

            <button class="btn btn-success">Simpan</button>
            <a href="{{ route('peminjamans.index') }}" class="btn btn-secondary">Kembali</a>
        </form>
    </div>
</div>
@endsection
