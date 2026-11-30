import 'package:cupertino_ui/cupertino_ui.dart'
    show GlobalCupertinoLocalizations;
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sillage/core/theme/sillage_theme.dart';
import 'package:sillage/features/onboarding/onboarding_screen.dart';
import 'package:sillage/features/shell/home_shell.dart';
import 'package:sillage/l10n/app_localizations.dart';

const _onboardingKey = 'sillage_onboarding_completed_v1';

class SillageApp extends ConsumerStatefulWidget {
  const SillageApp({super.key});

  @override
  ConsumerState<SillageApp> createState() => _SillageAppState();
}

class _SillageAppState extends ConsumerState<SillageApp> {
  bool? _onboardingDone;

  @override
  void initState() {
    super.initState();
    _loadOnboarding();
  }

  Future<void> _loadOnboarding() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _onboardingDone = prefs.getBool(_onboardingKey) ?? false;
    });
  }

  Future<void> _completeOnboarding() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_onboardingKey, true);
    setState(() => _onboardingDone = true);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      onGenerateTitle: (context) => AppLocalizations.of(context).appName,
      theme: buildSillageTheme(brightness: Brightness.light),
      darkTheme: buildSillageTheme(brightness: Brightness.dark),
      themeMode: ThemeMode.system,
      localizationsDelegates: [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
      home: _onboardingDone == null
          ? const Scaffold(body: Center(child: CircularProgressIndicator()))
          : _onboardingDone!
              ? const HomeShell()
              : OnboardingScreen(onCompleted: _completeOnboarding),
    );
  }
}
