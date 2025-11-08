<%@ page contentType="text/html; charset=UTF-8" %>
<%
String quizId = (String) request.getAttribute("quizId");
int timePerQ = (Integer) (request.getAttribute("timePerQ") != null ? request.getAttribute("timePerQ") : 20);
int maxCount = (Integer) (request.getAttribute("maxCount") != null ? request.getAttribute("maxCount") : 10);
%>

<div class="row justify-content-center">
  <div class="col-lg-8">
    <div class="bg-white p-4 rounded-4 shadow-sm">
      <div class="d-flex justify-content-between align-items-center mb-3">
        <h4 class="mb-0">Квиз: <span class="text-primary"><%= quizId %></span></h4>
        <span class="badge text-bg-secondary"><span id="qIndex">1</span>/<span id="qTotal">0</span></span>
      </div>

      <div class="mb-3">
        <div class="progress" role="progressbar" aria-label="Таймер вопроса" aria-valuemin="0" aria-valuemax="100">
          <div id="timeBar" class="progress-bar" style="width: 100%"></div>
        </div>
        <div class="small text-muted mt-1">Осталось: <span id="timeLeft"><%= timePerQ %></span> сек.</div>
      </div>

      <div class="card mb-3">
        <div class="card-body">
          <p id="questionText" class="lead mb-0">Вопрос</p>
        </div>
      </div>

      <div id="answerArea" class="mb-3"></div>

      <div class="d-flex gap-2">
        <button id="btnSkip" class="btn btn-outline-secondary">Пропустить</button>
        <button id="btnNext" class="btn btn-primary">Далее</button>
      </div>
    </div>

    <div id="finishCard" class="bg-white p-4 rounded-4 shadow-sm mt-3 d-none">
      <h4 class="mb-2">Готово!</h4>
      <p class="text-muted mb-1">Результат: <b id="scoreText"></b></p>
      <a class="btn btn-outline-primary" href="<%= request.getContextPath() %>/quizzes">Вернуться к списку квизов</a>
    </div>
  </div>
</div>

<script>
const quizId = "<%= quizId %>";
const timePerQuestionSecDefault = <%= timePerQ %>;
const maxQuestionsDefault = <%= maxCount %>;
const base = "<%= request.getContextPath() %>";

let QUESTIONS = [];
let idx = 0;
let timerId = null;
let timeLeft = timePerQuestionSecDefault;
let timePerQuestionSec = timePerQuestionSecDefault;
let MAX_QUESTIONS = maxQuestionsDefault;

const answers = []; // {questionId, type, given: [...], correct: [...], isCorrect}

const qIndexEl = document.getElementById("qIndex");
const qTotalEl = document.getElementById("qTotal");
const qTextEl  = document.getElementById("questionText");
const timeBar  = document.getElementById("timeBar");
const timeLeftEl = document.getElementById("timeLeft");
const answerArea = document.getElementById("answerArea");
const finishCard = document.getElementById("finishCard");
const scoreText = document.getElementById("scoreText");

(async function loadQuiz() {
  try {
    const res = await fetch(base + '/api/quiz?quizId=' + encodeURIComponent(quizId), {
      headers: { 'Accept': 'application/json' }
    });
    if (!res.ok) throw new Error('HTTP ' + res.status);
    const data = await res.json();
    QUESTIONS = data.questions || [];
    MAX_QUESTIONS = Math.min(QUESTIONS.length, data.quiz?.questionCount ?? maxQuestionsDefault);
    timePerQuestionSec = data.quiz?.timePerQuestionSec ?? timePerQuestionSecDefault;
    qTotalEl.textContent = MAX_QUESTIONS.toString();
    renderQuestion();
  } catch (e) {
    alert('Не удалось загрузить квиз');
    console.error(e);
  }
})();

function renderQuestion() {
  if (idx >= MAX_QUESTIONS) return finish();

  const q = QUESTIONS[idx];
  qTextEl.textContent = q.text;
  qIndexEl.textContent = (idx + 1).toString();
  answerArea.innerHTML = renderAnswerControls(q);
  resetTimer();
}

