import 'dart:convert';
import 'dart:io';
import 'package:flutter/cupertino.dart';
import 'package:http_parser/http_parser.dart';
import 'package:http/http.dart' as http;
import '../exceptions/app_exceptions.dart';
import 'base_api_service.dart';

final Map<String, String> baseHeader = {
  // HttpHeaders.authorizationHeader: '',
  // HttpHeaders.contentTypeHeader: 'application/json; charset=UTF-8',
  // "Content-Type": "multipart/form-data",
  // "Content-Length": bytesData.length.toString(),
  // "Accept": "*/*",
};

class ApiService extends BaseApiService {
  Future getAppId(String url) async {
    dynamic responseJson;
    // print(url);
    try {
      final response = await http
          .get(
        Uri.parse(url),
        // headers: baseHeader,
      )
          .timeout(
        const Duration(seconds: 10),
      );
      responseJson = returnResponse(response);
    } on SocketException {
      throw FetchDataException('No Internet Connection');
    } on RequestTimeOut {
      throw RequestTimeOut('Request Timeout');
    }
    return responseJson;
  }

  @override
  Future getResponse(String url) async {
    dynamic responseJson;
    try {
      debugPrint(baseUrl + url);
      final response = await http
          .get(
        Uri.parse(baseUrl + url),
        // headers: baseHeader,
      )
          .timeout(
        const Duration(seconds: 10),
      );
      responseJson = returnResponse(response);
    } on SocketException {
      throw FetchDataException('No Internet Connection');
    } on RequestTimeOut {
      throw RequestTimeOut('Request Timeout');
    }
    return responseJson;
  }

  @override
  Future postResponse({required String url, required Object jsonBody}) async {
    dynamic responseJson;
    try {
      final response = await http.post(
        Uri.parse(url),
        // headers: baseHeader,
        // body: json.encode(jsonBody),
        body: jsonBody,
      );

      print(Uri.parse(url));
      responseJson = returnResponse(response);
      print(responseJson);
    } on SocketException {
      throw FetchDataException('No Internet Connection');
    } on RequestTimeOut {
      throw RequestTimeOut('Request Timeout');
    }
    return responseJson;
  }

  Future uploadFileResponse({
    required String url,
    required Map<String, String> jsonBody,
    required File file,
  }) async {
    // dynamic responseJson;
    try {
      final request = http.MultipartRequest('POST', Uri.parse(url));

      request.fields.addAll(jsonBody);

      request.files.add(await http.MultipartFile.fromPath(
        'file',
        file.path,
        contentType: MediaType.parse("image/*"),
      ));

      final response = await request.send();
      if (response.statusCode == 200) {
        var responseString = await response.stream.toBytes();
        dynamic responseJson = String.fromCharCodes(responseString);
        return jsonDecode(responseJson);
      } else {
        debugPrint('Lỗi có status code : ${response.statusCode}');
        throw FetchDataException('Lỗi khi liên lạc với máy chủ.');
      }
      // responseJson = returnResponse(response);
    } on SocketException {
      throw FetchDataException('No Internet Connection');
    }
  }

  dynamic returnResponse(http.Response response) {
    print(response.body);
    switch (response.statusCode) {
      case 200:
        dynamic responseJson = jsonDecode(response.body);
        return responseJson;
      default:
      // Loi 404:
        debugPrint('Lỗi có status code : ${response.statusCode}');
        throw FetchDataException('Lỗi khi liên lạc với máy chủ.');
    }
  }
  
}