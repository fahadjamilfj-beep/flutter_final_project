import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_final_project/util/constant.dart';

class NetworkClient {
  final Dio dio = Dio();
}

class APIservices {
  final NetworkClient networkClient;

  APIservices(this.networkClient);

  Future<Response> register(Map<String, dynamic> params) async {
    return await networkClient.dio.post(Constant.signupEndpoint, data: params);
  }
}
