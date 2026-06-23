import 'package:hive/hive.dart';

part 'favorite_meal.g.dart';

@HiveType(typeId: 0)
class FavoriteMeal extends HiveObject {
  @HiveField(0)
  String id;

  @HiveField(1)
  String name;

  @HiveField(2)
  String thumbnail;

  FavoriteMeal({
    required this.id,
    required this.name,
    required this.thumbnail,
  });
}
