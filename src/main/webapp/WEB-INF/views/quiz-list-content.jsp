<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<h2 class="mb-4">Выберите квиз</h2>

<div class="row g-3">
  <c:forEach var="q" items="${quizzes}">
    <div class="col-12 col-sm-6 col-lg-4">
      <div class="card h-100 shadow-sm">
        <div class="card-body">
          <h5 class="card-title">${q.title}</h5>
          <p class="card-text text-muted">${q.subtitle}</p>
          <a class="stretched-link"
             href="${pageContext.request.contextPath}/quiz?quizId=${q.id}"></a>
        </div>
      </div>
    </div>
  </c:forEach>
</div>