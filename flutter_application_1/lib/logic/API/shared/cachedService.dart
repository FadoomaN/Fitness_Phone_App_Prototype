/// In-memory cache for in-flight and completed API calls.
class CachedService<T> {
  final Map<String, Future<T>> _cache = {};

  Future<T> get(String key, Future<T> Function() fetch) {
    return _cache.putIfAbsent(key, () async {
      try {
        return await fetch();
      } catch (_) {
        _cache.remove(key);
        rethrow;
      }
    });
  }

  void clearCache() => _cache.clear();
}
