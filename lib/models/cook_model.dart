class Cook {
  String name;
  String service;
  String image;
  double rating;
  int reviews;
  int? age;
  String? location;
  String? zipCode;
  bool isActive;

  Cook({
    required this.name,
    required this.service,
    required this.image,
    required this.rating,
    required this.reviews,
    this.age,
    this.location,
    this.zipCode,
    this.isActive = false,
  });

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'service': service,
      'image': image,
      'rating': rating,
      'reviews': reviews,
      'age': age,
      'location': location,
      'zipCode': zipCode,
      'isActive': isActive,
    };
  }

  factory Cook.fromJson(Map<String, dynamic> json) {
    return Cook(
      name: json['name'] ?? 'Unknown Cook',
      service: json['service']?.toString().trim() ?? 'Unknown Service',
      image: json['image']?.toString().trim() ?? 'assets/default_profile.png',
      rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
      reviews: json['reviews'] ?? 0,
      age: json['age'] ?? 25,
      location: json['location'] ?? 'Unknown Location',
      zipCode: json['zipCode']?.toString() ?? json['zipcode']?.toString() ?? '00000',
      isActive: json['isActive'] ?? false,
    );
  }
}
