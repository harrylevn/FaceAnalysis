import 'package:flutter_app/core/error/exceptions.dart';
import 'package:flutter_app/core/network/api_client.dart';
import 'package:flutter_app/features/home/data/models/home_item_model.dart';

/// Contract for fetching home content from a remote source.
abstract interface class HomeRemoteDataSource {
  Future<List<HomeItemModel>> getHomeItems();
}

/// Default implementation backed by [ApiClient].
class HomeRemoteDataSourceImpl implements HomeRemoteDataSource {
  const HomeRemoteDataSourceImpl(this._apiClient);

  final ApiClient _apiClient;

  @override
  Future<List<HomeItemModel>> getHomeItems() async {
    final response = await _apiClient.get<List<dynamic>>('/home/items');
    final data = response.data;
    if (data == null) throw const ServerException('Empty response from server');
    return data
        .cast<Map<String, dynamic>>()
        .map(HomeItemModel.fromJson)
        .toList();
  }
}
