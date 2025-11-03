import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/constants/colors.dart';
import '../../data/providers/auth_provider.dart';
import '../widgets/loading_indicator.dart';
import '../../app_router.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<Color?> _colorAnimation;

  @override
  void initState() {
    super.initState();

    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    );

    _colorAnimation = ColorTween(
      begin: AppColors.primary,
      end: AppColors.accent,
    ).animate(_animationController);

    _animationController.repeat(reverse: true);

    Timer(const Duration(seconds: 3), _navigateNext);
  }

  void _navigateNext() {
    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    if (authProvider.user != null) {
      Navigator.of(context).pushReplacementNamed(AppRouter.home);
    } else {
      // Skip login for now and go straight to home
      Navigator.of(context).pushReplacementNamed(AppRouter.home);
    }
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final logoSize = MediaQuery.of(context).size.width * 0.4;

    return Scaffold(
      body: AnimatedBuilder(
        animation: _colorAnimation,
        builder: (context, child) {
          return Container(
            color: _colorAnimation.value,
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Image.network(
                    'https://images.unsplash.com/photo-1606813909168-7b1f2f7c9c86?auto=format&fit=crop&w=150&q=80',
                    width: logoSize,
                    height: logoSize,
                    fit: BoxFit.cover,
                  ),
                  const SizedBox(height: 24),
                  const LoadingIndicator(),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
