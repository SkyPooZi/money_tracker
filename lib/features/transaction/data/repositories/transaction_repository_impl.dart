import 'package:dartz/dartz.dart';
import 'package:sqflite/sqflite.dart';

import '../../../../core/exception/app_exception.dart';
import '../../domain/entities/transaction_entity.dart';
import '../../domain/repositories/transaction_repository.dart';
import '../datasources/local/transaction_local_data_source.dart';
import '../models/transaction_model.dart';

class TransactionRepositoryImpl extends TransactionRepository {
  final TransactionLocalDataSource transactionLocalDataSource;

  TransactionRepositoryImpl({required this.transactionLocalDataSource});

  static const _databaseError = AppException(
    message: 'Terjadi kesalahan pada database',
  );

  @override
  Future<Either<AppException, List<TransactionEntity>>>
  getAllTransaction() async {
    try {
      List<TransactionModel> resultModel = await transactionLocalDataSource
          .getAllTransaction();
      List<TransactionEntity> result = resultModel
          .map((e) => e.toEntity())
          .toList();
      return Right(result);
    } on AppException catch (e) {
      return Left(e);
    } on DatabaseException {
      return const Left(_databaseError);
    }
  }

  @override
  Future<Either<AppException, TransactionEntity>> getDetailTransaction({
    required int id,
  }) async {
    try {
      TransactionModel resultModel = await transactionLocalDataSource
          .getDetailTransaction(id: id);
      return Right(resultModel.toEntity());
    } on AppException catch (e) {
      return Left(e);
    } on DatabaseException {
      return const Left(_databaseError);
    }
  }

  @override
  Future<Either<AppException, TransactionEntity>> addTransaction({
    required TransactionEntity transaction,
  }) async {
    try {
      TransactionModel resultModel = await transactionLocalDataSource
          .addTransaction(transaction: TransactionModel.fromEntity(transaction));
      return Right(resultModel.toEntity());
    } on AppException catch (e) {
      return Left(e);
    } on DatabaseException {
      return const Left(_databaseError);
    }
  }

  @override
  Future<Either<AppException, Unit>> updateTransaction({
    required TransactionEntity transaction,
  }) async {
    try {
      await transactionLocalDataSource.updateTransaction(
        transaction: TransactionModel.fromEntity(transaction),
      );
      return const Right(unit);
    } on AppException catch (e) {
      return Left(e);
    } on DatabaseException {
      return const Left(_databaseError);
    }
  }

  @override
  Future<Either<AppException, Unit>> deleteTransaction({
    required int id,
  }) async {
    try {
      await transactionLocalDataSource.deleteTransaction(id: id);
      return const Right(unit);
    } on AppException catch (e) {
      return Left(e);
    } on DatabaseException {
      return const Left(_databaseError);
    }
  }
}
