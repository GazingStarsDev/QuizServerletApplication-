package com.example.model;


import java.util.List;

public class Question {
    private final String id;
    private final String text;
    private final QType type;
    private final List<String> options;
    private final List<Integer> correct;

    public Question(String id, String text, QType type, List<String> options, List<Integer> correct) {
        this.id = id;
        this.text = text;
        this.type = type;
        this.options = options;
        this.correct = correct;
    }
    public String getId() { return id; }
    public String getText() { return text; }
    public QType getType() { return type; }
    public List<String> getOptions() { return options; }
    public List<Integer> getCorrect() { return correct; }
}
