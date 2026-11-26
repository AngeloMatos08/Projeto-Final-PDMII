class CelestialBody {
  final String id;
  final String title;
  final String center;
  final String dateCreated;
  final String description;
  final String imageUrl;
  final List<String> keywords;

  const CelestialBody({
    required this.id,
    required this.title,
    required this.center,
    required this.dateCreated,
    required this.description,
    required this.imageUrl,
    required this.keywords,
  });

  factory CelestialBody.fromJson(Map<String, dynamic> json) {
    final dataList = json['data'] as List<dynamic>? ?? [];
    final data = dataList.isNotEmpty && dataList.first is Map<String, dynamic>
        ? dataList.first as Map<String, dynamic>
        : <String, dynamic>{};

    final linksList = json['links'] as List<dynamic>? ?? [];
    String image = '';
    for (final link in linksList) {
      if (link is Map<String, dynamic> && link['render'] == 'image') {
        image = link['href'] as String? ?? '';
        break;
      }
    }

    final rawKeywords = data['keywords'] as List<dynamic>? ?? [];
    final parsedKeywords = rawKeywords.map((e) => e.toString()).take(4).toList();

    final rawDate = data['date_created'] as String? ?? '';
    final formattedDate = rawDate.length >= 10 ? rawDate.substring(0, 10) : rawDate;

    return CelestialBody(
      id: data['nasa_id']?.toString() ?? UniqueKeyString.generate(data['title']),
      title: data['title'] as String? ?? 'Registro Astronômico',
      center: data['center'] as String? ?? 'NASA',
      dateCreated: formattedDate.isNotEmpty ? formattedDate : 'Data desconhecida',
      description: data['description'] as String? ?? 'Sem descrição disponível.',
      imageUrl: image,
      keywords: parsedKeywords,
    );
  }
}

class UniqueKeyString {
  static String generate(dynamic seed) => seed.hashCode.toString();
}