import 'package:flutter/material.dart';
import '../models/meal_model.dart';
import '../models/favorite_meal.dart';
import '../services/api_service.dart';
import '../services/favorite_service.dart';

class DetailPage extends StatefulWidget {
  final String mealId;

  const DetailPage({super.key, required this.mealId});

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  Meal? _meal;
  bool _loading = true;
  bool _isFavorite = false;

  @override
  void initState() {
    super.initState();
    _loadDetail();
  }

  void _loadDetail() async {
    final meal = await ApiService.fetchMealDetail(widget.mealId);
    if (mounted) {
      setState(() {
        _meal = meal;
        _isFavorite = FavoriteService.isFavorite(widget.mealId);
        _loading = false;
      });
    }
  }

  void _toggleFavorite() async {
    if (_meal == null) return;
    if (_isFavorite) {
      await FavoriteService.remove(_meal!.id);
    } else {
      await FavoriteService.add(FavoriteMeal(
        id: _meal!.id,
        name: _meal!.name,
        thumbnail: _meal!.thumbnail ?? '',
      ));
    }
    setState(() => _isFavorite = !_isFavorite);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(_meal?.name ?? 'Detail Resep'),
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator(color: Colors.blueAccent))
          : _meal == null
              ? const Center(child: Text('Data tidak ditemukan'))
              : SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (_meal!.thumbnail != null)
                        Image.network(
                          _meal!.thumbnail!,
                          width: double.infinity,
                          height: 240,
                          fit: BoxFit.cover,
                        ),
                      Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              _meal!.name,
                              style: const TextStyle(
                                  fontSize: 20, fontWeight: FontWeight.bold),
                            ),
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                if (_meal!.category != null)
                                  _tag(Icons.category_outlined,
                                      _meal!.category!),
                                if (_meal!.area != null) ...[
                                  const SizedBox(width: 8),
                                  _tag(Icons.public, _meal!.area!),
                                ],
                              ],
                            ),
                            const SizedBox(height: 16),
                            SizedBox(
                              width: double.infinity,
                              child: ElevatedButton.icon(
                                onPressed: _toggleFavorite,
                                icon: Icon(_isFavorite
                                    ? Icons.favorite
                                    : Icons.favorite_border),
                                label: Text(_isFavorite
                                    ? 'Hapus dari Favorit'
                                    : 'Tambah ke Favorit'),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: _isFavorite
                                      ? Colors.redAccent
                                      : Colors.blueAccent,
                                  foregroundColor: Colors.white,
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 12),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 16),
                            const Text(
                              'Bahan-bahan',
                              style: TextStyle(
                                  fontSize: 16, fontWeight: FontWeight.bold),
                            ),
                            const SizedBox(height: 8),
                            ..._meal!.ingredients.map((ing) => Padding(
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 2),
                                  child: Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      const Icon(Icons.circle,
                                          size: 8,
                                          color: Colors.blueAccent),
                                      const SizedBox(width: 8),
                                      Expanded(child: Text(ing)),
                                    ],
                                  ),
                                )),
                            const SizedBox(height: 16),
                            const Text(
                              'Cara Memasak',
                              style: TextStyle(
                                  fontSize: 16, fontWeight: FontWeight.bold),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              _meal!.instructions ?? '-',
                              style: const TextStyle(height: 1.5),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
    );
  }

  Widget _tag(IconData icon, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.blue.shade50,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.blueAccent),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: Colors.blueAccent),
          const SizedBox(width: 4),
          Text(label,
              style:
                  const TextStyle(fontSize: 12, color: Colors.blueAccent)),
        ],
      ),
    );
  }
}
