class MySession {
  List<Sessions>? sessions;

  MySession({this.sessions});

  MySession.fromJson(Map<String, dynamic> json) {
    if (json['sessions'] != null) {
      sessions = <Sessions>[];
      json['sessions'].forEach((v) {
        sessions!.add(Sessions.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (sessions != null) {
      data['sessions'] = sessions!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Sessions {
  String? sId;
  String? sessionName;
  int? totalMembers;
  String? createdAt;

  Sessions({this.sId, this.sessionName, this.totalMembers, this.createdAt});

  Sessions.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    sessionName = json['sessionName'];
    totalMembers = json['totalMembers'];
    createdAt = json['createdAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = sId;
    data['sessionName'] = sessionName;
    data['totalMembers'] = totalMembers;
    data['createdAt'] = createdAt;
    return data;
  }
}
