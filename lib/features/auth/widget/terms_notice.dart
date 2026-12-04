import 'package:flutter/cupertino.dart';

import '../../../core/styles/app_text_styles.dart';

/// The line shown under the Create account form.
class TermsNotice extends StatelessWidget {
  const TermsNotice({super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      "By creating an account, you agree to FeelTok's Terms of Service and Privacy Policy",
      style: AppTextStyles.caption.secondary(context),
    );
  }
}
