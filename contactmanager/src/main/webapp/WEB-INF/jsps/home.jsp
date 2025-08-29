<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Contacts</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-100 text-gray-800">

<div class="container mx-auto p-4">
    <h2 class="text-3xl font-bold mb-4 text-center">Contact Manager</h2>

    <div class="text-right mb-4">
        <a href="/add" class="bg-blue-500 hover:bg-blue-700 text-white font-bold py-2 px-4 rounded">
            Add Contact
        </a>
    </div>

    <table class="min-w-full bg-white shadow-md rounded">
        <thead>
            <tr class="bg-gray-200 text-gray-600 uppercase text-sm leading-normal">
                <th class="py-3 px-6 text-left">First Name</th>
                
                <th class="py-3 px-6 text-left">Email</th>
                <th class="py-3 px-6 text-left">Address</th>
                <th class="py-3 px-6 text-left">Mobile</th>
                <th class="py-3 px-6 text-center">Actions</th>
            </tr>
        </thead>
        <tbody class="text-gray-700 text-sm font-light">
        <c:forEach var="lead" items="${leads}">
            <tr class="border-b border-gray-200 hover:bg-gray-100">
                <td class="py-3 px-6 text-left">${lead.fname} ${lead.lname}</td>
                
                <td class="py-3 px-6 text-left">${lead.email}</td>
                <td class="py-3 px-6 text-left">${lead.address}</td>
                <td class="py-3 px-6 text-left">${lead.mobile}</td>
                <td class="py-3 px-6 text-center">
                    <a href="/update/${lead.id}" class="text-indigo-600 hover:underline mr-2">Edit</a>
                    <a href="/delete/${lead.id}" class="text-red-600 hover:underline">Delete</a>
                </td>
            </tr>
        </c:forEach>
        </tbody>
    </table>
</div>

</body>
</html>
