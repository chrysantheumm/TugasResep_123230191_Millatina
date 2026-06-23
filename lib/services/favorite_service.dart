import 'package:hive/hive.dart';
import '../models/favorite_meal.dart';

class FavoriteService {
  static const String _boxName = 'favorites';

  static Box<FavoriteMeal> get _box => Hive.box<FavoriteMeal>(_boxName);

  static Future<void> openBox() async {
    if (!Hive.isBoxOpen(_boxName)) {
      await Hive.openBox<FavoriteMeal>(_boxName);
    }
  }

  static List<FavoriteMeal> getAll() => _box.values.toList();

  static bool isFavorite(String id) =>
      _box.values.any((m) => m.id == id);

  static Future<void> add(FavoriteMeal meal) async {
    if (!isFavorite(meal.id)) {
      await _box.add(meal);
    }
  }

  static Future<void> remove(String id) async {
    final key = _box.keys.firstWhere(
      (k) => _box.get(k)?.id == id,
      orElse: () => null,
    );
    if (key != null) await _box.delete(key);
  }
}
