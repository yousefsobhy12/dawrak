import 'package:dawrak/core/l10n/gen/app_localizations.dart';
import 'package:dawrak/core/preferences/preferences_cubit.dart';
import 'package:dawrak/core/router/app_router.dart';
import 'package:dawrak/core/theme/app_colors.dart';
import 'package:dawrak/core/theme/app_theme.dart';
import 'package:dawrak/core/widgets/booking_summary_bar.dart';
import 'package:dawrak/core/widgets/otp_input.dart';
import 'package:dawrak/features/auth/domain/repositories/auth_repository.dart';
import 'package:dawrak/features/auth/domain/usecases/auth_usecases.dart';
import 'package:dawrak/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:dawrak/features/auth/presentation/pages/sign_in_page.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MockAuthRepository extends Mock implements AuthRepository {}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late MockAuthRepository repository;
  late AuthCubit authCubit;
  late PreferencesCubit preferencesCubit;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    preferencesCubit = PreferencesCubit(await SharedPreferences.getInstance());
    repository = MockAuthRepository();
    // Not configured: screens must still render for visual testing.
    when(() => repository.isConfigured).thenReturn(false);
    when(() => repository.currentUser).thenReturn(null);
    when(() => repository.authStateChanges)
        .thenAnswer((_) => const Stream.empty());
    authCubit = AuthCubit(
      repository: repository,
      signIn: SignIn(repository),
      signUp: SignUp(repository),
      verifySignUpOtp: VerifySignUpOtp(repository),
      resendSignUpOtp: ResendSignUpOtp(repository),
      requestPasswordReset: RequestPasswordReset(repository),
      resetPassword: ResetPassword(repository),
      signOut: SignOut(repository),
    );
  });

  tearDown(() async {
    await authCubit.close();
    await preferencesCubit.close();
  });

  Widget wrap(
    Widget child, {
    Locale locale = const Locale('ar'),
    bool dark = false,
  }) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<PreferencesCubit>.value(value: preferencesCubit),
        BlocProvider<AuthCubit>.value(value: authCubit),
      ],
      child: MaterialApp(
        theme: dark ? AppTheme.dark(locale) : AppTheme.light(locale),
        locale: locale,
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: const [
          AppLocalizations.delegate,
          ...GlobalMaterialLocalizations.delegates,
        ],
        home: child,
      ),
    );
  }

  testWidgets('sign-in renders in Arabic RTL light with guest entry', (
    tester,
  ) async {
    await tester.pumpWidget(wrap(const SignInPage()));
    await tester.pumpAndSettle();

    expect(find.text('مرحباً بعودتك'), findsOneWidget);
    expect(find.text('تسجيل الدخول'), findsWidgets);
    expect(find.text('التصفح كزائر'), findsOneWidget);
    // The not-configured banner is visible instead of a crash.
    expect(find.textContaining('الخدمة غير مهيأة بعد'), findsOneWidget);
    final context = tester.element(find.byType(SignInPage));
    expect(Directionality.of(context), TextDirection.rtl);
  });

  testWidgets('sign-in renders in English LTR dark', (tester) async {
    await tester.pumpWidget(
      wrap(const SignInPage(), locale: const Locale('en'), dark: true),
    );
    await tester.pumpAndSettle();

    expect(find.text('Welcome back'), findsOneWidget);
    expect(find.text('Browse as guest'), findsOneWidget);
    final context = tester.element(find.byType(SignInPage));
    expect(Directionality.of(context), TextDirection.ltr);
    expect(Theme.of(context).brightness, Brightness.dark);
  });

  testWidgets('sign-in validation shows localized errors', (tester) async {
    await tester.pumpWidget(wrap(const SignInPage()));
    await tester.pumpAndSettle();

    await tester.tap(find.widgetWithText(FilledButton, 'تسجيل الدخول'));
    await tester.pumpAndSettle();

    expect(find.text('يرجى إدخال البريد الإلكتروني'), findsOneWidget);
    expect(find.text('يرجى إدخال كلمة المرور'), findsOneWidget);
  });

  Future<void> pumpShell(
    WidgetTester tester, {
    required Locale locale,
    required bool dark,
  }) async {
    authCubit.continueAsGuest();
    final router = createAppRouter(authCubit);
    await tester.pumpWidget(
      MultiBlocProvider(
        providers: [
          BlocProvider<PreferencesCubit>.value(value: preferencesCubit),
          BlocProvider<AuthCubit>.value(value: authCubit),
        ],
        child: MaterialApp.router(
          theme: dark ? AppTheme.dark(locale) : AppTheme.light(locale),
          locale: locale,
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: const [
            AppLocalizations.delegate,
            ...GlobalMaterialLocalizations.delegates,
          ],
          routerConfig: router,
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  Color navLabelColor(WidgetTester tester, String keyName) {
    final text = tester.widget<Text>(
      find.descendant(
        of: find.byKey(ValueKey(keyName)),
        matching: find.byType(Text),
      ),
    );
    return text.style!.color!;
  }

  Color navIconColor(WidgetTester tester, String keyName) {
    final icon = tester.widget<Icon>(
      find.descendant(
        of: find.byKey(ValueKey(keyName)),
        matching: find.byType(Icon),
      ),
    );
    return icon.color!;
  }

  testWidgets('shell nav selected colors contrast in light mode', (
    tester,
  ) async {
    await pumpShell(tester, locale: const Locale('ar'), dark: false);

    expect(find.byKey(const ValueKey('nav-home')), findsOneWidget);
    // Selected: deep green on the warm sand pill.
    expect(navLabelColor(tester, 'nav-home'), AppColors.lightPrimary);
    expect(navIconColor(tester, 'nav-home'), AppColors.lightPrimary);
    // Unselected: muted on the glass bar itself.
    expect(navLabelColor(tester, 'nav-bookings'), AppColors.lightMuted);
    expect(navIconColor(tester, 'nav-account'), AppColors.lightMuted);
  });

  testWidgets('shell nav selected colors contrast in dark mode', (
    tester,
  ) async {
    await pumpShell(tester, locale: const Locale('en'), dark: true);

    // Selected: sage on the deep green pill.
    expect(
      navLabelColor(tester, 'nav-home'),
      AppColors.darkNavSelectedForeground,
    );
    expect(
      navIconColor(tester, 'nav-home'),
      AppColors.darkNavSelectedForeground,
    );
    expect(navLabelColor(tester, 'nav-bookings'), AppColors.darkMuted);
    expect(find.text('Home'), findsOneWidget);
  });

  testWidgets('booking summary bar renders and fires its action', (
    tester,
  ) async {
    var tapped = false;
    await tester.pumpWidget(
      wrap(
        Scaffold(
          body: Padding(
            padding: const EdgeInsets.all(20),
            child: BookingSummaryBar(
              title: 'الخميس 25 ديسمبر',
              subtitle: 'عيادة النيل، مدينة نصر',
              totalLabel: 'الإجمالي',
              totalValue: '300 جنيه',
              actionLabel: 'تأكيد الحجز',
              onAction: () => tapped = true,
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('300 جنيه'), findsOneWidget);
    await tester.tap(find.text('تأكيد الحجز'));
    expect(tapped, isTrue);
  });

  testWidgets('otp input collects six digits and accepts a paste', (
    tester,
  ) async {
    var code = '';
    await tester.pumpWidget(
      wrap(
        Scaffold(
          body: Padding(
            padding: const EdgeInsets.all(20),
            child: OtpInput(onChanged: (value) => code = value),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    final fields = find.byType(TextField);
    expect(fields, findsNWidgets(6));
    await tester.enterText(fields.first, '123456');
    await tester.pumpAndSettle();
    expect(code, '123456');
  });
}
