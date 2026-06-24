<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<%@ page import="com.cart.CertGenetator.Entity.Certificate" %>

<%
    Certificate user = (Certificate) session.getAttribute("usercertificate");
%>

<!DOCTYPE html>
<html>
<head>
    <title>User Certificate</title>
</head>
<body>

<h2>User Certificate</h2>

<%
                Certificate user2 = (Certificate) session.getAttribute("usercertificate");
                if (user2 != null) {
            %>

    <img src="<%= user2.getCertificateUrl() %>" width="800px" alt="Certificate">

    <br><br>

    <a href="${pageContext.request.contextPath}${certPath}"
               download="Certificate_<%= user2.getName() %>.png"
               class="btn-download">Download Image</a>

<%
                 } else {
                         out.print("No User found");
                 }
            %>
</body>
</html>
