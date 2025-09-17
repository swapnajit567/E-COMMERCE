<%@page contentType="text/html;charset=UTF-8" language="java" import="java.sql.*,javax.servlet.http.*,db.dbConnection"%>
<%
    if (session == null || session.getAttribute("username") == null) {
        // Redirect to login if not logged in with a redirect back to cart
        response.sendRedirect("../login.jsp?redirect=cart.jsp");
        return;
    }
    String username = (String) session.getAttribute("username");
    int userId = -1;

    Connection conn = null;
    PreparedStatement ps = null;
    ResultSet rs = null;
    String removeId = request.getParameter("remove_id");
    String message = null;
    try {
        conn = db.dbConnection.getConnection();
        // Retrieve user_id using username
        ps = conn.prepareStatement("SELECT id FROM users WHERE username = ?");
        ps.setString(1, username);
        rs = ps.executeQuery();
        if (rs.next()) {
            userId = rs.getInt("id");
        }
        rs.close();
        ps.close();

        // Handle item removal from cart
        if (removeId != null) {
            ps = conn.prepareStatement("DELETE FROM cart WHERE cart_id = ? AND user_id = ?");
            ps.setInt(1, Integer.parseInt(removeId));
            ps.setInt(2, userId);
            int rowsDeleted = ps.executeUpdate();
            ps.close();
            if (rowsDeleted > 0) {
                message = "Item removed successfully.";
            }
        }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Shopping Cart</title>
    <style>
        body { font-family: Arial, sans-serif; background-color: #f8fafc; padding: 30px; }
        .container { max-width: 900px; margin: auto; background: #fff; padding: 25px; border-radius: 10px; }
        h1 { color: #4c51bf; }
        table { width: 100%; border-collapse: collapse; margin-top: 20px; }
        th, td { padding: 12px 15px; border-bottom: 1px solid #e2e8f0; text-align: left; }
        th { background-color: #ebf4ff; color: #3b82f6; }
        .btn-remove { background-color: #ef4444; color: white; border: none; padding: 8px 15px; border-radius: 20px; cursor: pointer; }
        .btn-remove:hover { background-color: #dc2626; }
        .btn-checkout { margin-top: 20px; width: 100%; font-weight: 600; font-size: 18px; padding: 15px; background: linear-gradient(135deg, #8b5cf6 0%, #6366f1 100%); color: white; border: none; border-radius: 30px; cursor: pointer; }
        .btn-checkout:hover { box-shadow: 0 6px 20px rgba(139, 92, 246, 0.5); }
        .message { background: #d1fae5; padding: 12px; color: #065f46; font-weight: 600; margin-bottom: 20px; border-left: 5px solid #10b981; border-radius: 8px; }
        .empty-cart { padding: 40px; font-size: 18px; color: #718096; text-align: center; }
        a { text-decoration: none; color: #4c51bf; }
        a:hover { text-decoration: underline; }
    </style>
</head>
<body>
<div class="container">
    <h1>Your Shopping Cart</h1>

    <% if(message != null) { %>
        <div class="message"><%= message %></div>
    <% } %>

    <%
        ps = conn.prepareStatement("SELECT c.cart_id, p.product_name, p.price, c.quantity FROM cart c JOIN products p ON c.product_id = p.product_id WHERE c.user_id = ?");
        ps.setInt(1, userId);
        rs = ps.executeQuery();

        boolean hasItems = false;
        double totalAmount = 0;
    %>
    <table>
        <thead>
            <tr><th>Product</th><th>Quantity</th><th>Price (₹)</th><th>Subtotal (₹)</th><th>Action</th></tr>
        </thead>
        <tbody>
        <%
            while(rs.next()) {
                hasItems = true;
                int cartId = rs.getInt("cart_id");
                String productName = rs.getString("product_name");
                int quantity = rs.getInt("quantity");
                double price = rs.getDouble("price");
                double subtotal = quantity * price;
                totalAmount += subtotal;
        %>
            <tr>
                <td><%= productName %></td>
                <td><%= quantity %></td>
                <td>₹<%= String.format("%.2f", price * 82.5) %></td>
                <td>₹<%= String.format("%.2f", subtotal * 82.5) %></td>
                <td>
                    <form method="get" action="cart.jsp" style="margin:0;">
                        <input type="hidden" name="remove_id" value="<%= cartId %>" />
                        <button type="submit" class="btn-remove">Remove</button>
                    </form>
                </td>
            </tr>
        <%
            }
        %>
        </tbody>
    </table>

    <%
        if(!hasItems){
    %>
        <div class="empty-cart">
            Your cart is empty. <a href="index.jsp">Start shopping!</a>
        </div>
    <%
        } else {
    %>
        <div style="text-align: right; font-weight: 600; font-size: 18px; margin-top: 15px;">
            Total: ₹<%= String.format("%.2f", totalAmount * 82.5) %>
        </div>
        <form method="post" action="checkout.jsp">
            <button type="submit" class="btn-checkout">Proceed to Checkout</button>
        </form>
    <%
        }
    %>
</div>
</body>
</html>

<%
    } catch(Exception e) {
        out.println("<p style='color:red;'>Error: " + e.getMessage() + "</p>");
    } finally {
        if(rs != null) try { rs.close(); } catch(Exception ignore) {}
        if(ps != null) try { ps.close(); } catch(Exception ignore) {}
        if(conn != null) try { conn.close(); } catch(Exception ignore) {}
    }
%>
