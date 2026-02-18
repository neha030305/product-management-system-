<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Product Details</title>

<style>
body {
    font-family: Arial, Helvetica, sans-serif;
    background: linear-gradient(to right, #4e73df, #1cc88a);
    margin: 0;
    padding: 0;
}

.container {
    width: 600px;
    margin: 80px auto;
    background: white;
    padding: 30px;
    border-radius: 10px;
    box-shadow: 0px 5px 15px rgba(0,0,0,0.2);
    text-align: center;
}

h2 {
    color: #333;
    margin-bottom: 20px;
}

table {
    width: 100%;
    border-collapse: collapse;
    margin-top: 15px;
}

th {
    background-color: #4e73df;
    color: white;
    padding: 10px;
}

td {
    padding: 10px;
    border-bottom: 1px solid #ddd;
}

tr:hover {
    background-color: #f2f2f2;
}

.not-found {
    background-color: #f8d7da;
    color: #721c24;
    padding: 10px;
    border-radius: 5px;
    font-weight: bold;
}

.back-link {
    display: inline-block;
    margin-top: 20px;
    text-decoration: none;
    color: white;
    background-color: #4e73df;
    padding: 8px 15px;
    border-radius: 5px;
    transition: 0.3s;
}

.back-link:hover {
    background-color: #2e59d9;
}
</style>

</head>
<body>

<div class="container">

    <h2>🔍 Product Details</h2>

    <c:if test="${not empty product}">
        <table>
            <tr>
                <th>ID</th>
                <th>Name</th>
                <th>Price</th>
                <th>Quantity</th>
            </tr>
            <tr>
                <td>${product.id}</td>
                <td>${product.name}</td>
                <td>${product.price}</td>
                <td>${product.quantity}</td>
            </tr>
        </table>
    </c:if>

    <c:if test="${empty product}">
        <div class="not-found">
            ❌ Product Not Found
        </div>
    </c:if>

    <a href="/" class="back-link">⬅ Back to Home</a>

</div>

</body>
</html>
