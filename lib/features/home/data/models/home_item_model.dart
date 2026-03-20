import 'package:flutter_app/features/home/domain/entities/home_item.dart';

/// Data-transfer object extending [HomeItem] with serialisation helpers.
class HomeItemModel extends HomeItem {
  const HomeItemModel({
    required super.id,
    required super.title,
    super.description,
  });

  factory HomeItemModel.fromJson(Map<String, dynamic> json) => HomeItemModel(
        id: json['id'] as String,
        title: json['title'] as String,
        description: json['description'] as String?,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'description': description,
      };
}
