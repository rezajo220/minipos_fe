import 'package:dartz/dartz.dart';
import 'package:flutter/widgets.dart';
import '../../../../core/error/failure.dart';
import '../entities/material.dart';

abstract class MaterialRepository {
  Future<Either<Failure, List<Material>>> getAll(BuildContext context);
  Future<Either<Failure, void>> create(BuildContext context, Material material);
  Future<Either<Failure, void>> update(BuildContext context, Material material);
  Future<Either<Failure, void>> delete(BuildContext context, int id);
}