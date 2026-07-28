class Attraction {
  final int id;
  final String name;
  final String country;
  final String province;
  final String city;
  final String district;
  final String address;
  final double latitude;
  final double longitude;
  final String imageUrl;
  final String description;
  final double ticketPrice;
  final String ticketNote;
  final String category;
  final double rating;
  final int visitCount;
  final bool isPopular;

  Attraction({
    required this.id,
    required this.name,
    required this.country,
    required this.province,
    required this.city,
    required this.district,
    required this.address,
    required this.latitude,
    required this.longitude,
    required this.imageUrl,
    required this.description,
    required this.ticketPrice,
    required this.ticketNote,
    required this.category,
    required this.rating,
    required this.visitCount,
    required this.isPopular,
  });

  factory Attraction.fromJson(Map<String, dynamic> json) {
    return Attraction(
      id: json['id'] as int,
      name: json['name'] as String? ?? '',
      country: json['country'] as String? ?? '',
      province: json['province'] as String? ?? '',
      city: json['city'] as String? ?? '',
      district: json['district'] as String? ?? '',
      address: json['address'] as String? ?? '',
      latitude: (json['latitude'] as num?)?.toDouble() ?? 0.0,
      longitude: (json['longitude'] as num?)?.toDouble() ?? 0.0,
      imageUrl: json['imageUrl'] as String? ?? '',
      description: json['description'] as String? ?? '',
      ticketPrice: (json['ticketPrice'] as num?)?.toDouble() ?? 0.0,
      ticketNote: json['ticketNote'] as String? ?? '',
      category: json['category'] as String? ?? '',
      rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
      visitCount: json['visitCount'] as int? ?? 0,
      isPopular: json['isPopular'] as bool? ?? false,
    );
  }
}

class AttractionPage {
  final List<Attraction> attractions;
  final int totalElements;
  final int totalPages;
  final int currentPage;

  AttractionPage({
    required this.attractions,
    required this.totalElements,
    required this.totalPages,
    required this.currentPage,
  });

  factory AttractionPage.fromJson(Map<String, dynamic> json) {
    final content = json['content'] as List<dynamic>? ?? [];
    return AttractionPage(
      attractions: content.map((e) => Attraction.fromJson(e as Map<String, dynamic>)).toList(),
      totalElements: json['totalElements'] as int? ?? 0,
      totalPages: json['totalPages'] as int? ?? 0,
      currentPage: json['number'] as int? ?? 0,
    );
  }
}

class ApiResponse<T> {
  final int code;
  final String message;
  final T? data;

  ApiResponse({
    required this.code,
    required this.message,
    this.data,
  });

  factory ApiResponse.fromJson(Map<String, dynamic> json, T Function(dynamic) fromJsonT) {
    return ApiResponse(
      code: json['code'] as int? ?? 0,
      message: json['message'] as String? ?? '',
      data: json['data'] != null ? fromJsonT(json['data']) : null,
    );
  }
}
