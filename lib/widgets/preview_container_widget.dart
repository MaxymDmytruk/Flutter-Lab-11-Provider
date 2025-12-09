import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:lab11/models/corner_radius_model.dart';

class PreviewContainerWidget extends StatelessWidget {
  final Color containerColor;

  const PreviewContainerWidget({super.key, required this.containerColor});

  @override
  Widget build(BuildContext context) {
    return Consumer<CornerRadiusModel>(
      builder: (context, model, child) {
        return Container(
          width: 150,
          height: 150,
          decoration: BoxDecoration(
            color: containerColor,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(model.topLeft),
              topRight: Radius.circular(model.topRight),
              bottomLeft: Radius.circular(model.bottomLeft),
              bottomRight: Radius.circular(model.bottomRight),
            ),
          ),
        );
      },
    );
  }
}