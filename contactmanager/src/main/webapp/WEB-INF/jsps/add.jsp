<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Add Contact</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-100 p-10 text-gray-800">

<div class="max-w-lg mx-auto bg-white p-8 shadow-md rounded">
    <h2 class="text-2xl font-bold mb-6 text-center">Add Contact</h2>

    <form action="/save" method="post" class="space-y-4">
        <input type="text" name="fname" placeholder="First Name" class="w-full p-2 border rounded"/>
        <input type="text" name="lname" placeholder="Last Name" class="w-full p-2 border rounded"/>
        <input type="text" name="address" placeholder="Address" class="w-full p-2 border rounded"/>
        <input type="email" name="email" placeholder="Email" class="w-full p-2 border rounded"/>
        <input type="text" name="mobile" 
       placeholder="Mobile Number" 
       class="w-full p-2 border border-gray-300 rounded"
       pattern="[0-9]{10}" 
       title="Please enter a valid 10-digit mobile number"
       required />

        <div class="text-center">
            <input type="submit" value="Save Contact" class="bg-green-500 hover:bg-green-600 text-white px-6 py-2 rounded"/>
        </div>
    </form>
    <div class="text-center mt-4">
        <a href="/" class="text-blue-600 hover:underline">Back to Home</a>
    </div>
</div>

</body>
</html>
