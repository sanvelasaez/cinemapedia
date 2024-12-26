// ignore_for_file: non_constant_identifier_names

import 'package:flutter_dotenv/flutter_dotenv.dart';

class Environment {
  static String MOVIEDB_KEY = dotenv.env['MOVIEDB_KEY'] ?? 'API_KEY not found';
}
