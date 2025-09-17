<%-- 
    Document   : checkout.jsp
    Created on : 16 Sept 2025
    Author     : manas
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" import="java.sql.*,db.dbConnection,javax.servlet.http.*,javax.servlet.*" %>
<%
    // Simulate logged-in user ID; in real app, get from session
    int userId = 1;

    Connection conn = null;
    PreparedStatement ps = null;
    ResultSet rs = null;

    String message = null;
    boolean orderPlaced = false;

    if ("POST".equalsIgnoreCase(request.getMethod())) {
        // Handle checkout form submission to place order
        try {
            conn = db.dbConnection.getConnection();
            conn.setAutoCommit(false); // Start transaction

            // Fetch user's cart contents
            String cartSql = "SELECT c.product_id, c.quantity, p.price FROM cart c JOIN products p ON c.product_id = p.product_id WHERE c.user_id = ?";
            ps = conn.prepareStatement(cartSql);
            ps.setInt(1, userId);
            rs = ps.executeQuery();

            double totalAmount = 0.0;

            // Calculate total amount
            while (rs.next()) {
                int qty = rs.getInt("quantity");
                double price = rs.getDouble("price");
                totalAmount += price * qty;
            }

            rs.close();
            ps.close();

            if (totalAmount == 0.0) {
                message = "Your cart is empty!";
            } else {
                // Insert order
                String insertOrderSql = "INSERT INTO orders (user_id, total_amount, status, order_date) VALUES (?, ?, ?, CURRENT_TIMESTAMP)";
                ps = conn.prepareStatement(insertOrderSql, Statement.RETURN_GENERATED_KEYS);
                ps.setInt(1, userId);
                ps.setDouble(2, totalAmount);
                ps.setString(3, "PLACED");
                ps.executeUpdate();

                rs = ps.getGeneratedKeys();
                int orderId = 0;
                if (rs.next()) {
                    orderId = rs.getInt(1);
                }
                rs.close();
                ps.close();

                // Insert order items
                String orderItemsSql = "INSERT INTO order_items (order_id, product_id, quantity, price) VALUES (?, ?, ?, ?)";
                ps = conn.prepareStatement(orderItemsSql);

                // Re-fetch cart items
                String cartItemsSql = "SELECT c.product_id, c.quantity, p.price FROM cart c JOIN products p ON c.product_id = p.product_id WHERE c.user_id = ?";
                ps.clearParameters();
                ps = conn.prepareStatement(cartItemsSql);
                ps.setInt(1, userId);
                rs = ps.executeQuery();

                while (rs.next()) {
                    int productId = rs.getInt("product_id");
                    int qty = rs.getInt("quantity");
                    double price = rs.getDouble("price");

                    PreparedStatement psItems = conn.prepareStatement(orderItemsSql);
                    psItems.setInt(1, orderId);
                    psItems.setInt(2, productId);
                    psItems.setInt(3, qty);
                    psItems.setDouble(4, price);
                    psItems.executeUpdate();
                    psItems.close();
                }
                rs.close();

                // Clear cart after order is placed
                String clearCartSql = "DELETE FROM cart WHERE user_id = ?";
                ps = conn.prepareStatement(clearCartSql);
                ps.setInt(1, userId);
                ps.executeUpdate();

                conn.commit();
                orderPlaced = true;
                message = "Order placed successfully! Your order ID is #" + orderId;

            }
        } catch (Exception e) {
            message = "Error during order placement: " + e.getMessage();
            if(conn != null) try { conn.rollback(); } catch(Exception ex) {}
        } finally {
            try { if(rs != null) rs.close(); } catch (Exception ex) {}
            try { if(ps != null) ps.close(); } catch (Exception ex) {}
            try { if(conn != null) conn.close(); } catch (Exception ex) {}
        }
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Checkout - E-Commerce</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;600&display=swap" rel="stylesheet"/>
    <style>
        body {
            font-family: 'Inter', sans-serif;
            background: #f8fafc;
            padding: 25px;
            color: #1f2937;
        }
        .container {
            max-width: 700px;
            margin: auto;
            background: white;
            padding: 30px;
            border-radius: 15px;
            box-shadow: 0 4px 25px rgba(0,0,0,0.1);
        }
        h1 {
            text-align: center;
            margin-bottom: 20px;
            color: #8b5cf6;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            margin-bottom: 20px;
        }
        th, td {
            border-bottom: 1px solid #e5e7eb;
            padding: 10px;
            text-align: left;
        }
        th {
            background: #ede9fe;
            color: #6b46c1;
        }
        .total {
            text-align: right;
            font-size: 18px;
            font-weight: 600;
            padding: 10px;
        }
        .btn-checkout {
            width: 100%;
            padding: 15px;
            background: linear-gradient(135deg, #8b5cf6 0%, #6366f1 100%);
            border: none;
            border-radius: 30px;
            color: white;
            font-weight: 600;
            font-size: 16px;
            cursor: pointer;
            box-shadow: 0 4px 15px rgba(139,92,246,0.3);
            transition: all 0.3s ease;
        }
        .btn-checkout:hover {
            box-shadow: 0 6px 20px rgba(139,92,246,0.5);
            transform: translateY(-2px);
        }
        .message {
            margin: 15px 0;
            padding: 12px;
            border-radius: 10px;
            font-weight: 600;
            text-align: center;
        }
        .success {
            background-color: #dcfce7;
            color: #16a34a;
            border-left: 5px solid #16a34a;
        }
        .error {
            background-color: #fee2e2;
            color: #dc2626;
            border-left: 5px solid #dc2626;
        }
    </style>
</head>
<body>
<div class="container">
    <h1>Checkout</h1>

    <%
        if (message != null) {
            String cssClass = orderPlaced ? "success" : "error";
    %>
        <div class="message <%= cssClass %>"><%= message %></div>
    <%
        }
    %>

    <%
        if (!orderPlaced) {
            Connection conn2 = null; PreparedStatement ps2 = null; ResultSet rs2 = null;
            double total = 0;
            try {
                conn2 = db.dbConnection.getConnection();
                String sql2 = "SELECT c.quantity, p.product_name, p.price FROM cart c JOIN products p ON c.product_id = p.product_id WHERE c.user_id = ?";
                ps2 = conn2.prepareStatement(sql2);
                ps2.setInt(1, userId);
                rs2 = ps2.executeQuery();
    %>
    <table>
        <thead>
            <tr>
                <th>Product</th>
                <th>Quantity</th>
                <th>Price ($)</th>
                <th>Subtotal ($)</th>
            </tr>
        </thead>
        <tbody>
    <%
                boolean emptyCart = true;
                while (rs2.next()) {
                    emptyCart = false;
                    String name = rs2.getString("product_name");
                    int qty = rs2.getInt("quantity");
                    double price = rs2.getDouble("price");
                    double subtotal = qty * price;
                    total += subtotal;
    %>
            <tr>
                <td><%= name %></td>
                <td><%= qty %></td>
                <td><%= String.format("%.2f", price) %></td>
                <td><%= String.format("%.2f", subtotal) %></td>
            </tr>
    <%
                }
                rs2.close();
                ps2.close();
                conn2.close();

                if (emptyCart) {
    %>
        <tr><td colspan="4" style="text-align:center;">Your cart is empty.</td></tr>
    <%
                }
            } catch (Exception e) {
                out.println("<tr><td colspan='4' style='color:red;'>Error loading cart: "+ e.getMessage() +"</td></tr>");
            }
    %>
        </tbody>
    </table>

    <p class="total">Total: $<%= String.format("%.2f", total) %></p>
    <% if (total > 0) { %>
        <form method="post">
            <button type="submit" class="btn-checkout">Place Order</button>
        </form>
    <% } %>
    <%
        }
    %>
</div>
</body>
</html>
