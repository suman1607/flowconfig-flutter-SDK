import '../../models/fc_announcement.dart';
import '../../core/cache_manager.dart';

class AnnouncementManager {
  final CacheManager _cacheManager;

  AnnouncementManager(this._cacheManager);

  FcAnnouncement? get current => _cacheManager.getAnnouncement();
  bool get hasAnnouncement => _cacheManager.getAnnouncement() != null;
}
