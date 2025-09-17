<%-- 
    Document   : admin-dashboard.jsp
    Created on : 10 Sept 2025, 10:36:00 am
    Author     : manas
--%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%--@page import="com.ecommerce.model.User" %>
<%@page import="com.ecommerce.dao.ProductDAO, com.ecommerce.dao.OrderDAO, com.ecommerce.dao.UserDAO" --%>
<%--
    User user = (User) session.getAttribute("user");
    if (user == null || !"ADMIN".equals(user.getRole())) {
        response.sendRedirect("login.jsp");
        return;
    }
    
    // Get dashboard stats
    ProductDAO productDAO = new ProductDAO();
    OrderDAO orderDAO = new OrderDAO();
    UserDAO userDAO = new UserDAO();
    
    int totalProducts = productDAO.getTotalProductsCount();
    int totalOrders = orderDAO.getTotalOrdersCount();
    int totalUsers = userDAO.getTotalUsersCount();
    double totalRevenue = orderDAO.getTotalRevenue();
--%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard - E-Commerce</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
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

        .dashboard-container {
            display: flex;
            min-height: 100vh;
        }

        /* Sidebar */
        .sidebar {
            width: 280px;
            background: linear-gradient(135deg, #8b5cf6 0%, #6366f1 100%);
            box-shadow: 4px 0 15px rgba(139, 92, 246, 0.1);
            position: fixed;
            height: 100vh;
            overflow-y: auto;
            z-index: 1000;
        }

        .sidebar-header {
            padding: 30px 25px;
            text-align: center;
            border-bottom: 1px solid rgba(255, 255, 255, 0.1);
        }

        .sidebar-header h2 {
            color: white;
            font-size: 24px;
            font-weight: 700;
            margin-bottom: 5px;
        }

        .sidebar-header p {
            color: rgba(255, 255, 255, 0.8);
            font-size: 14px;
        }

        .sidebar-menu {
            padding: 20px 0;
        }

        .menu-item {
            margin: 5px 15px;
        }

        .menu-link {
            display: flex;
            align-items: center;
            padding: 15px 20px;
            color: rgba(255, 255, 255, 0.8);
            text-decoration: none;
            border-radius: 12px;
            transition: all 0.3s ease;
            font-weight: 500;
        }

        .menu-link:hover, .menu-link.active {
            background: rgba(255, 255, 255, 0.15);
            color: white;
            backdrop-filter: blur(10px);
        }

        .menu-link i {
            width: 20px;
            margin-right: 15px;
            font-size: 16px;
        }

        .menu-section {
            margin-top: 30px;
        }

        .menu-section-title {
            color: rgba(255, 255, 255, 0.6);
            font-size: 12px;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 1px;
            padding: 0 35px 10px;
        }

        /* Main Content */
        .main-content {
            flex: 1;
            margin-left: 280px;
            padding: 30px;
        }

        .main-header {
            display: flex;
            justify-content: between;
            align-items: center;
            margin-bottom: 30px;
            background: white;
            padding: 20px 30px;
            border-radius: 15px;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.05);
        }

        .header-left h1 {
            font-size: 28px;
            font-weight: 700;
            color: #1f2937;
            margin-bottom: 5px;
        }

        .header-left p {
            color: #6b7280;
            font-size: 14px;
        }

        .header-right {
            display: flex;
            align-items: center;
            gap: 20px;
        }

        .user-profile {
            display: flex;
            align-items: center;
            gap: 12px;
            padding: 10px 15px;
            background: #f3f4f6;
            border-radius: 50px;
        }

        .user-avatar {
            width: 40px;
            height: 40px;
            border-radius: 50%;
            background: linear-gradient(135deg, #8b5cf6 0%, #6366f1 100%);
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-weight: 600;
        }

        /* Stats Cards */
        .stats-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 25px;
            margin-bottom: 30px;
        }

        .stat-card {
            background: white;
            padding: 25px;
            border-radius: 15px;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.05);
            position: relative;
            overflow: hidden;
            transition: transform 0.3s ease;
        }

        .stat-card:hover {
            transform: translateY(-5px);
        }

        .stat-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 4px;
            background: linear-gradient(135deg, #8b5cf6 0%, #6366f1 100%);
        }

        .stat-header {
            display: flex;
            justify-content: between;
            align-items: center;
            margin-bottom: 15px;
        }

        .stat-icon {
            width: 50px;
            height: 50px;
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 20px;
            color: white;
            background: linear-gradient(135deg, #8b5cf6 0%, #6366f1 100%);
        }

        .stat-value {
            font-size: 32px;
            font-weight: 800;
            color: #1f2937;
            margin-bottom: 5px;
        }

        .stat-label {
            color: #6b7280;
            font-size: 14px;
            font-weight: 500;
        }

        .stat-trend {
            display: flex;
            align-items: center;
            gap: 5px;
            margin-top: 10px;
        }

        .trend-positive {
            color: #10b981;
        }

        .trend-negative {
            color: #ef4444;
        }

        /* Charts Section */
        .charts-grid {
            display: grid;
            grid-template-columns: 2fr 1fr;
            gap: 25px;
            margin-bottom: 30px;
        }

        .chart-card {
            background: white;
            padding: 25px;
            border-radius: 15px;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.05);
        }

        .chart-header {
            margin-bottom: 20px;
        }

        .chart-title {
            font-size: 18px;
            font-weight: 600;
            color: #1f2937;
            margin-bottom: 5px;
        }

        .chart-subtitle {
            color: #6b7280;
            font-size: 14px;
        }

        /* Tables */
        .table-card {
            background: white;
            border-radius: 15px;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.05);
            overflow: hidden;
        }

        .table-header {
            padding: 25px;
            border-bottom: 1px solid #e5e7eb;
        }

        .table-title {
            font-size: 18px;
            font-weight: 600;
            color: #1f2937;
            margin-bottom: 5px;
        }

        .table-subtitle {
            color: #6b7280;
            font-size: 14px;
        }

        .data-table {
            width: 100%;
            border-collapse: collapse;
        }

        .data-table th {
            padding: 15px 25px;
            text-align: left;
            font-weight: 600;
            color: #374151;
            background: #f9fafb;
            border-bottom: 1px solid #e5e7eb;
        }

        .data-table td {
            padding: 15px 25px;
            border-bottom: 1px solid #f3f4f6;
        }

        .data-table tr:hover {
            background: #f9fafb;
        }

        .status-badge {
            padding: 6px 12px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        .status-success {
            background: #dcfce7;
            color: #16a34a;
        }

        .status-warning {
            background: #fef3c7;
            color: #d97706;
        }

        .status-danger {
            background: #fee2e2;
            color: #dc2626;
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
            display: inline-flex;
            align-items: center;
            gap: 8px;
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

        .btn-secondary {
            background: #f3f4f6;
            color: #374151;
        }

        .btn-secondary:hover {
            background: #e5e7eb;
        }

        /* Quick Actions */
        .quick-actions {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 15px;
            margin-bottom: 30px;
        }

        /* Responsive */
        @media (max-width: 768px) {
            .sidebar {
                transform: translateX(-100%);
            }

            .main-content {
                margin-left: 0;
                padding: 20px;
            }

            .charts-grid {
                grid-template-columns: 1fr;
            }

            .stats-grid {
                grid-template-columns: 1fr;
            }

            .main-header {
                flex-direction: column;
                gap: 15px;
                text-align: center;
            }
        }
    </style>
</head>
<body>
    <div class="dashboard-container">
        <!-- Sidebar -->
        <div class="sidebar">
            <div class="sidebar-header">
                <h2>Admin Panel</h2>
                <p>E-Commerce Dashboard</p>
            </div>
            
            <nav class="sidebar-menu">
                <div class="menu-item">
                    <a href="admin-dashboard.jsp" class="menu-link active">
                        <i class="fas fa-home"></i>
                        Dashboard
                    </a>
                </div>
                
                <div class="menu-section">
                    <div class="menu-section-title">E-Commerce</div>
                    <div class="menu-item">
                        <a href="admin-products.jsp" class="menu-link">
                            <i class="fas fa-box"></i>
                            Products
                        </a>
                    </div>
                    <div class="menu-item">
                        <a href="admin-orders.jsp" class="menu-link">
                            <i class="fas fa-shopping-cart"></i>
                            Orders
                        </a>
                    </div>
                    <div class="menu-item">
                        <a href="admin-categories.jsp" class="menu-link">
                            <i class="fas fa-tags"></i>
                            Categories
                        </a>
                    </div>
                    <div class="menu-item">
                        <a href="admin-customers.jsp" class="menu-link">
                            <i class="fas fa-users"></i>
                            Customers
                        </a>
                    </div>
                </div>
                
                <div class="menu-section">
                    <div class="menu-section-title">Analytics</div>
                    <div class="menu-item">
                        <a href="admin-reports.jsp" class="menu-link">
                            <i class="fas fa-chart-bar"></i>
                            Reports
                        </a>
                    </div>
                    <div class="menu-item">
                        <a href="admin-analytics.jsp" class="menu-link">
                            <i class="fas fa-chart-line"></i>
                            Analytics
                        </a>
                    </div>
                </div>
                
                <div class="menu-section">
                    <div class="menu-section-title">Settings</div>
                    <div class="menu-item">
                        <a href="admin-settings.jsp" class="menu-link">
                            <i class="fas fa-cog"></i>
                            Settings
                        </a>
                    </div>
                    <div class="menu-item">
                        <a href="index.jsp" class="menu-link">
                            <i class="fas fa-globe"></i>
                            View Store
                        </a>
                    </div>
                    <div class="menu-item">
                        <a href="logout.jsp" class="menu-link">
                            <i class="fas fa-sign-out-alt"></i>
                            Logout
                        </a>
                    </div>
                </div>
            </nav>
        </div>

        <!-- Main Content -->
        <div class="main-content">
            <!-- Header -->
            <div class="main-header">
                <div class="header-left">
                    <h1>Dashboard Overview</h1>
                    <p>Welcome back, <%--= user.getFullName() != null ? user.getFullName() : user.getUsername() --%>!// Here's what's happening in your store today.</p>
                </div>
                <div class="header-right">
                    <div class="user-profile">
                        <div class="user-avatar">
                            <%--= user.getUsername().substring(0, 1).toUpperCase() --%>
                        </div>
                        <span><%--= user.getUsername() --%></span>
                    </div>
                </div>
            </div>

            <!-- Quick Actions -->
            <div class="quick-actions">
                <a href="admin-products.jsp?action=add" class="btn btn-primary">
                    <i class="fas fa-plus"></i>
                    Add Product
                </a>
                <a href="admin-orders.jsp" class="btn btn-secondary">
                    <i class="fas fa-eye"></i>
                    View Orders
                </a>
                <a href="admin-customers.jsp" class="btn btn-secondary">
                    <i class="fas fa-user-plus"></i>
                    Manage Users
                </a>
                <a href="admin-reports.jsp" class="btn btn-secondary">
                    <i class="fas fa-download"></i>
                    Export Data
                </a>
            </div>

            <!-- Stats Grid -->
            <div class="stats-grid">
                <div class="stat-card">
                    <div class="stat-header">
                        <div class="stat-icon">
                            <i class="fas fa-dollar-sign"></i>
                        </div>
                    </div>
                    <div class="stat-value">$<%--= String.format("%.2f", totalRevenue) --%></div>
                    <div class="stat-label">Total Revenue</div>
                    <div class="stat-trend trend-positive">
                        <i class="fas fa-arrow-up"></i>
                        <span>+12.5% from last month</span>
                    </div>
                </div>

                <div class="stat-card">
                    <div class="stat-header">
                        <div class="stat-icon">
                            <i class="fas fa-shopping-cart"></i>
                        </div>
                    </div>
                    <div class="stat-value"><%--= totalOrders --%></div>
                    <div class="stat-label">Total Orders</div>
                    <div class="stat-trend trend-positive">
                        <i class="fas fa-arrow-up"></i>
                        <span>+8.2% from last month</span>
                    </div>
                </div>

                <div class="stat-card">
                    <div class="stat-header">
                        <div class="stat-icon">
                            <i class="fas fa-box"></i>
                        </div>
                    </div>
                    <div class="stat-value"><%--= totalProducts --%></div>
                    <div class="stat-label">Total Products</div>
                    <div class="stat-trend trend-positive">
                        <i class="fas fa-arrow-up"></i>
                        <span>+5 new products</span>
                    </div>
                </div>

                <div class="stat-card">
                    <div class="stat-header">
                        <div class="stat-icon">
                            <i class="fas fa-users"></i>
                        </div>
                    </div>
                    <div class="stat-value"><%--= totalUsers --%></div>
                    <div class="stat-label">Total Customers</div>
                    <div class="stat-trend trend-positive">
                        <i class="fas fa-arrow-up"></i>
                        <span>+15 new customers</span>
                    </div>
                </div>
            </div>

            <!-- Charts -->
            <div class="charts-grid">
                <div class="chart-card">
                    <div class="chart-header">
                        <div class="chart-title">Sales Overview</div>
                        <div class="chart-subtitle">Monthly sales performance</div>
                    </div>
                    <canvas id="salesChart" height="100"></canvas>
                </div>

                <div class="chart-card">
                    <div class="chart-header">
                        <div class="chart-title">Top Categories</div>
                        <div class="chart-subtitle">Sales by category</div>
                    </div>
                    <canvas id="categoriesChart" height="200"></canvas>
                </div>
            </div>

            <!-- Recent Orders Table -->
            <div class="table-card">
                <div class="table-header">
                    <div class="table-title">Recent Orders</div>
                    <div class="table-subtitle">Latest customer orders and their status</div>
                </div>
                <table class="data-table">
                    <thead>
                        <tr>
                            <th>Order ID</th>
                            <th>Customer</th>
                            <th>Product</th>
                            <th>Amount</th>
                            <th>Status</th>
                            <th>Date</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <tr>
                            <td>#ORD-001</td>
                            <td>John Smith</td>
                            <td>Smartphone</td>
                            <td>$699.99</td>
                            <td><span class="status-badge status-success">Delivered</span></td>
                            <td>Sept 10, 2025</td>
                            <td>
                                <a href="#" class="btn btn-secondary">View</a>
                            </td>
                        </tr>
                        <tr>
                            <td>#ORD-002</td>
                            <td>Sarah Johnson</td>
                            <td>Laptop</td>
                            <td>$1,299.99</td>
                            <td><span class="status-badge status-warning">Processing</span></td>
                            <td>Sept 09, 2025</td>
                            <td>
                                <a href="#" class="btn btn-secondary">View</a>
                            </td>
                        </tr>
                        <tr>
                            <td>#ORD-003</td>
                            <td>Mike Wilson</td>
                            <td>Headphones</td>
                            <td>$199.99</td>
                            <td><span class="status-badge status-danger">Cancelled</span></td>
                            <td>Sept 08, 2025</td>
                            <td>
                                <a href="#" class="btn btn-secondary">View</a>
                            </td>
                        </tr>
                    </tbody>
                </table>
            </div>
        </div>
    </div>

    <script>
        // Sales Chart
        const salesCtx = document.getElementById('salesChart').getContext('2d');
        new Chart(salesCtx, {
            type: 'line',
            data: {
                labels: ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep'],
                datasets: [{
                    label: 'Sales',
                    data: [12000, 19000, 15000, 25000, 22000, 30000, 28000, 35000, 32000],
                    borderColor: 'rgb(139, 92, 246)',
                    backgroundColor: 'rgba(139, 92, 246, 0.1)',
                    borderWidth: 3,
                    fill: true,
                    tension: 0.4
                }]
            },
            options: {
                responsive: true,
                plugins: {
                    legend: {
                        display: false
                    }
                },
                scales: {
                    y: {
                        beginAtZero: true
                    }
                }
            }
        });

        // Categories Chart
        const categoriesCtx = document.getElementById('categoriesChart').getContext('2d');
        new Chart(categoriesCtx, {
            type: 'doughnut',
            data: {
                labels: ['Electronics', 'Fashion', 'Home', 'Sports', 'Books'],
                datasets: [{
                    data: [30, 25, 20, 15, 10],
                    backgroundColor: [
                        'rgb(139, 92, 246)',
                        'rgb(99, 102, 241)',
                        'rgb(168, 85, 247)',
                        'rgb(129, 140, 248)',
                        'rgb(196, 181, 253)'
                    ],
                    borderWidth: 0
                }]
            },
            options: {
                responsive: true,
                plugins: {
                    legend: {
                        position: 'bottom'
                    }
                }
            }
        });
    </script>
</body>
</html>
