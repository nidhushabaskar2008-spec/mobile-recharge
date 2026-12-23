
<%@ page import="in.kce.wad.model.MobileRecharge" %>
<%@ page import="in.kce.wad.dao.MobileRechargeDAO" %>

<%
    String operator = request.getParameter("operator");
    String amountText = request.getParameter("amount");
    String validity = request.getParameter("validity");
    String data = request.getParameter("data");

    try {
        double amount = Double.parseDouble(amountText);

        MobileRecharge recharge = new MobileRecharge();

        recharge.setOperator(operator);
        recharge.setAmount(amount);
        recharge.setValidity(validity);
        recharge.setData(data);

        MobileRechargeDAO dao = new MobileRechargeDAO();
        dao.insertRecharge(recharge);
%>

<!DOCTYPE html>
<html>
<head>
    <title>Recharge Result</title>
</head>
<body>

    <h2>Mobile Recharge Record Saved!</h2>

    <p>Operator: <%= operator %></p>
    <p>Amount: Rs. <%= amountText %></p>
    <p>Validity: <%= validity %></p>
    <p>Data: <%= data %></p>

    <a href="list.jsp">View All Recharge Records</a>
    <br><br>
    <a href="add.html">Add Another Recharge</a>

    <footer>
        <p>Register Number: YOUR REGISTER NUMBER</p>
        <p>Server Time: <%= new java.util.Date() %></p>
    </footer>

</body>
</html>

<%
    } catch (Exception e) {
%>
    <h2>Recharge could not be processed.</h2>
    <p>Please check the entered details and database connection.</p>
    <a href="add.html">Go Back</a>
<%
        e.printStackTrace();
    }
%>


