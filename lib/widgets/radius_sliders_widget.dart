import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:lab11/models/corner_radius_model.dart';

class RadiusSlidersWidget extends StatelessWidget {
  final Color sliderColor;

  const RadiusSlidersWidget({super.key, required this.sliderColor});

  Widget _buildRadiusSlider({
    required BuildContext context,
    required String label,
    required double value,
    required void Function(double) onChanged,
    required Color primaryColor,
  }) {
    final model = Provider.of<CornerRadiusModel>(context);

    return Expanded(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            '$label: ${value.toStringAsFixed(2)}',
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
          ),
          Slider(
            value: value,
            min: 0.0,
            max: 100.0,
            onChanged: onChanged,
            activeColor: primaryColor,
            inactiveColor: Colors.grey.shade300,
            thumbColor: primaryColor,
          ),
          const SizedBox(height: 15),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final model = Provider.of<CornerRadiusModel>(context);
    final modelUpdater = Provider.of<CornerRadiusModel>(context, listen: false);

    return Column(
      children: [
        Row(
          children: [
            _buildRadiusSlider(
              context: context,
              label: 'TL',
              value: model.topLeft,
              onChanged: modelUpdater.setTopLeft,
              primaryColor: sliderColor,
            ),
            _buildRadiusSlider(
              context: context,
              label: 'TR',
              value: model.topRight,
              onChanged: modelUpdater.setTopRight,
              primaryColor: sliderColor,
            ),
          ],
        ),
        Row(
          children: [
            _buildRadiusSlider(
              context: context,
              label: 'BL',
              value: model.bottomLeft,
              onChanged: modelUpdater.setBottomLeft,
              primaryColor: sliderColor,
            ),
            _buildRadiusSlider(
              context: context,
              label: 'BR',
              value: model.bottomRight,
              onChanged: modelUpdater.setBottomRight,
              primaryColor: sliderColor,
            ),
          ],
        ),
      ],
    );
  }
}