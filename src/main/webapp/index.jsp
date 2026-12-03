<%@ page import="com.tictactoe.Sign" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Tic-Tac-Toe</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/static/main.css">
    <%@ taglib prefix="c" uri="jakarta.tags.core" %>
</head>
<body>

<h1>Tic-Tac-Toe</h1>

<table>
    <tr>
        <td class="${data.get(0)}" onclick="window.location='${pageContext.request.contextPath}/logic?click=0'">${data.get(0).getSign()}</td>
        <td class="${data.get(1)}" onclick="window.location='${pageContext.request.contextPath}/logic?click=1'">${data.get(1).getSign()}</td>
        <td class="${data.get(2)}" onclick="window.location='${pageContext.request.contextPath}/logic?click=2'">${data.get(2).getSign()}</td>
    </tr>
    <tr>
        <td class="${data.get(3)}" onclick="window.location='${pageContext.request.contextPath}/logic?click=3'">${data.get(3).getSign()}</td>
        <td class="${data.get(4)}" onclick="window.location='${pageContext.request.contextPath}/logic?click=4'">${data.get(4).getSign()}</td>
        <td class="${data.get(5)}" onclick="window.location='${pageContext.request.contextPath}/logic?click=5'">${data.get(5).getSign()}</td>
    </tr>
    <tr>
        <td class="${data.get(6)}" onclick="window.location='${pageContext.request.contextPath}/logic?click=6'">${data.get(6).getSign()}</td>
        <td class="${data.get(7)}" onclick="window.location='${pageContext.request.contextPath}/logic?click=7'">${data.get(7).getSign()}</td>
        <td class="${data.get(8)}" onclick="window.location='${pageContext.request.contextPath}/logic?click=8'">${data.get(8).getSign()}</td>
    </tr>
</table>

<hr>
<c:set var="CROSSES" value="<%=Sign.CROSS%>"/>
<c:set var="NOUGHTS" value="<%=Sign.NOUGHT%>"/>

<c:if test="${winner == CROSSES}">
    <h1>CROSSES WIN!</h1>
    <button onclick="restart()">Start again</button>
</c:if>
<c:if test="${winner == NOUGHTS}">
    <h1>NOUGHTS WIN!</h1>
    <button onclick="restart()">Start again</button>
</c:if>
<c:if test="${draw}">
        <h1>IT'S A DRAW!</h1>
        <br>
        <button onclick="restart()">Start again</button>
</c:if>

<script>
    function restart() {
        window.location = '${pageContext.request.contextPath}/restart';
    }
</script>

</body>
</html>