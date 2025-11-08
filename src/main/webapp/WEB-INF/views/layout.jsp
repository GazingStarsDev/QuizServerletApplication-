<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%
String title = (String) request.getAttribute("pageTitle");
if (title == null) title = "Quiz App";
String contentPage = (String) request.getAttribute("contentPage");
%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="ru">
<head>
  <meta charset="UTF-8">
  <title><%= title %></title>
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <!-- Bootstrap 5 -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
  <style>
    html, body {
      height: 100%;
    }
    body {
      display: flex;
      flex-direction: column;
    }
    main {
      flex: 1 0 auto;
    }
    footer {
      flex-shrink: 0;
    }
  </style>
</head>
<body class="bg-light">

<nav class="navbar navbar-expand-lg bg-white shadow-sm">
  <div class="container">
    <a class="navbar-brand fw-bold" href="${pageContext.request.contextPath}/welcome.jsp">QuizApp</a>
    <div class="ms-auto">
      <a class="btn btn-outline-primary" href="${pageContext.request.contextPath}/quizzes.jsp">Выбрать квиз</a>
    </div>
  </div>
</nav>

<main class="container py-4">
  <jsp:include page="<%= contentPage %>" />
</main>

<footer class="border-top py-3 bg-white">
  <div class="container small text-muted">
    © <%= java.time.Year.now() %> QuizApp
  </div>
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>