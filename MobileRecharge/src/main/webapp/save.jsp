
<%
    String username = request.getParameter("username");
    String operator = request.getParameter("operator");

    session.setAttribute("username", username);
    session.setAttribute("operator", operator);
%>

<html>
<head>
    <title>Saved Successfully</title>
</head>
<body>

    <h2>Details Saved Successfully!</h2>

    <p>Username: <%= username %></p>
    <p>Favourite Operator: <%= operator %></p>

    <a href="home.jsp">Go to Home Page</a>

    <hr>

    <p>
        Student: YOUR REGISTER NUMBER |
        Server Time: <%= new java.util.Date() %>
    </p>

</body>
</html>
