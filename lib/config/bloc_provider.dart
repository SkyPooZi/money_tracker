import 'package:flutter_bloc/flutter_bloc.dart';

import '../common/bloc/data_changed/data_changed_cubit.dart';
import '../common/bloc/user/user_profile_cubit.dart';
import '../features/analytics/data/datasources/local/analytics_local_data_source_impl.dart';
import '../features/analytics/data/repositories/analytics_repository_impl.dart';
import '../features/analytics/domain/usecases/get_analytics_summary.dart';
import '../features/analytics/domain/usecases/get_category_transactions.dart';
import '../features/analytics/presentation/pages/analytics/bloc/analytics/analytics_bloc.dart';
import '../features/analytics/presentation/pages/category_transactions/bloc/category_transactions/category_transactions_bloc.dart';
import '../features/home/data/datasources/local/home_local_data_source_impl.dart';
import '../features/home/data/repositories/home_repository_impl.dart';
import '../features/home/domain/usecases/get_home_summary.dart';
import '../features/home/presentation/pages/home/bloc/home/home_bloc.dart';
import '../features/navigation/presentation/bloc/navbar_cubit.dart';
import '../features/profile/data/datasources/local/profile_local_data_source_impl.dart';
import '../features/profile/data/repositories/profile_repository_impl.dart';
import '../features/profile/domain/usecases/get_profile_stats.dart';
import '../features/profile/presentation/pages/edit_profile/bloc/edit_profile/edit_profile_bloc.dart';
import '../features/profile/presentation/pages/profile/bloc/profile/profile_bloc.dart';
import '../features/transaction/data/datasources/local/transaction_local_data_source_impl.dart';
import '../features/transaction/data/repositories/transaction_repository_impl.dart';
import '../features/transaction/domain/usecases/add_transaction.dart';
import '../features/transaction/domain/usecases/delete_transaction.dart';
import '../features/transaction/domain/usecases/get_all_transaction.dart';
import '../features/transaction/domain/usecases/get_detail_transaction.dart';
import '../features/transaction/domain/usecases/update_transaction.dart';
import '../features/transaction/presentation/pages/detail_transaction/bloc/detail_transaction/detail_transaction_bloc.dart';
import '../features/transaction/presentation/pages/form_transaction/bloc/form_transaction/form_transaction_bloc.dart';
import '../features/transaction/presentation/pages/transaction/bloc/transaction/transaction_bloc.dart';

class AppProviders {
  final providers = [
    BlocProvider<NavbarCubit>(
      create: (context) {
        return NavbarCubit();
      },
    ),
    BlocProvider<DataChangedCubit>(
      create: (context) {
        return DataChangedCubit();
      },
    ),
    BlocProvider<UserProfileCubit>(
      create: (context) {
        return UserProfileCubit()..loadProfile();
      },
    ),
    BlocProvider<HomeBloc>(
      create: (context) {
        final homeRepository = HomeRepositoryImpl(
          homeLocalDataSource: HomeLocalDataSourceImpl(),
        );
        return HomeBloc(
          getHomeSummary: GetHomeSummary(homeRepository: homeRepository),
        );
      },
    ),
    BlocProvider<TransactionBloc>(
      create: (context) {
        final transactionRepository = TransactionRepositoryImpl(
          transactionLocalDataSource: TransactionLocalDataSourceImpl(),
        );
        return TransactionBloc(
          getAllTransaction: GetAllTransaction(
            transactionRepository: transactionRepository,
          ),
          deleteTransaction: DeleteTransaction(
            transactionRepository: transactionRepository,
          ),
        );
      },
    ),
    BlocProvider<DetailTransactionBloc>(
      create: (context) {
        final transactionRepository = TransactionRepositoryImpl(
          transactionLocalDataSource: TransactionLocalDataSourceImpl(),
        );
        return DetailTransactionBloc(
          getDetailTransaction: GetDetailTransaction(
            transactionRepository: transactionRepository,
          ),
          deleteTransaction: DeleteTransaction(
            transactionRepository: transactionRepository,
          ),
        );
      },
    ),
    BlocProvider<FormTransactionBloc>(
      create: (context) {
        final transactionRepository = TransactionRepositoryImpl(
          transactionLocalDataSource: TransactionLocalDataSourceImpl(),
        );
        return FormTransactionBloc(
          addTransaction: AddTransaction(
            transactionRepository: transactionRepository,
          ),
          updateTransaction: UpdateTransaction(
            transactionRepository: transactionRepository,
          ),
          getDetailTransaction: GetDetailTransaction(
            transactionRepository: transactionRepository,
          ),
        );
      },
    ),
    BlocProvider<AnalyticsBloc>(
      create: (context) {
        final analyticsRepository = AnalyticsRepositoryImpl(
          analyticsLocalDataSource: AnalyticsLocalDataSourceImpl(),
        );
        return AnalyticsBloc(
          getAnalyticsSummary: GetAnalyticsSummary(
            analyticsRepository: analyticsRepository,
          ),
        );
      },
    ),
    BlocProvider<CategoryTransactionsBloc>(
      create: (context) {
        final analyticsRepository = AnalyticsRepositoryImpl(
          analyticsLocalDataSource: AnalyticsLocalDataSourceImpl(),
        );
        return CategoryTransactionsBloc(
          getCategoryTransactions: GetCategoryTransactions(
            analyticsRepository: analyticsRepository,
          ),
        );
      },
    ),
    BlocProvider<ProfileBloc>(
      create: (context) {
        final profileRepository = ProfileRepositoryImpl(
          profileLocalDataSource: ProfileLocalDataSourceImpl(),
        );
        return ProfileBloc(
          getProfileStats: GetProfileStats(profileRepository: profileRepository),
        );
      },
    ),
    BlocProvider<EditProfileBloc>(
      create: (context) {
        return EditProfileBloc(
          userProfileCubit: context.read<UserProfileCubit>(),
        );
      },
    ),
  ];
}
