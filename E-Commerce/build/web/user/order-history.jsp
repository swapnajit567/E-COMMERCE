<%@page contentType="text/html;charset=UTF-8" language="java" import="java.sql.*,db.dbConnection"%>
<%
    Connection conn = null;
    PreparedStatement ps = null;
    ResultSet rs = null;
    try {
        conn = db.dbConnection.getConnection();
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <title>Order History</title>
    <style>
        body { font-family: Arial,sans-serif; padding: 30px; background:#f8fafc;}
        .container { max-width: 1000px; margin: auto; background: white; padding: 25px; border-radius: 10px;}
        h1 { color: #4c51bf; }
        table { width: 100%; border-collapse: collapse; margin-bottom: 30px; }
        th, td { padding: 12px; border-bottom: 1px solid #ddd; text-align: left;}
        th { background-color: #e0e7ff; color: #4338ca; }
        .order-header { background: #c7d2fe; font-weight: bold;}
        .empty-msg { text-align: center; padding: 40px; font-size: 18px; color: #718096; }
    </style>
</head>
<body>
<div class="container">
    <h1>All Orders</h1>
<%
        ps = conn.prepareStatement("SELECT * FROM orders ORDER BY order_date DESC");
        rs = ps.executeQuery();

        boolean hasOrders = false;
        while (rs.next()) {
            hasOrders = true;
            int orderId = rs.getInt("order_id");
            double totalAmount = rs.getDouble("total_amount");
            String status = rs.getString("status");
            Timestamp orderDate = rs.getTimestamp("order_date");
%>
    <table>
        <thead>
            <tr class="order-header">
                <th colspan="4">Order #<%=orderId%> - Date: <%=orderDate.toString()%> - Status: <%=status%></th>
            </tr>
            <tr>
                <th>Product Name</th>
                <th>Quantity</th>
                <th>Price (₹)</th>
                <th>Subtotal (₹)</th>
            </tr>
        </thead>
        <tbody>
<%
            PreparedStatement itemPs = conn.prepareStatement(
                "SELECT p.product_name, oi.quantity, oi.price FROM order_items oi JOIN products p ON oi.product_id = p.product_id WHERE oi.order_id = ?");
            itemPs.setInt(1, orderId);
            ResultSet itemRs = itemPs.executeQuery();
            while (itemRs.next()) {
                String prodName = itemRs.getString("product_name");
                int qty = itemRs.getInt("quantity");
                double price = itemRs.getDouble("price");
                double subtotal = qty * price;
%>
            <tr>
                <td><%=prodName%></td>
                <td><%=qty%></td>
                <td>₹<%=String.format("%.2f", price * 82.5) %></td>
                <td>₹<%=String.format("%.2f", subtotal * 82.5) %></td>
            </tr>
<%
            }
            itemRs.close();
            itemPs.close();
%>
            <tr>
                <td colspan="3" style="text-align:right"><strong>Total:</strong></td>
                <td><strong>₹<%=String.format("%.2f", totalAmount * 82.5) %></strong></td>
            </tr>
        </tbody>
    </table>
<%
        }
        if (!hasOrders) {
%>
    <p class="empty-msg">No orders found.</p>
<%
        }
%>
</div>
</body>
</html>
<%
    } catch (Exception e) {
        out.println("<p style='color:red;'>Error: " + e.getMessage() + "</p>");
    } finally {
        try { if (rs != null) rs.close(); } catch (Exception ex) {}
        try { if (ps != null) ps.close(); } catch (Exception ex) {}
        try { if (conn != null) conn.close(); } catch (Exception ex) {}
    }
%>
