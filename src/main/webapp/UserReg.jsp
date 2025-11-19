<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>Passenger Registration</title>
  <!-- Tailwind CSS CDN -->
  <script src="https://cdn.tailwindcss.com"></script>
  <!-- Bootstrap Icons (optional) -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet" />
</head>
<body class="bg-gray-950 flex items-center justify-center min-h-screen px-4" style="background-image: url(''); background-size: cover; background-position: center;">

<!-- Header -->
<header class="bg-gray-800 py-4 px-6 flex justify-between items-center shadow-lg w-full fixed top-0 left-0 z-10">
  <h1 class="text-2xl font-bold text-yellow-400 flex items-center">
    <i class="bi bi-car-front-fill text-3xl mr-2"></i>
    GoRide
  </h1>
  <nav class="space-x-6">
    <a href="Home.jsp" class="text-gray-300 hover:text-yellow-400 transition">Home</a>
    <a href="Aboutus.jsp" class="text-gray-300 hover:text-yellow-400 transition">About</a>
    <a href="services.jsp" class="text-gray-300 hover:text-yellow-400 transition">Services</a>
    <a href="UserLogin.jsp" class="text-gray-300 hover:text-yellow-400 transition">Login</a>
  </nav>
</header>

<!-- Registration Form -->
<div class="bg-gray-800 mt-24 p-8 rounded-3xl shadow-2xl w-full max-w-md border border-yellow-400 ring-1 ring-yellow-500">
  <h2 class="text-3xl font-extrabold text-yellow-400 mb-6 text-center">Passenger Registration</h2>

  <form action="RegUser" method="post" class="space-y-5 text-white">
    <!-- Full Name -->
    <div>
      <label class="block text-sm font-medium text-yellow-300 mb-1">Full Name</label>
      <input type="text" name="name" placeholder="John Doe"
             class="w-full px-4 py-2 rounded-lg bg-gray-700 text-white placeholder-gray-400 border border-gray-600 focus:outline-none focus:ring-2 focus:ring-yellow-400" required />
    </div>

    <!-- Email -->
    <div>
      <label class="block text-sm font-medium text-yellow-300 mb-1">Email</label>
      <input type="email" name="email" placeholder="you@example.com"
             class="w-full px-4 py-2 rounded-lg bg-gray-700 text-white placeholder-gray-400 border border-gray-600 focus:outline-none focus:ring-2 focus:ring-yellow-400" required />
    </div>

    <!-- Password -->
    <div>
      <label class="block text-sm font-medium text-yellow-300 mb-1">Password</label>
      <input type="password" name="password" placeholder="••••••••"
             class="w-full px-4 py-2 rounded-lg bg-gray-700 text-white placeholder-gray-400 border border-gray-600 focus:outline-none focus:ring-2 focus:ring-yellow-400" required />
    </div>

    <!-- Age -->
    <div>
      <label class="block text-sm font-medium text-yellow-300 mb-1">Age</label>
      <input type="number" name="age" min="0" max="100" placeholder="30"
             class="w-full px-4 py-2 rounded-lg bg-gray-700 text-white placeholder-gray-400 border border-gray-600 focus:outline-none focus:ring-2 focus:ring-yellow-400" required />
    </div>

    <!-- Mobile Number -->
    <div>
      <label class="block text-sm font-medium text-yellow-300 mb-1">Mobile Number</label>
      <input type="tel" name="contact" placeholder="+1 234 567 8901"
             class="w-full px-4 py-2 rounded-lg bg-gray-700 text-white placeholder-gray-400 border border-gray-600 focus:outline-none focus:ring-2 focus:ring-yellow-400" required />
    </div>

    <!-- Address -->
    <div>
      <label class="block text-sm font-medium text-yellow-300 mb-1">Address</label>
      <input name="address" placeholder="123 Main St, City, Country"
             class="w-full px-4 py-2 rounded-lg bg-gray-700 text-white placeholder-gray-400 border border-gray-600 focus:outline-none focus:ring-2 focus:ring-yellow-400" required />
    </div>

    <!-- Submit Button -->
    <button type="submit"
            class="w-full bg-yellow-400 hover:bg-yellow-500 text-black font-bold py-2 rounded-lg transition duration-300">
      Register
    </button>
  </form>

  <!-- Login Prompt -->
  <p class="text-center text-sm text-yellow-300 mt-6">
    Already have an account? 
    <a href="UserLogin.jsp" class="text-yellow-400 hover:underline">Login here</a>
  </p>
</div>

</body>
</html>
