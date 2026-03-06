// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:auto_route/auto_route.dart' as _i3;
import 'package:flutter/material.dart' as _i4;
import 'package:hm1_month3/ui/counter/counter_view.dart' as _i1;
import 'package:hm1_month3/ui/home/home_view.dart' as _i2;

/// generated route for
/// [_i1.CounterView]
class CounterView extends _i3.PageRouteInfo<CounterViewArgs> {
  CounterView({
    _i4.Key? key,
    required int count,
    List<_i3.PageRouteInfo>? children,
  }) : super(
         CounterView.name,
         args: CounterViewArgs(key: key, count: count),
         initialChildren: children,
       );

  static const String name = 'CounterView';

  static _i3.PageInfo page = _i3.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<CounterViewArgs>();
      return _i1.CounterView(key: args.key, count: args.count);
    },
  );
}

class CounterViewArgs {
  const CounterViewArgs({this.key, required this.count});

  final _i4.Key? key;

  final int count;

  @override
  String toString() {
    return 'CounterViewArgs{key: $key, count: $count}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! CounterViewArgs) return false;
    return key == other.key && count == other.count;
  }

  @override
  int get hashCode => key.hashCode ^ count.hashCode;
}

/// generated route for
/// [_i2.HomeView]
class HomeView extends _i3.PageRouteInfo<HomeViewArgs> {
  HomeView({_i4.Key? key, int count = 0, List<_i3.PageRouteInfo>? children})
    : super(
        HomeView.name,
        args: HomeViewArgs(key: key, count: count),
        initialChildren: children,
      );

  static const String name = 'HomeView';

  static _i3.PageInfo page = _i3.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<HomeViewArgs>(
        orElse: () => const HomeViewArgs(),
      );
      return _i2.HomeView(key: args.key, count: args.count);
    },
  );
}

class HomeViewArgs {
  const HomeViewArgs({this.key, this.count = 0});

  final _i4.Key? key;

  final int count;

  @override
  String toString() {
    return 'HomeViewArgs{key: $key, count: $count}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! HomeViewArgs) return false;
    return key == other.key && count == other.count;
  }

  @override
  int get hashCode => key.hashCode ^ count.hashCode;
}
