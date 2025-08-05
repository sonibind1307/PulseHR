class AuthModel {
  int? userID;
  String? username;
  String? userFullName;
  String? role;
  int? roleID;
  bool? isAuthenticated;

  AuthModel(
      {this.userID,
        this.username,
        this.userFullName,
        this.role,
        this.roleID,
        this.isAuthenticated});

  AuthModel.fromJson(Map<String, dynamic> json) {
    userID = json['userID'];
    username = json['username'];
    userFullName = json['userFullName'];
    role = json['role'];
    roleID = json['roleID'];
    isAuthenticated = json['isAuthenticated'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userID'] = this.userID;
    data['username'] = this.username;
    data['userFullName'] = this.userFullName;
    data['role'] = this.role;
    data['roleID'] = this.roleID;
    data['isAuthenticated'] = this.isAuthenticated;
    return data;
  }
}
