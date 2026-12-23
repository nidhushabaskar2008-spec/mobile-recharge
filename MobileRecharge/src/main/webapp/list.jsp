
<%@ page import="java.util.List" %>
<%@ page import="in.kce.wad.model.MobileRecharge" %>
<%@ page import="in.kce.wad.dao.MobileRechargeDAO" %>

<%
    MobileRechargeDAO dao = new MobileRechargeDAO();

    List<MobileRecharge> records =
        dao.getAllRecharges();
%>

<html>
<head>
    <title>Recharge Records</title>
</head>
<body>

<h2>All Mobile Recharge Records</h2>

<table border="1" cellpadding="10">

<tr>
    <th>ID</th>
    <th>Operator</th>
    <th>Amount</th>
    <th>Validity</th>
    <th>Data</th>
</tr>

<%
    for (MobileRecharge r : records) {
%>

<tr>
    <td><%= r.getId() %></td>
    <td><%= r.getOperator() %></td>
    <td>Rs. <%= r.getAmount() %></td>
    <td><%= r.getValidity() %></td>
    <td><%= r.getData() %></td>
</tr>

<%
    }
%>

</table>

<br>

<a href="add.html">Add New Recharge</a>

<hr>

<p>
    Student: YOUR REGISTER NUMBER |
    Server Time: <%= new java.util.Date() %>
</p>

</body>
</html>
