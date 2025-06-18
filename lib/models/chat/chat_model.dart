

class ChatModel {
  List<Result>? result;

  ChatModel({result, pagination});

  ChatModel.fromJson(Map<String, dynamic> json) {
    if (json['result'] != null) {
      result = <Result>[];
      json['result'].forEach((v) {
        result!.add(Result.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (result != null) {
      data['result'] = result!.map((v) => v.toJson()).toList();
    }

    return data;
  }
}

class Result {
  String? sId;
  Sender? sender;
  String? sessionId;
  String? text;
  bool? isRead;
  String? type;
  String? createdAt;
  String? updatedAt;
  Poll? poll;
  String? status;

  Result(
      {sId,
      sender,
      sessionId,
      text,
      isRead,
      type,
      createdAt,
      updatedAt,
      poll,
      status});

  Result.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    sender = json['sender'] != null ? Sender.fromJson(json['sender']) : null;
    sessionId = json['sessionId'];
    text = json['text'];
    isRead = json['isRead'];
    type = json['type'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    status = json["status"] ?? "success";
    poll = json['poll'] != null ? Poll.fromJson(json['poll']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = sId;
    if (sender != null) {
      data['sender'] = sender!.toJson();
    }
    data['sessionId'] = sessionId;
    data['text'] = text;
    data['isRead'] = isRead;
    data['type'] = type;
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    if (poll != null) {
      data['poll'] = poll!.toJson();
    }
    return data;
  }
}

class Sender {
  String? sId;
  String? email;
  String? password;
  String? role;
  bool? isActive;
  bool? isVerified;
  bool? isCompleted;
  bool? isSubscribed;
  String? deviceToken;
  bool? online;
  bool? isNotification;
  bool? isDeleted;
  ProfileId? profileId;
  String? createdAt;
  String? updatedAt;
  // ProfileImage? voterPrfile;
  int? iV;

  Sender(
      {sId,
      email,
      password,
      role,
      isActive,
      isVerified,
      isCompleted,
      isSubscribed,
      deviceToken,
      online,
      isNotification,
      isDeleted,
      profileId,
      voterPrfile,
      createdAt,
      updatedAt,
      iV});

  Sender.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    email = json['email'];
    password = json['password'];
    role = json['role'];
    isActive = json['isActive'];
    isVerified = json['isVerified'];
    isCompleted = json['isCompleted'];
    isSubscribed = json['isSubscribed'];
    deviceToken = json['deviceToken'];
    online = json['online'];
    isNotification = json['isNotification'];
    isDeleted = json['isDeleted'];
    profileId = json['profileId'] != null
        ? ProfileId.fromJson(json['profileId'])
        : null;
    // voterPrfile = json['profileImage'] != null
    //     ? ProfileImage.fromJson(json['profileImage'])
    //     : null;
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    iV = json['__v'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = sId;
    data['email'] = email;
    data['password'] = password;
    data['role'] = role;
    data['isActive'] = isActive;
    data['isVerified'] = isVerified;
    data['isCompleted'] = isCompleted;
    data['isSubscribed'] = isSubscribed;
    data['deviceToken'] = deviceToken;
    data['online'] = online;
    data['isNotification'] = isNotification;
    data['isDeleted'] = isDeleted;
    if (profileId != null) {
      data['profileId'] = profileId!.toJson();
    }
    // if (voterPrfile != null) {
    //   data['profileImage'] = voterPrfile!.toJson();
    // }
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    data['__v'] = iV;
    return data;
  }
}

// class VoterPrfile {
//   String? sId;
//   String? email;
//   String? password;
//   String? role;
//   bool? isActive;
//   bool? isVerified;
//   bool? isCompleted;
//   bool? isSubscribed;
//   String? deviceToken;
//   bool? online;
//   bool? isNotification;
//   bool? isDeleted;
//   VoterProfileId? profileId;
//   String? createdAt;
//   String? updatedAt;
//   ProfileImage? profileImage;
//   int? iV;

//   VoterPrfile(
//       {sId,
//       email,
//       password,
//       role,
//       isActive,
//       isVerified,
//       isCompleted,
//       isSubscribed,
//       deviceToken,
//       online,
//       isNotification,
//       isDeleted,
//       profileId,
//       voterPrfile,
//       createdAt,
//       updatedAt,
//       iV});

//   VoterPrfile.fromJson(Map<String, dynamic> json) {
//     sId = json['_id'];
//     email = json['email'];
//     password = json['password'];
//     role = json['role'];
//     isActive = json['isActive'];
//     isVerified = json['isVerified'];
//     isCompleted = json['isCompleted'];
//     isSubscribed = json['isSubscribed'];
//     deviceToken = json['deviceToken'];
//     online = json['online'];
//     isNotification = json['isNotification'];
//     isDeleted = json['isDeleted'];
//     profileId = json['profileId'] != null
//         ? VoterProfileId.fromJson(json['profileId'])
//         : null;
//     profileImage = json['profileImage'] != null
//         ? ProfileImage.fromJson(json['profileImage'])
//         : null;
//     createdAt = json['createdAt'];
//     updatedAt = json['updatedAt'];
//     iV = json['__v'];
//   }

//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = <String, dynamic>{};
//     data['_id'] = sId;
//     data['email'] = email;
//     data['password'] = password;
//     data['role'] = role;
//     data['isActive'] = isActive;
//     data['isVerified'] = isVerified;
//     data['isCompleted'] = isCompleted;
//     data['isSubscribed'] = isSubscribed;
//     data['deviceToken'] = deviceToken;
//     data['online'] = online;
//     data['isNotification'] = isNotification;
//     data['isDeleted'] = isDeleted;
//     if (profileId != null) {
//       data['profileId'] = profileId;
//     }
//     if (profileImage != null) {
//       data['profileImage'] = profileImage!.toJson();
//     }
//     data['createdAt'] = createdAt;
//     data['updatedAt'] = updatedAt;
//     data['__v'] = iV;
//     return data;
//   }
// }

class ProfileId {
  String? sId;
  String? firstName;
  String? lastName;
  int? age;
  Location? location;
  String? gender;
  String? authId;
  ProfileImage? profileImage;
  String? address;
  String? createdAt;
  String? updatedAt;
  int? iV;

  ProfileId(
      {sId,
      firstName,
      lastName,
      age,
      location,
      gender,
      authId,
      profileImage,
      address,
      createdAt,
      updatedAt,
      iV});

  ProfileId.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    firstName = json['firstName'];
    lastName = json['lastName'];
    age = json['age'];
    location =
        json['location'] != null ? Location.fromJson(json['location']) : null;
    gender = json['gender'];
    authId = json['authId'];
    profileImage = json['profileImage'] != null
        ? ProfileImage.fromJson(json['profileImage'])
        : null;
    address = json['address'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    iV = json['__v'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = sId;
    data['firstName'] = firstName;
    data['lastName'] = lastName;
    data['age'] = age;
    if (location != null) {
      data['location'] = location!.toJson();
    }
    data['gender'] = gender;
    data['authId'] = authId;

    if (profileImage != null) {
      data['profileImage'] = profileImage!.toJson();
    }
    data['address'] = address;
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    data['__v'] = iV;
    return data;
  }
}

// class VoterProfileId {
//   String? sId;
//   String? firstName;
//   String? lastName;
//   int? age;
//   Location? location;
//   String? gender;
//   String? authId;
//   String? profileImage;
//   String? address;
//   String? createdAt;
//   String? updatedAt;
//   int? iV;

//   VoterProfileId(
//       {sId,
//       firstName,
//       lastName,
//       age,
//       location,
//       gender,
//       authId,
//       profileImage,
//       address,
//       createdAt,
//       updatedAt,
//       iV});

//   VoterProfileId.fromJson(Map<String, dynamic> json) {
//     sId = json['_id'];
//     firstName = json['firstName'];
//     lastName = json['lastName'];
//     age = json['age'];
//     location =
//         json['location'] != null ? Location.fromJson(json['location']) : null;
//     gender = json['gender'];
//     authId = json['authId'];
//     profileImage = json['profileImage'];
//     address = json['address'];
//     createdAt = json['createdAt'];
//     updatedAt = json['updatedAt'];
//     iV = json['__v'];
//   }

//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = <String, dynamic>{};
//     data['_id'] = sId;
//     data['firstName'] = firstName;
//     data['lastName'] = lastName;
//     data['age'] = age;
//     if (location != null) {
//       data['location'] = location!.toJson();
//     }
//     data['gender'] = gender;
//     data['authId'] = authId;

//     data['profileImage'] = profileImage;

//     data['address'] = address;
//     data['createdAt'] = createdAt;
//     data['updatedAt'] = updatedAt;
//     data['__v'] = iV;
//     return data;
//   }
// }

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

class Poll {
  String? sId;
  String? pollingStatus;
  List<Services>? services;
  RecommendedService? recommendedService;

  Poll({sId, services, pollingStatus, recommendedService});

  Poll.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    pollingStatus = json['pollingStatus'];
    if (json['services'] != null) {
      services = <Services>[];
      json['services'].forEach((v) {
        services!.add(Services.fromJson(v));
      });
    }
    recommendedService = json['recommendedService'] != null
        ? RecommendedService.fromJson(json['recommendedService'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = sId;
    data['pollingStatus'] = pollingStatus;
    if (services != null) {
      data['services'] = services!.map((v) => v.toJson()).toList();
    }
    if (recommendedService != null) {
      data['recommendedService'] = recommendedService!.toJson();
    }
    return data;
  }
}

class Services {
  String? sId;
  String? title;
  Sender? user;
  String? activityType;
  String? description;
  Location? location;
  String? address;
  String? startingDate;
  String? endingDate;
  String? budget;
  List<Media>? media;
  int? clicksCount;
  int? impressionCount;
  String? status;
  // List<String>? vibes;
  String? time;
  String? place;
  // List<String>? preferences;
  String? type;
  String? createdAt;
  String? updatedAt;
  int? iV;
  List<Votes>? votes;
  double? votingPercentage;

  Services({
    sId,
    title,
    user,
    activityType,
    description,
    location,
    address,
    startingDate,
    endingDate,
    budget,
    media,
    clicksCount,
    impressionCount,
    status,
    // vibes,
    time,
    place,
    // preferences,
    type,
    createdAt,
    updatedAt,
    iV,
    votes,
    votingPercentage,
  });

  Services.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    title = json['title'];
    if (json['user'] != null && json['user'].runtimeType != String) {
      user = Sender.fromJson(json['user']);
    } else {
      user = null;
    }
    activityType = json['activity_type'];
    description = json['description'];
    location =
        json['location'] != null ? Location.fromJson(json['location']) : null;
    address = json['address'];
    startingDate = json['startingDate'];
    endingDate = json['endingDate'];
    budget = json['budget'];
    if (json['media'] != null) {
      media = <Media>[];
      json['media'].forEach((v) {
        media!.add(Media.fromJson(v));
      });
    }
    clicksCount = json['clicksCount'];
    impressionCount = json['impressionCount'];
    status = json['status'];
    // vibes = json['vibes'].cast<String>();
    time = json['time'];
    place = json['place'];
    // preferences = json['preferences'].cast<String>();
    type = json['type'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    iV = json['__v'];
    if (json['votes'] != null) {
      votes = <Votes>[];
      json['votes'].forEach((v) {
        votes!.add(Votes.fromJson(v));
      });
    }
    votingPercentage = json['votingPercentage'] != null
        ? double.tryParse(json['votingPercentage'].toString())
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = sId;
    data['title'] = title;
    if (user != null && user.runtimeType != String) {
      data['user'] = user!.toJson();
    }
    data['activity_type'] = activityType;
    data['description'] = description;
    if (location != null) {
      data['location'] = location!.toJson();
    }
    data['address'] = address;
    data['startingDate'] = startingDate;
    data['endingDate'] = endingDate;
    data['budget'] = budget;
    if (media != null) {
      data['media'] = media!.map((v) => v.toJson()).toList();
    }
    data['clicksCount'] = clicksCount;
    data['impressionCount'] = impressionCount;
    data['status'] = status;
    // data['vibes'] = vibes;
    data['time'] = time;
    data['place'] = place;
    // data['preferences'] = preferences;
    data['type'] = type;
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    data['__v'] = iV;
    if (votes != null) {
      data['votes'] = votes!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class RecommendedService {
  String? sId;
  String? title;
  VendorProfile? user;
  String? activityType;
  String? description;
  Location? location;
  String? address;
  String? startingDate;
  String? endingDate;
  String? budget;
  List<Media>? media;
  int? clicksCount;
  int? impressionCount;
  String? status;
  // List<String>? vibes;
  String? time;
  String? place;
  // List<String>? preferences;
  String? type;
  String? createdAt;
  String? updatedAt;
  int? iV;
  List<Votes>? votes;
  double? votingPercentage;

  RecommendedService({
    sId,
    title,
    user,
    activityType,
    description,
    location,
    address,
    startingDate,
    endingDate,
    budget,
    media,
    clicksCount,
    impressionCount,
    status,
    // vibes,
    time,
    place,
    // preferences,
    type,
    createdAt,
    updatedAt,
    iV,
    votes,
    votingPercentage,
  });

  RecommendedService.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    title = json['title'];
    if (json['user'] != null && json['user'].runtimeType != String) {
      user = VendorProfile.fromJson(json['user']);
    } else {
      user = null;
    }
    activityType = json['activity_type'];
    description = json['description'];
    location =
        json['location'] != null ? Location.fromJson(json['location']) : null;
    address = json['address'];
    startingDate = json['startingDate'];
    endingDate = json['endingDate'];
    budget = json['budget'];
    if (json['media'] != null) {
      media = <Media>[];
      json['media'].forEach((v) {
        media!.add(Media.fromJson(v));
      });
    }
    clicksCount = json['clicksCount'];
    impressionCount = json['impressionCount'];
    status = json['status'];
    // vibes = json['vibes'].cast<String>();
    time = json['time'];
    place = json['place'];
    // preferences = json['preferences'].cast<String>();
    type = json['type'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    iV = json['__v'];
    if (json['votes'] != null) {
      votes = <Votes>[];
      json['votes'].forEach((v) {
        votes!.add(Votes.fromJson(v));
      });
    }
    votingPercentage = json['votingPercentage'] != null
        ? double.tryParse(json['votingPercentage'].toString())
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = sId;
    data['title'] = title;
    if (user != null && user.runtimeType != String) {
      data['user'] = user!.toJson();
    }
    data['activity_type'] = activityType;
    data['description'] = description;
    if (location != null) {
      data['location'] = location!.toJson();
    }
    data['address'] = address;
    data['startingDate'] = startingDate;
    data['endingDate'] = endingDate;
    data['budget'] = budget;
    if (media != null) {
      data['media'] = media!.map((v) => v.toJson()).toList();
    }
    data['clicksCount'] = clicksCount;
    data['impressionCount'] = impressionCount;
    data['status'] = status;
    // data['vibes'] = vibes;
    data['time'] = time;
    data['place'] = place;
    // data['preferences'] = preferences;
    data['type'] = type;
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    data['__v'] = iV;
    if (votes != null) {
      data['votes'] = votes!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Media {
  String? sId;
  String? file;
  String? fileType;
  String? userId;
  String? createdAt;
  String? updatedAt;
  int? iV;

  Media({sId, file, fileType, userId, createdAt, updatedAt, iV});

  Media.fromJson(Map<String, dynamic> json) {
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

class Votes {
  String? sId;
  String? pollId;
  String? serviceId;
  Sender? user;
  String? createdAt;
  String? updatedAt;
  int? iV;

  Votes({sId, pollId, serviceId, user, createdAt, updatedAt, iV});

  Votes.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    pollId = json['poll'];
    serviceId = json['serviceId'];
    user = json['user'] != null ? Sender.fromJson(json['user']) : null;
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    iV = json['__v'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = sId;
    data['poll'] = pollId;
    data['serviceId'] = serviceId;
    if (user != null) {
      data['user'] = user!.toJson();
    }
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    data['__v'] = iV;
    return data;
  }
}

class VendorProfile {
  String? sId;
  String? email;
  String? role;
  bool? isActive;
  bool? isVerified;
  bool? isCompleted;
  String? deviceTokens;
  bool? online;
  VendorProfileId? profileId;
  String? createdAt;
  String? updatedAt;
  bool? isNotification;
  bool? isDeleted;
  bool? isSubscribed;

  VendorProfile({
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

  VendorProfile.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    email = json['email'];
    role = json['role'];
    isActive = json['isActive'];
    isVerified = json['isVerified'];
    isCompleted = json['isCompleted'];
    deviceTokens = json['deviceTokens'];
    online = json['online'];
    profileId = json['profileId'] != null
        ? VendorProfileId.fromJson(json['profileId'])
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

class VendorProfileId {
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

  String? createdAt;
  String? updatedAt;

  VendorProfileId(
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
      this.createdAt,
      this.updatedAt});

  VendorProfileId.fromJson(Map<String, dynamic> json) {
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

    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    return data;
  }
}
