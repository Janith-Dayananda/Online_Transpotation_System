<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Add Driver</title>
  <script src="https://cdn.tailwindcss.com"></script>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet">

  <script>
    function validatePhoneInput(event) {
      const key = event.key;
      if (!/^\d$/.test(key)) {
        event.preventDefault();
      }
    }

    function validatePhonePaste(event) {
      const paste = (event.clipboardData || window.clipboardData).getData('text');
      if (!/^\d{1,10}$/.test(paste)) {
        event.preventDefault();
      }
    }

    function validateForm() {
      const phoneInput = document.getElementById("phone");
      const passwordInput = document.getElementById("password");

      if (!/^\d{10}$/.test(phoneInput.value)) {
        alert("Please enter exactly 10 digits for the phone number.");
        phoneInput.focus();
        return false;
      }

      if (!/^\d{4}$/.test(passwordInput.value)) {
        alert("Please enter exactly 4 digits for the password.");
        passwordInput.focus();
        return false;
      }

      return true;
    }

    function validatePasswordInput(event) {
      const key = event.key;
      if (!/^\d$/.test(key)) {
        event.preventDefault();
      }
    }

    function validatePasswordPaste(event) {
      const paste = (event.clipboardData || window.clipboardData).getData('text');
      if (!/^\d{1,4}$/.test(paste)) {
        event.preventDefault();
      }
    }
  </script>
</head>
<body class="bg-gradient-to-br from-gray-900 to-gray-800 text-white min-h-screen flex items-center justify-center px-4">

  <div class="bg-gray-800 rounded-3xl shadow-2xl p-10 max-w-md w-full transition-all">

    <!-- Header -->
    <div class="text-center mb-8">
      <h2 class="text-4xl font-extrabold text-yellow-400 flex items-center justify-center gap-2">
        <i class="bi bi-person-plus-fill"></i> Add Driver
      </h2>
      <p class="text-sm text-gray-300 mt-2">Fill in the driver's information below</p>
    </div>

    <!-- Form Start -->
    <form action="addDriveradmin" method="post" class="space-y-5" onsubmit="return validateForm()">

      <div>
        <label class="block text-sm font-semibold text-yellow-300 mb-1">Driver Name</label>
        <input type="text" name="name" required
               class="w-full px-4 py-2 rounded-lg bg-gray-700 text-white border border-gray-600 focus:ring-2 focus:ring-yellow-400 focus:outline-none">
      </div>

      <div>
        <label class="block text-sm font-semibold text-yellow-300 mb-1">Email</label>
        <input type="email" name="email" required
               class="w-full px-4 py-2 rounded-lg bg-gray-700 text-white border border-gray-600 focus:ring-2 focus:ring-yellow-400 focus:outline-none">
      </div>

      <div>
        <label class="block text-sm font-semibold text-yellow-300 mb-1">Phone Number</label>
        <input type="text" name="no" id="phone" required maxlength="10" pattern="\d{10}"
               onkeypress="validatePhoneInput(event)" onpaste="validatePhonePaste(event)"
               title="Please enter exactly 10 digits"
               class="w-full px-4 py-2 rounded-lg bg-gray-700 text-white border border-gray-600 focus:ring-2 focus:ring-yellow-400 focus:outline-none">
      </div>

      <div>
        <label class="block text-sm font-semibold text-yellow-300 mb-1">Age</label>
        <input type="number" name="age" min="18" required
               class="w-full px-4 py-2 rounded-lg bg-gray-700 text-white border border-gray-600 focus:ring-2 focus:ring-yellow-400 focus:outline-none">
      </div>

      <div>
        <label class="block text-sm font-semibold text-yellow-300 mb-1">Password (4-digit PIN)</label>
        <input type="password" name="pass" id="password" required maxlength="4" pattern="\d{4}"
               onkeypress="validatePasswordInput(event)" onpaste="validatePasswordPaste(event)"
               title="Please enter exactly 4 digits"
               class="w-full px-4 py-2 rounded-lg bg-gray-700 text-white border border-gray-600 focus:ring-2 focus:ring-yellow-400 focus:outline-none">
      </div>

      <!-- Buttons -->
      <div class="flex justify-between items-center pt-4">
        <a href="AdminDashboard.jsp" class="text-yellow-300 hover:underline text-sm flex items-center gap-1">
          <i class="bi bi-arrow-left-circle"></i> Back
        </a>
        <button type="submit"
                class="bg-yellow-400 text-gray-900 px-6 py-2 rounded-lg hover:bg-yellow-300 font-semibold flex items-center gap-2 shadow-md transition">
          <i class="bi bi-check2-circle text-lg"></i> Submit
        </button>
      </div>

    </form>
    <!-- Form End -->
  </div>

</body>
</html>
