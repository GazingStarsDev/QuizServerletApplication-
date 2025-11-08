package com.example.model;

public class Quiz {
    private final String id;
    private final String title;
    private final String subtitle;
    private final int questionCount;
    private final int timePerQuestionSec;

    public Quiz(String id, String title, String subtitle, int questionCount, int timePerQuestionSec) {
        this.id = id;
        this.title = title;
        this.subtitle = subtitle;
        this.questionCount = questionCount;
        this.timePerQuestionSec = timePerQuestionSec;
    }
    public String getId() { return id; }
    public String getTitle() { return title; }
    public String getSubtitle() { return subtitle; }
    public int getQuestionCount() { return questionCount; }
    public int getTimePerQuestionSec() { return timePerQuestionSec; }
}
