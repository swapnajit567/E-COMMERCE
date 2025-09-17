<%-- 
    Document   : login
    Created on : 10 Sept 2025
    Author     : manas
--%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*,db.dbConnection" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Login Page</title>
    <style>
        .success-message {
            background: #dcfce7;
            color: #16a34a;
            padding: 12px;
            border-radius: 8px;
            margin-top: 20px;
            text-align: center;
            border-left: 4px solid #16a34a;
        }
        
        .error-message {
            background: #fee2e2;
            color: #dc2626;
            padding: 12px;
            border-radius: 8px;
            margin-top: 20px;
            text-align: center;
            border-left: 4px solid #dc2626;
        }
    </style>
</head>
<body>
<center>
    <form method="post" 
          style="background: white; padding: 30px; border-radius: 10px; box-shadow: 0 0 10px rgba(0,0,0,0.2); width: 300px;">
        <h2 style="text-align: center; margin-bottom: 20px;">Login</h2>
        <label style="font-weight: bold;">Username</label><br>
        <input type="text" name="username" placeholder="Enter Username" required
               style="width: 100%; padding: 10px; margin: 8px 0 15px; border: 1px solid #ccc; border-radius: 5px;"><br>
        <label style="font-weight: bold;">Password</label><br>
        <input type="password" name="password" placeholder="Enter Password" required
               style="width: 100%; padding: 10px; margin: 8px 0 20px; border: 1px solid #ccc; border-radius: 5px;"><br>
        <label style="font-weight: bold;">Choose Your Role</label><br>
        <select name="role" required
                style="width: 100%; padding: 10px; margin: 8px 0 20px; border: 1px solid #ccc; border-radius: 5px;">
            <option value="" disabled selected>Select Role</option>
            <option value="admin">Admin</option>
            <option value="user">User</option>
        </select>
        <button type="submit"
                style="width: 100%; padding: 12px 24px; background: linear-gradient(135deg, #8b5cf6 0%, #6366f1 100%); 
       color: white; border: none; border-radius: 30px; cursor: pointer; font-weight: 600; 
       box-shadow: 0 4px 15px rgba(139, 92, 246, 0.3)">
            Login
        </button>
    </form>
</center>
<%
    String name = request.getParameter("username");
    String password = request.getParameter("password");
    String role = request.getParameter("role");
    if (name != null && password != null && role != null) {
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        boolean loginSuccess = false;
        try {
            conn = db.dbConnection.getConnection();
            String tableName = "";
            if ("admin".equals(role)) {
                tableName = "admin";  
            } else if ("user".equals(role)) {
                tableName = "user";   
            } 
            String sql = "SELECT * FROM " + tableName ;
            ps = conn.prepareStatement(sql);
            rs = ps.executeQuery();
            while(rs.next()){
                String user = rs.getString("username");
                String p = rs.getString("password");
                if(name.equals(user) && password.equals(p)) {
                    loginSuccess = true;
                    break;
                }
            }
                        
            if(loginSuccess) {                
                if ("admin".equals(role)) {
                    %>
                    <div class="success-message">
                        ✅ Login successful! Redirecting to Admin Dashboard...
                    </div>
                    <script>
                        setTimeout(function() {
                            window.location.href = 'admin/dashboard.jsp';
                        }, 2000);
                    </script>
                    <%
                } else if ("user".equals(role)) {
                    %>
                    <div class="success-message">
                        ✅ Login successful! Redirecting to User Dashboard...
                    </div>
                    <script>
                        setTimeout(function() {
                            window.location.href = 'user/profile.jsp';
                        }, 2000);
                    </script>
                    <%
                }
            } else {
                // Authentication failed
                %>
                <div class="error-message">
                    ❌ Invalid username or password for <%= role %>!
                </div>
                <%
            }
                    
        } catch (SQLException e) {
            %>
            <div class="error-message">
                ❌ Database Error: <%= e.getMessage() %>
            </div>
            <%
        } catch (Exception e) {
            %>
            <div class="error-message">
                ❌ Error: <%= e.getMessage() %>
            </div>
            <%
        } finally {
            // Clean up resources
            try { 
                if (rs != null) rs.close(); 
            } catch (SQLException ex) { 
                ex.printStackTrace(); 
            }
            try { 
                if (ps != null) ps.close(); 
            } catch (SQLException ex) { 
                ex.printStackTrace(); 
            }
            try { 
                if (conn != null) conn.close(); 
            } catch (SQLException ex) { 
                ex.printStackTrace(); 
            }
        }
    }
%>
</body>
</html>
