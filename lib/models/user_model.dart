class UserModel {
  final String name;
  final int age;
  final String image;

  const UserModel({
    required this.name,
    required this.age,
    required this.image,
  });

  UserModel copyWith({
    String? name,
    int? age,
    String? image,
  }) {
    return UserModel(
      name: name ?? this.name,
      age: age ?? this.age,
      image: image ?? this.image,
    );
  }
}