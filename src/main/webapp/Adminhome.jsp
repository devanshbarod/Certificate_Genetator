<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Certificate Generator - Admin Panel</title>
    <link rel="stylesheet" href="adminhome.css">
</head>
<style>


    .dashboard2 {
        display: flex;
        gap: 25px;

        padding: 40px;

    }

    .card {
        background: #ffffff;
        width: 220px;
        padding: 20px;
        border-radius: 12px;
        box-shadow: 0 5px 15px rgba(0,0,0,0.08);
    }

    .title {
        font-size: 15px;
        color: #333;
        margin-bottom: 10px;
    }

    .card h1 {
        font-size: 36px;
        color: #000;
        margin-bottom: 12px;
    }

    .status {
        font-size: 14px;
        color: #2ecc71;
        display: flex;
        align-items: center;
        gap: 6px;
    }

    .icon {
        background: #2ecc71;
        color: #fff;
        width: 18px;
        height: 18px;
        display: flex;
        align-items: center;
        justify-content: center;
        border-radius: 50%;
        font-size: 12px;
    }

</style>
<body>

    <div class="dashboard">
        <!-- Sidebar -->
        <aside class="sidebar">
            <h2>Admin Panel</h2>
            <ul>
                <a href="Adminhome.jsp"><li>Dashboard</li></a>
                <a href="CertifcateGenerate.jsp"><li>Certificate Generator</li></a>
                <a href="showuser"><li>Users</li></a>
                <a href="showcertificate"><li>Certificates</li></a>
                <li>Settings</li>
            </ul>
        </aside>
        <div class="dashboard2">
                <div class="card">
                    <p class="title">Total Users</p>
                    <h1>7</h1>
                    <p class="status">
                        <span class="icon">↑</span> Up to date
                    </p>
                </div>

                <div class="card">
                    <p class="title">Total Product</p>
                    <h1>16</h1>
                    <p class="status">
                        <span class="icon">↑</span> Up to date
                    </p>
                </div>

                <div class="card">
                    <p class="title">Total Admins</p>
                    <h1>3</h1>
                    <p class="status">
                        <span class="icon">↑</span> Up to date
                    </p>
                </div>
            </div>

    </div>



</body>
</html>