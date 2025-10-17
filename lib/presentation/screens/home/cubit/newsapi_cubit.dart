import 'dart:convert';
import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:meta/meta.dart';
import 'package:http/http.dart' as http;
import 'package:news/data/models/newsmodel.dart';

part 'newsapi_state.dart';

class NewsapiCubit extends Cubit<NewsapiState> {
  NewsapiCubit(this.context) : super(NewsapiInitial()) {
    getData();
  }

  final BuildContext context;

  Future<void> getData() async {
    const url =
        "https://newsapi.org/v2/everything?q=apple&from=2025-09-24&to=2025-09-24&sortBy=popularity&apiKey=2fdc22d113f14dd8b9d6d6c15a0d8814";
    final uri = Uri.parse(url);
    final response = await http.get(uri);

    if (response.statusCode == 200) {
      final res = jsonDecode(response.body);
      final data = Newsmodel.fromJson(res);
      emit(ViewAllList(data: data));
    } else {
      throw Exception("Error fetching news");
    }
  }
}
