class HelpResponse {
  List<HelpData>? data;

  HelpResponse({this.data});

  HelpResponse.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = <HelpData>[];
      json['data'].forEach((v) {
        data!.add(new HelpData.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class HelpData {
  String? body;
  String? title;

  HelpData({this.body, this.title});

  HelpData.fromJson(Map<String, dynamic> json) {
    body = json['body'];
    title = json['title'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['body'] = this.body;
    data['title'] = this.title;
    return data;
  }
}