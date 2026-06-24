<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.cart.CertGenetator.Entity.Registration" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Certificate Generator - Admin Panel</title>
    <link rel="stylesheet" href="adminhome.css">
</head>
<body>

<div class="dashboard">
    <!-- Sidebar -->
    <aside class="sidebar">
        <h2>Admin Panel</h2>
        <ul>
            <a href="Adminhome.jsp"><li>Dashboard</li></a>
            <a href="CertifcateGenerate.jsp"><li>Certificate Generator</li></a>
            <a href="showuser"><li>Users</li></a>
            <li>Settings</li>
        </ul>
    </aside>

    <!-- Main Content -->
    <main class="content">
        <h1>Certificate Generator</h1>

        <div class="panel">
            <!-- Form Section -->
            <div class="form-section">
            <%
                Registration user = (Registration) session.getAttribute("admincertificate");
                if (user != null) {
            %>

                <h3>Certificate Details</h3>
                <form action="generate" method="post">

                <label>UserName</label>
                <input type="text" name="username"  value="<%=user.getUsername()%>">

                <label>Student Name</label>
                <input type="text" name="name"  value="<%=user.getName()%>" placeholder="Enter name">

                <label>Course Name</label>
                <input type="text" name="course" placeholder="Enter course">

                <label>Course Grade</label>
                <input type="text" name="grade" placeholder="Enter Grade">

                <label>Duration</label>
                <input type="text" name="duration" placeholder="Enter Duration">

                <label>Date</label>
                <input type="date" name="date">

                <label>Certificate No.</label>
                <input type="text" name="certificateNo" placeholder="Certificate No.">

                <button>Generate Certificate</button>
                </form>
            </div>
            <%
                } else {
                    out.print("No User found");
                }
            %>

        </div>
    </main>
</div>

</body>
</html>
