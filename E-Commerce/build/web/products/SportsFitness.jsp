<%@page contentType="text/html;charset=UTF-8" language="java" import="java.sql.*,db.dbConnection"%>
<%
    double conversionRate = 82.5; // USD to INR
%>
<!DOCTYPE html>
<html>
<head>
    <title>Sports & Fitness - E-commerce</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter&display=swap" rel="stylesheet"/>
    <style>
        body {
            font-family: 'Inter', sans-serif;
            background: #e0efff;
            color: #1f2937;
            margin: 0;
            padding: 20px;
        }
        .header {
            background: linear-gradient(135deg, #3b82f6 0%, #1d4ed8 100%);
            color: white;
            padding: 20px;
            text-align: center;
            border-radius: 8px;
        }
        .nav {
            margin: 20px 0;
        }
        .nav a {
            color: #3b82f6;
            font-weight: 600;
            text-decoration: none;
            margin-right: 15px;
        }
        .nav a:hover {
            text-decoration: underline;
        }
        .container {
            max-width: 1100px;
            margin: auto;
        }
        .product-card {
            background: white;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            padding: 15px;
            margin: 10px;
            display: inline-block;
            vertical-align: top;
            width: 280px;
        }
        .product-image {
            height: 180px;
            background: #bfdbfe;
            color: #3b82f6;
            font-size: 60px;
            text-align: center;
            line-height: 180px;
            border-radius: 8px;
            margin-bottom: 10px;
        }
        .product-name {
            font-weight: 600;
            font-size: 16px;
            margin: 10px 0;
        }
        .product-desc {
            font-size: 14px;
            color: #555;
            margin-bottom: 10px;
            height: 40px;
            overflow: hidden;
        }
        .price {
            font-weight: 700;
            color: #3b82f6;
            margin-bottom: 10px;
            font-size: 18px;
        }
        .stock {
            font-size: 12px;
            color: #777;
            margin-bottom: 10px;
        }
        .btn {
            width: 100%;
            padding: 10px;
            border: none;
            border-radius: 25px;
            background: linear-gradient(135deg, #3b82f6 0%, #1d4ed8 100%);
            color: white;
            font-weight: 600;
            font-size: 14px;
            cursor: pointer;
        }
        .btn:disabled {
            background: #9ca3af;
            cursor: not-allowed;
        }
    </style>
</head>
<body>
<div class="header">
    <h1>Sports & Fitness</h1>
    <p>Gear up for your active lifestyle</p>
</div>
<div class="container">
    <div class="nav">
        <a href="../index.jsp">Home</a>
        <a href="Electronics.jsp">Electronics</a>
        <a href="Fashion.jsp">Fashion</a>
        <a href="Books.jsp">Books</a>
        <a href="HomeGarden.jsp">Home & Garden</a>
        <a href="ToysGame.jsp">Toys & Games</a>
    </div>

    <%
        String action = request.getParameter("action");
        String productIdStr = request.getParameter("product_id");

        if ("add_to_cart".equals(action) && productIdStr != null) {
            try {
                int pid = Integer.parseInt(productIdStr);
                Connection conn = db.dbConnection.getConnection();
                String sql = "INSERT INTO cart (user_id, product_id, quantity) VALUES (?, ?, 1) ON DUPLICATE KEY UPDATE quantity=quantity+1";
                PreparedStatement ps = conn.prepareStatement(sql);
                ps.setInt(1, 1); // Replace with session user ID
                ps.setInt(2, pid);
                ps.executeUpdate();
                ps.close();
                conn.close();
    %>
                <p style="color: green; font-weight: 600;">✅ Product added to cart!</p>
    <%
            } catch (Exception e) {
                out.println("<p style='color: red;'>Error adding to cart: " + e.getMessage() + "</p>");
            }
        }
    %>

    <div>
    <%
        Connection conn2 = null;
        PreparedStatement ps2 = null;
        ResultSet rs2 = null;

        try {
            conn2 = db.dbConnection.getConnection();
            String sql2 = "SELECT * FROM products WHERE category='SportsFitness'";
            ps2 = conn2.prepareStatement(sql2);
            rs2 = ps2.executeQuery();

            while (rs2.next()) {
                int id = rs2.getInt("product_id");
                String name = rs2.getString("product_name");
                String desc = rs2.getString("description");
                double price = rs2.getDouble("price");
                int stock = rs2.getInt("stock_quantity");
    %>
            <div class="product-card">
                <div class="product-image">🏃‍♂️</div>
                <div class="product-name"><%= name %></div>
                <div class="product-desc"><%= desc %></div>
                <div class="price">₹<%= String.format("%.2f", price * 82.5) %></div>
                <div class="stock">Stock: <%= stock %></div>
                <form method="post">
                    <input type="hidden" name="action" value="add_to_cart" />
                    <input type="hidden" name="product_id" value="<%= id %>" />
                    <button type="submit" class="btn" <%= stock > 0 ? "" : "disabled" %>>Add to Cart</button>
                </form>
            </div>
    <%
            }
        } catch (Exception e) {
            out.println("<p>Error: " + e.getMessage() + "</p>");
        } finally {
            if (rs2 != null) rs2.close();
            if (ps2 != null) ps2.close();
            if (conn2 != null) conn2.close();
        }
    %>
    </div>
</div>
</body>
</html>
