class RandomUser {
  final String name;
  final String email;
  final String gender;
  final String phone;
  final String country;
  final String city;
  final String image;

  RandomUser({
    required this.name,
    required this.email,
    required this.gender,
    required this.phone,
    required this.country,
    required this.city,
    required this.image,
  });

  factory RandomUser.fromJson(Map<String, dynamic> json) {
    return RandomUser(
      name: '${json['name']['first']} ${json['name']['last']}',
      email: json['email'],
      gender: json['gender'],
      phone: json['phone'],
      country: json['location']['country'],
      city: json['location']['city'],
      image: json['picture']['medium'],
    );
  }
}
