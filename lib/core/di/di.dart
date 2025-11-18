import 'package:api_client/data/repository/http_service_repository.dart';
import 'package:api_client/data/repository/local_storage_repository_req.dart';
import 'package:api_client/data/repository/local_storage_repository_res.dart';
import 'package:api_client/data/repository/secure_storage_repository.dart';
import 'package:api_client/domain/repository/dio_http_service_repo_impl.dart';
import 'package:api_client/domain/repository/localstore_local_storage_req_impl.dart';
import 'package:api_client/domain/repository/localstore_local_storage_res_impl.dart';
import 'package:api_client/domain/repository/secure_storage_repo_impl.dart';

import 'package:api_client/main.dart';
// import 'package:api_client/objectbox.g.dart';
import 'package:get_it/get_it.dart';

final getIt = GetIt.instance;

void configureDependencies() async {
  // repositories

  getIt.registerLazySingleton<HttpServiceRepository>(
    () => DioHttpServiceRepoImpl(), // http service for make request
  );

  getIt.registerLazySingleton<SecureStorageRepository>(
    () => SecureStorageRepoImpl(),
  ); // secure storage for save keys

  //final objectBoxStore = await createStoreForResponse();  /// using for openbox localstorage

  // getIt.registerLazySingleton<LocalStorageRepository>(
  //   () => ObjectBoxLocalStorageImpl(store: objectBoxStore),
  // ); //local storage for save response

  getIt.registerLazySingleton<LocalStorageRepositoryRes>(
    () => LocalstoreLocalStorageImpl_response(),
  ); //local storage for save response

    getIt.registerLazySingleton<LocalStorageRepositoryReq>(
    () => LocalstoreLocalStorageImpl_request(),
  ); //local storage for save response

  logger.i('Configured dependencies');
}

// Future<Store> createStoreForResponse() async {
//   final docsDir = await getApplicationDocumentsDirectory();
//   final store = await openStore(directory: docsDir.path + "obx-store");

//   logger.i('Store inited');
//   return store;
// }
