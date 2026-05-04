import 'dart:developer';

import 'package:base_project/common/base/base_state.dart';
import 'package:base_project/common/network/either.dart';
import 'package:base_project/common/network/failure.dart';

class PaginationHandler<T> {
  bool isLoadingMore = false;
  bool hasMoreData = true;
  int currentPage = 1;
  final int pageSize;
  List<T> items = [];

  final void Function(BaseState<T> state) onEmit;
  final BaseState<T> Function() getState;
  final String? cacheKey;

  PaginationHandler({
    required this.onEmit,
    required this.getState,
    this.cacheKey,
    this.pageSize = 15,
  });
  // final _cache = getIt<IPaginatedCache<T>>();
  Future<void> loadFirstPage(
    PaginateFunc<T> fetchFunction, {
    Map<String, dynamic>? params,
    String? cacheKey,
  }) async {
    onEmit(getState().copyWith(status: Status.loading));
    items.clear();
    currentPage = 1;
    isLoadingMore = false;
    hasMoreData = true;

    final result = await fetchFunction(currentPage, pageSize, params);
    await result.fold(
      (failure) async {
        onEmit(
          getState().copyWith(
            status: Status.failure,
            errorMessage: failure.message,
          ),
        );
        return Left(failure);
        // On failure, load from cache
        // final cached = await _cache.getCachedPage(cacheKey: cacheKey!);
        // if (cached.isNotEmpty) {
        //   items = cached;
        //   onEmit(getState()
        //       .copyWith(status: Status.success, items: List<T>.from(items)));
        // } else {

        // }
      },
      (data) async {
        items.addAll(data);
        //cache the first page
        // if (cacheKey != null) {
        //   await _cache.cachePage(items,
        //       cacheKey: cacheKey!); // Cache the first page
        // }
        if (data.length >= pageSize) {
          currentPage++;
        } else {
          hasMoreData = false;
        }
        onEmit(
          getState().copyWith(
            status: Status.success,
            items: List<T>.from(items),
          ),
        );
      },
    );
  }

  Future<void> fetchData(
    PaginateFunc<T> fetchFunction, {
    Map<String, dynamic>? params,
  }) async {
    if (!hasMoreData || isLoadingMore) {
      log(
        'Not loading more - hasMoreData: $hasMoreData, isLoadingMore: $isLoadingMore',
      );
      return;
    }

    isLoadingMore = true;
    if (currentPage > 1) {
      onEmit(getState().copyWith(status: Status.isLoadingMore));
    }

    final result = await fetchFunction(
      currentPage,
      pageSize,
      params?..removeWhere((key, value) => value == null || value == ''),
    );
    await result.fold(
      (failure) async {
        isLoadingMore = false;
        onEmit(
          getState().copyWith(
            status: Status.failure,
            errorMessage: failure.message,
          ),
        );
      },
      (data) async {
        items.addAll(data);
        if (data.length >= pageSize) {
          currentPage++;
          log('Loaded more data, currentPage: $currentPage');
        } else {
          hasMoreData = false;
          log('No more data to load');
        }
        isLoadingMore = false;
        onEmit(
          getState().copyWith(
            status: Status.success,
            items: List<T>.from(items),
          ),
        );
      },
    );
  }
}

typedef PaginateFunc<T> =
    Future<Either<Failure, List<T>>> Function(
      int page,
      int limit, [
      Map<String, dynamic>? params,
    ]);
