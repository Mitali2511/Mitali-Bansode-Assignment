
class DesignationListModel {
  int? page;
  int? perPage;
  int? total;
  int? totalPages;
  List<DesignationListDataModel>? data;
  Support? support;
  Meta? meta;

  DesignationListModel({this.page, this.perPage, this.total, this.totalPages, this.data, this.support, this.meta});

  DesignationListModel.fromJson(Map<String, dynamic> json) {
    page = json["page"];
    perPage = json["per_page"];
    total = json["total"];
    totalPages = json["total_pages"];
    data = json["data"] == null ? null : (json["data"] as List).map((e) => DesignationListDataModel.fromJson(e)).toList();
    support = json["support"] == null ? null : Support.fromJson(json["support"]);
    meta = json["_meta"] == null ? null : Meta.fromJson(json["_meta"]);
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    _data["page"] = page;
    _data["per_page"] = perPage;
    _data["total"] = total;
    _data["total_pages"] = totalPages;
    if(data != null) {
      _data["data"] = data?.map((e) => e.toJson()).toList();
    }
    if(support != null) {
      _data["support"] = support?.toJson();
    }
    if(meta != null) {
      _data["_meta"] = meta?.toJson();
    }
    return _data;
  }
}

class Meta {
  String? poweredBy;
  String? docsUrl;
  String? upgradeUrl;
  String? exampleUrl;
  String? variant;
  String? message;
  Cta? cta;
  String? context;

  Meta({this.poweredBy, this.docsUrl, this.upgradeUrl, this.exampleUrl, this.variant, this.message, this.cta, this.context});

  Meta.fromJson(Map<String, dynamic> json) {
    poweredBy = json["powered_by"];
    docsUrl = json["docs_url"];
    upgradeUrl = json["upgrade_url"];
    exampleUrl = json["example_url"];
    variant = json["variant"];
    message = json["message"];
    cta = json["cta"] == null ? null : Cta.fromJson(json["cta"]);
    context = json["context"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    _data["powered_by"] = poweredBy;
    _data["docs_url"] = docsUrl;
    _data["upgrade_url"] = upgradeUrl;
    _data["example_url"] = exampleUrl;
    _data["variant"] = variant;
    _data["message"] = message;
    if(cta != null) {
      _data["cta"] = cta?.toJson();
    }
    _data["context"] = context;
    return _data;
  }
}

class Cta {
  String? label;
  String? url;

  Cta({this.label, this.url});

  Cta.fromJson(Map<String, dynamic> json) {
    label = json["label"];
    url = json["url"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    _data["label"] = label;
    _data["url"] = url;
    return _data;
  }
}

class Support {
  String? url;
  String? text;

  Support({this.url, this.text});

  Support.fromJson(Map<String, dynamic> json) {
    url = json["url"];
    text = json["text"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    _data["url"] = url;
    _data["text"] = text;
    return _data;
  }
}

class DesignationListDataModel {
  int? id;
  String? email;
  String? firstName;
  String? lastName;
  String? avatar;

  DesignationListDataModel({this.id, this.email, this.firstName, this.lastName, this.avatar});

  DesignationListDataModel.fromJson(Map<String, dynamic> json) {
    id = json["id"];
    email = json["email"];
    firstName = json["first_name"];
    lastName = json["last_name"];
    avatar = json["avatar"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    _data["id"] = id;
    _data["email"] = email;
    _data["first_name"] = firstName;
    _data["last_name"] = lastName;
    _data["avatar"] = avatar;
    return _data;
  }
}