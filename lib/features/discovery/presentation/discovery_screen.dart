import 'package:cached_network_image/cached_network_image.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../data/tmdb_repository.dart';

class DiscoveryScreen extends ConsumerWidget {
  const DiscoveryScreen({super.key});
  @override
  Widget build(BuildContext context,WidgetRef ref) {
    final theme=Theme.of(context), colors=theme.colorScheme;
    final trending=ref.watch(trendingProvider), movies=ref.watch(popularMoviesProvider), shows=ref.watch(popularShowsProvider);
    return Scaffold(body:SafeArea(child:CustomScrollView(slivers:[
      SliverAppBar(pinned:true,title:const _Brand(),actions:[IconButton(onPressed:()=>context.go('/search'),icon:const Icon(Icons.search_rounded)),const SizedBox(width:8)]),
      SliverPadding(padding:const EdgeInsets.fromLTRB(20,18,20,32),sliver:SliverList(delegate:SliverChildListDelegate([
        Text('YOUR WORLD OF STORIES',style:theme.textTheme.labelMedium?.copyWith(color:colors.secondary,fontWeight:FontWeight.w800,letterSpacing:1.5)),
        const SizedBox(height:10),
        Text('Find your next\nfavorite story.',style:theme.textTheme.headlineLarge?.copyWith(fontWeight:FontWeight.w800,height:1.04,letterSpacing:-1.3)),
        const SizedBox(height:22),
        trending.when(
          loading:()=>const _LoadingHero(),
          error:(e,s)=>_Retry(onRetry:()=>ref.invalidate(trendingProvider)),
          data:(items)=>items.isEmpty?const Text('No trending titles right now.'):_Hero(item:items.first),
        ),
        const SizedBox(height:30),
        _Section(title:'Trending this week',subtitle:'The stories everyone is talking about',child:trending.when(loading:()=>const _LoadingRail(),error:(e,s)=>const SizedBox.shrink(),data:(v)=>_Rail(items:v.skip(1).toList()))),
        const SizedBox(height:28),
        _Section(title:'Popular movies',subtitle:'Big-screen favorites',child:movies.when(loading:()=>const _LoadingRail(),error:(e,s)=>const SizedBox.shrink(),data:(v)=>_Rail(items:v))),
        const SizedBox(height:28),
        _Section(title:'Popular series',subtitle:'Your next episode is waiting',child:shows.when(loading:()=>const _LoadingRail(),error:(e,s)=>const SizedBox.shrink(),data:(v)=>_Rail(items:v))),
        const SizedBox(height:24),
        Text('This product uses the TMDB API but is not endorsed or certified by TMDB.',textAlign:TextAlign.center,style:theme.textTheme.labelSmall?.copyWith(color:colors.onSurfaceVariant)),
      ]))),
    ])));
  }
}

