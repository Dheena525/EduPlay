class UserModel {
  final String uid;
  final String email;
  final String name;
  final String gender;
  final String region;
  final String dob;

  UserModel({
    required this.uid,
    required this.email,
    required this.name,
    required this.gender,
    required this.region,
    required this.dob,
  });

  factory UserModel.fromMap(Map<String, dynamic> data, String uid) {
    return UserModel(
      uid: uid,
      email: data['email'],
      name: data['name'],
      gender: data['gender'],
      region: data['region'],
      dob: data['dob'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'email': email,
      'name': name,
      'gender': gender,
      'region': region,
      'dob': dob,
    };
  }
}
