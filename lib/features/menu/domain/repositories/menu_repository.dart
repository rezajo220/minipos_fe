import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import '../../../../core/error/failure.dart';
import '../entities/menu.dart';

abstract class MenuRepository {
  Future<Either<Failure, List<Menu>>> getAll(BuildContext context);
  Future<Either<Failure, void>> create(
    BuildContext context,
    String name,
    String description,
    double price,
    List<Map<String, dynamic>> bom,
  );
  Future<Either<Failure, void>> update(
    BuildContext context,
    int id,
    String name,
    String description,
    double price,
  );
  Future<Either<Failure, void>> setBOM(
    BuildContext context,
    int menuId,
    List<Map<String, dynamic>> bom,
  );
  Future<Either<Failure, void>> delete(BuildContext context, int id);
}