class SearchUser {
  List<Auth>? auth;

  SearchUser({this.auth});

  SearchUser.fromJson(Map<String, dynamic> json) {
    if (json['auth'] != null) {
      auth = <Auth>[];
      json['auth'].forEach((v) {
        auth!.add(Auth.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (auth != null) {
      data['auth'] = auth!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Auth {
  String? deviceToken;
  bool? isNotification;
  String? sId;
  String? email;
  String? role;
  bool? isActive;
  bool? isVerified;
  bool? isCompleted;
  String? deviceTokens;
  bool? online;
  ProfileId? profileId;
  String? createdAt;
  String? updatedAt;
  bool? isInvited;
  bool? loading;
  bool? isDeleted;
  bool? isSubscribed;

  Auth(
      {this.deviceToken,
      this.isNotification,
      this.sId,
      this.email,
      this.role,
      this.isActive,
      this.isVerified,
      this.isCompleted,
      this.deviceTokens,
      this.online,
      this.profileId,
      this.createdAt,
      this.updatedAt,
      this.isInvited = false,
      this.loading = false,
      this.isDeleted,
      this.isSubscribed});

  Auth.fromJson(Map<String, dynamic> json) {
    deviceToken = json['deviceToken'];
    isNotification = json['isNotification'];
    sId = json['_id'];
    email = json['email'];
    role = json['role'];
    isActive = json['isActive'];
    isVerified = json['isVerified'];
    isCompleted = json['isCompleted'];
    deviceTokens = json['deviceTokens'];
    online = json['online'];
    profileId = json['profileId'] != null
        ? ProfileId.fromJson(json['profileId'])
        : null;
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    isDeleted = json['isDeleted'];
    isInvited = false;
    loading = false;
    isSubscribed = json['isSubscribed'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['deviceToken'] = deviceToken;
    data['isNotification'] = isNotification;
    data['_id'] = sId;
    data['email'] = email;
    data['role'] = role;
    data['isActive'] = isActive;
    data['isVerified'] = isVerified;
    data['isCompleted'] = isCompleted;
    data['deviceTokens'] = deviceTokens;
    data['online'] = online;
    if (profileId != null) {
      data['profileId'] = profileId!.toJson();
    }
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    data['isDeleted'] = isDeleted;
    data['isSubscribed'] = isSubscribed;
    return data;
  }
}

class ProfileId {
  Location? location;
  String? sId;
  String? firstName;
  String? lastName;
  int? age;
  String? gender;
  String? authId;
  ProfileImage? profileImage;
  String? address;
  String? createdAt;
  String? updatedAt;

  ProfileId(
      {this.location,
      this.sId,
      this.firstName,
      this.lastName,
      this.age,
      this.gender,
      this.authId,
      this.profileImage,
      this.address,
      this.createdAt,
      this.updatedAt});

  ProfileId.fromJson(Map<String, dynamic> json) {
    location =
        json['location'] != null ? Location.fromJson(json['location']) : null;
    sId = json['_id'];
    firstName = json['firstName'];
    lastName = json['lastName'];
    age = json['age'];
    gender = json['gender'];
    authId = json['authId'];
    profileImage = json['profileImage'] != null
        ? ProfileImage.fromJson(json['profileImage'])
        : null;
    address = json['address'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (location != null) {
      data['location'] = location!.toJson();
    }
    data['_id'] = sId;
    data['firstName'] = firstName;
    data['lastName'] = lastName;
    data['age'] = age;
    data['gender'] = gender;
    data['authId'] = authId;
    if (profileImage != null) {
      data['profileImage'] = profileImage!.toJson();
    }
    data['address'] = address;
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    return data;
  }
}

class Location {
  String? type;
  List<double>? coordinates;

  Location({this.type, this.coordinates});

  Location.fromJson(Map<String, dynamic> json) {
    type = json['type'];
    coordinates = json['coordinates'].cast<double>();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['type'] = type;
    data['coordinates'] = coordinates;
    return data;
  }
}

class ProfileImage {
  String? sId;
  String? file;
  String? fileType;
  String? userId;
  String? createdAt;
  String? updatedAt;
  int? iV;

  ProfileImage(
      {this.sId,
      this.file,
      this.fileType,
      this.userId,
      this.createdAt,
      this.updatedAt,
      this.iV});

  ProfileImage.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    file = json['file'];
    fileType = json['fileType'];
    userId = json['userId'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    iV = json['__v'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = sId;
    data['file'] = file;
    data['fileType'] = fileType;
    data['userId'] = userId;
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    data['__v'] = iV;
    return data;
  }
}
