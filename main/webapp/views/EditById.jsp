<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Update Product By ID</title>

<style>
body {
    font-family: Arial, Helvetica, sans-serif;
    background: linear-gradient(to right, #4e73df, #1cc88a);
    margin: 0;
    padding: 0;
}

.container {
    width: 400px;
    margin: 100px auto;
    background: white;
    padding: 30px;
    border-radius: 10px;
    box-shadow: 0px 5px 15px rgba(0,0,0,0.2);
    text-align: center;
}

h2 {
    margin-bottom: 20px;
    color: #333;
}

label {
    display: block;
    font-weight: bold;
    margin-bottom: 8px;
}

input[type="number"] {
    width: 100%;
    padding: 8px;
    border-radius: 5px;
    border: 1px solid #ccc;
    margin-bottom: 15px;
}

.update-btn {
    width: 100%;
    padding: 10px;
    border: none;
    border-radius: 5px;
    background-color: #28a745;
    color: white;
    font-size: 14px;
    cursor: pointer;
    transition: 0.3s;
}

.update-btn:hover {
    background-color: #218838;
    transform: scale(1.03);
}

.back-link {
    display: inline-block;
    margin-top: 15px;
    text-decoration: none;
    color: #4e73df;
    font-weight: bold;
}
</style>

</head>
<body>

<div class="container">

    <h2>✏ Update Product By ID</h2>

    <form action="/editById" method="get">

        <label>Enter Product ID</label>
        <input type="number" name="id" required>

        <button type="submit" class="update-btn">
            Fetch Product
        </button>

    </form>

    <a href="/" class="back-link">⬅ Back to Home</a>

</div>

</body>
</html>
