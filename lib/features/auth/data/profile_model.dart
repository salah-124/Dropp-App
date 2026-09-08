class ProfileModel {
  final String? fullName;
  final String? email;

  ProfileModel({required this.fullName, required this.email});
  factory ProfileModel.fromJson(Map<String, dynamic> json) {
    return ProfileModel(fullName: json['fullName']??'', email: json['email']??'');
  }
}
