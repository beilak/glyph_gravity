import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';

import '../../app/app_routes.dart';
import '../../app/theme.dart';
import '../../services/ads/ad_service.dart';
import '../../services/progress_service.dart';
import '../../services/settings_service.dart';
import '../engine/level_runner.dart';
import '../input/game_gesture_layer.dart';
import '../model/level_definition.dart';
import '../rendering/game_painter.dart';
import 'hud.dart';
import 'level_complete_overlay.dart';
import 'pause_overlay.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({
    required this.level,
    required this.progress,
    required this.settings,
    required this.ads,
    super.key,
  });

  final LevelDefinition level;
  final ProgressService progress;
  final SettingsService settings;
  final AdService ads;

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen>
    with SingleTickerProviderStateMixin, WidgetsBindingObserver {
  late final LevelRunner _runner;
  late final Ticker _ticker;
  bool _recorded = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _runner = LevelRunner(widget.level)..addListener(_onRunnerChanged);
    _ticker = createTicker(_runner.frame)..start();
    widget.ads.loadInterstitial();
    widget.ads.loadRewarded();
  }

  void _onRunnerChanged() {
    if (_runner.state.completed && !_recorded) {
      _recorded = true;
      widget.progress.completeLevel(
        widget.level.id,
        _runner.state.elapsed,
        _runner.state.taps,
      );
      if (widget.settings.hapticsEnabled && !kIsWeb) {
        HapticFeedback.mediumImpact();
      }
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state != AppLifecycleState.resumed && !_runner.state.completed) {
      _runner.setPaused(true);
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _ticker.dispose();
    _runner
      ..removeListener(_onRunnerChanged)
      ..dispose();
    super.dispose();
  }

  Future<void> _next() async {
    if (widget.level.id % 3 == 0) {
      await widget.ads.showInterstitialIfAvailable();
    }
    if (!mounted) return;
    if (widget.level.id >= 15) {
      Navigator.pushNamedAndRemoveUntil(
        context,
        AppRoutes.levels,
        (route) => route.settings.name == AppRoutes.menu,
      );
      return;
    }
    Navigator.pushReplacementNamed(
      context,
      AppRoutes.game,
      arguments: widget.level.id + 1,
    );
  }

  Future<void> _hint() async {
    final earned = await widget.ads.showRewardedForHint();
    if (!mounted) return;
    if (earned || !widget.ads.isSupported) {
      _runner.applyHint();
      _runner.setPaused(false);
    }
  }

  void _restart() {
    _recorded = false;
    _runner.restart();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: _runner.paused || _runner.state.completed,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop) _runner.setPaused(true);
      },
      child: Scaffold(
        body: SafeArea(
          child: AnimatedBuilder(
            animation: Listenable.merge([_runner, widget.settings]),
            builder: (context, _) {
              final state = _runner.state;
              return Column(
                children: [
                  GameHud(state: state, onPause: () => _runner.setPaused(true)),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(10, 0, 10, 10),
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          border: Border.all(color: AppColors.panelBright),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(13),
                          child: Stack(
                            fit: StackFit.expand,
                            children: [
                              GameGestureLayer(
                                onTap: (position) {
                                  final accepted = _runner.tap(position);
                                  if (accepted &&
                                      widget.settings.hapticsEnabled &&
                                      !kIsWeb) {
                                    HapticFeedback.selectionClick();
                                  }
                                },
                                onSwipe: _runner.swipe,
                                child: CustomPaint(
                                  painter: GamePainter(
                                    state: state,
                                    reduceMotion: widget.settings.reduceMotion,
                                  ),
                                ),
                              ),
                              if (_runner.paused && !state.completed)
                                PauseOverlay(
                                  onResume: () => _runner.setPaused(false),
                                  onRestart: _restart,
                                  onHint: _hint,
                                ),
                              if (state.completed)
                                LevelCompleteOverlay(
                                  levelId: widget.level.id,
                                  elapsed: state.elapsed,
                                  taps: state.taps,
                                  onNext: _next,
                                  onReplay: _restart,
                                ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
