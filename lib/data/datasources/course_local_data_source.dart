import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/app_data_model.dart';

abstract class ICourseLocalDataSource {
  Future<AppDataModel> loadAppDataFromAssets();
}

class CourseLocalDataSource implements ICourseLocalDataSource {
  final String assetPath;

  CourseLocalDataSource({this.assetPath = 'assets/data.json'});

  @override
  Future<AppDataModel> loadAppDataFromAssets() async {
    final jsonString = await rootBundle.loadString(assetPath);
    final dynamic map = json.decode(jsonString);
    return AppDataModel.fromJson(map as Map<String, dynamic>);
  }
}
