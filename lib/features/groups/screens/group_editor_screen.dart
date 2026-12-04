import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routes/app_routes.dart';
import '../../../core/styles/app_spacing.dart';
import '../../../core/styles/app_text_styles.dart';
import '../../../widgets/app_button.dart';
import '../../../widgets/app_text_field.dart';
import '../../../widgets/page_scaffold.dart';
import '../data/group_store.dart';
import '../widget/member_picker_row.dart';

/// Creates a group, or edits one when [groupId] is given.
class GroupEditorScreen extends StatefulWidget {
  const GroupEditorScreen({super.key, this.groupId});

  final String? groupId;

  @override
  State<GroupEditorScreen> createState() => _GroupEditorScreenState();
}

class _GroupEditorScreenState extends State<GroupEditorScreen> {
  static const int _maxName = 40;

  final GroupStore _store = GroupStore.instance;
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  late final TextEditingController _name;
  late final Set<String> _selected;

  bool _membersMissing = false;

  bool get _isEditing => widget.groupId != null;

  @override
  void initState() {
    super.initState();
    final existing = _isEditing ? _store.groupById(widget.groupId!) : null;
    _name = TextEditingController(text: existing?.name ?? '');
    _selected = {...?existing?.memberNames};
  }

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  String? _validateName(String? value) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) return 'Give your group a name.';
    if (text.length > _maxName) {
      return 'Keep the name under $_maxName characters.';
    }
    return null;
  }

  void _toggle(String name) {
    setState(() {
      _selected.contains(name) ? _selected.remove(name) : _selected.add(name);
      _membersMissing = false;
    });
  }

  void _save() {
    final isValid = _formKey.currentState!.validate();
    setState(() => _membersMissing = _selected.isEmpty);
    if (!isValid || _selected.isEmpty) return;

    final members = _selected.toList();
    if (_isEditing) {
      _store.update(widget.groupId!, name: _name.text, members: members);
      context.pop();
    } else {
      final id = _store.create(name: _name.text, members: members);
      context.pushReplacement(AppRoutes.groupChatPath(id));
    }
  }

  @override
  Widget build(BuildContext context) {
    return PageScaffold(
      title: _isEditing ? 'Edit group' : 'New group',
      topPadding: AppSpacing.xl,
      children: [
        Form(
          key: _formKey,
          child: AppTextField(
            controller: _name,
            label: 'Group name',
            placeholder: 'Name your group',
            textInputAction: TextInputAction.done,
            validator: _validateName,
          ),
        ),
        const SizedBox(height: AppSpacing.xl),
        Text('Add members', style: AppTextStyles.label),
        const SizedBox(height: AppSpacing.sm),
        for (final name in sampleContacts)
          MemberPickerRow(
            name: name,
            isSelected: _selected.contains(name),
            onTap: () => _toggle(name),
          ),
        if (_membersMissing) ...[
          const SizedBox(height: AppSpacing.sm),
          Text('Add at least one person.', style: AppTextStyles.error),
        ],
        const SizedBox(height: AppSpacing.xl),
        AppButton(
          label: _isEditing ? 'Save changes' : 'Create group',
          onPressed: _save,
        ),
      ],
    );
  }
}
