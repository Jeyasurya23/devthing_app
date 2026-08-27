import 'dart:async';
import 'dart:math';
import 'package:devthing/common/constants/strings.dart';
import 'package:devthing/common/constants/typography.dart';
import 'package:devthing/common/theme/theme.dart';
import 'package:devthing/features/screens/models/question_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_markdown_plus/flutter_markdown_plus.dart';

class DeviAIAnswer extends StatefulWidget {
  const DeviAIAnswer({super.key, required this.card});

  final QuestionModel card;

  @override
  State<DeviAIAnswer> createState() => _DeviAIAnswerState();
}

class _DeviAIAnswerState extends State<DeviAIAnswer>
    with TickerProviderStateMixin {
  static const _cookingMessages = [
    "DevAI is cooking up your answer...",
    "Brewing some code wisdom...",
    "Thinking really hard about this one...",
    "Consulting the silicon oracle...",
    "Untangling your stack trace mentally...",
    "Compiling thoughts, please hold...",
    "Debugging the universe for your answer...",
    "Spinning up neurons...",
    "Fetching wisdom from the cloud...",
    "Almost there, hang tight...",
    "Reticulating splines...",
    "Grinding through edge cases...",
    "Summoning the DevAI spirits...",
    "Running a few more iterations...",
    "Caffeinating the algorithm...",
    "Parsing your question very carefully...",
    "Warming up the inference engine...",
  ];

  static const int _collapsedHeight = 160;
  static const int _expandedMaxHeight = 520;

  late final AnimationController _pulseController;
  late final AnimationController _revealController;
  late final Animation<double> _fadeAnim;
  late final Animation<Offset> _slideAnim;

  final _rand = Random();
  final _scrollController = ScrollController();
  Timer? _messageTimer;
  String _loadingMessage = '';
  int _messageIndex = 0;
  bool _expanded = false;

  bool get _hasRealAnswer => widget.card.aiAnswer != null;

  @override
  void initState() {
    super.initState();

    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    )..repeat(reverse: true);

    _revealController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 450),
    );

    _fadeAnim = CurvedAnimation(parent: _revealController, curve: Curves.easeOut);
    _slideAnim = Tween<Offset>(
      begin: const Offset(0, 0.06),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _revealController, curve: Curves.easeOutCubic));

    if (_hasRealAnswer) {
      _revealController.value = 1;
    } else {
      _messageIndex = _rand.nextInt(_cookingMessages.length);
      _loadingMessage = _cookingMessages[_messageIndex];
      _cycleMessages();
    }
  }

  void _cycleMessages() {
    _messageTimer?.cancel();
    _messageTimer = Timer.periodic(const Duration(milliseconds: 2200), (timer) {
      if (!mounted || _hasRealAnswer) {
        timer.cancel();
        return;
      }
      setState(() {
        int next;
        do {
          next = _rand.nextInt(_cookingMessages.length);
        } while (next == _messageIndex && _cookingMessages.length > 1);
        _messageIndex = next;
        _loadingMessage = _cookingMessages[_messageIndex];
      });
    });
  }

  @override
  void didUpdateWidget(covariant DeviAIAnswer oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.card != widget.card) {
      _expanded = false;
      if (_scrollController.hasClients) {
        _scrollController.jumpTo(0);
      }
      if (!_hasRealAnswer) {
        _revealController.value = 0;
        _messageIndex = _rand.nextInt(_cookingMessages.length);
        _loadingMessage = _cookingMessages[_messageIndex];
        _cycleMessages();
      }
    }

    if (_hasRealAnswer && _revealController.value == 0) {
      _messageTimer?.cancel();
      _revealController.forward();
    }
  }

  @override
  void dispose() {
    _pulseController.dispose();
    _revealController.dispose();
    _messageTimer?.cancel();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final accent = context.colors.accent;
    final isDark = context.isDark;

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            accent.withValues(alpha: isDark ? 0.16 : 0.08),
            accent.withValues(alpha: isDark ? 0.10 : 0.04),
          ],
          stops: const [0.0, 0.5],
        ),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: accent.withValues(alpha: isDark ? 0.3 : 0.22), width: 1.2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader(context),
          Padding(
            padding: const EdgeInsets.fromLTRB(18, 4, 18, 14),
            child: !_hasRealAnswer
                ? _buildLoadingState(context)
                : _buildAnswerState(context),
          ),
          if (_hasRealAnswer) _buildExpandToggle(context),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    final accent = context.colors.accent;
    final isDark = context.isDark;

    return Padding(
      padding: const EdgeInsets.fromLTRB(18, 16, 18, 14),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [accent, accent.withValues(alpha: 0.65)],
              ),
              shape: BoxShape.circle,
            ),
            child: FadeTransition(
              opacity: _hasRealAnswer
                  ? const AlwaysStoppedAnimation(1.0)
                  : _pulseController,
              child: Icon(
                Icons.auto_awesome_rounded,
                size: 15,
                color: isDark ? context.colors.bg : Colors.white,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Text(
            AppStrings.devAI,
            style: AppTypography.heading3(context.colors.text1)
                .copyWith(fontWeight: FontWeight.w800, letterSpacing: 0.2),
          ),
          const SizedBox(width: 8),
          FadeTransition(
            opacity: _hasRealAnswer
                ? const AlwaysStoppedAnimation(1.0)
                : _pulseController,
            child: Container(
              width: 6,
              height: 6,
              decoration: BoxDecoration(
                color: accent,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(color: accent.withValues(alpha: 0.6), blurRadius: 6),
                ],
              ),
            ),
          ),
          const Spacer(),
          if (_hasRealAnswer)
            FadeTransition(
              opacity: _fadeAnim,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: accent,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.bolt_rounded,
                      size: 12,
                      color: isDark ? context.colors.bg : Colors.white,
                    ),
                    const SizedBox(width: 3),
                    Text(
                      AppStrings.devAiInstantReply,
                      style: AppTypography.body2(
                        isDark ? context.colors.bg : Colors.white,
                      ).copyWith(fontWeight: FontWeight.w700, fontSize: 11),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildLoadingState(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 15,
          height: 15,
          child: CircularProgressIndicator(
            strokeWidth: 2.2,
            valueColor: AlwaysStoppedAnimation(context.colors.accent),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 350),
            child: Text(
              _loadingMessage,
              key: ValueKey(_loadingMessage),
              style: AppTypography.body2(context.colors.text1),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildAnswerState(BuildContext context) {
    final accent = context.colors.accent;
    final isDark = context.isDark;

    final cardFadeColor = accent.withValues(alpha: isDark ? 0.10 : 0.04);

    return FadeTransition(
      opacity: _fadeAnim,
      child: SlideTransition(
        position: _slideAnim,
        child: AnimatedSize(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
          alignment: Alignment.topCenter,
          child: ClipRect(
            child: Align(
              alignment: Alignment.topCenter,
              heightFactor: 1,
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  maxHeight: _expanded
                      ? _expandedMaxHeight.toDouble()
                      : _collapsedHeight.toDouble(),
                ),
                child: Stack(
                  children: [
                    SingleChildScrollView(
                      controller: _scrollController,
                      physics: _expanded
                          ? const ClampingScrollPhysics()
                          : const NeverScrollableScrollPhysics(),
                      child: MarkdownBody(
                        data: widget.card.aiAnswer!.answer,
                        selectable: true,
                        shrinkWrap: true,
                        styleSheet: MarkdownStyleSheet(
                          p: AppTypography.body1(context.colors.text1).copyWith(height: 1.55),
                          strong: AppTypography.body1(context.colors.text1)
                              .copyWith(fontWeight: FontWeight.bold),
                          em: AppTypography.body1(context.colors.text2)
                              .copyWith(fontStyle: FontStyle.italic),
                          h1: AppTypography.heading2(context.colors.text1)
                              .copyWith(fontWeight: FontWeight.w800),
                          h2: AppTypography.heading3(accent).copyWith(fontWeight: FontWeight.w800),
                          h3: AppTypography.heading3(context.colors.text1)
                              .copyWith(fontWeight: FontWeight.w700),
                          listBullet: AppTypography.body1(accent),
                          listIndent: 20,
                          code: AppTypography.body2(accent).copyWith(
                            backgroundColor: accent.withValues(alpha: 0.12),
                            fontFamily: 'monospace',
                            fontSize: 13,
                          ),
                          codeblockDecoration: BoxDecoration(
                            color: context.colors.surface,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: accent.withValues(alpha: 0.22)),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: context.isDark ? 0.25 : 0.06),
                                blurRadius: 8,
                                offset: const Offset(0, 3),
                              ),
                            ],
                          ),
                          codeblockPadding: const EdgeInsets.all(14),
                          blockquoteDecoration: BoxDecoration(
                            color: accent.withValues(alpha: 0.08),
                            borderRadius: BorderRadius.circular(10),
                            border: Border(
                              left: BorderSide(color: accent, width: 3),
                            ),
                          ),
                          blockquotePadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                          h1Padding: const EdgeInsets.only(top: 14, bottom: 8),
                          h2Padding: const EdgeInsets.only(top: 14, bottom: 6),
                          h3Padding: const EdgeInsets.only(top: 10, bottom: 4),
                          horizontalRuleDecoration: BoxDecoration(
                            border: Border(top: BorderSide(color: accent.withValues(alpha: 0.2))),
                          ),
                        ),
                      ),
                    ),
                    if (!_expanded)
                      Positioned(
                        left: 0,
                        right: 0,
                        bottom: 0,
                        child: IgnorePointer(
                          child: Container(
                            height: 40,
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                colors: [
                                  cardFadeColor.withValues(alpha: 0),
                                  cardFadeColor,
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildExpandToggle(BuildContext context) {
    final accent = context.colors.accent;
    return InkWell(
      onTap: () {
        setState(() => _expanded = !_expanded);
        if (_scrollController.hasClients) {
          _scrollController.animateTo(
            0,
            duration: const Duration(milliseconds: 250),
            curve: Curves.easeOut,
          );
        }
      },
      borderRadius: const BorderRadius.vertical(bottom: Radius.circular(18)),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              _expanded ? 'Show less' : 'Show full answer',
              style: AppTypography.body2(accent).copyWith(fontWeight: FontWeight.w700),
            ),
            const SizedBox(width: 4),
            Icon(
              _expanded ? Icons.keyboard_arrow_up_rounded : Icons.keyboard_arrow_down_rounded,
              size: 18,
              color: accent,
            ),
          ],
        ),
      ),
    );
  }
}