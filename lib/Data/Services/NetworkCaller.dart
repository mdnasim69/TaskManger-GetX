import 'dart:convert';

import 'package:http/http.dart';
import 'package:logger/logger.dart';
import 'package:taskmanager/View/Controller/AuthController.dart';

class NetworkResponse {
  final int StatusCode;
  final Map<String, dynamic>? ResponseBody;
  final bool IsSuccess;
  final String? errorMsg;

  NetworkResponse({
    required this.StatusCode,
    required this.IsSuccess,
    this.ResponseBody,
    this.errorMsg = 'something went wrong',
  });
}

class NetworkCaller {
  static Logger logger = Logger();

  static Future<NetworkResponse> GetReq(String url) async {
    try {
      Uri uri = Uri.parse(url);
      ReqLog(url);
      Response response = await get(uri,headers: {
        'Content-Type': 'application/json',
        'token': AuthController.AccessToken ?? '',
      },);
      RespLog(response);
      if (response.statusCode == 200 || response.statusCode == 201) {
        Map<String, dynamic> ResponseBody = jsonDecode(response.body);
        return NetworkResponse(
          StatusCode: response.statusCode,
          IsSuccess: true,
          ResponseBody: ResponseBody,
        );
      } else {
        return NetworkResponse(
          StatusCode: response.statusCode,
          IsSuccess: false,
        );
      }
    } catch (e) {
      return NetworkResponse(
        StatusCode: -1,
        IsSuccess: false,
        errorMsg: e.toString(),
      );
    }
  }

  static Future<NetworkResponse> PostReq(
    String url,
    Map<String, dynamic> PostBody,
  ) async {
    try {
      Uri uri = Uri.parse(url);
      ReqLog(url, PostBody);
      Response response = await post(
        uri,
        headers: {
          'Content-Type': 'application/json',
          'token': AuthController.AccessToken ?? '',
        },
        body: jsonEncode(PostBody),
      );
      RespLog(response);
      if (response.statusCode == 200 || response.statusCode == 201) {
        Map<String, dynamic> ResponseBody = jsonDecode(response.body);
        return NetworkResponse(
          StatusCode: response.statusCode,
          IsSuccess: true,
          ResponseBody: ResponseBody,
        );
      } else {
        return NetworkResponse(
          StatusCode: response.statusCode,
          IsSuccess: false,
        );
      }
    } catch (e) {
      return NetworkResponse(
        StatusCode: -1,
        IsSuccess: false,
        errorMsg: e.toString(),
      );
    }
  }

  static ReqLog(String url, [Map<String, dynamic>? reqData]) {
    logger.i("url:$url  ReqBody:$reqData");
  }

  static RespLog(Response response) {
    logger.i(
      "statusCode:${response.statusCode}  ,ResponseBody: ${response.body} ",
    );
  }
}
