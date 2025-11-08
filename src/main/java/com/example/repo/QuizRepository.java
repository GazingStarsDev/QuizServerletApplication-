package com.example.repo;

import com.example.model.*;
import java.util.*;

public class QuizRepository {
    private static final Map<String, List<Question>> QUESTIONS = new HashMap<>();
    private static final List<Quiz> QUIZZES = new ArrayList<>();

    static {
        QUIZZES.add(new Quiz("java_basics", "Основы Java",
                "10 вопросов, по 20 секунд на вопрос", 10, 20));
        QUIZZES.add(new Quiz("net_tcp_udp", "Сети: TCP/UDP",
                "8 вопросов, по 25 секунд", 8, 25));
        QUIZZES.add(new Quiz("linux_basics", "Linux Basics",
                "6 вопросов, по 30 секунд", 6, 30));

        // --- java_basics (смешаем OPEN/SINGLE)
        QUESTIONS.put("java_basics", Arrays.asList(
                new Question("q1","Что такое JVM?", QType.OPEN, List.of(), List.of()),
                new Question("q2","Разница между JDK и JRE?", QType.OPEN, List.of(), List.of()),
                new Question("q3","Что делает ключевое слово 'final'?", QType.SINGLE,
                        List.of("Запрещает наследование класса",
                                "Делает переменную неизменяемой",
                                "Запрещает переопределение метода",
                                "Всё перечисленное может быть верно в зависимости от контекста"),
                        List.of(3)),
                new Question("q4","Что такое garbage collector?", QType.OPEN, List.of(), List.of()),
                new Question("q5","Интерфейс vs абстрактный класс?", QType.OPEN, List.of(), List.of()),
                new Question("q6","Что такое record (Java 16+)?", QType.SINGLE,
                        List.of("Класс-потомок Object без полей",
                                "Специальный тип для неизменяемых данных с автогенерацией equals/hashCode/toString",
                                "Тип перечисления",
                                "Синтаксический сахар над enum"),
                        List.of(1)),
                new Question("q7","Что такое immutable объект?", QType.OPEN, List.of(), List.of()),
                new Question("q8","Что такое Exception?", QType.SINGLE,
                        List.of("Механизм логирования",
                                "Механизм обработки ошибок/исключительных ситуаций",
                                "Тип коллекции",
                                "Ключевое слово Java"),
                        List.of(1)),
                new Question("q9","Что такое package?", QType.OPEN, List.of(), List.of()),
                new Question("q10","Что делает 'private'?", QType.SINGLE,
                        List.of("Делает метод доступным везде",
                                "Делает метод доступным только в пакете",
                                "Делает член доступным только внутри класса",
                                "Делает член доступным в наследниках"),
                        List.of(2))
        ));

        // --- net_tcp_udp (добавим MULTI)
        QUESTIONS.put("net_tcp_udp", Arrays.asList(
                new Question("q1","Чем TCP отличается от UDP?", QType.OPEN, List.of(), List.of()),
                new Question("q2","Трёхстороннее рукопожатие относится к…", QType.SINGLE,
                        List.of("UDP","TCP","ICMP","ARP"), List.of(1)),
                new Question("q3","Что такое порт?", QType.OPEN, List.of(), List.of()),
                new Question("q4","Что такое MTU?", QType.SINGLE,
                        List.of("Макс. размер IP-пакета на канальном уровне",
                                "Макс. размер L2 кадра",
                                "Макс. размер полезной нагрузки TCP",
                                "TTL DNS записи"),
                        List.of(0)),
                new Question("q5","Где требуется установление соединения?", QType.SINGLE,
                        List.of("UDP","TCP"), List.of(1)),
                new Question("q6","Выберите корректные утверждения про UDP", QType.MULTI,
                        List.of("Надёжен и гарантирует доставку",
                                "Без установления соединения",
                                "Требует подтверждений ACK",
                                "Подходит для стриминга/VoIP"),
                        List.of(1,3)),
                new Question("q7","Роль IP и маски подсети?", QType.OPEN, List.of(), List.of()),
                new Question("q8","TTL — это…", QType.SINGLE,
                        List.of("Время жизни пакета",
                                "Тип нагрузки TCP",
                                "Маркер мультикаста",
                                "Размер окна"),
                        List.of(0))
        ));

        // --- linux_basics
        QUESTIONS.put("linux_basics", Arrays.asList(
                new Question("q1","Что такое shell?", QType.OPEN, List.of(), List.of()),
                new Question("q2","Что делает команда ls?", QType.OPEN, List.of(), List.of()),
                new Question("q3","Как посмотреть текущий каталог?", QType.SINGLE,
                        List.of("dir","pwd","whoami","whereami"), List.of(1)),
                new Question("q4","Что такое права доступа (rwx)?", QType.OPEN, List.of(), List.of()),
                new Question("q5","stdout/stderr — это…", QType.SINGLE,
                        List.of("Права пользователя",
                                "Стандартные потоки вывода/ошибок",
                                "Системные демоны",
                                "Команды оболочки"),
                        List.of(1)),
                new Question("q6","Что такое пакетный менеджер?", QType.OPEN, List.of(), List.of())
        ));
    }

    public static List<Quiz> findAllQuizzes() { return QUIZZES; }
    public static Optional<Quiz> findQuiz(String id) {
        return QUIZZES.stream().filter(q -> q.getId().equals(id)).findFirst();
    }
    public static List<Question> findQuestions(String id) {
        return QUESTIONS.getOrDefault(id, Collections.emptyList());
    }
}