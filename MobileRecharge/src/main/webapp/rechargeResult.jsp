
<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html>
<head>
    <title>Mobile Recharge Result</title>
</head>
<body>

    <h2>Mobile Recharge Plan Details</h2>

    <p>Operator:
        <c:out value="${param.operator}"/>
    </p>

    <p>Validity:
        <c:out value="${param.validity}"/>
    </p>

    <p>Data:
        <c:out value="${param.data}"/>
    </p>

    <c:set var="total" value="0"/>

    <table border="1" cellpadding="10">
        <tr>
            <th>Plan No</th>
            <th>Amount</th>
            <th>Status</th>
        </tr>

        <c:forEach items="${paramValues.amount}" var="amt" varStatus="s">
            <tr>
                <td><c:out value="${s.count}"/></td>

                <td>Rs. <c:out value="${amt}"/></td>

                <td>
                    <c:if test="${amt >= 50}">
                        Valid Plan
                    </c:if>

                    <c:if test="${amt < 50}">
                        Low Amount
                    </c:if>
                </td>
            </tr>

            <c:set var="total" value="${total + amt}"/>
        </c:forEach>

    </table>

    <h3>Total Amount: Rs. <c:out value="${total}"/></h3>

    <h3>Average Amount: Rs. ${total / 3}</h3>

    <h3>Plan Category:</h3>

    <c:choose>
        <c:when test="${total / 3 >= 500}">
            Premium Recharge Plans
        </c:when>

        <c:when test="${total / 3 >= 200}">
            Standard Recharge Plans
        </c:when>

        <c:otherwise>
            Budget Recharge Plans
        </c:otherwise>
    </c:choose>

    <br><br>

    <a href="recharge.html">Back to Recharge Form</a>

    <footer>
        <hr>
        Register Number: 721225ITDA27
        <br>
        Server Time: <%= new java.util.Date() %>
    </footer>

</body>
</html>
