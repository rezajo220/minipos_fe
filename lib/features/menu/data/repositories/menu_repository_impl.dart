import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:flutter/widgets.dart';
import 'package:mini_pos_flutter/core/error/failure.dart';
import 'package:mini_pos_flutter/features/menu/domain/repositories/menu_repository.dart';
import '../../domain/entities/menu.dart';
import '../datasources/menu_remote_data_source.dart';

class MenuRepositoryImpl implements MenuRepository {
  final MenuRemoteDataSource remoteDataSource;

  MenuRepositoryImpl(this.remoteDataSource);

  @override
  Future<Either<Failure, List<Menu>>> getAll(BuildContext context) async {
    try {
      final menus = await remoteDataSource.getMenus();
      return Right(menus);
    } on DioException catch (e) {
      return Left(ServerFailure(e.message ?? 'Failed to load menus'));
    }
  }

  @override
  Future<Either<Failure, void>> create(
    BuildContext context,
    String name,
    String description,
    double price,
    List<Map<String, dynamic>> bom,
  ) async {
    try {
      await remoteDataSource.createMenu({
        'name': name,
        'description': description,
        'price': price,
        'bom': bom,
      });
      return const Right(null);
    } on DioException catch (e) {
      return Left(ServerFailure(e.message ?? 'Failed to create menu'));
    }
  }

  @override
  Future<Either<Failure, void>> update(
    BuildContext context,
    int id,
    String name,
    String description,
    double price,
  ) async {
    try {
      await remoteDataSource.updateMenu(id, {
        'name': name,
        'description': description,
        'price': price,
      });
      return const Right(null);
    } on DioException catch (e) {
      return Left(ServerFailure(e.message ?? 'Failed to update menu'));
    }
  }

  @override
  Future<Either<Failure, void>> setBOM(
    BuildContext context,
    int menuId,
    List<Map<String, dynamic>> bom,
  ) async {
    try {
      await remoteDataSource.setBOM(menuId, bom);
      return const Right(null);
    } on DioException catch (e) {
      return Left(ServerFailure(e.message ?? 'Failed to update BOM'));
    }
  }

  @override
  Future<Either<Failure, void>> delete(BuildContext context, int id) async {
    try {
      await remoteDataSource.deleteMenu(id);
      return const Right(null);
    } on DioException catch (e) {
      return Left(ServerFailure(e.message ?? 'Failed to delete menu'));
    }
  }
}