<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Admin Dashboard</title>
  <script src="https://cdn.tailwindcss.com"></script>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet">
  <style>
    body {
      background: linear-gradient(135deg, #1f2937, #111827);
      font-family: 'Segoe UI', sans-serif;
      color: #f9fafb;
      margin: 0;
      padding-top: 80px;
    }
    .dashboard {
      display: flex;
      flex-wrap: wrap;
      justify-content: center;
      gap: 30px;
      padding: 40px;
    }
    .card {
      background: radial-gradient(circle at top left, #374151, #1f2937);
      border-radius: 20px;
      padding: 24px;
      width: 240px;
      box-shadow: 0 6px 20px rgba(0, 0, 0, 0.6);
      transition: transform 0.4s ease, box-shadow 0.4s ease;
      border: 1px solid rgba(255, 255, 255, 0.05);
      backdrop-filter: blur(6px);
    }
    .card:hover {
      transform: translateY(-8px) scale(1.02);
      box-shadow: 0 8px 30px rgba(250, 204, 21, 0.3);
    }
    .card h3 {
      font-size: 20px;
      margin-bottom: 14px;
      color: #facc15;
      text-transform: uppercase;
      letter-spacing: 1px;
    }
    .amount, .Counts {
      font-size: 32px;
      font-weight: 700;
      margin-bottom: 10px;
      color: #e0f2fe;
    }
    .change {
      font-size: 14px;
      margin-bottom: 12px;
      font-weight: 500;
    }
    .positive { color: #34d399; }
    .negative { color: #f87171; }
    .progress-bar {
      background-color: #374151;
      height: 10px;
      border-radius: 10px;
      overflow: hidden;
      box-shadow: inset 0 1px 2px rgba(0,0,0,0.6);
    }
    .progress {
      height: 100%;
      background: linear-gradient(90deg, #facc15, #fcd34d);
      transition: width 0.4s ease-in-out;
    }
    button:hover, a:hover {
      transform: scale(1.05);
    }
    form { display: inline-block; }
    @media (max-width: 768px) {
      .dashboard { flex-direction: column; align-items: center; }
      .card { width: 90%; }
    }
  </style>
</head>
<body>

<header class="bg-gray-800 py-4 px-6 flex justify-between items-center shadow-md w-full fixed top-0 left-0 z-10">
  <h1 class="text-2xl font-bold text-yellow-400 flex items-center">
    <i class="bi bi-car-front-fill text-3xl mr-2"></i> GoRide
  </h1>
  <div class="flex items-center space-x-6">
    <nav class="space-x-6">
      <a href="Home.jsp" class="text-gray-300 hover:text-yellow-400">Home</a>
      <a href="Aboutus.jsp" class="text-gray-300 hover:text-yellow-400">About</a>
      <a href="services.jsp" class="text-gray-300 hover:text-yellow-400">Services</a>
      <a href="UserLogin.jsp" class="text-gray-300 hover:text-yellow-400">Login</a>
    </nav>
    <a href="Home.jsp" class="bg-red-500 hover:bg-red-600 text-white font-semibold px-4 py-2 rounded flex items-center">
      <i class="bi bi-box-arrow-right mr-2"></i> Logout
    </a>
  </div>
</header>

<div class="container mx-auto px-6 py-10">
  <div class="bg-gray-800 rounded-2xl shadow-lg p-8 mb-12">
    <h2 class="text-4xl font-extrabold text-yellow-400 mb-6">👤 Admin Details</h2>
    <c:set var="add" value="${admin12}" />
    <div class="grid md:grid-cols-2 gap-6 text-xl leading-relaxed">
      <div>
        <p><span class="font-bold text-yellow-300 text-2xl">Name:</span> ${add.name}</p>
        <p><span class="font-bold text-yellow-300 text-2xl">Email:</span> ${add.email}</p>
      </div>
      <div>
        <p><span class="font-bold text-yellow-300 text-2xl">Phone:</span> ${add.contact}</p>
        <p><span class="font-bold text-yellow-300 text-2xl">Age:</span> ${add.age}</p>
      </div>
    </div>
    <div class="flex flex-wrap gap-4 mt-6">
      <form action="EditAdmin.jsp" method="post">
        <input type="hidden" name="name" value="${add.name}">
        <input type="hidden" name="email" value="${add.email}">
        <input type="hidden" name="contact" value="${add.contact}">
        <input type="hidden" name="age" value="${add.age}">
        <button class="bg-yellow-400 text-gray-900 px-6 py-2 rounded-lg hover:bg-yellow-300 transition font-semibold flex items-center">
          <i class="bi bi-pencil-square mr-2"></i>Edit Admin
        </button>
      </form>
      <form action="DriverUpdateAdmin.jsp" method="post">
        <button class="bg-yellow-400 text-gray-900 px-6 py-2 rounded-lg hover:bg-yellow-300 transition font-semibold flex items-center">
          <i class="bi bi-person-gear mr-2"></i>Edit Driver
        </button>
      </form>
      <form action="addDriveradmin.jsp" method="post">
        <button class="bg-yellow-400 text-gray-900 px-6 py-2 rounded-lg hover:bg-yellow-300 transition font-semibold flex items-center">
          <i class="bi bi-plus-circle mr-2"></i>Add Driver
        </button>
      </form>
    </div>
  </div>

  <div class="bg-gray-800 rounded-2xl shadow-lg p-8">
    <h2 class="text-3xl font-extrabold text-yellow-400 mb-6">📊 View Data</h2>
    <div class="flex flex-wrap gap-4">
      <form action="allUsersAdmin" method="post">
        <button class="bg-yellow-400 text-gray-900 px-6 py-3 rounded-lg hover:bg-yellow-300 transition font-semibold flex items-center">
          <i class="bi bi-person-lines-fill mr-2"></i>All Users
        </button>
      </form>
      <form action="allDriversadmin" method="post">
        <button class="bg-yellow-400 text-gray-900 px-6 py-3 rounded-lg hover:bg-yellow-300 transition font-semibold flex items-center">
          <i class="bi bi-person-badge mr-2"></i>All Drivers
        </button>
      </form>
      <form action="allavailabelRidesAdmin" method="post">
        <button class="bg-yellow-400 text-gray-900 px-6 py-3 rounded-lg hover:bg-yellow-300 transition font-semibold flex items-center">
          <i class="bi bi-car-front mr-2"></i>All Rides
        </button>
      </form>
    </div>
  </div>
</div>

<div class="dashboard">
  <div class="card">
    <h3>Rides</h3>
    <div class="Counts">1076</div>
    <div class="change positive">↑ 2.50% Since last month</div>
    <div class="progress-bar"><div class="progress" style="width: 80%;"></div></div>
  </div>
  <div class="card">
    <h3>Vehicles available</h3>
    <div class="amount">376</div>
    <div class="change negative">↓ 2.50% Since last month</div>
    <div class="progress-bar"><div class="progress" style="width: 60%;"></div></div>
  </div>
  <div class="card">
    <h3>Riders available</h3>
    <div class="amount">201</div>
    <div class="change positive">↑ 2.50% Since last month</div>
    <div class="progress-bar"><div class="progress" style="width: 70%;"></div></div>
  </div>
  <div class="card">
    <h3>Registrations</h3>
    <div class="amount">106</div>
    <div class="change negative">↓ 2.50% Since last month</div>
    <div class="progress-bar"><div class="progress" style="width: 65%;"></div></div>
  </div>
</div>

</body>
</html>
