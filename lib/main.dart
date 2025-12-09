import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:lab11/models/corner_radius_model.dart';
import 'package:lab11/widgets/preview_container_widget.dart';
import 'package:lab11/widgets/radius_sliders_widget.dart';

const Color kPrimaryColor = Colors.deepPurple;
const Color kContainerColor = Colors.blue;

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => CornerRadiusModel(),
      child: const CornerRadiusApp(),
    ),
  );
}

class CornerRadiusApp extends StatelessWidget {
  const CornerRadiusApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'lab11',
      theme: ThemeData(
        primaryColor: kPrimaryColor,
        scaffoldBackgroundColor: Colors.white,
        useMaterial3: true,
      ),
      home: const ConfiguratorHomePage(),
    );
  }
}

class ConfiguratorHomePage extends StatelessWidget {
  const ConfiguratorHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Flutter Demo Home Page'),
        backgroundColor: kPrimaryColor,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: <Widget>[
            const PreviewContainerWidget(containerColor: kContainerColor),

            const SizedBox(height: 50),

            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 350),
              child: const RadiusSlidersWidget(sliderColor: kPrimaryColor),
            ),
          ],
        ),
      ),
    );
  }
}