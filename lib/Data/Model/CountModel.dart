class CountModel {
  final String id;
  final int count;

  CountModel({required this.id, required this.count});

  factory CountModel.formJson(Map<String, dynamic> Body) {
    return CountModel(id: Body['_id'] ?? '', count: Body['sum'] ?? '');
  }
}
