import 'package:feeltok/widgets/app_text_field.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('shows the validator message when the form is invalid', (
    tester,
  ) async {
    final formKey = GlobalKey<FormState>();
    final controller = TextEditingController();

    await tester.pumpWidget(
      CupertinoApp(
        home: Form(
          key: formKey,
          child: AppTextField(
            controller: controller,
            label: 'Email',
            placeholder: 'Enter your email',
            validator: (value) =>
                (value ?? '').isEmpty ? 'Enter your email.' : null,
          ),
        ),
      ),
    );

    expect(formKey.currentState!.validate(), isFalse);
    await tester.pump();
    expect(find.text('Enter your email.'), findsOneWidget);
  });

  testWidgets('password field can be shown and hidden', (tester) async {
    final controller = TextEditingController();

    await tester.pumpWidget(
      CupertinoApp(
        home: AppTextField(
          controller: controller,
          label: 'Password',
          placeholder: 'Enter your password',
          isPassword: true,
        ),
      ),
    );

    EditableText field() =>
        tester.widget<EditableText>(find.byType(EditableText));
    expect(field().obscureText, isTrue);

    await tester.tap(find.byIcon(CupertinoIcons.eye));
    await tester.pump();
    expect(field().obscureText, isFalse);
  });
}
