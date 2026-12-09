import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routes/app_routes.dart';
import '../../../core/styles/app_spacing.dart';
import '../../../core/styles/app_text_styles.dart';
import '../../../widgets/app_button.dart';
import '../../../widgets/app_text_field.dart';
import '../../../widgets/load_gate.dart';
import '../../../widgets/page_scaffold.dart';
import '../../../widgets/run_with_alert.dart';
import '../data/group_store.dart';
import '../data/person.dart';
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

  /// Everyone who can be added. Null until loaded.
  List<Person>? _people;
  bool _membersMissing = false;
  bool _isSaving = false;

  bool get _isEditing => widget.groupId != null;

  @override
  void initState() {
    super.initState();
    final existing = _isEditing ? _store.groupById(widget.groupId!) : null;
    _name = TextEditingController(text: existing?.name ?? '');
    _selected = {...?existing?.members.map((person) => person.id)};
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

  Future<void> _loadPeople() async {
    _people = await _store.people();
  }

  void _toggle(String id) {
    setState(() {
      _selected.contains(id) ? _selected.remove(id) : _selected.add(id);
      _membersMissing = false;
    });
  }

  Future<void> _save() async {
    final isValid = _formKey.currentState!.validate();
    setState(() => _membersMissing = _selected.isEmpty);
    final people = _people;
    if (!isValid || _selected.isEmpty || people == null) return;

    final members = [
      for (final person in people)
        if (_selected.contains(person.id)) person,
    ];
    String? newId;

    setState(() => _isSaving = true);
    final saved = await runWithAlert(context, () async {
      if (_isEditing) {
        await _store.update(
          widget.groupId!,
          name: _name.text,
          members: members,
        );
      } else {
        newId = await _store.create(name: _name.text, members: members);
      }
    });
    if (!mounted) return;
    setState(() => _isSaving = false);
    if (!saved) return;

    if (newId == null) {
      context.pop();
    } else {
      context.pushReplacement(AppRoutes.groupChatPath(newId!));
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
        LoadGate(
          load: _loadPeople,
          hasData: () => _people != null,
          errorTitle: 'Could not load people',
          height: 320,
          builder: (_) => Column(
            children: [
              for (final person in _people!)
                MemberPickerRow(
                  name: person.name,
                  isSelected: _selected.contains(person.id),
                  onTap: () => _toggle(person.id),
                ),
            ],
          ),
        ),
        if (_membersMissing) ...[
          const SizedBox(height: AppSpacing.sm),
          Text('Add at least one person.', style: AppTextStyles.error),
        ],
        const SizedBox(height: AppSpacing.xl),
        AppButton(
          label: _isEditing ? 'Save changes' : 'Create group',
          isLoading: _isSaving,
          onPressed: _save,
        ),
      ],
    );
  }
}
