
<%@ page import="java.util.Date" %>

<%!
    double calculateGST(double amount) {
        return amount * 0.05;
    }
%>

<%
    String operator = request.getParameter("operator");
    String validity = request.getParameter("validity");
    String data = request.getParameter("data");

    double amount = Double.parseDouble(
        request.getParameter("amount"));

    double gst = calculateGST(amount);
    double total = amount + gst;
%>

<html>
<head>
    <title>Recharge Bill</title>
</head>
<body>

<h2>Mobile Recharge Bill</h2>

<table border="1" cellpadding="10">

<tr>
    <td>Operator</td>
    <td><%= operator %></td>
</tr>

<tr>
    <td>Amount</td>
    <td>Rs. <%= amount %></td>
</tr>

<tr>
    <td>Validity</td>
    <td><%= validity %></td>
</tr>

<tr>
    <td>Data</td>
    <td><%= data %></td>
</tr>

<tr>
    <td>GST (5%)</td>
    <td>Rs. <%= gst %></td>
</tr>

<tr>
    <td>Total</td>
    <td>Rs. <%= total %></td>
</tr>

</table>

<hr>

<p>
Student: YOUR REGISTER NUMBER |
Server Time: <%= new Date() %>
</p>

</body>
</html>
