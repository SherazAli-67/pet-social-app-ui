import 'package:material_ui/material_ui.dart';

class PetModel {
  final String name;
  final String meta;
  final String image;
  final String progressLabel;
  final double progress;
  final Color? imageBackground;

  const PetModel({required this.name, required this.meta, required this.image, required this.progressLabel, required this.progress, this.imageBackground,});
}
