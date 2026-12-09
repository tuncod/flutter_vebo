import 'package:cached_network_image/cached_network_image.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/tmdb_repository.dart';

class TitleDetailScreen extends ConsumerWidget {
  const TitleDetailScreen({super.key,required this.mediaType,required this.id});
  final String mediaType;final int id;
  @override Widget build(BuildContext context,WidgetRef ref){
    final key='$mediaType:$id', data=ref.watch(tmdbDetailsProvider(key)), c=Theme.of(context).colorScheme;
    return Scaffold(body:data.when(
      loading:()=>const Center(child:CircularProgressIndicator()),
      error:(e,s)=>Center(child:Column(mainAxisSize:MainAxisSize.min,children:[const Text('Could not load this title.'),const SizedBox(height:12),FilledButton.tonal(onPressed:()=>ref.invalidate(tmdbDetailsProvider(key)),child:const Text('Try again'))])),
      data:(d){
        final title=(d['title']??d['name']??'Untitled').toString(), overview=(d['overview']??'').toString();
        final poster=TmdbItem.fromJson(d,fallbackType:mediaType).posterUrl;
        final backdrop=TmdbItem.fromJson(d,fallbackType:mediaType).backdropUrl;
        final rating=(d['vote_average'] as num?)?.toDouble()??0;
        final genres=(d['genres'] as List? ??[]).whereType<Map>().map((e)=>e['name'].toString()).toList();
        final date=(d['release_date']??d['first_air_date']??'').toString();
        final cast=((d['credits'] as Map?)?['cast'] as List? ??[]).whereType<Map>().take(12).toList();
        final rec=((d['recommendations'] as Map?)?['results'] as List? ??[]).whereType<Map<String,dynamic>>().map((e)=>TmdbItem.fromJson(e,fallbackType:mediaType)).toList();
        return CustomScrollView(slivers:[
          SliverAppBar(pinned:true,expandedHeight:260,leading:IconButton(onPressed:()=>Navigator.of(context).maybePop(),icon:const Icon(Icons.arrow_back_rounded)),flexibleSpace:FlexibleSpaceBar(background:Stack(fit:StackFit.expand,children:[
            if(backdrop.isNotEmpty)CachedNetworkImage(imageUrl:backdrop,fit:BoxFit.cover,errorWidget:(_,__,___)=>Container(color:c.surfaceContainerHighest)) else Container(color:c.surfaceContainerHighest),
            const DecoratedBox(decoration:BoxDecoration(gradient:LinearGradient(begin:Alignment.topCenter,end:Alignment.bottomCenter,colors:[Colors.transparent,Color(0xCC000000)]))),
          ]))),
          SliverPadding(padding:const EdgeInsets.fromLTRB(20,0,20,36),sliver:SliverList(delegate:SliverChildListDelegate([
            Row(crossAxisAlignment:CrossAxisAlignment.start,children:[
              ClipRRect(borderRadius:BorderRadius.circular(14),child:poster.isEmpty?Container(width:112,height:168,color:c.surfaceContainerHighest):CachedNetworkImage(imageUrl:poster,width:112,height:168,fit:BoxFit.cover,errorWidget:(_,__,___)=>Container(width:112,height:168,color:c.surfaceContainerHighest))),
              const SizedBox(width:16),Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
                Text(mediaType=='tv'?'SERIES':'MOVIE',style:Theme.of(context).textTheme.labelSmall?.copyWith(color:c.secondary,fontWeight:FontWeight.w800,letterSpacing:1.4)),
                const SizedBox(height:8),Text(title,style:Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight:FontWeight.w800,height:1.12)),
                const SizedBox(height:10),Row(children:[const Icon(Icons.star_rounded,color:Color(0xFFFFB938),size:19),const SizedBox(width:4),Text(rating.toStringAsFixed(1),style:Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight:FontWeight.w800))]),
                const SizedBox(height:8),Text(date.length>=4?date.substring(0,4):'Release date TBA',style:Theme.of(context).textTheme.bodySmall?.copyWith(color:c.onSurfaceVariant)),
              ])),
            ]),
            if(genres.isNotEmpty)...[const SizedBox(height:20),Wrap(spacing:8,runSpacing:8,children:genres.map((g)=>Chip(label:Text(g))).toList())],
            const SizedBox(height:24),Text('Overview',style:Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight:FontWeight.w800)),const SizedBox(height:8),
            Text(overview.isEmpty?'No overview available yet.':overview,style:Theme.of(context).textTheme.bodyMedium?.copyWith(height:1.65,color:c.onSurfaceVariant)),
            if(cast.isNotEmpty)...[
              const SizedBox(height:28),Text('Cast',style:Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight:FontWeight.w800)),const SizedBox(height:12),
              SizedBox(height:76,child:ListView.separated(scrollDirection:Axis.horizontal,itemCount:cast.length,separatorBuilder:(_,__)=>const SizedBox(width:14),itemBuilder:(context,i)=>SizedBox(width:110,child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Text((cast[i]['name']??'').toString(),maxLines:1,overflow:TextOverflow.ellipsis,style:Theme.of(context).textTheme.labelMedium?.copyWith(fontWeight:FontWeight.w700)),Text((cast[i]['character']??'').toString(),maxLines:2,overflow:TextOverflow.ellipsis,style:Theme.of(context).textTheme.labelSmall?.copyWith(color:c.onSurfaceVariant))])))),
            ],
            if(rec.isNotEmpty)...[
              const SizedBox(height:28),Text('You might also like',style:Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight:FontWeight.w800)),const SizedBox(height:12),
              SizedBox(height:194,child:ListView.separated(scrollDirection:Axis.horizontal,itemCount:rec.length,separatorBuilder:(_,__)=>const SizedBox(width:12),itemBuilder:(context,i)=>SizedBox(width:112,child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Expanded(child:ClipRRect(borderRadius:BorderRadius.circular(12),child:rec[i].posterUrl.isEmpty?Container(color:c.surfaceContainerHighest):CachedNetworkImage(imageUrl:rec[i].posterUrl,width:112,fit:BoxFit.cover))),const SizedBox(height:7),Text(rec[i].title,maxLines:2,overflow:TextOverflow.ellipsis,style:Theme.of(context).textTheme.labelSmall?.copyWith(fontWeight:FontWeight.w700))])))),
            ],
            const SizedBox(height:28),Text('Movie and TV data provided by TMDB. This product is not endorsed or certified by TMDB.',textAlign:TextAlign.center,style:Theme.of(context).textTheme.labelSmall?.copyWith(color:c.onSurfaceVariant)),
          ]))),
        ]);
      },
    ));
  }
}
