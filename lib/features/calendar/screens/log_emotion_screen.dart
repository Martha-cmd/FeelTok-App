import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/hi_six_theme.dart';
import '../../../core/styles/app_spacing.dart';
import '../../../core/styles/app_text_styles.dart';
import '../../../core/utils/date_labels.dart';
import '../../../widgets/app_button.dart';
import '../../../widgets/app_text_field.dart';
import '../../../widgets/hi_six_picker.dart';
import '../../../widgets/page_scaffold.dart';
import '../../../widgets/run_with_alert.dart';
import '../../posts/data/post_store.dart';
import '../data/emotion_log_store.dart';
import '../widget/share_to_feed_switch.dart';

/// Logs how the person feels on a day. The note is optional, unless it is also
/// shared to the feed (today only), which posts it and logs the emotion.
class LogEmotionScreen extends StatefulWidget {
  const LogEmotionScreen({super.key, this.day});

  /// The day to log for. Today when null.
  final DateTime? day;

  @override
  State<LogEmotionScreen> createState() => _LogEmotionScreenState();
}

class _LogEmotionScreenState extends State<LogEmotionScreen> {
  static const int _maxNote = 280;

  final TextEditingController _note = TextEditingController();

  HiSixTheme? _theme;
  bool _themeMissing = false;
  bool _noteMissing = false;
  bool _isSaving = false;
  bool _shareToFeed = false;

  DateTime get _day => widget.day ?? DateTime.now();

  /// Posting always happens now, so only today's log can be shared.
  bool get _canShare => DateLabels.sameDay(_day, DateTime.now());

  @override
  void initState() {
    super.initState();
    _note.addListener(() {
      if (_noteMissing) setState(() => _noteMissing = false);
    });
  }

  @override
  void dispose() {
    _note.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (_theme == null) {
      setState(() => _themeMissing = true);
      return;
    }
    if (_shareToFeed && _note.text.trim().isEmpty) {
      setState(() => _noteMissing = true);
      return;
    }
    setState(() => _isSaving = true);
    final saved = await runWithAlert(
      context,
      () => _shareToFeed
          ? PostStore.instance.add(theme: _theme!, body: _note.text, day: _day)
          : EmotionLogStore.instance.add(
              theme: _theme!,
              date: _day,
              note: _note.text,
            ),
    );
    if (!mounted) return;
    setState(() => _isSaving = false);
    if (saved) context.pop();
  }

  @override
  Widget build(BuildContext context) {
    return PageScaffold(
      title: 'Log emotion',
      topPadding: AppSpacing.xl,
      children: [
        Text(
          DateLabels.dayLong(_day),
          style: AppTextStyles.subhead.secondary(context),
        ),
        const SizedBox(height: AppSpacing.lg),
        Text('How are you feeling?', style: AppTextStyles.label),
        const SizedBox(height: AppSpacing.md),
        HiSixPicker(
          selected: _theme,
          onChanged: (theme) => setState(() {
            _theme = theme;
            _themeMissing = false;
          }),
        ),
        if (_themeMissing) ...[
          const SizedBox(height: AppSpacing.sm),
          Text('Choose how you feel.', style: AppTextStyles.error),
        ],
        const SizedBox(height: AppSpacing.xl),
        AppTextField(
          controller: _note,
          label: 'Note (optional)',
          placeholder: 'What made you feel this way?',
          maxLines: 4,
          maxLength: _maxNote,
          keyboardType: TextInputType.multiline,
          textInputAction: TextInputAction.newline,
        ),
        if (_noteMissing) ...[
          const SizedBox(height: AppSpacing.sm),
          Text('Write a note to share it.', style: AppTextStyles.error),
        ],
        if (_canShare) ...[
          const SizedBox(height: AppSpacing.lg),
          ShareToFeedSwitch(
            value: _shareToFeed,
            onChanged: (value) => setState(() {
              _shareToFeed = value;
              _noteMissing = false;
            }),
          ),
        ],
        const SizedBox(height: AppSpacing.xl),
        AppButton(label: 'Save', isLoading: _isSaving, onPressed: _save),
      ],
    );
  }
}
