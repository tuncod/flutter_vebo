import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/network/dio_provider.dart';

class TmdbItem {
  const TmdbItem({required this.id, required this.mediaType, required this.title, this.overview='', this.posterPath, this.backdropPath, this.voteAverage=0, this.releaseDate=''});

  final int id;
  final String mediaType, title, overview, releaseDate;
  final String? posterPath, backdropPath;
  final double voteAverage;

  factory TmdbItem.fromJson(Map<String,dynamic> json,{String fallbackType='movie'}) => TmdbItem(
    id:(json['id'] as num?)?.toInt()??0,
    mediaType:(json['media_type'] as String?)??fallbackType,
    title:(json['title'] as String?)??(json['name'] as String?)??'Untitled',
    overview:(json['overview'] as String?)??'',
    posterPath:json['poster_path'] as String?,
    backdropPath:json['backdrop_path'] as String?,
    voteAverage:(json['vote_average'] as num?)?.toDouble()??0,
    releaseDate:(json['release_date'] as String?)??(json['first_air_date'] as String?)??'',
  );

  String image(String? path,{String size='w500'}) => path==null||path.isEmpty?'':'https://image.tmdb.org/t/p/$size$path';
  String get posterUrl=>image(posterPath);
  String get backdropUrl=>image(backdropPath,size:'w1280');
}

class TmdbRepository {
  TmdbRepository(this.dio);
  final Dio dio;

  Future<List<TmdbItem>> _list(String path,{String type='movie',Map<String,dynamic>? query}) async {
    final response=await dio.get<Map<String,dynamic>>('/external/$path',queryParameters:query);
    final results=response.data?['results'];
    if(results is! List) return const [];
    return results.whereType<Map<String,dynamic>>()
      .where((e)=>e['media_type']!='person')
      .map((e)=>TmdbItem.fromJson(e,fallbackType:type)).where((e)=>e.id>0).toList();
  }

  Future<List<TmdbItem>> trending()=>_list('trending/all/week');
  Future<List<TmdbItem>> movies()=>_list('movie/popular');
  Future<List<TmdbItem>> shows()=>_list('tv/popular',type:'tv');
  Future<List<TmdbItem>> search(String q)=>_list('search/multi',query:{'query':q,'include_adult':false});
  Future<Map<String,dynamic>> details(String type,int id) async {
    final kind=type=='tv'?'tv':'movie';
    final r=await dio.get<Map<String,dynamic>>('/external/$kind/$id',queryParameters:{'append_to_response':'credits,recommendations'});
    return r.data??{};
  }
}

final tmdbRepositoryProvider=Provider((ref)=>TmdbRepository(ref.watch(dioProvider)));
final trendingProvider=FutureProvider((ref)=>ref.watch(tmdbRepositoryProvider).trending());
final popularMoviesProvider=FutureProvider((ref)=>ref.watch(tmdbRepositoryProvider).movies());
final popularShowsProvider=FutureProvider((ref)=>ref.watch(tmdbRepositoryProvider).shows());
final tmdbSearchProvider=FutureProvider.family<List<TmdbItem>,String>((ref,q)=>ref.watch(tmdbRepositoryProvider).search(q));
final tmdbDetailsProvider=FutureProvider.family<Map<String,dynamic>,String>((ref,key){
  final p=key.split(':');
  return ref.watch(tmdbRepositoryProvider).details(p[0],int.parse(p[1]));
});
