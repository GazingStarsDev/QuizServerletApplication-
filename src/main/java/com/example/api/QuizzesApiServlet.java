package com.example.api;

import com.example.repo.QuizRepository;
import com.example.model.Quiz;
import com.google.gson.Gson;

import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/api/quizzes")
public class QuizzesApiServlet extends HttpServlet {
    private final Gson gson = new Gson();
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        List<Quiz> quizzes = QuizRepository.findAllQuizzes();
        resp.setContentType("application/json; charset=UTF-8");
        resp.getWriter().write(gson.toJson(quizzes));
    }
}
