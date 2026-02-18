<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<html>
<head>
    <title>Update Product</title>

    <style>
        body {
            font-family: Arial, Helvetica, sans-serif;
            background: linear-gradient(to right, #4e73df, #1cc88a);
            margin: 0;
            padding: 0;
        }

        .container {
            width: 450px;
            margin: 80px auto;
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

        label {
            font-weight: bold;
            display: block;
            margin-top: 10px;
        }

        input[type="text"], input[type="number"] {
            width: 100%;
            padding: 8px;
            margin-top: 5px;
            border-radius: 5px;
            border: 1px solid #ccc;
        }

        input[readonly] {
            background-color: #e9ecef;
            cursor: not-allowed;
        }

        .update-btn {
            width: 100%;
            padding: 10px;
            margin-top: 20px;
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
            display: block;
            text-align: center;
            margin-top: 15px;
            text-decoration: none;
            color: #4e73df;
            font-weight: bold;
        }
    </style>
</head>

<body>

<div class="container">

    <h2>✏ Update Product</h2>

    <form action="update" method="post">

        <label>ID</label>
        <input type="number" name="id" value="${product.id}" readonly />

        <label>Name</label>
        <input type="text" name="name" value="${product.name}" required />

        <label>Price</label>
        <input type="number" name="price" value="${product.price}" required />

        <label>Quantity</label>
        <input type="number" name="quantity" value="${product.quantity}" required />

        <button type="submit" class="update-btn">
            Update Product
        </button>

    </form>

    <a href="/" class="back-link">⬅ Back to Home</a>

</div>

</body>
</html>
