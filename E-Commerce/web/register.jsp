<%-- 
    Document   : register
    Created on : 8 Sept 2025
    Author     : manas
--%>

<%@ page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*,db.dbConnection" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Register Page</title>
</head>
<body>
<center>
    <form method="post" action="register.jsp"
          style="background: white; padding: 30px; border-radius: 10px; 
                 box-shadow: 0 0 10px rgba(0,0,0,0.2); width: 300px;">
        <h2 style="text-align: center; margin-bottom: 20px;">Register</h2>

        <label style="font-weight: bold;">Username</label><br>
        <input type="text" name="username" placeholder="Enter Username" required
               style="width: 100%; padding: 10px; margin: 8px 0 15px; 
                      border: 1px solid #ccc; border-radius: 5px;"><br>

        <label style="font-weight: bold;">Password</label><br>
        <input type="password" name="password" placeholder="Enter Password" required
               style="width: 100%; padding: 10px; margin: 8px 0 20px; 
                      border: 1px solid #ccc; border-radius: 5px;"><br>

        <label style="font-weight: bold;">Choose Your Role</label><br>
        <select name="role" required
                style="width: 100%; padding: 10px; margin: 8px 0 20px; 
                       border: 1px solid #ccc; border-radius: 5px;">
            <option value="" disabled selected>Select Role</option>
            <option value="admin">Admin</option>
            <option value="user">User</option>
        </select>

        <button type="submit"
                style="width: 100%; padding: 12px 24px; background: linear-gradient(135deg, #8b5cf6 0%, #6366f1 100%); 
       color: white; border: none; border-radius: 30px; cursor: pointer; font-weight: 600; 
       box-shadow: 0 4px 15px rgba(139, 92, 246, 0.3)">
            Register
        </button>
    </form>
</center>

<%
    String username = request.getParameter("username");
    String password = request.getParameter("password");
    String role = request.getParameter("role");

    if (username != null && password != null && role != null) {
        Connection conn = null;
        PreparedStatement ps = null;

        try {
            conn = dbConnection.getConnection();
            String tableName = null;

            if ("admin".equals(role)) {
                tableName = "admin";
            } else if ("user".equals(role)) {
                tableName = "user";
            }

            if (conn != null && tableName != null) {
                String sql = "INSERT INTO " + tableName + " (username, password) VALUES (?, ?)";
                ps = conn.prepareStatement(sql);
                ps.setString(1, username);
                ps.setString(2, password);

                int rows = ps.executeUpdate();
                if (rows > 0) {
                    out.println("<p style='color:green; text-align:center;'>✅ User Registered Successfully!</p>");
                } else {
                    out.println("<p style='color:red; text-align:center;'>❌ Registration Failed!</p>");
                }
            } else {
                out.println("<p style='color:red; text-align:center;'>❌ Database connection not available!</p>");
            }
        } catch (Exception e) {
            out.println("<p style='color:red; text-align:center;'>❌ Error: " + e.getMessage() + "</p>");
        } finally {
            try { if (ps != null) ps.close(); } catch (Exception ex) {}
            try { if (conn != null) conn.close(); } catch (Exception ex) {}
        }
    }
%>
</body>
</html>
