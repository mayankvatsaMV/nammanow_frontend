// class ProfileModel {
//   final String uid;
//   final String name;
//   final String username;
//   final String? photoUrl;
//   final String? bio;
//   final String role;
//   final List<String> interests;
//   final String? instagram;
//   final String? linkedin;
//   final bool isVerified;
//   final bool isAadhaarVerified;
//   final int eventsHosted;
//   final int eventsAttended;
//   final double rating;

//   const ProfileModel({
//     required this.uid,
//     required this.name,
//     required this.username,
//     this.photoUrl,
//     this.bio,
//     this.role = 'both',
//     this.interests = const [],
//     this.instagram,
//     this.linkedin,
//     this.isVerified = false,
//     this.isAadhaarVerified = false,
//     this.eventsHosted = 0,
//     this.eventsAttended = 0,
//     this.rating = 0.0,
//   });

//   ProfileModel copyWith({
//     String? name,
//     String? username,
//     String? photoUrl,
//     String? bio,
//     String? role,
//     List<String>? interests,
//     String? instagram,
//     String? linkedin,
//     bool? isVerified,
//     bool? isAadhaarVerified,
//     int? eventsHosted,
//     int? eventsAttended,
//     double? rating,
//   }) {
//     return ProfileModel(
//       uid: uid,
//       name: name ?? this.name,
//       username: username ?? this.username,
//       photoUrl: photoUrl ?? this.photoUrl,
//       bio: bio ?? this.bio,
//       role: role ?? this.role,
//       interests: interests ?? this.interests,
//       instagram: instagram ?? this.instagram,
//       linkedin: linkedin ?? this.linkedin,
//       isVerified: isVerified ?? this.isVerified,
//       isAadhaarVerified: isAadhaarVerified ?? this.isAadhaarVerified,
//       eventsHosted: eventsHosted ?? this.eventsHosted,
//       eventsAttended: eventsAttended ?? this.eventsAttended,
//       rating: rating ?? this.rating,
//     );
//   }

//   Map<String, dynamic> toMap() {
//     return {
//       'uid': uid,
//       'name': name,
//       'username': username,
//       'photoUrl': photoUrl,
//       'bio': bio,
//       'role': role,
//       'interests': interests,
//       'instagram': instagram,
//       'linkedin': linkedin,
//       'isVerified': isVerified,
//       'isAadhaarVerified': isAadhaarVerified,
//       'eventsHosted': eventsHosted,
//       'eventsAttended': eventsAttended,
//       'rating': rating,
//     };
//   }

//   factory ProfileModel.fromMap(Map<String, dynamic> map) {
//     return ProfileModel(
//       uid: map['uid']?.toString() ?? '',
//       name: map['name']?.toString() ?? '',
//       username: map['username']?.toString() ?? '',
//       photoUrl: map['photoUrl']?.toString(),
//       bio: map['bio']?.toString(),
//       role: map['role']?.toString() ?? 'both',
//       interests: (map['interests'] as List?)
//               ?.map((e) => e.toString())
//               .toList() ??
//           [],
//       instagram: map['instagram']?.toString(),
//       linkedin: map['linkedin']?.toString(),
//       isVerified: map['isVerified'] ?? false,
//       isAadhaarVerified: map['isAadhaarVerified'] ?? false,
//       eventsHosted: (map['eventsHosted'] ?? 0) is int
//           ? map['eventsHosted']
//           : int.tryParse(map['eventsHosted'].toString()) ?? 0,
//       eventsAttended: (map['eventsAttended'] ?? 0) is int
//           ? map['eventsAttended']
//           : int.tryParse(map['eventsAttended'].toString()) ?? 0,
//       rating: (map['rating'] is num)
//           ? (map['rating'] as num).toDouble()
//           : double.tryParse(map['rating']?.toString() ?? '0') ?? 0.0,
//     );
//   }
// }

class ProfileModel {
  final String id;
  final String email;
  final String fullName;
  final String username;
  final String? profilePic;
  final String? instaId;
  final String? linkedin;

  final List<String> interests;
  final bool isHost;
  final bool isVerified;

  final double latitude;
  final double longitude;

  const ProfileModel({
    required this.id,
    required this.email,
    required this.fullName,
    required this.username,
    this.profilePic,
    this.instaId,
    this.linkedin,
    this.interests = const [],
    this.isHost = false,
    this.isVerified = false,
    required this.latitude,
    required this.longitude,
  });

  /// 🔁 copyWith
  ProfileModel copyWith({
    String? fullName,
    String? username,
    String? profilePic,
    String? instaId,
    String? linkedin,
    List<String>? interests,
    bool? isHost,
    bool? isVerified,
    double? latitude,
    double? longitude,
  }) {
    return ProfileModel(
      id: id,
      email: email,
      fullName: fullName ?? this.fullName,
      username: username ?? this.username,
      profilePic: profilePic ?? this.profilePic,
      instaId: instaId ?? this.instaId,
      linkedin: linkedin ?? this.linkedin,
      interests: interests ?? this.interests,
      isHost: isHost ?? this.isHost,
      isVerified: isVerified ?? this.isVerified,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
    );
  }

  /// 📤 To Map (for PUT API)
  Map<String, dynamic> toMap() {
    return {
      "full_name": fullName,
      "email": email,
      "profile_pic": profilePic,
      "insta_id": instaId,
      "linkedin": linkedin,
      "interests": interests,
      "is_host": isHost,
      "latitude": latitude,
      "longitude": longitude,
    };
  }

  /// 📥 From API
  factory ProfileModel.fromMap(Map<String, dynamic> json) {
    final user = json["user"] ?? json;

    final coords = user["location"]?["coordinates"] ?? [0, 0];

    return ProfileModel(
      id: user["id"] ?? "",
      email: user["email"] ?? "",
      fullName: user["full_name"] ?? "",
      username: user["username"] ?? "",
      profilePic: user["profile_pic"],
      instaId: user["insta_id"],
      linkedin: user["linkedin"],
      interests: (user["interests"] as List?)
              ?.map((e) => e.toString())
              .toList() ??
          [],
      isHost: user["is_host"] ?? false,
      isVerified: user["is_verified"] ?? false,
      longitude: (coords[0] as num).toDouble(),
      latitude: (coords[1] as num).toDouble(),
    );
  }
}