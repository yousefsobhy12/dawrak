import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../features/auth/data/datasources/supabase_auth_data_source.dart';
import '../../features/auth/data/repositories/auth_repository_impl.dart';
import '../../features/auth/domain/repositories/auth_repository.dart';
import '../../features/auth/domain/usecases/auth_usecases.dart';
import '../../features/auth/presentation/cubit/auth_cubit.dart';
import '../preferences/preferences_cubit.dart';

final GetIt getIt = GetIt.instance;

/// Registers the app's dependencies. [supabaseClient] is null when
/// the app started without the Supabase dart-defines; auth then
/// reports "not configured" while the UI still renders.
Future<void> configureDependencies({
  required SupabaseClient? supabaseClient,
}) async {
  final preferences = await SharedPreferences.getInstance();
  getIt.registerSingleton<SharedPreferences>(preferences);
  getIt.registerSingleton<PreferencesCubit>(PreferencesCubit(preferences));

  getIt.registerSingleton<AuthDataSource>(
    SupabaseAuthDataSource(supabaseClient),
  );
  getIt.registerSingleton<AuthRepository>(
    AuthRepositoryImpl(getIt<AuthDataSource>()),
  );

  final repository = getIt<AuthRepository>();
  getIt.registerSingleton<AuthCubit>(
    AuthCubit(
      repository: repository,
      signIn: SignIn(repository),
      signUp: SignUp(repository),
      verifySignUpOtp: VerifySignUpOtp(repository),
      resendSignUpOtp: ResendSignUpOtp(repository),
      requestPasswordReset: RequestPasswordReset(repository),
      resetPassword: ResetPassword(repository),
      signOut: SignOut(repository),
    ),
  );
}
