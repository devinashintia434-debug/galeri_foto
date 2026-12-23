
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:image_picker/image_picker.dart';
import '../models/photo.dart';

class PhotoService {
  final supabase = Supabase.instance.client;

  // Mengambil semua foto dari tabel photos
  Future<List<Photo>> getPhotos() async {
    final response = await supabase
        .from('photos')
        .select()
        .order('created_at', ascending: false);

    return (response as List).map((item) {
      return Photo(
        id: item['id'],
        title: item['title'] ?? '',
        description: item['description'],
        imageUrl: item['image_url'] ?? '',
        imagePath: item['image_path'] ?? '',
        createdAt: DateTime.parse(item['created_at']),
      );
    }).toList();
  }

  // Mengunggah foto ke Supabase Storage
  // Kemudian menyimpan datanya ke tabel photos
  Future<void> uploadPhoto({
    required XFile file,
    required String title,
    String? description,
  }) async {
    final bytes = await file.readAsBytes();

    final fileName =
        '${DateTime.now().millisecondsSinceEpoch}_${file.name}';

    final filePath = 'uploads/$fileName';

    // Upload file ke bucket galeri-foto
    await supabase.storage
        .from('galeri-foto')
        .uploadBinary(filePath, bytes);

    // Mengambil URL publik foto
    final imageUrl = supabase.storage
        .from('galeri-foto')
        .getPublicUrl(filePath);

    // Menyimpan informasi foto ke tabel photos
    await supabase.from('photos').insert({
      'title': title,
      'description': description,
      'image_url': imageUrl,
      'image_path': filePath,
    });
  }
}
