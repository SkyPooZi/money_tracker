import 'package:go_router/go_router.dart';

import '../features/analytics/presentation/pages/category_transactions/page/category_transactions_screen.dart';
import '../features/navigation/presentation/page/navbar_screen.dart';
import '../features/profile/presentation/pages/about/page/about_screen.dart';
import '../features/profile/presentation/pages/edit_profile/page/edit_profile_screen.dart';
import '../features/transaction/domain/entities/transaction_type.dart';
import '../features/transaction/presentation/pages/detail_transaction/page/detail_transaction_screen.dart';
import '../features/transaction/presentation/pages/form_transaction/page/form_transaction_screen.dart';

class Routes {
  static const String navbar = 'navbar';
  static const String detailTransaction = 'detail_transaction';
  static const String addTransaction = 'add_transaction';
  static const String editTransaction = 'edit_transaction';
  static const String categoryTransactions = 'category_transactions';
  static const String editProfile = 'edit_profile';
  static const String about = 'about';
}

class AppRouter {
  GoRouter get router => GoRouter(
    initialLocation: '/navbar',
    routes: [
      GoRoute(
        name: Routes.navbar,
        path: '/navbar',
        pageBuilder: (context, state) {
          final index = state.extra as int? ?? 0;
          return NoTransitionPage(child: NavbarScreen(index: index));
        },
      ),
      GoRoute(
        name: Routes.addTransaction,
        path: '/add_transaction',
        pageBuilder: (context, state) {
          return const NoTransitionPage(child: FormTransactionScreen());
        },
      ),
      GoRoute(
        name: Routes.editTransaction,
        path: '/edit_transaction/:id',
        pageBuilder: (context, state) {
          final id = int.parse(state.pathParameters['id']!);
          return NoTransitionPage(child: FormTransactionScreen(id: id));
        },
      ),
      GoRoute(
        name: Routes.detailTransaction,
        path: '/detail_transaction/:id',
        pageBuilder: (context, state) {
          final id = int.parse(state.pathParameters['id']!);
          return NoTransitionPage(child: DetailTransactionScreen(id: id));
        },
      ),
      GoRoute(
        name: Routes.categoryTransactions,
        path: '/category_transactions/:type/:category',
        pageBuilder: (context, state) {
          final type = TransactionType.fromDb(state.pathParameters['type']!);
          final category = state.pathParameters['category']!;
          return NoTransitionPage(
            child: CategoryTransactionsScreen(type: type, category: category),
          );
        },
      ),
      GoRoute(
        name: Routes.editProfile,
        path: '/edit_profile',
        pageBuilder: (context, state) {
          return const NoTransitionPage(child: EditProfileScreen());
        },
      ),
      GoRoute(
        name: Routes.about,
        path: '/about',
        pageBuilder: (context, state) {
          return const NoTransitionPage(child: AboutScreen());
        },
      ),
    ],
  );
}
