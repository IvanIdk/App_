/// Colores de estudio de flashcards (claro / oscuro para descanso visual).
library;

import 'package:flutter/material.dart';

@immutable
class FlashcardStudyTheme extends ThemeExtension<FlashcardStudyTheme> {
  const FlashcardStudyTheme({
    required this.frontGradientStart,
    required this.frontGradientEnd,
    required this.frontBorder,
    required this.frontTitle,
    required this.frontSubtitle,
    required this.frontHint,
    required this.divider,
    required this.backBackground,
    required this.backHeader,
    required this.backAccentBar,
    required this.bodyText,
    required this.bodyBold,
    required this.bodyBullet,
    required this.sourceNote,
    required this.sessionBackground,
    required this.progressTrack,
    required this.progressFill,
    required this.sessionHint,
  });

  final Color frontGradientStart;
  final Color frontGradientEnd;
  final Color frontBorder;
  final Color frontTitle;
  final Color frontSubtitle;
  final Color frontHint;
  final Color divider;
  final Color backBackground;
  final Color backHeader;
  final Color backAccentBar;
  final Color bodyText;
  final Color bodyBold;
  final Color bodyBullet;
  final Color sourceNote;
  final Color sessionBackground;
  final Color progressTrack;
  final Color progressFill;
  final Color sessionHint;

  static const light = FlashcardStudyTheme(
    frontGradientStart: Color(0xFFFFFFFF),
    frontGradientEnd: Color(0xFFF8FAFC),
    frontBorder: Color(0x14000000),
    frontTitle: Color(0xFF1A4D62),
    frontSubtitle: Color(0xFF2F4858),
    frontHint: Color(0xFF6C86A3),
    divider: Color(0xFFDDDDDD),
    backBackground: Color(0xFFFEFAF5),
    backHeader: Color(0xFF1F5068),
    backAccentBar: Color(0xFFC44536),
    bodyText: Color(0xFF1E2F3A),
    bodyBold: Color(0xFFBC4E2C),
    bodyBullet: Color(0xFF1E2F3A),
    sourceNote: Color(0xFF6C86A3),
    sessionBackground: Color(0xFFEEF2F7),
    progressTrack: Color(0xFFCBD5E1),
    progressFill: Color(0xFF1A4D62),
    sessionHint: Color(0xFF2C5A6E),
  );

  static const dark = FlashcardStudyTheme(
    frontGradientStart: Color(0xFF2A3142),
    frontGradientEnd: Color(0xFF1E2433),
    frontBorder: Color(0x33FFFFFF),
    frontTitle: Color(0xFFB8E0F0),
    frontSubtitle: Color(0xFF94A8BE),
    frontHint: Color(0xFF7B8FA8),
    divider: Color(0xFF3D4A5C),
    backBackground: Color(0xFF1C222E),
    backHeader: Color(0xFF9DD4E8),
    backAccentBar: Color(0xFFE07A6A),
    bodyText: Color(0xFFE2E8F0),
    bodyBold: Color(0xFFF0A88C),
    bodyBullet: Color(0xFFCBD5E1),
    sourceNote: Color(0xFF8A9BB0),
    sessionBackground: Color(0xFF0F1218),
    progressTrack: Color(0xFF2D3544),
    progressFill: Color(0xFF5BA3C0),
    sessionHint: Color(0xFF8AB4CC),
  );

  static FlashcardStudyTheme of(BuildContext context) {
    return Theme.of(context).extension<FlashcardStudyTheme>() ?? light;
  }

  @override
  FlashcardStudyTheme copyWith({
    Color? frontGradientStart,
    Color? frontGradientEnd,
    Color? frontBorder,
    Color? frontTitle,
    Color? frontSubtitle,
    Color? frontHint,
    Color? divider,
    Color? backBackground,
    Color? backHeader,
    Color? backAccentBar,
    Color? bodyText,
    Color? bodyBold,
    Color? bodyBullet,
    Color? sourceNote,
    Color? sessionBackground,
    Color? progressTrack,
    Color? progressFill,
    Color? sessionHint,
  }) {
    return FlashcardStudyTheme(
      frontGradientStart: frontGradientStart ?? this.frontGradientStart,
      frontGradientEnd: frontGradientEnd ?? this.frontGradientEnd,
      frontBorder: frontBorder ?? this.frontBorder,
      frontTitle: frontTitle ?? this.frontTitle,
      frontSubtitle: frontSubtitle ?? this.frontSubtitle,
      frontHint: frontHint ?? this.frontHint,
      divider: divider ?? this.divider,
      backBackground: backBackground ?? this.backBackground,
      backHeader: backHeader ?? this.backHeader,
      backAccentBar: backAccentBar ?? this.backAccentBar,
      bodyText: bodyText ?? this.bodyText,
      bodyBold: bodyBold ?? this.bodyBold,
      bodyBullet: bodyBullet ?? this.bodyBullet,
      sourceNote: sourceNote ?? this.sourceNote,
      sessionBackground: sessionBackground ?? this.sessionBackground,
      progressTrack: progressTrack ?? this.progressTrack,
      progressFill: progressFill ?? this.progressFill,
      sessionHint: sessionHint ?? this.sessionHint,
    );
  }

  @override
  FlashcardStudyTheme lerp(ThemeExtension<FlashcardStudyTheme>? other, double t) {
    if (other is! FlashcardStudyTheme) return this;
    Color l(Color a, Color b) => Color.lerp(a, b, t)!;
    return FlashcardStudyTheme(
      frontGradientStart: l(frontGradientStart, other.frontGradientStart),
      frontGradientEnd: l(frontGradientEnd, other.frontGradientEnd),
      frontBorder: l(frontBorder, other.frontBorder),
      frontTitle: l(frontTitle, other.frontTitle),
      frontSubtitle: l(frontSubtitle, other.frontSubtitle),
      frontHint: l(frontHint, other.frontHint),
      divider: l(divider, other.divider),
      backBackground: l(backBackground, other.backBackground),
      backHeader: l(backHeader, other.backHeader),
      backAccentBar: l(backAccentBar, other.backAccentBar),
      bodyText: l(bodyText, other.bodyText),
      bodyBold: l(bodyBold, other.bodyBold),
      bodyBullet: l(bodyBullet, other.bodyBullet),
      sourceNote: l(sourceNote, other.sourceNote),
      sessionBackground: l(sessionBackground, other.sessionBackground),
      progressTrack: l(progressTrack, other.progressTrack),
      progressFill: l(progressFill, other.progressFill),
      sessionHint: l(sessionHint, other.sessionHint),
    );
  }
}
