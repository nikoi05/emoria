import 'dart:math';

import 'package:emoria_anki_like/core/util/uuid_generator.dart';
import 'package:emoria_anki_like/features/decks_working_folder/data/model/deck_model.dart';
import 'package:emoria_anki_like/features/decks_working_folder/domain/entities/deck_entity.dart';
import 'package:emoria_anki_like/features/decks_working_folder/presentation/bloc/deck_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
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
  final _random = Random.secure();
  int _selectedColorIndex = 0;
  AlgoType _algorithm = AlgoType.sm2;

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
        backgroundColor: '#fffff',
      ),
    );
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
          constraints: const BoxConstraints(maxWidth: 400),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisSize:MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                    
                ],),
            ),
          ),
        ),
      ),
    );
  }
}
