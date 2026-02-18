<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Product List</title>

<style>
body {
    font-family: Arial, Helvetica, sans-serif;
    background: linear-gradient(to right, #4e73df, #1cc88a);
    margin: 0;
    padding: 0;
}

.container {
    width: 80%;
    margin: 60px auto;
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

/* Row hover highlight */
tr:hover {
    background-color: #f8f9fc;
}

/* Hide actions by default */
.actions {
    opacity: 0;
    transform: translateX(10px);
    transition: 0.3s ease;
}

/* Show actions when row hovered */
tr:hover .actions {
    opacity: 1;
    transform: translateX(0);
}

/* Update Button */
.update-btn {
    background-color: #28a745;
    color: white;
    padding: 5px 10px;
    text-decoration: none;
    border-radius: 5px;
    margin-right: 5px;
    font-size: 13px;
}

.update-btn:hover {
    background-color: #218838;
}

/* Delete Button */
.delete-btn {
    background-color: #dc3545;
    color: white;
    padding: 5px 10px;
    text-decoration: none;
    border-radius: 5px;
    font-size: 13px;
}

.delete-btn:hover {
    background-color: #b02a37;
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

    <h2>📋 All Products</h2>

    <c:if test="${empty products}">
        <div class="empty-message">
            ❌ No Products Available
        </div>
    </c:if>

    <c:if test="${not empty products}">
        <div class="table-wrapper">
            <table>
                <tr>
                    <th>ID</th>
                    <th>Name</th>
                    <th>Price</th>
                    <th>Quantity</th>
                    
                </tr>

                <c:forEach var="p" items="${products}">
                    <tr>
                        <td>${p.id}</td>
                        <td>${p.name}</td>
                        <td>${p.price}</td>
                        <td>${p.quantity}</td>

                        <td class="actions">
                            <a href="/editById?id=${p.id}" 
                               class="update-btn">✏</a>

                            <a href="/deleteById?id=${p.id}" 
                               class="delete-btn"
                               onclick="return confirm('Are you sure you want to delete this product?');">
                               🗑
                            </a>
                        </td>
                    </tr>
                </c:forEach>

            </table>
        </div>
    </c:if>

    <div style="text-align:center;">
        <a href="/" class="back-link">⬅ Back to Home</a>
    </div>

</div>

</body>
</html>
