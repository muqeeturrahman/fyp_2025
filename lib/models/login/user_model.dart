class UserModel {
  User? user;
  String? token;

  UserModel({user, token});

  UserModel.fromJson(Map<String, dynamic> json) {
    user = json['User'] != null ? User.fromJson(json['User']) : null;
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

class User {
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
  UserMood? userMood;

  User(
      {sId,
      email,
      role,
      isActive,
      isVerified,
      isCompleted,
      deviceTokens,
      online,
      profileId,
      createdAt,
      updatedAt,
      isNotification,
      userMood});

  User.fromJson(Map<String, dynamic> json) {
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
    userMood =
        json['userMood'] != null ? UserMood.fromJson(json['userMood']) : null;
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
    if (userMood != null) {
      data['userMood'] = userMood!.toJson();
    }
    return data;
  }
}

class ProfileId {
  Location? location;
  String? sId;
  String? firstName;
  String? lastName;
  int? age;
  String? address;
  String? gender;
  String? authId;
  ProfileImage? profileImage;
  String? createdAt;
  String? updatedAt;

  ProfileId(
      {location,
      sId,
      firstName,
      lastName,
      age,
      address,
      gender,
      authId,
      profileImage,
      createdAt,
      updatedAt});

  ProfileId.fromJson(Map<String, dynamic> json) {
    location =
        json['location'] != null ? Location.fromJson(json['location']) : null;
    sId = json['_id'];
    firstName = json['firstName'];
    gender = json['gender'];
    lastName = json['lastName'];
    age = json['age'];
    address = json['address'];
    authId = json['authId'];
    profileImage = json['profileImage'] != null
        ? ProfileImage.fromJson(json['profileImage'])
        : null;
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
    data['gender'] = gender;
    data['lastName'] = lastName;
    data['age'] = age;
    data['address'] = address;
    data['authId'] = authId;
    if (profileImage != null) {
      data['profileImage'] = profileImage!.toJson();
    }
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    return data;
  }
}

class Location {
  String? type;
  List<double>? coordinates;

  Location({type, coordinates});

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

  ProfileImage({sId, file, fileType, userId, createdAt, updatedAt, iV});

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

class UserMood {
  String? sId;
  String? authId;
  String? createdAt;
  String? groupSize;
  String? moodDistance;
  String? moodLocation;
  String? address;
  List<MoodPrefernces>? moodPrefernces;
  String? moodTime;
  List<MoodVibes>? moodVibes;
  String? updatedAt;
  int? groupParticipantNo;

  UserMood({
    sId,
    authId,
    createdAt,
    groupSize,
    moodDistance,
    moodLocation,
    address,
    moodPrefernces,
    moodTime,
    moodVibes,
    updatedAt,
    groupParticipantNo,
  });

  UserMood.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    authId = json['authId'];
    createdAt = json['createdAt'];
    groupSize = json['groupSize'];
    moodDistance = json['moodDistance'];
    address = json['address'];
    moodLocation = json['moodLocation'];
    groupParticipantNo = json['groupParticipantNo'] ?? "";
    if (json['moodPrefernces'] != null) {
      moodPrefernces = <MoodPrefernces>[];
      json['moodPrefernces'].forEach((v) {
        moodPrefernces!.add(MoodPrefernces.fromJson(v));
      });
    }
    moodTime = json['moodTime'];
    if (json['moodVibes'] != null) {
      moodVibes = <MoodVibes>[];
      json['moodVibes'].forEach((v) {
        moodVibes!.add(MoodVibes.fromJson(v));
      });
    }
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = sId;
    data['authId'] = authId;
    data['createdAt'] = createdAt;
    data['groupSize'] = groupSize;
    data['address'] = address;
    data['moodDistance'] = moodDistance;
    data['moodLocation'] = moodLocation;
    data['groupParticipantNo'] = groupParticipantNo;
    if (moodPrefernces != null) {
      data['moodPrefernces'] = moodPrefernces!.map((v) => v.toJson()).toList();
    }
    data['moodTime'] = moodTime;
    if (moodVibes != null) {
      data['moodVibes'] = moodVibes!.map((v) => v.toJson()).toList();
    }
    data['updatedAt'] = updatedAt;
    return data;
  }
}

class MoodPrefernces {
  String? sId;
  String? prefenceName;
  bool? isActive;
  String? createdAt;
  String? updatedAt;
  int? iV;

  MoodPrefernces({sId, prefenceName, isActive, createdAt, updatedAt, iV});

  MoodPrefernces.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    prefenceName = json['prefenceName'];
    isActive = json['isActive'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    iV = json['__v'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = sId;
    data['prefenceName'] = prefenceName;
    data['isActive'] = isActive;
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    data['__v'] = iV;
    return data;
  }
}

class MoodVibes {
  String? sId;
  String? vibesName;
  bool? isActive;
  String? createdAt;
  String? updatedAt;
  int? iV;

  MoodVibes({sId, vibesName, isActive, createdAt, updatedAt, iV});

  MoodVibes.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    vibesName = json['vibesName'];
    isActive = json['isActive'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    iV = json['__v'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = sId;
    data['vibesName'] = vibesName;
    data['isActive'] = isActive;
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    data['__v'] = iV;
    return data;
  }
}
