class Address {
  String? city;
  String? street;
  Address({this.city, this.street});

  factory Address.fromJson(Map<String, dynamic> json) {
    return Address(city: json['city'], street: json['street']);
  }
}

class User {
  int? id;
  String? name;
  String? email;
  Address? address;
  User({this.id, this.name, this.email, this.address});
  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      address: json['address'] != null ? Address.fromJson(json['address']) : null,
    );
  }
}
