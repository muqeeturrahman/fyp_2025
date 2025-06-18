class VendorModel {
  Vendor? user;
  String? token;

  VendorModel({this.user, this.token});

  VendorModel.fromJson(Map<String, dynamic> json) {
    user = json['User'] != null ? Vendor.fromJson(json['User']) : null;
    token = json['token'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (user != null) {
      data['User'] = user!.toJson();
    }
    data['token'] = token;
    return data;
  }
}

class Vendor {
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
  bool? isNotification;
  bool? isDeleted;
  bool? isSubscribed;

  Vendor({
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
    this.isNotification,
    this.isDeleted,
    this.isSubscribed,
  });

  Vendor.fromJson(Map<String, dynamic> json) {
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
    isNotification = json['isNotification'];
    isDeleted = json['isDeleted'];
    isSubscribed = json['isSubscribed'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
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
    data['isNotification'] = isNotification;
    data['isDeleted'] = isDeleted;
    data['isSubscribed'] = isSubscribed;
    return data;
  }
}

class ProfileId {
  Location? location;
  String? sId;
  String? bussinessName;
  String? bussinessCategory;
  String? bussinessDescription;
  String? gender;
  String? address;
  String? firstName;
  String? lastName;
  double? longitude;
  double? latitude;
  ProfileImage? profileImage;
  String? openTime;
  String? closeTime;
  List<ProfileImage>? portfolio;
  String? createdAt;
  String? updatedAt;

  ProfileId(
      {this.location,
      this.sId,
      this.bussinessName,
      this.bussinessCategory,
      this.bussinessDescription,
      this.gender,
      this.address,
      this.firstName,
      this.lastName,
      this.longitude,
      this.latitude,
      this.profileImage,
      this.openTime,
      this.closeTime,
      this.portfolio,
      this.createdAt,
      this.updatedAt});

  ProfileId.fromJson(Map<String, dynamic> json) {
    location =
        json['location'] != null ? Location.fromJson(json['location']) : null;
    sId = json['_id'];
    bussinessName = json['bussinessName'];
    bussinessCategory = json['bussinessCategory'];
    bussinessDescription = json['bussinessDescription'];
    gender = json['gender'];
    address = json['address'];
    firstName = json['firstName'];
    lastName = json['lastName'];
    longitude = json['longitude'] != null
        ? double.parse(json['longitude'].toString())
        : 0.0;
    latitude = json['latitude'] != null
        ? double.parse(json['latitude'].toString())
        : 0.0;
    profileImage = json['profileImage'] != null
        ? ProfileImage.fromJson(json['profileImage'])
        : null;
    openTime = json['openTime'];
    closeTime = json['closeTime'];
    if (json['portfolio'] != null) {
      portfolio = <ProfileImage>[];
      json['portfolio'].forEach((v) {
        portfolio!.add(ProfileImage.fromJson(v));
      });
    }
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (location != null) {
      data['location'] = location!.toJson();
    }
    data['_id'] = sId;
    data['bussinessName'] = bussinessName;
    data['bussinessCategory'] = bussinessCategory;
    data['bussinessDescription'] = bussinessDescription;
    data['gender'] = gender;
    data['address'] = address;
    data['firstName'] = firstName;
    data['lastName'] = lastName;
    data['longitude'] = longitude;
    data['latitude'] = latitude;
    if (profileImage != null) {
      data['profileImage'] = profileImage!.toJson();
    }
    data['openTime'] = openTime;
    data['closeTime'] = closeTime;
    if (portfolio != null) {
      data['portfolio'] = portfolio!.map((v) => v.toJson()).toList();
    }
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
