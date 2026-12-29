import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:trivia_books/data/catalog_repository.dart';
import 'package:trivia_books/data/score_store.dart';
import 'package:trivia_books/data/sound_player.dart';
import 'package:trivia_books/game/quiz_mode.dart';
import 'package:trivia_books/game/scoring.dart';
import 'package:trivia_books/models/catalog.dart';
import 'package:trivia_books/screens/result_screen.dart';
import 'package:trivia_books/theme.dart';
import 'package:trivia_books/widgets/book_cover.dart';
import 'package:trivia_books/widgets/scene_backdrop.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({
    super.key,
    required this.author,
    required this.book,
    required this.repository,
    required this.scoreStore,
    required this.mode,
  });

  final Author author;
  final Book book;
  final CatalogRepository repository;
  final ScoreStore scoreStore;
  final QuizMode mode;

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> with WidgetsBindingObserver {
  late final int _totalMs = widget.mode.questionSeconds * 1000;

  late final List<ShuffledQuestion> _round;
  late final DateTime _startedAt;
  final _completeController = TextEditingController();
  Timer? _timer;
  int _index = 0;
  int _score = 0;
  int _streak = 0;
  int _correctCount = 0;
  late int _remainingMs = _totalMs;
  final Set<int> _selected = <int>{};
  bool _locked = false;
  bool _paused = false;
  bool? _wasCorrect;
  Duration _pausedTotal = Duration.zero;
  DateTime? _pauseStarted;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _round = widget.repository.buildRound(widget.book);
    _startedAt = DateTime.now();
    _runTimer();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _timer?.cancel();
    _completeController.dispose();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state != AppLifecycleState.resumed) {
      _pause();
    }
  }

  ShuffledQuestion get _current => _round[_index];

  void _runTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(milliseconds: 100), (timer) {
      if (!mounted || _paused) {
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

  void _pause() {
    if (_paused || _locked) {
      return;
    }
    _timer?.cancel();
    _pauseStarted = DateTime.now();
    setState(() => _paused = true);
  }

  void _resume() {
    if (!_paused) {
      return;
    }
    if (_pauseStarted != null) {
      _pausedTotal += DateTime.now().difference(_pauseStarted!);
      _pauseStarted = null;
    }
    setState(() => _paused = false);
    _runTimer();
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
    if (_locked || _paused) {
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
      multiplier: widget.mode.scoreMultiplier,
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
    unawaited(SoundPlayer.play(correct ? 'correct' : 'wrong'));
    await Future<void>.delayed(const Duration(milliseconds: 900));
    if (!mounted) {
      return;
    }
    if (_index + 1 >= _round.length) {
      final perfect = _correctCount == _round.length;
      unawaited(SoundPlayer.play(perfect ? 'perfect' : 'finish'));
      final best = await widget.scoreStore.saveIfBest(
        widget.mode.scoreKey(widget.book.id),
        _score,
      );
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
            elapsed: DateTime.now().difference(_startedAt) - _pausedTotal,
            mode: widget.mode,
            perfect: perfect,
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
      _remainingMs = _totalMs;
    });
    _runTimer();
  }

  @override
  Widget build(BuildContext context) {
    final current = _current;
    final progress = _remainingMs / _totalMs;
    return SceneBackdrop(
      asset: widget.book.background,
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          toolbarHeight: 76,
          titleSpacing: 0,
          title: Row(
            children: [
              BookCover(asset: widget.book.cover, width: 34, height: 50),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.book.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: TriviaColors.ice,
                        fontWeight: FontWeight.w800,
                        fontSize: 15,
                        height: 1.15,
                      ),
                    ),
                    Text(
                      '${widget.author.name}  ·  ${_index + 1} / ${_round.length}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: TriviaColors.mist,
                        fontWeight: FontWeight.w600,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          actions: [
            IconButton(
              tooltip: _paused ? 'Reanudar' : 'Pausa',
              onPressed: _locked ? null : (_paused ? _resume : _pause),
              icon: Icon(_paused ? Icons.play_arrow_rounded : Icons.pause_rounded),
            ),
          ],
        ),
        body: Stack(
          children: [
            Padding(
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
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'PUNTOS $_score   ·   ',
                        style: const TextStyle(
                          color: TriviaColors.mist,
                          letterSpacing: 1.1,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      AnimatedScale(
                        scale: _streak >= 2 ? 1.18 : 1,
                        duration: const Duration(milliseconds: 220),
                        child: AnimatedDefaultTextStyle(
                          duration: const Duration(milliseconds: 220),
                          style: TextStyle(
                            color: _streak >= 2 ? TriviaColors.success : TriviaColors.mist,
                            letterSpacing: 1.1,
                            fontWeight: FontWeight.w800,
                          ),
                          child: Text('RACHA $_streak'),
                        ),
                      ),
                      Text(
                        '   ·   ${_typeLabel(current.question.type)}',
                        style: const TextStyle(
                          color: TriviaColors.mist,
                          letterSpacing: 1.1,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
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
                      onPressed: _locked || _paused ? null : () => _submit(),
                      child: const Text('CONFIRMAR'),
                    ),
                ],
              ),
            ),
            if (_paused)
              Positioned.fill(
                child: ColoredBox(
                  color: const Color(0xCC05060D),
                  child: Center(
                    child: GlassPanel(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Text(
                            'PAUSA',
                            style: TextStyle(
                              color: TriviaColors.ice,
                              fontSize: 28,
                              fontWeight: FontWeight.w900,
                              letterSpacing: 2,
                            ),
                          ),
                          const SizedBox(height: 8),
                          const Text(
                            'El reloj está detenido.',
                            style: TextStyle(color: TriviaColors.mist),
                          ),
                          const SizedBox(height: 16),
                          FilledButton(
                            onPressed: _resume,
                            child: const Text('REANUDAR'),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
          ],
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
              enabled: !_locked && !_paused,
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
                  locked: _locked || _paused,
                  revealCorrect: false,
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
              locked: _locked || _paused,
              revealCorrect: false,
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
    required this.revealCorrect,
    required this.correct,
    required this.accent,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final bool locked;
  final bool revealCorrect;
  final bool correct;
  final Color accent;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    Color border = selected ? accent : Colors.white24;
    if (locked && selected && correct) {
      border = TriviaColors.success;
    } else if (locked && selected && !correct) {
      border = TriviaColors.danger;
    } else if (locked && revealCorrect && correct) {
      border = TriviaColors.success;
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
