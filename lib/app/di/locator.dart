import 'package:get_it/get_it.dart';
import 'package:top_dub/app/app_config.dart';
import 'package:top_dub/core/network/api_client.dart';
import 'package:top_dub/features/home/presentation/bloc/home_cubit.dart';
import 'package:top_dub/features/jobs/data/jobs_repository.dart';
import 'package:top_dub/features/jobs/presentation/bloc/job_detail_cubit.dart';
import 'package:top_dub/features/jobs/presentation/bloc/jobs_search_bloc.dart';
import 'package:top_dub/features/news/data/news_repository.dart';
import 'package:top_dub/features/news/presentation/bloc/news_bloc.dart';
import 'package:top_dub/features/places/data/places_repository.dart';
import 'package:top_dub/features/places/presentation/bloc/places_bloc.dart';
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
    ..registerLazySingleton<NewsRepository>(() => NewsRepository(client: locator()))
    ..registerLazySingleton<PlacesRepository>(() => PlacesRepository(client: locator()))
    // screen blocs: factories, closed by the Page that created them
    ..registerFactory<RentalsSearchBloc>(() => RentalsSearchBloc(repository: locator()))
    ..registerFactory<RentalDetailCubit>(() => RentalDetailCubit(repository: locator()))
    ..registerFactory<JobsSearchBloc>(() => JobsSearchBloc(repository: locator()))
    ..registerFactoryParam<JobDetailCubit, String, void>((id, _) => JobDetailCubit(repository: locator(), id: id))
    ..registerFactory<NewsBloc>(() => NewsBloc(repository: locator()))
    ..registerFactory<PlacesBloc>(() => PlacesBloc(repository: locator()))
    ..registerFactory<HomeCubit>(() => HomeCubit(rentals: locator(), news: locator(), places: locator()));
}
