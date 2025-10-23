import 'dart:convert';
import 'package:flutter/foundation.dart';

import '/flutter_flow/flutter_flow_util.dart';
import 'api_manager.dart';

export 'api_manager.dart' show ApiCallResponse;

const _kPrivateApiFunctionName = 'ffPrivateApiCall';

class TriproutelistCall {
  static Future<ApiCallResponse> call() async {
    return ApiManager.instance.makeApiCall(
      callName: 'Triproutelist',
      apiUrl: 'https://playbus.in/apk/triproutelist',
      callType: ApiCallType.GET,
      headers: {},
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static bool? status(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.status''',
      ));
  static List? fromroute(dynamic response) => getJsonField(
        response,
        r'''$.fromRouteList''',
        true,
      ) as List?;
  static List? toroute(dynamic response) => getJsonField(
        response,
        r'''$.toRouteList''',
        true,
      ) as List?;
  static List? toid(dynamic response) => getJsonField(
        response,
        r'''$.toRouteList[:].id''',
        true,
      ) as List?;
  static List? fromname(dynamic response) => getJsonField(
        response,
        r'''$.fromRouteList[:].name''',
        true,
      ) as List?;
  static List? toname(dynamic response) => getJsonField(
        response,
        r'''$.toRouteList[:].name''',
        true,
      ) as List?;
  static List? fromid(dynamic response) => getJsonField(
        response,
        r'''$.fromRouteList[:].id''',
        true,
      ) as List?;
  static List? totoproutelist(dynamic response) => getJsonField(
        response,
        r'''$.totopRoute''',
        true,
      ) as List?;
  static List<String>? totoproutename(dynamic response) => (getJsonField(
        response,
        r'''$.totopRoute[:].to_state.name''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
}

class SearchTripCall {
  static Future<ApiCallResponse> call({
    String? fromid = '',
    String? toid = '',
    String? onward = '',
  }) async {
    return ApiManager.instance.makeApiCall(
      callName: 'SearchTrip',
      apiUrl: 'https://playbus.in/apk/searchtrip',
      callType: ApiCallType.POST,
      headers: {},
      params: {
        'fromid': fromid,
        'toid': toid,
        'onward': onward,
      },
      bodyType: BodyType.X_WWW_FORM_URL_ENCODED,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static bool? status(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.status''',
      ));
  static List? operators(dynamic response) => getJsonField(
        response,
        r'''$.operators''',
        true,
      ) as List?;
  static String? source(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.source''',
      ));
  static String? destination(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.destination''',
      ));
  static String? date(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.date''',
      ));
}

class ApiPagingParams {
  int nextPageNumber = 0;
  int numItems = 0;
  dynamic lastResponse;

  ApiPagingParams({
    required this.nextPageNumber,
    required this.numItems,
    required this.lastResponse,
  });

  @override
  String toString() =>
      'PagingParams(nextPageNumber: $nextPageNumber, numItems: $numItems, lastResponse: $lastResponse,)';
}

String _toEncodable(dynamic item) {
  return item;
}

String _serializeList(List? list) {
  list ??= <String>[];
  try {
    return json.encode(list, toEncodable: _toEncodable);
  } catch (_) {
    if (kDebugMode) {
      print("List serialization failed. Returning empty list.");
    }
    return '[]';
  }
}

String _serializeJson(dynamic jsonVar, [bool isList = false]) {
  jsonVar ??= (isList ? [] : {});
  try {
    return json.encode(jsonVar, toEncodable: _toEncodable);
  } catch (_) {
    if (kDebugMode) {
      print("Json serialization failed. Returning empty json.");
    }
    return isList ? '[]' : '{}';
  }
}
