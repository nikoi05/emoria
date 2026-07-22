import 'package:emoria_anki_like/config/theme/app_colors.dart';
import 'package:emoria_anki_like/core/util/color_mapper.dart';
import 'package:emoria_anki_like/core/util/uuid_generator.dart';
import 'package:emoria_anki_like/features/decks_working_folder/data/model/deck_model.dart';
import 'package:emoria_anki_like/features/decks_working_folder/domain/entities/deck_entity.dart';
import 'package:emoria_anki_like/features/decks_working_folder/presentation/bloc/deck_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class CreateDeckModal extends StatefulWidget {
  const CreateDeckModal({super.key});

  @override
  State<CreateDeckModal> createState() => _CreateDeckModalState();
}

class _CreateDeckModalState extends State<CreateDeckModal> {
  // variables
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _descriptionController = TextEditingController();
  int _selectedColorIndex = 0;
  final AlgoType _algorithm = AlgoType.sm2;
  bool _isSubmitting = false;

  // Color Palletes
  static final List<Color> _flatColors = CardPalettes.swatches
      .expand((palette) => palette)
      .toList();

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  void _createDeck() {
    if (!_formKey.currentState!.validate()) {
      return;
    }
    final userId = Supabase.instance.client.auth.currentUser?.id;
    if (userId == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('User not logged in.')));
      return;
    }
    final now = DateTime.now();

    // state update to submitting
    setState(() => _isSubmitting = true);
    context.read<DeckBloc>().add(
      DeckCreateDeck(
        deckEntity: DeckModel(
          id: UuidGenerator.newUuid(),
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
          backgroundColor: ColorMapper.toHex(_flatColors[_selectedColorIndex]),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final selectedColor = _flatColors[_selectedColorIndex];

    return BlocListener<DeckBloc, DeckState>(
      listener: (context, state) {
        if (state is DeckActionSuccess) {
          Navigator.of(context).pop(true);
        } else if (state is DeckError) {
          setState(() => _isSubmitting = false);
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(state.message)));
        }
      },
      child: Dialog(
        insetPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 400),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Header
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Create Deck',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.close),
                        onPressed: () => Navigator.of(context).pop(false),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),

                  // Live Preview
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 18,
                    ),
                    decoration: BoxDecoration(
                      color: selectedColor,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.style_rounded,
                          color: Colors.white,
                          size: 26,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            _nameController.text.trim().isEmpty
                                ? 'Untitled Deck'
                                : _nameController.text,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 17,
                              fontWeight: FontWeight.bold,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Deck Name
                  TextFormField(
                    controller: _nameController,
                    autofocus: true,
                    maxLength: 60,
                    textCapitalization: TextCapitalization.sentences,
                    onChanged: (_) => setState(() {}),
                    decoration: InputDecoration(
                      labelText: 'Deck Name',
                      hintText: 'e.g. Networking Terms',
                      counterText: '',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Please enter a deck name';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),

                  // Description
                  TextFormField(
                    controller: _descriptionController,
                    maxLines: 2,
                    maxLength: 150,
                    textCapitalization: TextCapitalization.sentences,
                    decoration: InputDecoration(
                      labelText: 'Description (optional)',
                      hintText: 'What is this deck about?',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),

                  const Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Deck color',
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Palette Colors
                  // Grouped by palette (Sunset / Ocean / Forest), 4 shades each
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: List.generate(CardPalettes.swatches.length, (
                      groupIndex,
                    ) {
                      final groupColors = CardPalettes.swatches[groupIndex];
                      final groupStart = groupIndex * groupColors.length;

                      return Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: Row(
                          children: List.generate(groupColors.length, (i) {
                            final flatIndex = groupStart + i;
                            final color = groupColors[i];
                            final isSelected = flatIndex == _selectedColorIndex;

                            return Expanded(
                              child: Padding(
                                padding: EdgeInsets.only(
                                  right: i != groupColors.length - 1 ? 8 : 0,
                                ),
                                child: GestureDetector(
                                  onTap: () => setState(
                                    () => _selectedColorIndex = flatIndex,
                                  ),
                                  child: AnimatedContainer(
                                    duration: const Duration(milliseconds: 150),
                                    height: 40,
                                    decoration: BoxDecoration(
                                      color: color,
                                      borderRadius: BorderRadius.circular(10),
                                      border: Border.all(
                                        color: isSelected
                                            ? Colors.black87
                                            : Colors.transparent,
                                        width: 2.5,
                                      ),
                                    ),
                                    alignment: Alignment.center,
                                    child: isSelected
                                        ? const Icon(
                                            Icons.check,
                                            color: Colors.white,
                                            size: 18,
                                          )
                                        : null,
                                  ),
                                ),
                              ),
                            );
                          }),
                        ),
                      );
                    }),
                  ),
                  const SizedBox(height: 24),

                  SizedBox(
                    height: 50,
                    child: ElevatedButton(
                      onPressed: _isSubmitting ? null : _createDeck,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: selectedColor,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: _isSubmitting
                          ? const SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(
                                color: Colors.white,
                                strokeWidth: 2,
                              ),
                            )
                          : const Text(
                              'Create Deck',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: Colors.white,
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
    );
  }
}