class _Brand extends StatelessWidget {
  const _Brand();
  @override Widget build(BuildContext context){final c=Theme.of(context).colorScheme;return Row(mainAxisSize:MainAxisSize.min,children:[Container(width:30,height:30,decoration:BoxDecoration(color:c.onSurface,borderRadius:BorderRadius.circular(9)),child:Icon(Icons.play_arrow_rounded,color:c.surface)),const SizedBox(width:10),const Text('VEBO')]);}
}
class _Hero extends StatelessWidget {
  const _Hero({required this.item}); final TmdbItem item;
  @override Widget build(BuildContext context){final c=Theme.of(context).colorScheme;return GestureDetector(onTap:()=>context.push('/title/${item.mediaType}/${item.id}'),child:ClipRRect(borderRadius:BorderRadius.circular(22),child:AspectRatio(aspectRatio:1.38,child:Stack(fit:StackFit.expand,children:[
    if(item.backdropUrl.isNotEmpty) CachedNetworkImage(imageUrl:item.backdropUrl,fit:BoxFit.cover,errorWidget:(_,__,___)=>Container(color:c.surfaceContainerHighest)) else Container(color:c.surfaceContainerHighest),
    const DecoratedBox(decoration:BoxDecoration(gradient:LinearGradient(begin:Alignment.topCenter,end:Alignment.bottomCenter,colors:[Colors.transparent,Color(0xDD000000)]))),
    Positioned(left:20,right:20,bottom:20,child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
      const Text("EDITOR'S PICK",style:TextStyle(color:Colors.white70,fontSize:11,fontWeight:FontWeight.w800,letterSpacing:1.4)),
      const SizedBox(height:8),Text(item.title,maxLines:2,overflow:TextOverflow.ellipsis,style:Theme.of(context).textTheme.headlineSmall?.copyWith(color:Colors.white,fontWeight:FontWeight.w800)),
      const SizedBox(height:8),Row(children:[const Icon(Icons.star_rounded,color:Color(0xFFFFD166),size:17),const SizedBox(width:4),Text(item.voteAverage.toStringAsFixed(1),style:const TextStyle(color:Colors.white)),const SizedBox(width:12),Text(item.mediaType=='tv'?'SERIES':'MOVIE',style:const TextStyle(color:Colors.white70,fontSize:11,letterSpacing:1.1))]),
    ])),
  ]))));}
}
class _Section extends StatelessWidget {
  const _Section({required this.title,required this.subtitle,required this.child});
  final String title,subtitle;final Widget child;
  @override Widget build(BuildContext context){final t=Theme.of(context);return Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Text(title,style:t.textTheme.titleLarge?.copyWith(fontWeight:FontWeight.w800)),const SizedBox(height:4),Text(subtitle,style:t.textTheme.bodySmall?.copyWith(color:t.colorScheme.onSurfaceVariant)),const SizedBox(height:14),child]);}
}
class _Rail extends StatelessWidget {
  const _Rail({required this.items});final List<TmdbItem> items;
  @override Widget build(BuildContext context){if(items.isEmpty)return const Text('Nothing to show yet.');return SizedBox(height:226,child:ListView.separated(scrollDirection:Axis.horizontal,itemCount:items.length,separatorBuilder:(_,__)=>const SizedBox(width:12),itemBuilder:(context,i)=>_Poster(item:items[i])));}
}
class _Poster extends StatelessWidget {
  const _Poster({required this.item});final TmdbItem item;
  @override Widget build(BuildContext context){final c=Theme.of(context).colorScheme;return SizedBox(width:128,child:InkWell(borderRadius:BorderRadius.circular(14),onTap:()=>context.push('/title/${item.mediaType}/${item.id}'),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
    Expanded(child:ClipRRect(borderRadius:BorderRadius.circular(14),child:SizedBox(width:128,child:item.posterUrl.isEmpty?Container(color:c.surfaceContainerHighest):CachedNetworkImage(imageUrl:item.posterUrl,fit:BoxFit.cover,errorWidget:(_,__,___)=>Container(color:c.surfaceContainerHighest))))),
    const SizedBox(height:8),Text(item.title,maxLines:1,overflow:TextOverflow.ellipsis,style:Theme.of(context).textTheme.labelMedium?.copyWith(fontWeight:FontWeight.w700)),
    Text('${item.mediaType=='tv'?'Series':'Movie'} · ${item.releaseDate.length>=4?item.releaseDate.substring(0,4):'—'}',style:Theme.of(context).textTheme.labelSmall?.copyWith(color:c.onSurfaceVariant)),
  ])));}
}
class _LoadingHero extends StatelessWidget {const _LoadingHero();@override Widget build(BuildContext context)=>Container(height:250,decoration:BoxDecoration(color:Theme.of(context).colorScheme.surfaceContainerHighest,borderRadius:BorderRadius.circular(22)));}
class _LoadingRail extends StatelessWidget {const _LoadingRail();@override Widget build(BuildContext context)=>const SizedBox(height:220,child:Center(child:CircularProgressIndicator()));}
class _Retry extends StatelessWidget {const _Retry({required this.onRetry});final VoidCallback onRetry;@override Widget build(BuildContext context)=>Card(child:ListTile(title:const Text('Could not load discovery.'),trailing:IconButton(onPressed:onRetry,icon:const Icon(Icons.refresh))));}
