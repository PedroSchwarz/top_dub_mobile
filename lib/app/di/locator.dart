import 'package:get_it/get_it.dart';
import 'package:top_dub/app/app_config.dart';
import 'package:top_dub/core/network/api_client.dart';
import 'package:top_dub/features/jobs/data/jobs_repository.dart';
import 'package:top_dub/features/jobs/presentation/bloc/jobs_search_bloc.dart';
import 'package:top_dub/features/rentals/data/rentals_repository.dart';
import 'package:top_dub/features/rentals/presentation/bloc/rental_detail_cubit.dart';
import 'package:top_dub/features/rentals/presentation/bloc/rentals_search_bloc.dart';

final locator = GetIt.instance;

Future<void> setupLocator({required AppConfig config}) async {
  locator
    ..registerSingleton<AppConfig>(config)
    // network
    ..registerLazySingleton<ApiClient>(() => ApiClient(baseUri: config.apiBaseUri), dispose: (c) => c.close())
    // repositories
    ..registerLazySingleton<RentalsRepository>(() => RentalsRepository(client: locator()))
    ..registerLazySingleton<JobsRepository>(() => JobsRepository(client: locator()))
    // screen blocs: factories, closed by the Page that created them
    ..registerFactory<RentalsSearchBloc>(() => RentalsSearchBloc(repository: locator()))
    ..registerFactory<RentalDetailCubit>(() => RentalDetailCubit(repository: locator()))
    ..registerFactory<JobsSearchBloc>(() => JobsSearchBloc(repository: locator()));
}
