class NewTaskModel {
  final String id;
  final String title;
  final String description;
  final String status;
  final String email;
  final DateTime createDate;

  NewTaskModel({
    required this.id,
    required this.title,
    required this.description,
    required this.status,
    required this.email,
    required this.createDate,
  });

  factory NewTaskModel.formJson(Map<String, dynamic> Body) {
    return NewTaskModel(
      id: Body['_id'],
      title: Body['title'],
      description: Body['description'],
      status: Body['status'],
      email: Body['email'],
      createDate: Body['createdDate'],
    );
  }
}

//
// {
// "_id": "6948c3df880cc5d30a3063c3",
// "title": "A",
// "description": "v",
// "status": "Completed",
// "email": "nsm@gmail.com",
// "createdDate": "2025-10-02T06:21:45.327Z"
// }
