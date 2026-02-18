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
    width: 80%;
    margin: 70px auto;
    background: white;
    padding: 30px;
    border-radius: 10px;
    box-shadow: 0px 5px 15px rgba(0,0,0,0.2);
}

h2 {
    text-align: center;
    margin-bottom: 20px;
    color: #333;
}

.table-wrapper {
    overflow-x: auto;
}

table {
    width: 100%;
    border-collapse: collapse;
}

th {
    background-color: #4e73df;
    color: white;
    padding: 10px;
    text-align: center;
}

td {
    padding: 10px;
    border-bottom: 1px solid #ddd;
    text-align: center;
}

tr:hover {
    background-color: #f2f2f2;
}

.empty-message {
    text-align: center;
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

    <h2>🔎 Search Results</h2>

    <c:choose>
        <c:when test="${empty products}">
            <div class="empty-message">
                ❌ No products found.
            </div>
        </c:when>

        <c:otherwise>
            <div class="table-wrapper">
                <table>
                    <tr>
                        <th>ID</th>
                        <th>Name</th>
                        <th>Price</th>
                        <th>Quantity</th>
                    </tr>

                    <c:forEach var="product" items="${products}">
                        <tr>
                            <td>${product.id}</td>
                            <td>${product.name}</td>
                            <td>${product.price}</td>
                            <td>${product.quantity}</td>
                        </tr>
                    </c:forEach>

                </table>
            </div>
        </c:otherwise>
    </c:choose>

    <div style="text-align:center;">
        <a href="/" class="back-link">⬅ Back to Home</a>
    </div>

</div>

</body>
</html>
