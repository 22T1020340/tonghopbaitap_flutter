
class User {
  final int id;
  final String username;
  final String email;
  final String firstName;
  final String lastName;
  final String maidenName;
  final int age;
  final String gender;
  final String phone;
  final String birthDate;
  final String image;
  final String bloodGroup;
  final double height;
  final double weight;
  final String eyeColor;
  final Hair hair;
  final Address address;
  final String university;
  final Bank bank;
  final Company company;
  final String role;

  User({
    required this.id,
    required this.username,
    required this.email,
    required this.firstName,
    required this.lastName,
    required this.maidenName,
    required this.age,
    required this.gender,
    required this.phone,
    required this.birthDate,
    required this.image,
    required this.bloodGroup,
    required this.height,
    required this.weight,
    required this.eyeColor,
    required this.hair,
    required this.address,
    required this.university,
    required this.bank,
    required this.company,
    required this.role,
  });

  factory User.fromMap(Map<String, dynamic> map) {
    return User(
      id: map['id'] ?? 0,
      username: map['username'] ?? '',
      email: map['email'] ?? '',
      firstName: map['firstName'] ?? '',
      lastName: map['lastName'] ?? '',
      maidenName: map['maidenName'] ?? '',
      age: map['age'] ?? 0,
      gender: map['gender'] ?? '',
      phone: map['phone'] ?? '',
      birthDate: map['birthDate'] ?? '',
      image: map['image'] ?? '',
      bloodGroup: map['bloodGroup'] ?? '',
      height: _parseDouble(map['height']),
      weight: _parseDouble(map['weight']),
      eyeColor: map['eyeColor'] ?? '',
      hair: Hair.fromMap(map['hair'] ?? {}),
      address: Address.fromMap(map['address'] ?? {}),
      university: map['university'] ?? '',
      bank: Bank.fromMap(map['bank'] ?? {}),
      company: Company.fromMap(map['company'] ?? {}),
      role: map['role'] ?? '',
    );
  }
  
  static double _parseDouble(dynamic value) {
    if (value == null) return 0.0;
    if (value is double) return value;
    if (value is int) return value.toDouble();
    if (value is String) return double.tryParse(value) ?? 0.0;
    return 0.0;
  }
}

class Hair {
  final String color;
  final String type;

  Hair({required this.color, required this.type});

  factory Hair.fromMap(Map<String, dynamic> map) {
    return Hair(
      color: map['color'] ?? '',
      type: map['type'] ?? '',
    );
  }
}

class Address {
  final String address;
  final String city;
  final String state;
  final String stateCode;
  final String postalCode;
  final String country;

  Address({
    required this.address,
    required this.city,
    required this.state,
    required this.stateCode,
    required this.postalCode,
    required this.country,
  });

  factory Address.fromMap(Map<String, dynamic> map) {
    return Address(
      address: map['address'] ?? '',
      city: map['city'] ?? '',
      state: map['state'] ?? '',
      stateCode: map['stateCode'] ?? '',
      postalCode: map['postalCode'] ?? '',
      country: map['country'] ?? '',
    );
  }

  String get fullAddress => '$address, $city, $state $postalCode, $country';
}

class Bank {
  final String cardExpire;
  final String cardNumber;
  final String cardType;
  final String currency;
  final String iban;

  Bank({
    required this.cardExpire,
    required this.cardNumber,
    required this.cardType,
    required this.currency,
    required this.iban,
  });

  factory Bank.fromMap(Map<String, dynamic> map) {
    return Bank(
      cardExpire: map['cardExpire'] ?? '',
      cardNumber: map['cardNumber'] ?? '',
      cardType: map['cardType'] ?? '',
      currency: map['currency'] ?? '',
      iban: map['iban'] ?? '',
    );
  }

  String get maskedCardNumber {
    if (cardNumber.length < 4) return cardNumber;
    return '**** **** **** ${cardNumber.substring(cardNumber.length - 4)}';
  }
}

class Company {
  final String department;
  final String name;
  final String title;
  final CompanyAddress address;

  Company({
    required this.department,
    required this.name,
    required this.title,
    required this.address,
  });

  factory Company.fromMap(Map<String, dynamic> map) {
    return Company(
      department: map['department'] ?? '',
      name: map['name'] ?? '',
      title: map['title'] ?? '',
      address: CompanyAddress.fromMap(map['address'] ?? {}),
    );
  }
}

class CompanyAddress {
  final String address;
  final String city;
  final String state;
  final String country;

  CompanyAddress({
    required this.address,
    required this.city,
    required this.state,
    required this.country,
  });

  factory CompanyAddress.fromMap(Map<String, dynamic> map) {
    return CompanyAddress(
      address: map['address'] ?? '',
      city: map['city'] ?? '',
      state: map['state'] ?? '',
      country: map['country'] ?? '',
    );
  }

  String get fullAddress => '$address, $city, $state, $country';
}