<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Admin Login</title>
  <script src="https://cdn.tailwindcss.com"></script>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet">
</head>
<body class="bg-gray-900 min-h-screen flex items-center justify-center text-white"
      style="background-image: url('img/'); background-size: cover; background-position: center;">

<!-- Header -->
<header class="bg-gray-800/80 backdrop-blur-md py-4 px-6 flex justify-between items-center shadow-md w-full fixed top-0 left-0 z-10">
  <h1 class="text-2xl font-bold text-yellow-400 flex items-center">
    <i class="bi bi-car-front-fill text-3xl mr-2"></i>GoRide
  </h1>
  <nav class="space-x-6 text-sm font-medium">
    <a href="Home.jsp" class="text-gray-300 hover:text-yellow-400 transition">Home</a>
    <a href="Aboutus.jsp" class="text-gray-300 hover:text-yellow-400 transition">About</a>
    <a href="services.jsp" class="text-gray-300 hover:text-yellow-400 transition">Services</a>
    <a href="UserLogin.jsp" class="text-gray-300 hover:text-yellow-400 transition">Login</a>
  </nav>
</header>

<!-- Login Form -->
<div class="mt-24 bg-gray-800/90 backdrop-blur-lg p-10 rounded-3xl shadow-2xl w-full max-w-md border border-yellow-500 ring-1 ring-yellow-400">
  <h2 class="text-3xl font-extrabold text-yellow-400 mb-8 text-center flex items-center justify-center gap-2">
    <i class="bi bi-person-lock-fill text-2xl"></i> Admin Login
  </h2>

  <form action="loginAdmin" method="post" class="space-y-6">
    <!-- Email -->
    <div>
      <label for="email" class="block mb-2 text-sm font-semibold text-yellow-300">Email</label>
      <input type="email" id="email" name="email" required
             class="w-full px-4 py-2 rounded-lg bg-gray-700 text-white border border-gray-600 placeholder-gray-400 focus:outline-none focus:ring-2 focus:ring-yellow-400 transition duration-200" 
             placeholder="admin@example.com" />
    </div>

    <!-- Password -->
    <div>
      <label for="password" class="block mb-2 text-sm font-semibold text-yellow-300">Password</label>
      <input type="password" id="password" name="password" required
             class="w-full px-4 py-2 rounded-lg bg-gray-700 text-white border border-gray-600 placeholder-gray-400 focus:outline-none focus:ring-2 focus:ring-yellow-400 transition duration-200"
             placeholder="••••••••" />
    </div>

    <!-- Login Button -->
    <button type="submit"
            class="w-full bg-yellow-400 text-black font-bold py-2 rounded-lg hover:bg-yellow-300 hover:shadow-lg transition duration-300 flex items-center justify-center gap-2">
      <i class="bi bi-box-arrow-in-right text-lg"></i> Login
    </button>
  </form>

  <!-- Forgot Password -->
  <p class="mt-6 text-center text-sm text-gray-300">
    Forgot your password? 
    <a href="#" class="text-yellow-300 hover:underline">Reset here</a>
  </p>
</div>

</body>
</html>
