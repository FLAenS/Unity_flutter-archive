import 'dart:convert';
import 'package:http/http.dart' as http;

/// API Provider for handling all network requests
class ApiProvider {
  /// Base URL for the API
  final String baseUrl;

  /// API endpoints
  static const String _tasks = 'tasks';
  static const String _completeTask = 'tasks/{id}/complete';
  static const String _uncompleteTask = 'tasks/{id}/uncomplete';
  static const String _reorderTask = 'tasks/{id}/reorder';
  static const String _updateTask = 'tasks/{id}';

  /// Create an instance of ApiProvider
  ///
  /// [baseUrl] is the base URL for all API requests
  ApiProvider({String? baseUrl}) : baseUrl = baseUrl ?? 'http://localhost:3000';

  /// Get tasks endpoint
  String get tasksEndpoint => _tasks;

  /// Get complete task endpoint
  String getCompleteTaskEndpoint(String id) =>
      _replacePath(_completeTask, {'id': id});

  /// Get uncomplete task endpoint
  String getUncompleteTaskEndpoint(String id) =>
      _replacePath(_uncompleteTask, {'id': id});

  /// Get reorder task endpoint
  String getReorderTaskEndpoint(String id) =>
      _replacePath(_reorderTask, {'id': id});

  /// Get update task endpoint
  String getUpdateTaskEndpoint(String id) =>
      _replacePath(_updateTask, {'id': id});

  /// Helper method to replace path parameters
  String _replacePath(String path, Map<String, String> params) {
    String result = path;
    params.forEach((key, value) {
      result = result.replaceAll('{$key}', value);
    });
    return result;
  }

  /// Constructs the full URL for an endpoint
  String _getUrl(String endpoint) {
    final cleanBaseUrl = baseUrl.endsWith('/')
        ? baseUrl.substring(0, baseUrl.length - 1)
        : baseUrl;
    final cleanEndpoint =
        endpoint.startsWith('/') ? endpoint.substring(1) : endpoint;
    return '$cleanBaseUrl/$cleanEndpoint';
  }

  /// Get common headers for all requests
  Map<String, String> _getHeaders() {
    return {
      'Content-Type': 'application/json; charset=UTF-8',
      'Accept': 'application/json',
    };
  }

  /// Handle API response
  ///
  /// [response] is the HTTP response to handle
  /// Returns the decoded response body if successful
  /// Throws an exception if the response indicates an error
  T _handleResponse<T>(http.Response response, T Function(dynamic) transform) {
    if (response.statusCode >= 200 && response.statusCode < 300) {
      try {
        final dynamic data = json.decode(response.body);
        return transform(data);
      } catch (e) {
        throw _handleError('Failed to parse response', e);
      }
    } else {
      throw _handleError('Request failed', response);
    }
  }

  /// Handle errors from the API
  ///
  /// [message] is the error message
  /// [error] is the error object or response
  /// Returns an exception with a formatted error message
  Exception _handleError(String message, dynamic error) {
    if (error is http.Response) {
      try {
        final errorBody = json.decode(error.body);
        final errorMessage =
            errorBody['error'] ?? errorBody['message'] ?? 'Unknown error';
        return Exception(
            '$message: $errorMessage (Status ${error.statusCode})');
      } catch (_) {
        return Exception('$message: Status ${error.statusCode}');
      }
    }
    if (error is Exception) {
      return error;
    }
    return Exception('$message: ${error.toString()}');
  }

  /// Fetch data from the API
  ///
  /// [endpoint] is the API endpoint to fetch data from
  /// [transform] is a function to transform the response data
  /// Returns the transformed data from the API response
  /// Throws an exception if the request fails
  Future<T> fetchData<T>(String endpoint, T Function(dynamic) transform) async {
    try {
      final response = await http.get(
        Uri.parse(_getUrl(endpoint)),
        headers: _getHeaders(),
      );

      return _handleResponse(response, transform);
    } catch (e) {
      throw _handleError('Failed to fetch data', e);
    }
  }

  /// Post data to the API
  ///
  /// [endpoint] is the API endpoint to post data to
  /// [data] is the data to be posted
  /// [transform] is a function to transform the response data
  /// Returns the transformed response data
  /// Throws an exception if the request fails
  Future<T> postData<T>(
    String endpoint,
    Map<String, dynamic> data,
    T Function(dynamic) transform,
  ) async {
    try {
      final response = await http.post(
        Uri.parse(_getUrl(endpoint)),
        headers: _getHeaders(),
        body: json.encode(data),
      );

      return _handleResponse(response, transform);
    } catch (e) {
      throw _handleError('Failed to post data', e);
    }
  }

  /// Update data on the API
  ///
  /// [endpoint] is the API endpoint to update data at
  /// [data] is the updated data
  /// [transform] is a function to transform the response data
  /// Returns the transformed response data
  /// Throws an exception if the request fails
  Future<T> updateData<T>(
    String endpoint,
    Map<String, dynamic> data,
    T Function(dynamic) transform,
  ) async {
    try {
      final response = await http.put(
        Uri.parse(_getUrl(endpoint)),
        headers: _getHeaders(),
        body: json.encode(data),
      );

      return _handleResponse(response, transform);
    } catch (e) {
      throw _handleError('Failed to update data', e);
    }
  }

  /// Delete data from the API
  ///
  /// [endpoint] is the API endpoint to delete data from
  /// [transform] is a function to transform the response data
  /// Returns the transformed response data
  /// Throws an exception if the request fails
  Future<T> deleteData<T>(
    String endpoint,
    T Function(dynamic) transform,
  ) async {
    try {
      final response = await http.delete(
        Uri.parse(_getUrl(endpoint)),
        headers: _getHeaders(),
      );

      return _handleResponse(response, transform);
    } catch (e) {
      throw _handleError('Failed to delete data', e);
    }
  }
}
