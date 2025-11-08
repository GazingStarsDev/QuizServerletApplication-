package com.example.web;

import com.example.repo.QuizRepository;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/quizzes")
public class QuizzesPageServlet extends HttpServlet {
    @Override protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        req.setAttribute("pageTitle","Выберите квиз");
        req.setAttribute("quizzes", QuizRepository.findAllQuizzes());
        req.setAttribute("contentPage","/WEB-INF/views/quiz-list-content.jsp");
        try {
            req.getRequestDispatcher("/WEB-INF/views/layout.jsp").forward(req, resp);
        } catch (Exception e) { throw new IOException(e); }
    }
}