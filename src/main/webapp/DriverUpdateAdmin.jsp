<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Update Driver</title>
  <script src="https://cdn.tailwindcss.com"></script>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet">
  <script>
    function validateForm() {
      const phoneInput = document.getElementById("no");
      const phone = phoneInput.value.trim();
      const phoneError = document.getElementById("phoneError");

      if (!/^\d{10}$/.test(phone)) {
        phoneError.textContent = "You must enter exactly 10 digits.";
        phoneInput.classList.add("border-red-500", "focus:ring-red-400");
        return false;
      }

      phoneError.textContent = "";
      phoneInput.classList.remove("border-red-500", "focus:ring-red-400");
      return true;
    }
  </script>
</head>
<body class="bg-gradient-to-br from-gray-900 via-gray-800 to-gray-900 text-white min-h-screen flex items-center justify-center p-6">

  <div class="bg-gray-800 p-10 rounded-3xl shadow-2xl w-full max-w-2xl border border-yellow-500">
    <h2 class="text-4xl font-extrabold text-yellow-400 mb-10 text-center flex items-center justify-center">
      <i class="bi bi-pencil-square text-yellow-300 mr-3"></i> Update Driver
    </h2>

    <form action="DriverUpdateAdmin" method="post" class="space-y-6" onsubmit="return validateForm()">
      
      <!-- Email -->
      <div>
        <label for="email" class="block text-sm font-medium text-yellow-300 mb-1">Email</label>
        <input type="email" id="email" name="email" value="${param.email}" required
               class="w-full px-4 py-3 rounded-lg bg-gray-700 text-white border border-gray-600 focus:outline-none focus:ring-2 focus:ring-yellow-400 transition duration-200" />
      </div>

      <!-- Grid for Name and Age -->
      <div class="grid grid-cols-1 sm:grid-cols-2 gap-6">
        <!-- Name -->
        <div>
          <label for="name" class="block text-sm font-medium text-yellow-300 mb-1">Full Name</label>
          <input type="text" id="name" name="name" value="${param.name}" required
                 class="w-full px-4 py-3 rounded-lg bg-gray-700 text-white border border-gray-600 focus:outline-none focus:ring-2 focus:ring-yellow-400 transition duration-200" />
        </div>

        <!-- Age -->
        <div>
          <label for="age" class="block text-sm font-medium text-yellow-300 mb-1">Age</label>
          <input type="number" id="age" name="age" min="18" max="100" value="${param.age}" required
                 class="w-full px-4 py-3 rounded-lg bg-gray-700 text-white border border-gray-600 focus:outline-none focus:ring-2 focus:ring-yellow-400 transition duration-200" />
        </div>
      </div>

      <!-- Contact -->
      <div>
        <label for="no" class="block text-sm font-medium text-yellow-300 mb-1">Phone Number</label>
        <input type="text" id="no" name="no" value="${param.no}" required
               pattern="\d{10}" maxlength="10"
               class="w-full px-4 py-3 rounded-lg bg-gray-700 text-white border border-gray-600 focus:outline-none focus:ring-2 focus:ring-yellow-400 transition duration-200" />
        <p id="phoneError" class="text-red-400 text-sm mt-2"></p>
      </div>

      <!-- Buttons -->
      <div class="flex justify-between items-center pt-6">
        <a href="DriverDashboard.jsp" class="text-yellow-300 hover:underline flex items-center transition">
          <i class="bi bi-arrow-left-circle-fill mr-2"></i> Back
        </a>
        <button type="submit"
                class="bg-yellow-400 hover:bg-yellow-300 text-black px-6 py-3 rounded-lg font-semibold flex items-center transition duration-200 shadow-lg">
          <i class="bi bi-check2-circle mr-2"></i> Update Driver
        </button>
      </div>
    </form>
  </div>

</body>
</html>
