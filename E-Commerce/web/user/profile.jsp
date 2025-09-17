<%-- 
    Document   : profile.jsp
    Created on : 10 Sept 2025, 10:34:00 am
    Author     : manas
--%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%--@page import="com.ecommerce.model.User" --%>
<%--
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }
--%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Profile - E-Commerce</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Inter', sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            padding: 20px;
        }

        .container {
            max-width: 800px;
            margin: 0 auto;
            background: white;
            border-radius: 20px;
            box-shadow: 0 20px 40px rgba(139, 92, 246, 0.2);
            overflow: hidden;
        }

        .profile-header {
            background: linear-gradient(135deg, #8b5cf6 0%, #6366f1 100%);
            padding: 40px 30px;
            text-align: center;
            position: relative;
        }

        .profile-avatar {
            width: 120px;
            height: 120px;
            border-radius: 50%;
            background: rgba(255, 255, 255, 0.2);
            border: 4px solid rgba(255, 255, 255, 0.3);
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 20px;
            font-size: 48px;
            color: white;
            backdrop-filter: blur(10px);
        }

        .profile-name {
            color: white;
            font-size: 28px;
            font-weight: 600;
            margin-bottom: 8px;
        }

        .profile-email {
            color: rgba(255, 255, 255, 0.8);
            font-size: 16px;
            margin-bottom: 20px;
        }

        .profile-stats {
            display: flex;
            justify-content: center;
            gap: 30px;
        }

        .stat-item {
            text-align: center;
        }

        .stat-number {
            color: white;
            font-size: 24px;
            font-weight: 700;
            display: block;
        }

        .stat-label {
            color: rgba(255, 255, 255, 0.8);
            font-size: 14px;
        }

        .profile-content {
            padding: 40px 30px;
        }

        .info-section {
            margin-bottom: 30px;
        }

        .section-title {
            color: #374151;
            font-size: 20px;
            font-weight: 600;
            margin-bottom: 20px;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .info-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 20px;
        }

        .info-item {
            background: #f8fafc;
            padding: 20px;
            border-radius: 12px;
            border-left: 4px solid transparent;
            background-image: linear-gradient(white, white), linear-gradient(135deg, #8b5cf6 0%, #6366f1 100%);
            background-origin: border-box;
            background-clip: content-box, border-box;
        }

        .info-label {
            color: #6b7280;
            font-size: 14px;
            font-weight: 500;
            margin-bottom: 8px;
        }

        .info-value {
            color: #111827;
            font-size: 16px;
            font-weight: 500;
        }

        .action-buttons {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 15px;
            margin-top: 30px;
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
            background: white;
            color: #6366f1;
            border: 2px solid #e5e7eb;
        }

        .btn-secondary:hover {
            border-color: #6366f1;
            transform: translateY(-2px);
        }

        .recent-activity {
            background: #f8fafc;
            border-radius: 12px;
            padding: 20px;
        }

        .activity-item {
            display: flex;
            align-items: center;
            gap: 15px;
            padding: 15px 0;
            border-bottom: 1px solid #e5e7eb;
        }

        .activity-item:last-child {
            border-bottom: none;
        }

        .activity-icon {
            width: 40px;
            height: 40px;
            border-radius: 50%;
            background: linear-gradient(135deg, #8b5cf6 0%, #6366f1 100%);
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-size: 14px;
        }

        .activity-text {
            flex: 1;
        }

        .activity-title {
            font-weight: 500;
            color: #111827;
            margin-bottom: 4px;
        }

        .activity-date {
            font-size: 12px;
            color: #6b7280;
        }

        .back-link {
            position: absolute;
            top: 20px;
            left: 20px;
            color: rgba(255, 255, 255, 0.8);
            text-decoration: none;
            font-size: 16px;
            transition: color 0.3s ease;
        }

        .back-link:hover {
            color: white;
        }

        @media (max-width: 768px) {
            .container {
                margin: 10px;
                border-radius: 15px;
            }

            .profile-header {
                padding: 30px 20px;
            }

            .profile-content {
                padding: 30px 20px;
            }

            .profile-stats {
                gap: 20px;
            }

            .info-grid {
                grid-template-columns: 1fr;
            }

            .action-buttons {
                grid-template-columns: 1fr;
            }
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="profile-header">
            <a href="../index.jsp" class="back-link">
                <i class="fas fa-arrow-left"></i> Back to Home
            </a>
            
            <div class="profile-avatar">
                <i class="fas fa-user"></i>
            </div>
            
            <div class="profile-name"><%--= user.getFullName() != null ? user.getFullName() : user.getUsername() --%></div>
            <div class="profile-email"><%--= user.getEmail() --%></div>
            
            <div class="profile-stats">
                <div class="stat-item">
                    <span class="stat-number">12</span>
                    <span class="stat-label">Orders</span>
                </div>
                <div class="stat-item">
                    <span class="stat-number">3</span>
                    <span class="stat-label">Wishlist</span>
                </div>
                <div class="stat-item">
                    <span class="stat-number">★ 4.8</span>
                    <span class="stat-label">Rating</span>
                </div>
            </div>
        </div>

        <div class="profile-content">
            <div class="info-section">
                <h2 class="section-title">
                    <i class="fas fa-user-circle"></i>
                    Personal Information
                </h2>
                <div class="info-grid">
                    <div class="info-item">
                        <div class="info-label">Full Name</div>
                        <div class="info-value"><%--= user.getFullName() != null ? user.getFullName() : "Not provided" --%></div>
                    </div>
                    <div class="info-item">
                        <div class="info-label">Username</div>
                        <div class="info-value"><%--= user.getUsername() --%></div>
                    </div>
                    <div class="info-item">
                        <div class="info-label">Email Address</div>
                        <div class="info-value"><%--= user.getEmail() --%></div>
                    </div>
                    <div class="info-item">
                        <div class="info-label">Phone Number</div>
                        <div class="info-value"><%--= user.getPhone() != null ? user.getPhone() : "Not provided" --%></div>
                    </div>
                    <div class="info-item">
                        <div class="info-label">Account Type</div>
                        <div class="info-value"><%--= user.getRole() --%></div>
                    </div>
                    <div class="info-item">
                        <div class="info-label">Member Since</div>
                        <div class="info-value">September 2025</div>
                    </div>
                </div>
            </div>

            <div class="info-section">
                <h2 class="section-title">
                    <i class="fas fa-clock"></i>
                    Recent Activity
                </h2>
                <div class="recent-activity">
                    <div class="activity-item">
                        <div class="activity-icon">
                            <i class="fas fa-shopping-cart"></i>
                        </div>
                        <div class="activity-text">
                            <div class="activity-title">Placed order #1234</div>
                            <div class="activity-date">2 hours ago</div>
                        </div>
                    </div>
                    <div class="activity-item">
                        <div class="activity-icon">
                            <i class="fas fa-heart"></i>
                        </div>
                        <div class="activity-text">
                            <div class="activity-title">Added item to wishlist</div>
                            <div class="activity-date">1 day ago</div>
                        </div>
                    </div>
                    <div class="activity-item">
                        <div class="activity-icon">
                            <i class="fas fa-user-edit"></i>
                        </div>
                        <div class="activity-text">
                            <div class="activity-title">Updated profile information</div>
                            <div class="activity-date">3 days ago</div>
                        </div>
                    </div>
                </div>
            </div>

            <div class="action-buttons">
                <a href="edit-profile.jsp" class="btn btn-primary">
                    <i class="fas fa-edit"></i> Edit Profile
                </a>
                <a href="order-history.jsp" class="btn btn-secondary">
                    <i class="fas fa-history"></i> Order History
                </a>
                <a href="change-password.jsp" class="btn btn-secondary">
                    <i class="fas fa-lock"></i> Change Password
                </a>
                <a href="addresses.jsp" class="btn btn-secondary">
                    <i class="fas fa-map-marker-alt"></i> Manage Addresses
                </a>
                <a href="../checkout.jsp" class="btn btn-secondary">
                    <i class="fas fa-shopping-cart"></i>  place order
                </a>
            </div>
        </div>
    </div>
</body>
</html>
