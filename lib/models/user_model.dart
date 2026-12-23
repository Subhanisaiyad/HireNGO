class UserModel {
  final String uid;
  final String name;
  final String email;
  final String phone;
  final String role;
  final String status;

  UserModel({required this.uid, required this.name, required this.email, required this.phone,
    required this.role, required this.status});

  factory UserModel.fromMap(String uid, Map<String, dynamic> map){
    return UserModel(uid: uid, name: map['name'] ?? '', email: map['email'] ?? '', phone: map['phone'] ?? '',
        role: map['role'] ?? 'candidate', status: map['status'] ?? 'active');
  }

  Map<String, dynamic> toMap(){
    return{'name':name,'email':email,'phone':phone,'role':role,'status':status};
  }
}