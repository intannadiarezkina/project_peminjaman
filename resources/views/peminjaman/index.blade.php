@extends('layouts.app')

@section('title', 'Data Peminjaman')

@section('content')
<div class="d-flex justify-content-between mb-3">
    <h4>Data Peminjaman</h4>
    <a href="{{ route('peminjamans.create') }}" class="btn btn-primary">+ Tambah Peminjaman</a>
</div>

@if(session('success'))
<div class="alert alert-success">{{ session('success') }}</div>
@endif

<table class="table table-bordered table-striped">
    <thead class="table-dark">
        <tr>
            <th>No</th>
            <th>Nama Peminjam</th>
            <th>Barang</th>
            <th>Tgl Pinjam</th>
            <th>Tgl Kembali</th>
            <th>Status</th>
            <th>Aksi</th>
        </tr>
    </thead>
    <tbody>
        @forelse ($peminjamans as $p)
        <tr>
            <td>{{ $loop->iteration }}</td>
            <td>{{ $p->user->name }}</td>
            <td>{{ $p->barang->nama_barang }}</td>
            <td>{{ $p->tanggal_pinjam }}</td>
            <td>{{ $p->tanggal_kembali ?? '-' }}</td>
            <td>
                <span class="badge {{ $p->status == 'dipinjam' ? 'bg-warning' : 'bg-success' }}">
                    {{ ucfirst($p->status) }}
                </span>
            </td>
            <td>
                <a href="{{ route('peminjamans.edit', $p->id) }}" class="btn btn-sm btn-warning">Edit</a>
                <form action="{{ route('peminjamans.destroy', $p->id) }}" method="POST" class="d-inline">
                    @csrf @method('DELETE')
                    <button onclick="return confirm('Hapus data ini?')" class="btn btn-sm btn-danger">Hapus</button>
                </form>
            </td>
        </tr>
        @empty
        <tr><td colspan="7" class="text-center">Belum ada data peminjaman</td></tr>
        @endforelse
    </tbody>
</table>
@endsection
