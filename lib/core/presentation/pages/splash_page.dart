import 'dart:developer';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quiz_app/app/constants/asset_paths.dart';
import 'package:quiz_app/features/auth/presentation/cubit/cubit.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  late AuthCubit cubit;
  bool _imagesReady = false;
  bool _precacheStarted = false;

  Future<void> _initializeSplash() async {
    try {
      await precacheImage(const AssetImage(AssetPaths.splashLogo), context);

      if (!mounted) return;
    } catch (e) {
      log(e.toString());
    } finally {
      setState(() {
        _imagesReady = true;
      });
    }
  }

  @override
  void initState() {
    super.initState();
    cubit = context.read<AuthCubit>();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Future.delayed(const Duration(seconds: 1), () {
        cubit.checkAuth();
      });
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_precacheStarted) return;
    _precacheStarted = true;
    _initializeSplash();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: _imagesReady
            ? Image.asset(AssetPaths.splashLogo)
            : const SizedBox.shrink(),
      ),
    );
  }
}
