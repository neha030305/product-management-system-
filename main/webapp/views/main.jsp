<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
    
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Main Page</title>
<style>
body {
    font-family: Arial, Helvetica, sans-serif;
    background: linear-gradient(to right, #4e73df, #1cc88a);
    margin: 0;
    padding: 0;
}

.container {
    width: 80%;
    margin: 50px auto;
    background: white;
    padding: 30px;
    border-radius: 10px;
    box-shadow: 0px 5px 15px rgba(0,0,0,0.2);
    text-align: center;
}

h1 {
    color: #333;
    margin-bottom: 30px;
}

.button-group {
    display: flex;
    justify-content: center;
    flex-wrap: wrap;
    gap: 15px;
}

button, .btn {
    padding: 10px 20px;
    border: none;
    border-radius: 5px;
    background-color: #4e73df;
    color: white;
    font-size: 14px;
    cursor: pointer;
    transition: 0.3s ease;
    text-decoration: none;
}

button:hover, .btn:hover {
    background-color: #2e59d9;
    transform: scale(1.05);
}

input[type="text"], input[type="number"] {
    padding: 8px;
    width: 250px;
    border: 1px solid #ccc;
    border-radius: 5px;
    margin: 10px 0;
}
.sub-text {
    color: #666;
    margin-bottom: 25px;
    font-size: 15px;
}

.button-group form {
    margin: 10px;
}

.success-box {
    background-color: #d4edda;
    color: #155724;
    padding: 10px;
    border-radius: 5px;
    margin-bottom: 15px;
    font-weight: bold;
}

.error-box {
    background-color: #f8d7da;
    color: #721c24;
    padding: 10px;
    border-radius: 5px;
    margin-bottom: 15px;
    font-weight: bold;
}

button {
    width: 200px;
}

</style>

</head>
<body>

<div class="container">

    <h1>📦 Product Management System</h1>
    <p class="sub-text">Manage your products easily with Insert, Delete, Update and Search options</p>

    <!-- Success Message -->
    <c:if test="${not empty successMessage}">
        <div class="success-box">
            ${successMessage}
        </div>
    </c:if>

    <!-- Error Message -->
    <c:if test="${not empty errorMessage}">
        <div class="error-box">
            ${errorMessage}
        </div>
    </c:if>

    <div class="button-group">

        <form action="views/addProduct.jsp">
            <button type="submit">➕ Insert Product</button>
        </form>

        <form action="views/deleteById.jsp">
            <button type="submit">🗑 Delete Product</button>
        </form>

        <form action="/products">
            <button type="submit">📋 View All</button>
        </form>

        <form action="views/findById.jsp">
            <button type="submit">🔍 Find By ID</button>
        </form>

        <form action="views/findByName.jsp">
            <button type="submit">🔎 Find By Name</button>
        </form>

        <form action="views/EditById.jsp">
            <button type="submit">✏ Update By ID</button>
        </form>

    </div>

</div>

</body>

 
</body>
</html>