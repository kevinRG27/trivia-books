import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:trivia_books/data/catalog_repository.dart';
import 'package:trivia_books/data/score_store.dart';
import 'package:trivia_books/game/scoring.dart';
import 'package:trivia_books/models/catalog.dart';
import 'package:trivia_books/screens/result_screen.dart';
import 'package:trivia_books/theme.dart';
import 'package:trivia_books/widgets/scene_backdrop.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({
    super.key,
    required this.author,
    required this.book,
    required this.repository,
    required this.scoreStore,
  });

  final Author author;
  final Book book;
  final CatalogRepository repository;
  final ScoreStore scoreStore;

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  static const _totalMs = kQuestionSeconds * 1000;

  late final List<ShuffledQuestion> _round;
  late final DateTime _startedAt;
  final _completeController = TextEditingController();
  Timer? _timer;
  int _index = 0;
  int _score = 0;
  int _streak = 0;
  int _correctCount = 0;
  int _remainingMs = _totalMs;
  final Set<int> _selected = <int>{};
  bool _locked = false;
  bool? _wasCorrect;

  @override
  void initState() {
    super.initState();
    _round = widget.repository.buildRound(widget.book);
    _startedAt = DateTime.now();
    _startTimer();
  }

  @override
  void dispose() {
    _timer?.cancel();
    _completeController.dispose();
    super.dispose();
  }

  ShuffledQuestion get _current => _round[_index];

  void _startTimer() {
    _timer?.cancel();
    _remainingMs = _totalMs;
    _timer = Timer.periodic(const Duration(milliseconds: 100), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }
      setState(() {
        _remainingMs -= 100;
        if (_remainingMs <= 0) {
          _remainingMs = 0;
          timer.cancel();
          _submit(timeout: true);
        }
      });
    });
  }

  bool _evaluate({required bool timeout}) {
    if (timeout) {
      return false;
    }
    final current = _current;
    switch (current.question.type) {
      case QuestionType.complete:
        final given = normalizeAnswer(_completeController.text);
        return current.question.acceptedAnswers
            .map(normalizeAnswer)
            .contains(given);
      case QuestionType.multi:
        return _selected.length == current.correctIndexes.length &&
            _selected.containsAll(current.correctIndexes);
      case QuestionType.boolean:
      case QuestionType.multiple:
        return _selected.length == 1 &&
            current.correctIndexes.contains(_selected.first);
    }
  }

  Future<void> _submit({bool timeout = false}) async {
    if (_locked) {
      return;
    }
    _timer?.cancel();
    final correct = _evaluate(timeout: timeout);
    final nextStreak = correct ? _streak + 1 : 0;
    final gained = scoreForAnswer(
      correct: correct,
      remainingMs: _remainingMs,
      totalMs: _totalMs,
      streakAfterAnswer: nextStreak,
    );
    setState(() {
      _locked = true;
      _wasCorrect = correct;
      _streak = nextStreak;
      _score += gained;
      if (correct) {
        _correctCount += 1;
      }
    });
    await Future<void>.delayed(const Duration(milliseconds: 900));
    if (!mounted) {
      return;
    }
    if (_index + 1 >= _round.length) {
      final best = await widget.scoreStore.saveIfBest(widget.book.id, _score);
      if (!mounted) {
        return;
      }
      Navigator.of(context).pushReplacement(
        MaterialPageRoute<void>(
          builder: (_) => ResultScreen(
            author: widget.author,
            book: widget.book,
            score: _score,
            correctCount: _correctCount,
            totalQuestions: _round.length,
            bestScore: best,
            elapsed: DateTime.now().difference(_startedAt),
          ),
        ),
      );
      return;
    }
    setState(() {
      _index += 1;
      _selected.clear();
      _completeController.clear();
      _locked = false;
      _wasCorrect = null;
    });
    _startTimer();
  }

  @override
  Widget build(BuildContext context) {
    final current = _current;
    final progress = _remainingMs / _totalMs;
    return SceneBackdrop(
      asset: widget.book.background,
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(title: Text('${_index + 1} / ${_round.length}')),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(99),
                child: LinearProgressIndicator(
                  value: progress,
                  minHeight: 8,
                  color: progress < 0.3 ? TriviaColors.danger : TriviaColors.cyan,
                  backgroundColor: Colors.white12,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                'PUNTOS $_score   ·   RACHA $_streak   ·   ${_typeLabel(current.question.type)}',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: TriviaColors.mist,
                  letterSpacing: 1.1,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 16),
              GlassPanel(
                child: Text(
                  current.question.prompt,
                  style: const TextStyle(
                    color: TriviaColors.ice,
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    height: 1.3,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Expanded(child: _buildAnswers(current)),
              if (_wasCorrect != null)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Text(
                    _wasCorrect! ? 'Correcto' : 'Incorrecto',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: _wasCorrect! ? TriviaColors.success : TriviaColors.danger,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              if (_needsConfirm(current.question.type))
                FilledButton(
                  onPressed: _locked ? null : () => _submit(),
                  child: const Text('CONFIRMAR'),
                ),
            ],
          ),
        ),
      ),
    );
  }

  bool _needsConfirm(QuestionType type) {
    return type == QuestionType.complete || type == QuestionType.multi;
  }

  String _typeLabel(QuestionType type) {
    return switch (type) {
      QuestionType.boolean => 'VERDADERO / FALSO',
      QuestionType.complete => 'COMPLETAR',
      QuestionType.multi => 'VARIAS CORRECTAS',
      QuestionType.multiple => 'OPCIÓN MÚLTIPLE',
    };
  }

  Widget _buildAnswers(ShuffledQuestion current) {
    switch (current.question.type) {
      case QuestionType.complete:
        return Align(
          alignment: Alignment.topCenter,
          child: GlassPanel(
            child: TextField(
              controller: _completeController,
              enabled: !_locked,
              style: const TextStyle(color: TriviaColors.ice, fontSize: 18),
              decoration: const InputDecoration(
                hintText: 'Escribe la palabra o frase',
                hintStyle: TextStyle(color: TriviaColors.mist),
                border: InputBorder.none,
              ),
              onSubmitted: (_) => _submit(),
            ),
          ),
        );
      case QuestionType.boolean:
        return Row(
          children: [
            for (var i = 0; i < current.options.length; i++) ...[
              if (i > 0) const SizedBox(width: 12),
              Expanded(
                child: _AnswerTile(
                  label: current.options[i],
                  selected: _selected.contains(i),
                  locked: _locked,
                  correct: current.correctIndexes.contains(i),
                  accent: i == 0 ? TriviaColors.cyan : TriviaColors.magenta,
                  onTap: () {
                    setState(() {
                      _selected
                        ..clear()
                        ..add(i);
                    });
                    _submit();
                  },
                ),
              ),
            ],
          ],
        );
      case QuestionType.multiple:
      case QuestionType.multi:
        return ListView.separated(
          itemCount: current.options.length,
          separatorBuilder: (_, _) => const SizedBox(height: 10),
          itemBuilder: (context, index) {
            return _AnswerTile(
              label: current.options[index],
              selected: _selected.contains(index),
              locked: _locked,
              correct: current.correctIndexes.contains(index),
              accent: TriviaColors.violet,
              onTap: () {
                if (current.question.type == QuestionType.multiple) {
                  setState(() {
                    _selected
                      ..clear()
                      ..add(index);
                  });
                  _submit();
                } else {
                  setState(() {
                    if (_selected.contains(index)) {
                      _selected.remove(index);
                    } else {
                      _selected.add(index);
                    }
                  });
                }
              },
            );
          },
        );
    }
  }
}

class _AnswerTile extends StatelessWidget {
  const _AnswerTile({
    required this.label,
    required this.selected,
    required this.locked,
    required this.correct,
    required this.accent,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final bool locked;
  final bool correct;
  final Color accent;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    Color border = selected ? accent : Colors.white24;
    if (locked && correct) {
      border = TriviaColors.success;
    } else if (locked && selected && !correct) {
      border = TriviaColors.danger;
    }
    return GlassPanel(
      borderColor: border,
      onTap: locked ? null : onTap,
      child: Text(
        label,
        textAlign: TextAlign.center,
        style: const TextStyle(
          color: TriviaColors.ice,
          fontWeight: FontWeight.w700,
          fontSize: 16,
        ),
      ),
    );
  }
}
