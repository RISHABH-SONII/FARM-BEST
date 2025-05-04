library get_it;
import 'package:bakulfresh/repository/IAddressRepository.dart';
import 'package:bakulfresh/repository/IHomeRepository.dart';
import 'package:bakulfresh/repository/IMembershipRepository.dart';
import 'package:bakulfresh/repository/IProductsRepository.dart';
import 'package:bakulfresh/repository/IWalletRepository.dart';
import 'package:bakulfresh/ui/address/address_cubit.dart';
import 'package:bakulfresh/ui/cart/cart_cubit.dart';
import 'package:bakulfresh/ui/category/category_cubit.dart';
import 'package:bakulfresh/ui/landing/landing_cubit.dart';
import 'package:bakulfresh/ui/membership/membership_cubit.dart';
import 'package:bakulfresh/ui/placeOrder/place_order_cubit.dart';
import 'package:bakulfresh/ui/termsAndCondition/terms_condition_cubit.dart';
import 'package:bakulfresh/ui/wallet/wallet_cubit.dart';
import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import '../env/enviroment.dart';
import '../network/rest_client.dart';
import '../repository/IUserRepository.dart';
import '../ui/helpAndSupport/help_cubit.dart';
import '../ui/home/home_cubit.dart';
import '../ui/pastOrders/my_order_cubit.dart';
import '../utils/shared_pref.dart';

final getIt = GetIt.instance;

void setup() {
  getIt.registerSingleton<SharedPref>(SharedPref());
  Dio dio = Dio();
  dio.interceptors.add(PrettyDioLogger());
  /*dio.interceptors.add(
    LogInterceptor(
      request: true,
      requestHeader: true,
      requestBody: true,
      responseHeader: true,
      responseBody: true,
      error: true,
      logPrint: (logVal) => print(logVal),
    ),
  );*/

  ///register singleton class
  getIt.registerSingleton<Dio>(dio);
  getIt.registerSingleton<RestClient>(
      RestClient(getIt(), baseUrl: Environment().config.baseUrl));

  ///repository
  getIt.registerLazySingleton<IUserRepository>(
          () => UserRepository(restClient: getIt<RestClient>()));
  getIt.registerLazySingleton<IHomeRepository>(
          () => HomeRepository(restClient: getIt<RestClient>()));
  getIt.registerLazySingleton<IProductsRepository>(
          () => ProductsRepository(restClient: getIt<RestClient>()));
  getIt.registerLazySingleton<IMembershipRepository>(
          () => MembershipRepository(restClient: getIt<RestClient>()));
  getIt.registerLazySingleton<IAddressRepository>(
          () => AddressRepository(restClient: getIt<RestClient>()));
  getIt.registerLazySingleton<IWalletRepository>(
          () => WalletRepository(restClient: getIt<RestClient>()));


  ///blocs/cubit
  getIt.registerLazySingleton<LandingCubit>(
          () => LandingCubit(userRepository: getIt<IUserRepository>()));
  getIt.registerLazySingleton<HomeCubit>(
          () => HomeCubit(homeRepository: getIt<IHomeRepository>()));
  getIt.registerLazySingleton<CategoryCubit>(
          () => CategoryCubit(productsRepository: getIt<IProductsRepository>()));
  getIt.registerLazySingleton<MembershipCubit>(
          () => MembershipCubit(
              membershipRepository: getIt<IMembershipRepository>(),
              productsRepository: getIt<IProductsRepository>()
          ));
  getIt.registerLazySingleton<AddressCubit>(
          () => AddressCubit(
              addressRepository: getIt<IAddressRepository>(),
              productsRepository: getIt<IProductsRepository>()
          ));
  getIt.registerLazySingleton<CartCubit>(
          () => CartCubit(productsRepository: getIt<IProductsRepository>()));
  getIt.registerLazySingleton<TermsConditionCubit>(
          () => TermsConditionCubit(userRepository: getIt<IUserRepository>()));
  getIt.registerLazySingleton<PlaceOrderCubit>(
          () => PlaceOrderCubit(productsRepository: getIt<IProductsRepository>()));
  getIt.registerLazySingleton<WalletCubit>(
          () => WalletCubit(walletRepository: getIt<IWalletRepository>()));
  getIt.registerLazySingleton<MyOrderCubit>(
          () => MyOrderCubit(productsRepository: getIt<IProductsRepository>()));
  getIt.registerLazySingleton<HelpCubit>(
          () => HelpCubit(homeRepository: getIt<IHomeRepository>()));

}

