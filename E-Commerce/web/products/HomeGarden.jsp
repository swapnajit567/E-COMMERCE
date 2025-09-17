<%@page language="java" contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" import="java.sql.*,javax.servlet.http.*,db.dbConnection"%>
<%
    HttpSession session = request.getSession(false);
String username = (session != null) ? (String) session.getAttribute("username") : null;

String removeId = request.getParameter("remove_id");
if (removeId != null) {
    try {
        Connection conn = db.dbConnection.getConnection();
        PreparedStatement ps = conn.prepareStatement("DELETE FROM cart WHERE cart_id=?");
        ps.setInt(1, Integer.parseInt(removeId));
        ps.executeUpdate();
        ps.close();
        conn.close();
        response.sendRedirect("cart.jsp?msg=Item+removed+successfully");
        return;
    } catch (Exception e) {
        out.println("<p style='color:red;'>Error removing item: " + e.getMessage() + "</p>");
    }
}
%>
<!DOCTYPE html>
<html>
<head>
    <title>Cart</title>
    <style>
        /* your cart page styling here */
    </style>
</head>
<body>
<div class="container">
<h1>Your Cart</h1>
<%
String msg = request.getParameter("msg");
if (msg != null) {
%>
<p style="color:green;"><%= msg %></p>
<%
}

Connection conn = null;
PreparedStatement ps = null;
ResultSet rs = null;
double total = 0;
boolean empty = true;

try {
    conn = db.dbConnection.getConnection();
    ps = conn.prepareStatement(
        "SELECT c.cart_id, p.product_name, p.price, c.quantity FROM cart c JOIN products p ON c.product_id = p.product_id");
    rs = ps.executeQuery();
%>
<table border="1">
<tr><th>Product</th><th>Quantity</th><th>Price</th><th>Subtotal</th><th>Action</th></tr>
<%
    while (rs.next()) {
        empty = false;
        int cartId = rs.getInt("cart_id");
        String pname = rs.getString("product_name");
        double price = rs.getDouble("price");
        int qty = rs.getInt("quantity");
        double subtotal = price * qty;
        total += subtotal;
%>
<tr>
    <td><%= pname %></td>
    <td><%= qty %></td>
    <td>₹<%= String.format("%.2f", price * 82.5) %></td>
    <td>₹<%= String.format("%.2f", subtotal * 82.5) %></td>
    <td>
        <form method="get" action="cart.jsp">
            <input type="hidden" name="remove_id" value="<%= cartId %>"/>
            <button type="submit">Remove</button>
        </form>
    </td>
</tr>
<%
    }
%>
</table>
<p>Total: ₹<%= String.format("%.2f", total * 82.5) %></p>
<%
    if (!empty) {
        if (username != null) { // logged in
%>
<form method="post" action="checkout.jsp">
    <button type="submit">Proceed to Checkout</button>
</form>
<%
        } else { // not logged in, show login redirect
%>
<a href="login.jsp?redirect=checkout.jsp">Login to Checkout</a>
<%
        }
    } else {
%>
<p>Your cart is empty. <a href="index.jsp">Shop now</a></p>
<%
    }
    rs.close();
    ps.close();
    conn.close();
} catch (Exception e) {
    out.println("<p style='color:red;'>"+e.getMessage()+"</p>");
}
%>
</div>
</body>
</html>
