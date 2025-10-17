<!DOCTYPE html>
<html lang="id">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>@yield('title', 'Web Inventaris')</title>

  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
  <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
  <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700&display=swap" rel="stylesheet">

  <style>
    /* === GLOBAL STYLE === */
    body {
      font-family: 'Poppins', sans-serif;
      background-color: #fff5f9; /* soft pink background */
      margin: 0;
      color: #333;
      overflow-x: hidden;
    }

    /* === SIDEBAR === */
    .sidebar {
      width: 230px;
      height: 100vh;
      background: linear-gradient(180deg, #5699ffff 0%, #007bff 70%);
      color: #fff;
      position: fixed;
      top: 0;
      left: 0;
      display: flex;
      flex-direction: column;
      padding-top: 70px;
      box-shadow: 3px 0 10px rgba(0, 0, 0, 0.1);
      transition: all 0.3s ease;
      z-index: 1001;
    }

    .sidebar h4 {
      text-align: center;
      margin-bottom: 20px;
      font-weight: 600;
      color: #fff;
    }

    .sidebar a {
      color: #f1f1f1;
      display: flex;
      align-items: center;
      padding: 12px 25px;
      font-weight: 500;
      font-size: 15px;
      text-decoration: none;
      transition: all 0.3s ease;
      border-left: 4px solid transparent;
    }

    .sidebar a:hover, 
    .sidebar a.active {
      background-color: #ff80aa;
      color: #fff;
      border-left: 4px solid #fff;
    }

    .sidebar a i {
      margin-right: 10px;
      font-size: 1.1rem;
    }

    /* === NAVBAR === */
    .navbar {
      background-color: #5699ffff;
      position: fixed;
      top: 0;
      left: 230px;
      right: 0;
      height: 60px;
      display: flex;
      align-items: center;
      justify-content: space-between;
      padding: 0 20px;
      box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
      z-index: 1002;
      transition: left 0.3s ease;
    }

    .navbar-brand {
      color: #fff !important;
      font-weight: 600;
      font-size: 1.25rem;
      letter-spacing: 0.5px;
    }

    .logout-btn {
      color: #fff !important;
      background-color: #ff6fa0;
      padding: 8px 16px;
      border-radius: 25px;
      text-decoration: none;
      transition: all 0.3s ease;
      font-weight: 500;
    }

    .logout-btn:hover {
      background-color: #ff4d94;
      transform: scale(1.05);
    }

    /* === CONTENT === */
    .content {
      margin-left: 230px;
      padding: 80px 30px 40px;
      transition: margin-left 0.3s ease;
      min-height: 100vh;
    }

    .card {
      border: none;
      border-radius: 15px;
      box-shadow: 0 6px 15px rgba(0, 0, 0, 0.1);
    }

    /* === RESPONSIVE === */
    @media (max-width: 992px) {
      .sidebar {
        left: -230px;
      }
      .sidebar.active {
        left: 0;
      }
      .navbar {
        left: 0;
      }
      .content {
        margin-left: 0;
      }
      .toggle-btn {
        display: inline-block;
      }
    }

    .toggle-btn {
      display: none;
      color: #fff;
      font-size: 1.3rem;
      cursor: pointer;
    }

    /* Optional: Scrollbar style */
    ::-webkit-scrollbar {
      width: 8px;
    }
    ::-webkit-scrollbar-thumb {
      background-color: #ff80aa;
      border-radius: 10px;
    }
  </style>
</head>

<body>
  <!-- Sidebar -->
  <div class="sidebar" id="sidebar">
    <h4>📦 Menu</h4>
    <a href="{{ route('dashboard') }}" class="{{ request()->is('dashboard') ? 'active' : '' }}"><i class="fa fa-home"></i> Dashboard</a>
    <a href="{{ route('barang.index') }}" class="{{ request()->is('barangs*') ? 'active' : '' }}"><i class="fa fa-box"></i> Barang</a>
    <a href="{{ route('peminjamans.index') }}" class="{{ request()->is('peminjamans*') ? 'active' : '' }}"><i class="fa fa-handshake"></i> Peminjaman</a>
  </div>

  <!-- Navbar -->
  <nav class="navbar">
    <div class="d-flex align-items-center">
      <span class="toggle-btn me-3" id="toggleBtn"><i class="fa fa-bars"></i></span>
      <a class="navbar-brand" href="#">Web Inventaris</a>
    </div>
    <a href="{{ route('logout') }}" 
       onclick="event.preventDefault(); document.getElementById('logout-form').submit();" 
       class="logout-btn">
      <i class="fa fa-sign-out-alt"></i> Logout
    </a>
    <form id="logout-form" action="{{ route('logout') }}" method="POST" class="d-none">
      @csrf
    </form>
  </nav>

  <!-- Content -->
  <div class="content">
    @yield('content')
  </div>

  <script>
    // Sidebar Toggle (Responsive)
    const toggleBtn = document.getElementById('toggleBtn');
    const sidebar = document.getElementById('sidebar');
    toggleBtn.addEventListener('click', () => {
      sidebar.classList.toggle('active');
    });
  </script>

</body>
</html>
