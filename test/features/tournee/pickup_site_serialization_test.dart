import 'package:flutter_test/flutter_test.dart';
import 'package:medroute/features/tournee/domain/entities/pickup_site.dart';

void main() {
  test('maps Supabase snake_case fields and nullable access instructions', () {
    final site = PickupSite.fromJson({
      'id': 'site-uuid',
      'tournee_id': 'route-1',
      'site_code': 'CAB-01',
      'name': 'Cabinet médical',
      'address': '1 rue du Test',
      'latitude': 50.1,
      'longitude': 3.2,
      'access_instructions': null,
      'scheduled_time': '2026-12-17T08:30:00.000Z',
      'cut_off_time': '2026-12-17T10:30:00.000Z',
      'is_urgent': true,
      'is_photo_required': true,
      'status': 'inProgress',
      'collected_tubes': {'edta': 2},
      'remote_photo_url': 'https://example.test/proof.jpg',
    });

    expect(site.tourneeId, 'route-1');
    expect(site.siteCode, 'CAB-01');
    expect(site.accessInstructions, isEmpty);
    expect(site.isUrgent, isTrue);
    expect(site.status, SiteStatus.inProgress);
    expect(site.collectedTubes, {'edta': 2});
    expect(site.remotePhotoUrl, 'https://example.test/proof.jpg');
    expect(site.toJson(), containsPair('tournee_id', 'route-1'));
  });
}
