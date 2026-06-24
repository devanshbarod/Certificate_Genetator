<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Certificate Generator - Admin Panel</title>
    <link rel="stylesheet" href="adminhome.css">
</head>
<style>
    /* All Users*/

            @import url('https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600&display=swap');

            :root {
                --light-grey: #f0f2f5;
                --medium-grey: #dcdde1;
                --dark-blue: #2c3e50;
                --blue: #3498db;
                --blue-hover: #2980b9;
                --red: #e74c3c;
                --red-hover: #c0392b;
                --box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
            }


            .container2 {
                width: 100%;
                max-width: 1500px;
                background-color: #fff;
                border-radius: 12px;
                box-shadow: var(--box-shadow);
                padding: 1.5rem;
                box-sizing: border-box;

            }

            .header2 {
                display: grid;
                grid-template-columns: repeat(11, 1fr);
                gap: 10px;
                padding: 1rem 0;
                font-weight: 600;
                color: var(--dark-blue);
                border-bottom: 2px solid var(--medium-grey);
                font-size: 0.9rem;

            }

            .user-row {
                display: grid;
                grid-template-columns: repeat(11, 1fr);
                gap: 10px;
                align-items: center;
                padding: 1rem 0;
                border-bottom: 1px solid var(--medium-grey);
                font-size: 1rem;
                color: #555;
                transition: background-color 0.3s ease;
            }

            .user-row:hover {
                background-color: rgba(0, 0, 0, 0.03);
            }

            .user-row:last-child {
                border-bottom: none;
            }

            .cell, .header > div {
                text-align: left;
                overflow: hidden;
                text-overflow: ellipsis;
                white-space: nowrap;
            }

            .button-group {
                display: flex;
                gap: 8px;
                justify-content: center;
            }

            .button {
                padding: 8px 16px;
                border-radius: 8px;
                font-weight: 500;
                cursor: pointer;
                border: none;
                transition: all 0.3s ease;
                box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
            }

            .update-btn {
                background-color: var(--blue);
                color: white;
            }

            .update-btn:hover {
                background-color: var(--blue-hover);
                transform: translateY(-2px);
            }

            .delete-btn {
                background-color: var(--red);
                color: white;
            }

            .delete-btn:hover {
                background-color: var(--red-hover);
                transform: translateY(-2px);
            }
            .header, .user-row {
    		    display: grid;
    		    grid-template-columns: 0.8fr 0.8fr 1.5fr 1fr 0.8fr 0.8fr 1.2fr 1fr 1fr 1fr 0.2fr;
    		    gap: 10px;
    		    padding: 1rem 0;
    		}
    /* All Users end*/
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


                <div class="home-content">
            <div class="overview-boxes">
           			<div class="newbtn">
            <a href="#">Add User</a><br><br><br>
        </div>

        <div class="container2">
            <div class="header2">
                <div>ID</div>
                <div>Username</div>
                <div>Name</div>
                <div>Email</div>
                <div>Mobile</div>
                <div>DoB</div>
                <div>Address</div>
                <div>Password</div>
                <div>Button</div>
                <div>Button</div>

            </div>

            <c:forEach items="${users}" var="p">
            <div class="user-row">
                <div class="cell">${p.id}</div>
                <div class="cell">${p.username}</div>
                <div class="cell">${p.name}</div>
                <div class="cell">${p.email}</div>
                <div class="cell">${p.mobile}</div>
                <div class="cell">${p.dob}</div>
                <div class="cell">${p.address}</div>
                <div class="cell">${p.password}</div>
                <div class="button-group">
                    <a class="button update-btn" href="admincertificate?id=${p.id}">CertificateGenerate</a>
                </div>
                <div class="button-group">
                    <a class="button update-btn" href="updateUser?id=${p.id}">Update</a>
                </div>
                <div class="button-group">
                    <a class="button delete-btn" href="deleteUser/${p.id}">Delete</a>
                </div>
                <div class="cell"></div>
            </div>
        </c:forEach>
        </div>
         </div>
    </div>
     </div>
</body>
</html>