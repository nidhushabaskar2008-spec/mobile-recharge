
<html>
<head>
    <title>Mobile Recharge Home</title>
</head>
<body>

<h2>Mobile Recharge Home Page</h2>

<p>Option Used: Session</p>

<%
    if (session.getAttribute("username") != null) {
%>

    <h3>Welcome, ${sessionScope.username}!</h3>

    <p>Favourite Operator:
       ${sessionScope.operator}</p>

<%
    } else {
%>

    <h3>Hello, Guest!</h3>

    <a href="login.html">Login Here</a>

<%
    }
%>

<hr>

<p>
Student: YOUR REGISTER NUMBER |
Server Time: <%= new java.util.Date() %>
</p>

</body>
</html>
