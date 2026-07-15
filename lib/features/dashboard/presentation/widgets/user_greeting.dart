import 'dart:async';

import 'package:emoria_anki_like/features/auth/presentation/bloc/auth_bloc_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class UserGreeting extends StatefulWidget {
  const UserGreeting({super.key});

  @override
  State<UserGreeting> createState() => _UserGreetingState();
}

class _UserGreetingState extends State<UserGreeting> {
  DateTime _now = DateTime.now();
  Timer? _timer;

  String get _greeting {
    final hour = _now.hour;

    if (hour < 12) {
      return 'Good morning';
    }
    if (hour < 17) {
      return 'Good afternoon';
    }
    return 'Good evening';
  }

  String get _userName {
    final state = context.watch<AuthBlocBloc>().state;

    if (state is AuthSuccess && state.u.name.trim().isNotEmpty) {
      return state.u.name.trim();
    }

    return 'there';
  }

  void _updateGreeting() {
    if (!mounted) {
      return;
    }

    setState(() {
      _now = DateTime.now();
    });
  }

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(
      const Duration(minutes: 1),
      (_) => _updateGreeting(),
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Text(
      '$_greeting, $_userName',
      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
        fontFamily: 'Comfortaa',
        fontWeight: FontWeight.w700,
        color: const Color.fromARGB(255, 252, 252, 252),
      ),
      textAlign: TextAlign.start,
    );
  }
}
