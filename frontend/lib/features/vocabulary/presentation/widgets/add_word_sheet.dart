import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:gap/gap.dart';

import '../bloc/vocabulary_bloc.dart';
import '../../../../core/theme/app_theme.dart';

class AddWordSheet extends StatefulWidget {
  const AddWordSheet({super.key});

  static Future<void> show(BuildContext context) {
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (sheetCtx) => BlocProvider.value(
        value: context.read<VocabularyBloc>(),
        child: const AddWordSheet(),
      ),
    );
  }

  @override
  State<AddWordSheet> createState() => _AddWordSheetState();
}

class _AddWordSheetState extends State<AddWordSheet> {
  final _formKey = GlobalKey<FormState>();
  final _wordCtrl = TextEditingController();
  final _meaningCtrl = TextEditingController();
  final _translationCtrl = TextEditingController();
  bool _isSubmitting = false;

  @override
  void dispose() {
    _wordCtrl.dispose();
    _meaningCtrl.dispose();
    _translationCtrl.dispose();
    super.dispose();
  }

  void _submit(BuildContext ctx) {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isSubmitting = true);
    ctx.read<VocabularyBloc>().add(AddWordEvent(
          word: _wordCtrl.text.trim(),
          meaning: _meaningCtrl.text.trim(),
          translation: _translationCtrl.text.trim(),
        ));
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final appColors = theme.extension<AppColors>()!;
    final bottomPad = MediaQuery.of(context).viewInsets.bottom;
    final isDark = theme.brightness == Brightness.dark;

    return BlocListener<VocabularyBloc, VocabularyState>(
      listener: (ctx, state) {
        if (state is WordAddSuccess) {
          Navigator.of(context).pop();
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                '"${state.addedWord.word}" added to your vocabulary!',
                style: GoogleFonts.dmSans(fontWeight: FontWeight.w500),
              ),
              backgroundColor: appColors.primaryGreen,
              behavior: SnackBarBehavior.floating,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          );
        } else if (state is WordAddError) {
          setState(() => _isSubmitting = false);
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.message),
              backgroundColor: theme.colorScheme.error,
              behavior: SnackBarBehavior.floating,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          );
        }
      },
      child: Container(
        margin: const EdgeInsets.fromLTRB(12, 0, 12, 12),
        padding: EdgeInsets.fromLTRB(24, 24, 24, bottomPad + 24),
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF1E1E38) : Colors.white,
          borderRadius: BorderRadius.circular(28),
        ),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Handle
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: isDark
                        ? Colors.white.withOpacity(0.2)
                        : Colors.black.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const Gap(20),
              Text(
                'New Word',
                style: theme.textTheme.displayLarge?.copyWith(fontSize: 26),
              ),
              Text(
                'Expand your vocabulary',
                style: theme.textTheme.bodyMedium,
              ),
              const Gap(24),
              _FormField(
                controller: _wordCtrl,
                label: 'Word',
                hint: 'e.g. Apple',
                icon: Icons.translate_rounded,
                validator: (v) =>
                    v == null || v.trim().isEmpty ? 'Word is required' : null,
              ),
              const Gap(14),
              _FormField(
                controller: _meaningCtrl,
                label: 'Meaning',
                hint: 'e.g. A round fruit with red or green skin',
                icon: Icons.menu_book_rounded,
                maxLines: 3,
                validator: (v) =>
                    v == null || v.trim().isEmpty ? 'Meaning is required' : null,
              ),
              const Gap(14),
              _FormField(
                controller: _translationCtrl,
                label: 'Translation',
                hint: 'e.g. Manzana',
                icon: Icons.g_translate_rounded,
                validator: (v) => v == null || v.trim().isEmpty
                    ? 'Translation is required'
                    : null,
              ),
              const Gap(24),
              ElevatedButton(
                onPressed: _isSubmitting ? null : () => _submit(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: appColors.primaryGreen,
                  disabledBackgroundColor:
                      appColors.primaryGreen.withOpacity(0.5),
                  padding: const EdgeInsets.symmetric(vertical: 18),
                ),
                child: _isSubmitting
                    ? const SizedBox(
                        width: 22,
                        height: 22,
                        child: CircularProgressIndicator(
                          strokeWidth: 2.5,
                          color: Colors.white,
                        ),
                      )
                    : Text(
                        'Save Word',
                        style: GoogleFonts.dmSans(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FormField extends StatelessWidget {
  const _FormField({
    required this.controller,
    required this.label,
    required this.hint,
    required this.icon,
    this.maxLines = 1,
    this.validator,
  });

  final TextEditingController controller;
  final String label;
  final String hint;
  final IconData icon;
  final int maxLines;
  final String? Function(String?)? validator;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final appColors = theme.extension<AppColors>()!;

    return TextFormField(
      controller: controller,
      maxLines: maxLines,
      validator: validator,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        prefixIcon: Icon(icon, color: appColors.primaryGreen, size: 20),
      ),
    );
  }
}
