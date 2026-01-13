class BranchModel {
  final String id;
  final String name;

  BranchModel({required this.id, required this.name});

  factory BranchModel.fromMap(Map<String, dynamic> data) => BranchModel(
    id: data['id'] ?? '',
    name: data['name'] ?? '',
  );

  Map<String, dynamic> toMap() => {
    'id': id,
    'name': name,
  };
}

