package com.example.web;

import com.example.repo.QuizRepository;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/quiz")
public class QuizPageServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        String quizId = req.getParameter("quizId");
        var quiz = QuizRepository.findQuiz(quizId).orElse(null);
        req.setAttribute("quizId", quizId);
        req.setAttribute("pageTitle", quiz != null ? quiz.getTitle() : "Квиз");
        req.setAttribute("timePerQ", quiz != null ? quiz.getTimePerQuestionSec() : 20);
        req.setAttribute("maxCount", quiz != null ? quiz.getQuestionCount() : 10);
        req.setAttribute("contentPage","/WEB-INF/views/quiz-content.jsp");
        try {
            req.getRequestDispatcher("/WEB-INF/views/layout.jsp").forward(req, resp);
        } catch (Exception e) { throw new IOException(e); }
    }
}