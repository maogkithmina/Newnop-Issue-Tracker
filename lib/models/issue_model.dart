import 'package:hive/hive.dart';

part 'issue_model.g.dart';

@HiveType(typeId: 0)
class IssueModel {
  @HiveField(0)
  String id;

  @HiveField(1)
  String title;

  @HiveField(2)
  String description;

  @HiveField(3)
  String status;

  @HiveField(4)
  String priority;

  @HiveField(5)
  String assignee;

  @HiveField(6)
  DateTime createdAt;

  IssueModel({
    required this.id,
    required this.title,
    required this.description,
    required this.status,
    required this.priority,
    required this.assignee,
    required this.createdAt,
  });

  factory IssueModel.fromJson(Map<String, dynamic> json) {
    return IssueModel(
      id: json['id'].toString(),
      title: json['title'] ?? '',
      description: json['body'] ?? '',
      status: 'Open',
      priority: 'Medium',
      assignee: 'Unassigned',
      createdAt: DateTime.now(),
    );
  }
}