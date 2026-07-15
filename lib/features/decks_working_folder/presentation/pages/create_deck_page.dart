import 'dart:math';

import 'package:emoria_anki_like/config/theme/app_colors.dart';
import 'package:emoria_anki_like/core/util/color_mapper.dart';
import 'package:emoria_anki_like/features/decks_working_folder/data/model/deck_model.dart';
import 'package:emoria_anki_like/features/decks_working_folder/domain/entities/deck_entity.dart';
import 'package:emoria_anki_like/features/decks_working_folder/presentation/bloc/deck_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class CreateDeckPage extends StatefulWidget {
  const CreateDeckPage({super.key});

  @override
  State<CreateDeckPage> createState() => _CreateDeckPageState();
}

class _CreateDeckPageState extends State<CreateDeckPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _random = Random.secure();
  int _selectedColor = 0;
  AlgoType _algorithm = AlgoType.sm2;

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  void _createDeck() {
    if (!_formKey.currentState!.validate()) return;
    final userId = Supabase.instance.client.auth.currentUser?.id;
    if (userId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please sign in before creating a deck.')),
      );
      return;
    }

    final now = DateTime.now();
    context.read<DeckBloc>().add(
      DeckCreateDeck(
        deckEntity: DeckModel(
          id: _newUuid(),
          userId: userId,
          name: _nameController.text.trim(),
          description: _descriptionController.text.trim().isEmpty
              ? null
              : _descriptionController.text.trim(),
          algorithmType: _algorithm,
          newCardsPerDay: 20,
          reviewsPerDay: 200,
          isArchived: false,
          createdAt: now,
          updatedAt: now,
          backgroundColor: ColorMapper.toHex(_deckColors[_selectedColor]),
        ),
      ),
    );
  }

  String _newUuid() {
    final bytes = List<int>.generate(16, (_) => _random.nextInt(256));
    bytes[6] = (bytes[6] & 0x0f) | 0x40;
    bytes[8] = (bytes[8] & 0x3f) | 0x80;
    final hex = bytes
        .map((byte) => byte.toRadixString(16).padLeft(2, '0'))
        .join();
    return '${hex.substring(0, 8)}-${hex.substring(8, 12)}-'
        '${hex.substring(12, 16)}-${hex.substring(16, 20)}-${hex.substring(20)}';
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<DeckBloc, DeckState>(
      listener: (context, state) {
        if (state is DeckActionSuccess) {
          Navigator.of(context).pop(true);
        } else if (state is DeckError) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(state.message)));
        }
      },
      child: Dialog(
        insetPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      const Expanded(
                        child: Text(
                          'Create a deck',
                          style: TextStyle(
                            fontFamily: 'Comfortaa',
                            fontSize: 22,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      IconButton(
                        onPressed: () => Navigator.of(context).pop(),
                        icon: const Icon(Icons.close_rounded),
                      ),
                    ],
                  ),
                  Text(
                    'Give your collection a name and choose its look.',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: const Color(0xFF6D6A66),
                    ),
                  ),
                  const SizedBox(height: 24),
                  TextFormField(
                    controller: _nameController,
                    autofocus: true,
                    textCapitalization: TextCapitalization.sentences,
                    decoration: _inputDecoration(
                      'Deck name',
                      'e.g. Spanish verbs',
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty)
                        return 'Enter a name for your deck.';
                      if (value.trim().length > 80)
                        return 'Use 80 characters or fewer.';
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _descriptionController,
                    textCapitalization: TextCapitalization.sentences,
                    maxLines: 3,
                    maxLength: 240,
                    decoration: _inputDecoration(
                      'Description (optional)',
                      'What will you learn?',
                    ),
                  ),
                  Text(
                    'Deck colour',
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 12,
                    children: List.generate(_deckColors.length, (index) {
                      final selected = _selectedColor == index;
                      return Semantics(
                        label: 'Select deck colour ${index + 1}',
                        selected: selected,
                        child: InkWell(
                          borderRadius: BorderRadius.circular(99),
                          onTap: () => setState(() => _selectedColor = index),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 150),
                            width: 38,
                            height: 38,
                            decoration: BoxDecoration(
                              color: _deckColors[index],
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: selected
                                    ? Colors.black87
                                    : Colors.transparent,
                                width: 3,
                              ),
                            ),
                            child: selected
                                ? const Icon(
                                    Icons.check_rounded,
                                    color: Colors.white,
                                  )
                                : null,
                          ),
                        ),
                      );
                    }),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    'Study algorithm',
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                  const SizedBox(height: 8),
                  SegmentedButton<AlgoType>(
                    segments: const [
                      ButtonSegment(value: AlgoType.sm2, label: Text('SM-2')),
                      ButtonSegment(value: AlgoType.fsrs, label: Text('FSRS')),
                    ],
                    selected: {_algorithm},
                    onSelectionChanged: (selection) =>
                        setState(() => _algorithm = selection.first),
                  ),
                  const SizedBox(height: 28),
                  BlocBuilder<DeckBloc, DeckState>(
                    builder: (context, state) {
                      final isSaving = state is DeckLoading;
                      return FilledButton(
                        onPressed: isSaving ? null : _createDeck,
                        style: FilledButton.styleFrom(
                          backgroundColor: AppColors.splashText,
                          foregroundColor: Colors.white,
                          minimumSize: const Size.fromHeight(52),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                        child: isSaving
                            ? const SizedBox(
                                height: 22,
                                width: 22,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2.5,
                                  color: Colors.white,
                                ),
                              )
                            : const Text('Create deck'),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  InputDecoration _inputDecoration(String label, String hint) =>
      InputDecoration(
        labelText: label,
        hintText: hint,
        filled: true,
        fillColor: const Color(0xFFF8F4F2),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Color(0xFFE8DFDC)),
        ),
      );
}

const _deckColors = [
  SunsetPalette.softCoral,
  SunsetPalette.mutedApricot,
  OceanPalette.teal,
  ForestPalette.forestGreen,
  Color(0xFF7C6AA8),
  Color(0xFF5B8C85),
];
