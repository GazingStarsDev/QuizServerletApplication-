<%@ page contentType="text/html; charset=UTF-8" %>
<%
request.setAttribute("pageTitle", "Добро пожаловать");
request.setAttribute("contentPage", "/WEB-INF/views/welcome-content.jsp");
%>
<jsp:forward page="/WEB-INF/views/layout.jsp"/>