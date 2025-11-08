package com.example.api;

import com.example.model.Question;
import com.example.model.Quiz;
import com.example.repo.QuizRepository;
import com.google.gson.Gson;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Optional;

@WebServlet("/api/quiz")
public class QuizApiServlet extends HttpServlet {
    private final Gson gson = new Gson();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        String quizId = req.getParameter("quizId");
        if (quizId == null || quizId.isBlank()) {
            resp.sendError(400, "quizId is required");
            return;
        }
        Optional<Quiz> quizOpt = QuizRepository.findQuiz(quizId);
        if (quizOpt.isEmpty()) {
            resp.sendError(404, "quiz not found");
            return;
        }
        List<Question> qs = QuizRepository.findQuestions(quizId);
        Map<String, Object> dto = new HashMap<>();
        dto.put("quiz", quizOpt.get());
        dto.put("questions", qs);

        resp.setContentType("application/json; charset=UTF-8");
        resp.getWriter().write(gson.toJson(dto));
    }
}