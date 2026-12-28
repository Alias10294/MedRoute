import '../../../../core/error/failures.dart';
import '../../../../core/error/result.dart';
import '../entities/tube_type.dart';

abstract interface class AdminTubesRepository {
  /// Récupère les types de tubes triés par ordre d'affichage.
  Future<Result<List<TubeType>, Failure>> getTubeTypes();

  /// Crée un nouveau type de tube.
  Future<Result<TubeType, Failure>> createTubeType(TubeType tube);

  /// Modifie un type de tube existant.
  Future<Result<TubeType, Failure>> updateTubeType(TubeType tube);

  /// Supprime un type de tube par son identifiant.
  Future<Result<void, Failure>> deleteTubeType(String id);
}