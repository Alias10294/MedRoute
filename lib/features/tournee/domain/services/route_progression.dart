import '../entities/pickup_site.dart';

List<PickupSite> enforceSequentialSiteAccess(List<PickupSite> sites) {
  var regularIndex = 0;
  var latestCompletedIndex = -1;
  var activeIndex = -1;

  for (final site in sites) {
    if (site.isUrgent) continue;
    if (site.status == SiteStatus.completed) {
      latestCompletedIndex = regularIndex;
    } else if (site.status == SiteStatus.inProgress) {
      activeIndex = regularIndex;
    }
    regularIndex++;
  }

  final nextIndex = activeIndex >= 0 ? -1 : latestCompletedIndex + 1;
  regularIndex = 0;

  return [
    for (final site in sites)
      if (site.isUrgent)
        site
      else
        _withSequentialStatus(site, regularIndex++, activeIndex, nextIndex),
  ];
}

PickupSite _withSequentialStatus(
  PickupSite site,
  int index,
  int activeIndex,
  int nextIndex,
) {
  if (site.status == SiteStatus.completed || index == activeIndex) {
    return site;
  }
  if (index == nextIndex) {
    return site.status == SiteStatus.delayed
        ? site
        : site.copyWith(status: SiteStatus.pending);
  }
  return site.status == SiteStatus.locked
      ? site
      : site.copyWith(status: SiteStatus.locked);
}
