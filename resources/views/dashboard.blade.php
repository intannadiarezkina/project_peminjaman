@extends('layouts.app')
@section('title', 'Dashboard')

@section('content')
<style>
    @import url('https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700&display=swap');

    body {
        font-family: 'Poppins', sans-serif;
        background-color: #ffe5f1; /* soft pink base */
        transition: background 0.4s ease;
    }

    /* 🌙 Dark Mode */
    body.dark-mode {
        background-color: #1c1c26;
        color: #eee;
    }

    .dashboard-container {
        background: #ffffff;
        border-radius: 20px;
        box-shadow: 0 10px 25px rgba(0, 0, 0, 0.1);
        padding: 40px;
        margin-top: 40px;
        transition: all 0.4s ease;
        animation: fadeIn 0.8s ease;
    }

    body.dark-mode .dashboard-container {
        background: #2a2b36;
        box-shadow: 0 10px 25px rgba(0,0,0,0.4);
    }

    @keyframes fadeIn {
        from {opacity: 0; transform: translateY(20px);}
        to {opacity: 1; transform: translateY(0);}
    }

    .dashboard-header {
        display: flex;
        align-items: center;
        justify-content: space-between;
        flex-wrap: wrap;
        margin-bottom: 20px;
    }

    .dashboard-title {
        display: flex;
        align-items: center;
        gap: 10px;
        color: #333;
    }

    body.dark-mode .dashboard-title {
        color: #fff;
    }

    .dashboard-title i {
        font-size: 2rem;
        color: #4a90e2;
    }

    .welcome-text {
        font-size: 1.1rem;
        margin-bottom: 30px;
    }

    .dark-toggle {
        background: #ff6fa0;
        border: none;
        color: #fff;
        padding: 8px 15px;
        border-radius: 20px;
        cursor: pointer;
        transition: all 0.3s ease;
        font-weight: 500;
    }

    .dark-toggle:hover {
        background: #e25489;
    }

    .stat-card {
        background: #f1f7ff;
        border-radius: 15px;
        padding: 30px;
        text-align: center;
        transition: all 0.3s ease;
        border: 1px solid #d8e4ff;
    }

    body.dark-mode .stat-card {
        background: #353644;
        border: 1px solid #444;
    }

    .stat-card:hover {
        transform: translateY(-5px);
        box-shadow: 0 10px 20px rgba(0,0,0,0.08);
    }

    .stat-icon {
        font-size: 2rem;
        margin-bottom: 10px;
    }

    .stat-title {
        font-weight: 600;
        color: #555;
    }

    body.dark-mode .stat-title {
        color: #ccc;
    }

    .stat-value {
        font-size: 2.5rem;
        font-weight: 700;
        color: #4a90e2;
    }

    body.dark-mode .stat-value {
        color: #fff;
    }

    /* Warna unik tiap kartu */
    .card-barang { background-color: #e0f0ff; border-left: 6px solid #4a90e2; }
    .card-peminjaman { background-color: #ffe5f1; border-left: 6px solid #ff6fa0; }

    /* Chart Container */
    #chartContainer {
        margin-top: 40px;
    }

    canvas {
        width: 100% !important;
        height: 300px !important;
    }
</style>

<div class="container">
    <div class="dashboard-container">
        <div class="dashboard-header">
            <div class="dashboard-title">
                <i class="fa fa-home"></i>
                <h3>Dashboard</h3>
            </div>
            <button id="darkModeBtn" class="dark-toggle"><i class="fa fa-moon"></i> Mode Gelap</button>
        </div>

        <p class="welcome-text">Selamat datang kembali, <strong>{{ Auth::user()->name }}</strong> 🎀</p>

        <div class="row">
            <div class="col-md-6 mb-4">
                <div class="stat-card card-barang">
                    <div class="stat-icon text-primary"><i class="fa fa-boxes"></i></div>
                    <div class="stat-title">Jumlah Barang</div>
                    <div class="stat-value">{{ $jumlahBarang ?? 0 }}</div>
                </div>
            </div>
            <div class="col-md-6 mb-4">
                <div class="stat-card card-peminjaman">
                    <div class="stat-icon text-danger"><i class="fa fa-hand-holding"></i></div>
                    <div class="stat-title">Total Peminjaman</div>
                    <div class="stat-value">{{ $jumlahPeminjaman ?? 0 }}</div>
                </div>
            </div>
        </div>

        <div id="chartContainer">
            <canvas id="peminjamanChart"></canvas>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
<script>
    const ctx = document.getElementById('peminjamanChart').getContext('2d');
    const chart = new Chart(ctx, {
        type: 'bar',
        data: {
            labels: ['Jan', 'Feb', 'Mar', 'Apr', 'Mei', 'Jun'],
            datasets: [{
                label: 'Jumlah Peminjaman',
                data: [5, 9, 7, 12, 6, 10],
                backgroundColor: [
                    '#4a90e2cc', '#ff6fa0cc', '#4a90e2cc', '#ff6fa0cc', '#4a90e2cc', '#ff6fa0cc'
                ],
                borderRadius: 10
            }]
        },
        options: {
            responsive: true,
            plugins: { legend: { display: false }},
            scales: {
                y: { beginAtZero: true, ticks: { color: '#555' } },
                x: { ticks: { color: '#555' } }
            }
        }
    });

    // 🌙 Dark Mode
    const darkBtn = document.getElementById('darkModeBtn');
    darkBtn.addEventListener('click', () => {
        document.body.classList.toggle('dark-mode');
        darkBtn.innerHTML = document.body.classList.contains('dark-mode')
            ? '<i class="fa fa-sun"></i> Mode Terang'
            : '<i class="fa fa-moon"></i> Mode Gelap';
    });
</script>
@endsection
