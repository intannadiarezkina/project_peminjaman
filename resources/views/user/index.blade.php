@extends('layouts.app')
@section('title', 'Daftar User')

@section('content')
<div class="d-flex justify-content-between mb-3">
    <h4>Daftar Pengguna</h4>
    <a href="{{ route('user.create') }}" class="btn btn-primary">+ Tambah User</a>
</div>

@if(session('success'))
<div class="alert alert-success">{{ session('success') }}</div>
@endif

<table class="table table-bordered table-striped">
    <thead class="table-dark">
        <tr>
            <th>No</th>
            <th>Nama</th>
            <th>Email</th>
            <th>Role</th>
            <th>Foto</th>
        </tr>
    </thead>
    <tbody>
        @foreach($users as $user)
        <tr>
            <td>{{ $loop->iteration }}</td>
            <td>{{ $user->name }}</td>
            <td>{{ $user->email }}</td>
            <td>{{ ucfirst($user->role) }}</td>
            <td>
                @if($user->photo)
                    <img src="{{ asset('storage/'.$user->photo) }}" alt="" width="60">
                @else
                    <small>Tidak ada</small>
                @endif
            </td>
        </tr>
        @endforeach
    </tbody>
</table>
@endsection
