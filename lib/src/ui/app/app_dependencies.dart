import 'package:dio/dio.dart';
import 'package:feature_settings/feature_settings.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../domain/environment_settings.dart';
import '../../domain/repositories/appointment_repository.dart';
import '../../domain/repositories/salon_repository.dart';
import '../../external/datasources/appointment_datasource.dart';
import '../../external/datasources/salon_datasource.dart';
import '../../external/datasources/static_appointment_datasource.dart';
import '../../external/datasources/static_salon_datasource.dart';
import '../../external/interceptors/dio_failure_handling_interceptor.dart';
import '../../external/repositories/appointment_repository_impl.dart';
import '../../external/repositories/salon_repository_impl.dart';
import '../../external/stores/appointment_history_store.dart';
import '../../external/stores/salon_catalog_store.dart';

class AppDependencies {
  static final GetIt _app = GetIt.asNewInstance();

  static void init() {
    _registerAll(_app);
  }

  static void _registerAll(GetIt locator) {
    const environment = EnvironmentSettings();
    final dio = Dio();

    dio.interceptors.add(DioFailureHandlingInterceptor(environment));

    locator.registerSingleton(environment);

    locator.registerSingleton(dio);

    locator.registerLazySingleton(SalonCatalogStore.new);

    locator.registerLazySingleton(AppointmentHistoryStore.new);

    locator.registerFactory<SalonDatasource>(
      () => StaticSalonDatasource(locator.get()),
    );

    locator.registerFactory<AppointmentDatasource>(
      () => StaticAppointmentDatasource(
        locator.get(),
        locator.get(),
      ),
    );

    locator.registerFactory<SalonRepository>(
      () => SalonRepositoryImpl(locator.get()),
    );

    locator.registerFactory<AppointmentRepository>(
      () => AppointmentRepositoryImpl(
        locator.get(),
        locator.get(),
      ),
    );

    locator.registerFactory<SettingsDatasource>(() {
      final preferences = SharedPreferencesAsync();

      return JsonTextSettingsDatasource(
        readText: () => preferences.getString('settings'),
        writeText: (text) => preferences.setString('settings', text),
      );
    });

    locator.registerLazySingleton(
      () => Settings(locator.get(), plugins: const [AppearanceSettings()]),
    );
  }

  static void restart() {
    _app.reset();
  }

  static T get<T extends Object>({
    dynamic param1,
    dynamic param2,
    String? instanceName,
    Type? type,
  }) => _app.get();

  static void registerSingleton<T extends Object>(T instance) {
    _app.registerSingleton(instance);
  }
}