function renderAnswerControls(q) {
  if (q.type === 'OPEN') {
    return ''
      + '<label class="form-label">Ваш ответ:</label>'
      + '<textarea id="answerInput" class="form-control" rows="3" placeholder="Введите ответ..."></textarea>';
  }

  if (q.type === 'SINGLE') {
    return '<div class="list-group">'
      + q.options.map(function(opt, i) {
          return ''
            + '<label class="list-group-item d-flex gap-2">'
            +   '<input class="form-check-input me-1" type="radio" name="opt" value="' + i + '">'
            +   '<span>' + escapeHtml(opt) + '</span>'
            + '</label>';
        }).join('')
      + '</div>';
  }

  if (q.type === 'MULTI') {
    return '<div class="list-group">'
      + q.options.map(function(opt, i) {
          return ''
            + '<label class="list-group-item d-flex gap-2">'
            +   '<input class="form-check-input me-1" type="checkbox" name="opt" value="' + i + '">'
            +   '<span>' + escapeHtml(opt) + '</span>'
            + '</label>';
        }).join('')
      + '</div>';
  }

  return '<div class="text-danger">Неизвестный тип вопроса</div>';
}

function escapeHtml(s){
  return String(s).replace(/[&<>"']/g, m => ({
    '&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;',"'":'&#39;'
  }[m]));
}

function resetTimer() {
  if (timerId) clearInterval(timerId);
  timeLeft = timePerQuestionSec;
  timeLeftEl.textContent = timeLeft.toString();
  timeBar.style.width = "100%";
  timerId = setInterval(function() {
    timeLeft--;
    timeLeftEl.textContent = Math.max(timeLeft,0).toString();
    timeBar.style.width = Math.max(0, (timeLeft/timePerQuestionSec)*100) + "%";
    if (timeLeft <= 0) { clearInterval(timerId); autoNext(true); }
  }, 1000);
}

function readGivenAnswer(q){
  if (q.type === 'OPEN') {
    const t = document.getElementById('answerInput').value.trim();
    return t ? [t] : [];
  }
  if (q.type === 'SINGLE') {
    const r = document.querySelector('input[name="opt"]:checked');
    return r ? [Number(r.value)] : [];
  }
  if (q.type === 'MULTI') {
    return Array.from(document.querySelectorAll('input[name="opt"]:checked'))
                .map(x => Number(x.value));
  }
  return [];
}

function checkCorrect(q, given){
  if (q.type === 'OPEN') return {isCorrect: null, correct: []};
  const correct = q.correct || [];
  if (q.type === 'SINGLE') {
    return {isCorrect: (given.length===1 && correct.length===1 && given[0]===correct[0]), correct};
  }
  const a = new Set(given);
  const b = new Set(correct);
  if (a.size !== b.size) return {isCorrect: false, correct};
  for (const x of a) if (!b.has(x)) return {isCorrect: false, correct};
  return {isCorrect: true, correct};
}

function saveCurrentAnswer(skipped=false){
  const q = QUESTIONS[idx];
  const given = skipped ? [] : readGivenAnswer(q);
  const res = checkCorrect(q, given);
  answers[idx] = {
    questionId: q.id,
    type: q.type,
    given: given,
    correct: res.correct,
    isCorrect: res.isCorrect
  };
}

function autoNext(skipped=false){
  saveCurrentAnswer(skipped);
  idx++;
  (idx < MAX_QUESTIONS) ? renderQuestion() : finish();
}

function nextClick(){
  saveCurrentAnswer(false);
  idx++;
  (idx < MAX_QUESTIONS) ? renderQuestion() : finish();
}

function finish(){
  if (timerId) clearInterval(timerId);
  document.querySelector(".bg-white.p-4.rounded-4.shadow-sm").classList.add("d-none");
  finishCard.classList.remove("d-none");
  const graded = answers.filter(a => a.isCorrect !== null);
  const score = graded.filter(a => a.isCorrect === true).length;
  const total = graded.length;
  scoreText.textContent = score + " / " + total;
}
document.getElementById("btnNext").addEventListener("click", nextClick);
document.getElementById("btnSkip").addEventListener("click", function(){autoNext(true);});
</script>