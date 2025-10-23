import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:flutter/widgets.dart';
import 'package:mini_pos_flutter/core/error/failure.dart';
import 'package:mini_pos_flutter/core/network/app_api.dart';
import 'package:mini_pos_flutter/features/material/data/datasource/material_remote_data_source.dart';
import 'package:mini_pos_flutter/features/material/domain/repositories/material_repository.dart';
import '../../domain/entities/material.dart';

class MaterialRepositoryImpl implements MaterialRepository {
  final MaterialRemoteDataSource remoteDataSource;

  MaterialRepositoryImpl(this.remoteDataSource);

  @override
  Future<Either<Failure, List<Material>>> getAll(BuildContext context) async {
    try {
      final materials = await remoteDataSource.getMaterials();
      return Right(materials);
    } on DioException catch (e) {
      return Left(ServerFailure(e.message ?? 'Failed to load materials'));
    }
  }

  @override
  Future<Either<Failure, void>> create(BuildContext context, Material material) async {
    try {
      await remoteDataSource.createMaterial(
        name: material.name,
        stock: material.stock,
        unit: material.unit,
      );
      return const Right(null);
    } on DioException catch (e) {
      return Left(ServerFailure(e.message ?? 'Failed to create material'));
    }
  }

  @override
  Future<Either<Failure, void>> update(BuildContext context, Material material) async {
    try {
      await remoteDataSource.updateMaterial(material.id, {
        'name': material.name,
        'stock': material.stock,
        'unit': material.unit,
      });
      return const Right(null);
    } on DioException catch (e) {
      return Left(ServerFailure(e.message ?? 'Failed to update material'));
    }
  }

  @override
  Future<Either<Failure, void>> delete(BuildContext context, int id) async {
    try {
      await remoteDataSource.deleteMaterial(id);
      return const Right(null);
    } on DioException catch (e) {
      return Left(ServerFailure(e.message ?? 'Failed to delete material'));
    }
  }
}