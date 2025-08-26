import 'package:hive/hive.dart';

part 'post_model.g.dart';

@HiveType(typeId: 0)
class PostModel {
  @HiveField(0)
  String id;

  @HiveField(1)
  String title;

  @HiveField(2)
  String body;

  @HiveField(3)
  bool isSynced;

  @HiveField(4)
  bool isDeleted;

  PostModel({
    required this.id,
    required this.title,
    required this.body,
    this.isSynced = true,
    this.isDeleted = false,
  });

  factory PostModel.fromJson(Map<String, dynamic> json) => PostModel(
    id: json['id'].toString(),
    title: json['title'],
    body: json['body'],
    isSynced: true,
  );

  Map<String, dynamic> toJson() => {"id": id, "title": title, "body": body};
}
