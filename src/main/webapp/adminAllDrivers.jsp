<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Drivers | GoRide Admin</title>
  <script src="https://cdn.tailwindcss.com"></script>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet">
</head>
<body class="bg-gray-900 text-white min-h-screen flex flex-col">

  <!-- Header -->
  <header class="bg-gray-800 py-4 px-6 flex justify-between items-center shadow-md fixed top-0 left-0 w-full z-20">
    <h1 class="text-2xl font-bold text-yellow-400 flex items-center">
      <i class="bi bi-car-front-fill text-3xl mr-2"></i> GoRide Admin
    </h1>
    <nav class="space-x-6">
      <a href="Home.jsp" class="text-gray-300 hover:text-yellow-400 transition">Home</a>
      <a href="Aboutus.jsp" class="text-gray-300 hover:text-yellow-400 transition">About</a>
      <a href="services.jsp" class="text-gray-300 hover:text-yellow-400 transition">Services</a>
      <a href="UserLogin.jsp" class="text-gray-300 hover:text-yellow-400 transition">Login</a>
    </nav>
  </header>

  <!-- Main -->
  <main class="flex-1 mt-24 p-6">
    <section class="max-w-7xl mx-auto">
      <h2 class="text-4xl font-extrabold text-yellow-400 mb-8 flex items-center">
        <i class="bi bi-people-fill text-3xl mr-3"></i> Registered Drivers
      </h2>

      <!-- Search Bar -->
      <div class="mb-6">
        <input type="text" id="searchInput" placeholder="Search by email..."
               class="w-full max-w-md px-4 py-2 rounded-lg bg-gray-700 text-white border border-gray-600 focus:ring-2 focus:ring-yellow-400 focus:outline-none"
               onkeyup="filterByEmail()">
      </div>

      <!-- Driver Table -->
      <div class="overflow-x-auto bg-gray-800 rounded-2xl shadow-xl ring-1 ring-gray-700">
        <table class="min-w-full text-sm text-left">
          <thead class="bg-gray-700 text-yellow-300 uppercase tracking-wider text-xs">
            <tr>
              <th class="px-6 py-4">Name</th>
              <th class="px-6 py-4">Email</th>
              <th class="px-6 py-4">Phone</th>
              <th class="px-6 py-4">Age</th>
              <th class="px-6 py-4 text-center">Actions</th>
            </tr>
          </thead>
          <tbody class="divide-y divide-gray-700 text-white" id="driverTable">
            <c:forEach var="dr" items="${dlist}">
              <tr class="hover:bg-gray-700 transition">
                <td class="px-6 py-4 font-medium">${dr.name}</td>
                <td class="px-6 py-4">${dr.email}</td>
                <td class="px-6 py-4">${dr.no}</td>
                <td class="px-6 py-4">${dr.age}</td>
                <td class="px-6 py-4 text-center">
                  <form action="deletDriveradmin" method="post" onsubmit="return confirm('Are you sure you want to delete this driver?');">
                    <input type="hidden" name="email" value="${dr.email}">
                    <button type="submit" class="text-red-500 hover:text-red-600 transition" title="Remove Driver">
                      <i class="bi bi-person-x-fill text-lg"></i>
                    </button>
                  </form>
                </td>
              </tr>
            </c:forEach>
          </tbody>
        </table>
      </div>
    </section>
  </main>

  <!-- Footer -->
  <footer class="bg-gray-800 text-center py-4 text-gray-400 text-sm mt-auto">
    &copy; 2025 GoRide. All rights reserved.
  </footer>

  <!-- JavaScript: Filter table by email -->
  <script>
    function filterByEmail() {
      const input = document.getElementById('searchInput').value.toLowerCase();
      const table = document.getElementById('driverTable');
      const rows = table.getElementsByTagName('tr');

      for (let i = 0; i < rows.length; i++) {
        const emailCell = rows[i].getElementsByTagName('td')[1];
        if (emailCell) {
          const emailText = emailCell.textContent || emailCell.innerText;
          rows[i].style.display = emailText.toLowerCase().includes(input) ? '' : 'none';
        }
      }
    }
  </script>

</body>
</html>
