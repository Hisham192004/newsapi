part of 'newsapi_cubit.dart';

@immutable
sealed class NewsapiState {}

final class NewsapiInitial extends NewsapiState {}


class ViewAllList extends NewsapiState{
  final Newsmodel data;
  ViewAllList({required this.data});
}