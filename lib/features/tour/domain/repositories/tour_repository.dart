// Domain Interface
import '../../../../core/error/failures.dart';
import '../../../../core/error/result.dart';
import '../entities/site_stop.dart';

abstract interface class TourRepository {
  Future<Result<List<SiteStop>, Failure>> getDailyStops(String courierId);
  Stream<List<SiteStop>> watchUrgentStopsRealtime(String courierId);
  Future<Result<SiteStop, Failure>> checkInSite(String siteId);
  Future<Result<SiteStop, Failure>> completeSitePickup({
    required SiteStop updatedStop,
    required String compressedPhotoPath,
  });
}