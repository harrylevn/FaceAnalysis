import 'package:equatable/equatable.dart';

/// Represents a single displayable item on the home screen.
class HomeItem extends Equatable {
  const HomeItem({
    required this.id,
    required this.title,
    this.description,
  });

  final String id;
  final String title;
  final String? description;

  @override
  List<Object?> get props => [id, title, description];
}
