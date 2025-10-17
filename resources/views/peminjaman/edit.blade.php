@extends('layouts.app')
@section('title', 'Edit Peminjaman')

@section('content')
<div class="card">
    <div class="card-header">Edit Peminjaman</div>
    <div class="card-body">
        <form action="{{ route('peminjamans.update', $peminjaman->id) }}" method="POST">
            @csrf @method('PUT')

            <div class="mb-3">
                <label>Nama Peminjam</label>
                <select name="user_id" class="form-control" required>
                    @foreach($users as $u)
                        <option value="{{ $u->id }}" {{ $peminjaman->user_id == $u->id ? 'selected' : '' }}>
                            {{ $u->name }}
                        </option>
                    @endforeach
                </select>
            </div>

            <div class="mb-3">
                <label>Barang</label>
                <select name="barang_id" class="form-control" required>
                    @foreach($barangs as $b)
                        <option value="{{ $b->id }}" {{ $peminjaman->barang_id == $b->id ? 'selected' : '' }}>
                            {{ $b->nama_barang }}
                        </option>
                    @endforeach
                </select>
            </div>

            <div class="mb-3">
                <label>Tanggal Pinjam</label>
                <input type="date" name="tanggal_pinjam" value="{{ $peminjaman->tanggal_pinjam }}" class="form-control" required>
            </div>

            <div class="mb-3">
                <label>Tanggal Kembali</label>
                <input type="date" name="tanggal_kembali" value="{{ $peminjaman->tanggal_kembali }}" class="form-control">
            </div>

            <div class="mb-3">
                <label>Status</label>
                <select name="status" class="form-control">
                    <option value="dipinjam" {{ $peminjaman->status == 'dipinjam' ? 'selected' : '' }}>Dipinjam</option>
                    <option value="dikembalikan" {{ $peminjaman->status == 'dikembalikan' ? 'selected' : '' }}>Dikembalikan</option>
                </select>
            </div>

            <div class="mb-3">
                <label>Keterangan</label>
                <textarea name="keterangan" class="form-control">{{ $peminjaman->keterangan }}</textarea>
            </div>

            <button class="btn btn-success">Update</button>
            <a href="{{ route('peminjamans.index') }}" class="btn btn-secondary">Kembali</a>
        </form>
    </div>
</div>
@endsection
