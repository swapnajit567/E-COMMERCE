<%-- 
    Document   : Electronics.jsp
    Created on : 11 Sept 2025
    Author     : manas
--%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*,db.dbConnection" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Electronics - E-Commerce</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        body {
            font-family: 'Inter', sans-serif;
            background: #f8fafc;
            color: #1f2937;
        }
        
        .header {
            background: linear-gradient(135deg, #8b5cf6 0%, #6366f1 100%);
            color: white;
            padding: 20px 0;
            text-align: center;
        }
        
        .container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 20px;
        }
        
        .products-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
            gap: 25px;
            margin-top: 30px;
        }
        
        .product-card {
            background: white;
            border-radius: 15px;
            overflow: hidden;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
            transition: transform 0.3s ease, box-shadow 0.3s ease;
        }
        
        .product-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 8px 25px rgba(0, 0, 0, 0.15);
        }
        
        .product-image {
            height: 200px;
            background: #e5e7eb;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 48px;
            color: #9ca3af;
        }
        
        .product-info {
            padding: 20px;
        }
        
        .product-name {
            font-size: 18px;
            font-weight: 600;
            margin-bottom: 8px;
            color: #1f2937;
        }
        
        .product-description {
            color: #6b7280;
            font-size: 14px;
            margin-bottom: 12px;
        }
        
        .product-price {
            font-size: 20px;
            font-weight: 700;
            color: #059669;
            margin-bottom: 8px;
        }
        
        .product-stock {
            color: #6b7280;
            font-size: 12px;
            margin-bottom: 15px;
        }
        
        .btn {
            padding: 12px 24px;
            border: none;
            border-radius: 30px;
            cursor: pointer;
            font-weight: 600;
            text-decoration: none;
            text-align: center;
            transition: all 0.3s ease;
            font-size: 14px;
            display: inline-block;
            width: 100%;
        }
        
        .btn-primary {
            background: linear-gradient(135deg, #8b5cf6 0%, #6366f1 100%);
            color: white;
            box-shadow: 0 4px 15px rgba(139, 92, 246, 0.3);
        }
        
        .btn-primary:hover {
            box-shadow: 0 6px 20px rgba(139, 92, 246, 0.4);
            transform: translateY(-2px);
        }
        
        .navigation {
            margin-bottom: 20px;
        }
        
        .nav-link {
            color: #8b5cf6;
            text-decoration: none;
            margin-right: 15px;
            font-weight: 500;
        }
        
        .nav-link:hover {
            text-decoration: underline;
        }
        
        .cart-info {
            position: fixed;
            top: 20px;
            right: 20px;
            background: white;
            padding: 10px 20px;
            border-radius: 25px;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
        }
        
        .cart-link {
            color: #8b5cf6;
            text-decoration: none;
            font-weight: 600;
        }
        
        .success-message {
            background: #dcfce7;
            color: #16a34a;
            padding: 12px;
            border-radius: 8px;
            margin-bottom: 20px;
            text-align: center;
            border-left: 4px solid #16a34a;
        }
    </style>
</head>
<body>
    <div class="header">
        <h1>Electronics Store</h1>
        <p>Discover the latest technology and gadgets</p>
    </div>
    
    <div class="cart-info">
        <a href="cart.jsp" class="cart-link">🛒 View Cart</a>
    </div>
    
    <div class="container">
        <div class="navigation">
            <a href="..index.jsp" class="nav-link">← Back to Home</a>
            <a href="Fashion.jsp" class="nav-link">Fashion</a>
            <a href="Books.jsp" class="nav-link">Books</a>
            <a href="HomeGarden.jsp" class="nav-link">Home & Garden</a>
            <a href="SportsFitness.jsp" class="nav-link">Sports & Fitness</a>
            <a href="ToysGame.jsp" class="nav-link">Toys & Games</a>
        </div>
        
        <%
            // Handle Add to Cart
            String action = request.getParameter("action");
            String productIdStr = request.getParameter("product_id");
            
            if ("add_to_cart".equals(action) && productIdStr != null) {
                try {
                    int productId = Integer.parseInt(productIdStr);
                    Connection conn = db.dbConnection.getConnection();
                    
                    // For demo, using user_id = 1. In real app, get from session
                    String insertCart = "INSERT INTO cart (user_id, product_id, quantity) VALUES (1, ?, 1) " +
                                       "ON DUPLICATE KEY UPDATE quantity = quantity + 1";
                    PreparedStatement ps = conn.prepareStatement(insertCart);
                    ps.setInt(1, productId);
                    ps.executeUpdate();
                    
                    ps.close();
                    conn.close();
                    %>
                    <div class="success-message">
                        ✅ Product added to cart successfully!
                    </div>
                    <%
                } catch (Exception e) {
                    out.println("<p style='color:red;'>Error adding to cart: " + e.getMessage() + "</p>");
                }
            }
        %>
        
        <div class="products-grid">
            <%
                Connection conn = null;
                PreparedStatement ps = null;
                ResultSet rs = null;
                
                try {
                    conn = db.dbConnection.getConnection();
                    String sql = "SELECT * FROM products WHERE category = 'Electronics' ORDER BY product_name";
                    ps = conn.prepareStatement(sql);
                    rs = ps.executeQuery();
                    
                    while (rs.next()) {
                        int productId = rs.getInt("product_id");
                        String productName = rs.getString("product_name");
                        String description = rs.getString("description");
                        double price = rs.getDouble("price");
                        int stock = rs.getInt("stock_quantity");
                        String imageUrl = rs.getString("image_url");
            %>
                        <div class="product-card">
                            <div class="product-image">
                                📱
                            </div>
                            <div class="product-info">
                                <div class="product-name"><%= productName %></div>
                                <div class="product-description"><%= description %></div>
                                <div class="product-price">₹<%= String.format("%.2f", price) %></div>
                                <div class="product-stock">Stock: <%= stock %> available</div>
                                
                                <% if (stock > 0) { %>
                                    <form method="post" style="margin: 0;">
                                        <input type="hidden" name="action" value="add_to_cart">
                                        <input type="hidden" name="product_id" value="<%= productId %>">
                                        <button type="submit" class="btn btn-primary">Add to Cart</button>
                                    </form>
                                <% } else { %>
                                    <button class="btn" style="background: #e5e7eb; color: #9ca3af;" disabled>Out of Stock</button>
                                <% } %>
                            </div>
                        </div>
            <%
                    }
                } catch (Exception e) {
                    out.println("<p style='color:red;'>Error: " + e.getMessage() + "</p>");
                } finally {
                    try { if (rs != null) rs.close(); } catch (Exception ex) {}
                    try { if (ps != null) ps.close(); } catch (Exception ex) {}
                    try { if (conn != null) conn.close(); } catch (Exception ex) {}
                }
            %>
        </div>
    </div>
</body>
</html>
