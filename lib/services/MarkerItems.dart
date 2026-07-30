class Markeritems {
  final int id;
  final int price;
  final String title;
  final double rating;
  final String description;
  // ignore: non_constant_identifier_names
  final String image_url;
  final List<String> sizes;

  Markeritems({
    required this.id,
    required this.price,
    required this.title,
    required this.rating,
    required this.description,
    // ignore: non_constant_identifier_names
    required this.image_url,
    required this.sizes
  });

  factory Markeritems.fromJson(Map<String, dynamic> json){
    if(json['id'] == null){
      throw Exception('Ошибка: отсутствует поле id');
    }
return Markeritems(
      id: json['id'] as int,
      price: json['price'] as int,
      title: json['title'].toString(),         // Заменили as String на .toString()
      rating: (json['rating'] as num).toDouble(),
      description: json['description'].toString(), // Заменили as String на .toString()
      image_url: json['image_url'].toString(),
      sizes: (json['sizes'] as List<dynamic>?)?.map((e) => e.toString()).toList() ?? [],
    );
  }
}