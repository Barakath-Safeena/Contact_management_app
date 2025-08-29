<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Update Contact</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-100 text-gray-800 p-10">

<div class="max-w-lg mx-auto bg-white p-8 shadow-md rounded">
    <h2 class="text-2xl font-bold mb-6 text-center">Update Contact</h2>

    <form action="/update" method="post" class="space-y-4">
        <input type="hidden" name="id" value="${lead.id}" />

        <input type="text" name="fname" value="${lead.fname}" placeholder="First Name"
               class="w-full p-2 border border-gray-300 rounded" required />

        <input type="text" name="lname" value="${lead.lname}" placeholder="Last Name"
               class="w-full p-2 border border-gray-300 rounded" required />

        <input type="text" name="address" value="${lead.address}" placeholder="Address"
               class="w-full p-2 border border-gray-300 rounded" />

        <input type="email" name="email" value="${lead.email}" placeholder="Email"
               class="w-full p-2 border border-gray-300 rounded" required />

        <input type="text" name="mobile" value="${lead.mobile}" 
       placeholder="Mobile Number"
       class="w-full p-2 border border-gray-300 rounded"
       pattern="[0-9]{10}" 
       title="Please enter a valid 10-digit mobile number"
       required />

        <div class="text-center">
            <input type="submit" value="Update Contact"
                   class="bg-blue-500 hover:bg-blue-600 text-white px-6 py-2 rounded cursor-pointer" />
        </div>
    </form>

    <div class="text-center mt-4">
        <a href="/" class="text-blue-600 hover:underline">Back to Home</a>
    </div>
</div>

</body>
</html>
