<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Certificate Preview</title>
    <style>
        .cert-container {
            text-align: center;
            margin-top: 20px;
        }
        .certificate-img {
            width: 80%;
            max-width: 800px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.3);
            border: 5px solid #fff;
        }
        .btn-download {
            margin-top: 20px;
            display: inline-block;
            padding: 10px 20px;
            background: #2c6e73;
            color: white;
            text-decoration: none;
            border-radius: 5px;
        }
    </style>
</head>
<body>

    <div class="cert-container">
        <h2>Congratulations! Your Certificate is Ready</h2>

        <img src="${pageContext.request.contextPath}${certPath}"
             alt="Certificate Preview"
             class="certificate-img">

        <br>
        <a href="${pageContext.request.contextPath}${certPath}"
           download="Certificate.png"
           class="btn-download">Download Image</a>

        <br>
        <a href="Adminhome.jsp">Create Another</a>
    </div>

</body>
</html>