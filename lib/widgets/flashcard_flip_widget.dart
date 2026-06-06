/// Tarjeta con volteo 3D (estilo protocolo INMP / HTML de referencia).
library;

import 'package:flutter/material.dart';

import '../config/flashcard_study_theme.dart';
import '../features/study/models/flashcard_view_data.dart';

class FlashcardFlipWidget extends StatefulWidget {
  const FlashcardFlipWidget({
    super.key,
    required this.data,
    this.onFlip,
  });

  final FlashcardViewData data;
  final ValueChanged<bool>? onFlip;

  @override
  State<FlashcardFlipWidget> createState() => FlashcardFlipWidgetState();
}

class FlashcardFlipWidgetState extends State<FlashcardFlipWidget>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _animation;
  bool _showingBack = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
    _animation = CurvedAnimation(parent: _controller, curve: Curves.easeInOut);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void flip() {
    if (_showingBack) {
      _controller.reverse();
    } else {
      _controller.forward();
    }
    setState(() => _showingBack = !_showingBack);
    widget.onFlip?.call(_showingBack);
  }

  void showFront() {
    if (_showingBack) {
      _controller.reverse();
      setState(() => _showingBack = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: flip,
      child: AnimatedBuilder(
        animation: _animation,
        builder: (context, child) {
          final angle = _animation.value * 3.1415926535;
          final isBack = _animation.value >= 0.5;

          return Transform(
            alignment: Alignment.center,
            transform: Matrix4.identity()
              ..setEntry(3, 2, 0.001)
              ..rotateY(angle),
            child: isBack
                ? Transform(
                    alignment: Alignment.center,
                    transform: Matrix4.identity()..rotateY(3.1415926535),
                    child: _BackFace(data: widget.data),
                  )
                : _FrontFace(data: widget.data),
          );
        },
      ),
    );
  }
}

class _FrontFace extends StatelessWidget {
  const _FrontFace({required this.data});

  final FlashcardViewData data;

  @override
  Widget build(BuildContext context) {
    final fc = FlashcardStudyTheme.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      width: double.infinity,
      constraints: const BoxConstraints(minHeight: 300),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [fc.frontGradientStart, fc.frontGradientEnd],
        ),
        border: Border.all(color: fc.frontBorder),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: isDark ? 0.35 : 0.12),
            blurRadius: 24,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(22, 28, 22, 20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('📇', style: TextStyle(fontSize: 40)),
            const SizedBox(height: 16),
            Text(
              data.frontTitle,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w700,
                color: fc.frontTitle,
                height: 1.25,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              data.frontSubtitle,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w500,
                color: fc.frontSubtitle,
                height: 1.35,
              ),
            ),
            const SizedBox(height: 20),
            Divider(color: fc.divider),
            const SizedBox(height: 8),
            Align(
              alignment: Alignment.centerRight,
              child: Text(
                '↻ Toca para ver respuesta',
                style: TextStyle(fontSize: 12, color: fc.frontHint),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _BackFace extends StatelessWidget {
  const _BackFace({required this.data});

  final FlashcardViewData data;

  @override
  Widget build(BuildContext context) {
    final fc = FlashcardStudyTheme.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      width: double.infinity,
      constraints: const BoxConstraints(minHeight: 300),
      decoration: BoxDecoration(
        color: fc.backBackground,
        borderRadius: BorderRadius.circular(24),
        border: Border(
          left: BorderSide(color: data.borderColor, width: 5),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: isDark ? 0.4 : 0.1),
            blurRadius: 16,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 22, 18, 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 4,
                  height: 22,
                  margin: const EdgeInsets.only(right: 8),
                  color: fc.backAccentBar,
                ),
                Text(
                  '📌 Respuesta',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: fc.backHeader,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Expanded(child: _BackBodyText(text: data.backBody)),
            Divider(color: fc.divider),
            const SizedBox(height: 6),
            Align(
              alignment: Alignment.centerRight,
              child: Text(
                data.sourceNote,
                style: TextStyle(fontSize: 11, color: fc.sourceNote),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _BackBodyText extends StatelessWidget {
  const _BackBodyText({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    final blocks = text.split(RegExp(r'\n\s*\n'));
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: blocks.map(_blockToWidget).toList(),
      ),
    );
  }

  Widget _blockToWidget(String block) {
    return _BackBodyBlock(block: block);
  }
}

class _BackBodyBlock extends StatelessWidget {
  const _BackBodyBlock({required this.block});

  final String block;

  @override
  Widget build(BuildContext context) {
    final fc = FlashcardStudyTheme.of(context);
    final lines = block.split('\n').where((l) => l.trim().isNotEmpty).toList();
    if (lines.isEmpty) return const SizedBox.shrink();

    final widgets = <Widget>[];
    for (final line in lines) {
      final trimmed = line.trim();
      if (trimmed.startsWith('•') ||
          trimmed.startsWith('-') ||
          trimmed.startsWith('✓') ||
          trimmed.startsWith('✅') ||
          trimmed.startsWith('🔹') ||
          trimmed.startsWith('📌')) {
        widgets.add(
          Padding(
            padding: const EdgeInsets.only(bottom: 6, left: 4),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('• ', style: TextStyle(color: fc.bodyBullet, fontSize: 15)),
                Expanded(
                  child: _richLine(
                    trimmed.replaceFirst(RegExp(r'^[•\-✓✅🔹📌]\s*'), ''),
                    fc,
                  ),
                ),
              ],
            ),
          ),
        );
      } else {
        widgets.add(
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: _richLine(trimmed, fc),
          ),
        );
      }
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: widgets,
      ),
    );
  }

  Widget _richLine(String line, FlashcardStudyTheme fc) {
    final spans = <TextSpan>[];
    final parts = line.split(RegExp(r'\*\*(.+?)\*\*'));
    for (var i = 0; i < parts.length; i++) {
      if (parts[i].isEmpty) continue;
      final bold = i.isOdd;
      spans.add(TextSpan(
        text: parts[i],
        style: TextStyle(
          fontSize: 14,
          height: 1.45,
          color: bold ? fc.bodyBold : fc.bodyText,
          fontWeight: bold ? FontWeight.w700 : FontWeight.w400,
        ),
      ));
    }
    if (spans.isEmpty) {
      return Text(
        line,
        style: TextStyle(fontSize: 14, height: 1.45, color: fc.bodyText),
      );
    }
    return RichText(text: TextSpan(children: spans));
  }
}
