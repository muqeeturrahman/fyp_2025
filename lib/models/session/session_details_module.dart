import 'package:get/get_rx/src/rx_types/rx_types.dart';

class SessionDetailsModule {
  List<Users>? users;
  List<String>? updates;
  FoundSession? foundSession;

  SessionDetailsModule({this.users, this.updates, this.foundSession});

  SessionDetailsModule.fromJson(Map<String, dynamic> json) {
    if (json['users'] != null) {
      users = <Users>[];
      json['users'].forEach((v) {
        users!.add(Users.fromJson(v));
      });
    }
    updates = json['updates'].cast<String>();
    foundSession = json['foundSession'] != null
        ? FoundSession.fromJson(json['foundSession'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (users != null) {
      data['users'] = users!.map((v) => v.toJson()).toList();
    }
    data['updates'] = updates;
    if (foundSession != null) {
      data['foundSession'] = foundSession!.toJson();
    }
    return data;
  }
}

class Users {
  String? sId;
  ProfileId? profileId;
  String? status;
  String? role;
  RxBool isLoading = false.obs;

  Users({this.sId, this.profileId, this.status});

  Users.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    profileId = json['profileId'] != null
        ? ProfileId.fromJson(json['profileId'])
        : null;
    role = json['role'];
    status = json['status'];
    isLoading = false.obs;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = sId;
    if (profileId != null) {
      data['profileId'] = profileId!.toJson();
    }
    data['role'] = role;
    data['status'] = status;
    data['isLoading'] = isLoading.value;
    return data;
  }
}

class ProfileId {
  String? sId;
  String? firstName;
  String? lastName;
  ProfileImage? profileImage;

  ProfileId({this.sId, this.firstName, this.lastName, this.profileImage});

  ProfileId.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    firstName = json['firstName'];
    lastName = json['lastName'];
    profileImage = json['profileImage'] != null
        ? ProfileImage.fromJson(json['profileImage'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = sId;
    data['firstName'] = firstName;
    data['lastName'] = lastName;
    if (profileImage != null) {
      data['profileImage'] = profileImage!.toJson();
    }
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

class FoundSession {
  String? sId;
  String? user;
  String? sessionName;
  String? sessionCode;
  List<String>? sessionusers;
  String? sessionStatus;
  List<String>? updates;
  String? createdAt;
  String? updatedAt;

  FoundSession({
    this.sId,
    this.user,
    this.sessionName,
    this.sessionCode,
    this.sessionusers,
    this.sessionStatus,
    this.updates,
    this.createdAt,
    this.updatedAt,
  });

  FoundSession.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    user = json['user'];
    sessionName = json['sessionName'];
    sessionCode = json['sessionCode'];
    sessionusers = json['sessionusers'].cast<String>();
    sessionStatus = json['sessionStatus'];
    updates = json['updates'].cast<String>();
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = sId;
    data['user'] = user;
    data['sessionName'] = sessionName;
    data['sessionCode'] = sessionCode;
    data['sessionusers'] = sessionusers;
    data['sessionStatus'] = sessionStatus;
    data['updates'] = updates;
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;

    return data;
  }
}
