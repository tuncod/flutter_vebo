import 'package:cached_network_image/cached_network_image.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../data/tmdb_repository.dart';

class SearchScreen extends ConsumerStatefulWidget {
  const SearchScreen({super.key});
  @override ConsumerState<SearchScreen> createState()=>_SearchScreenState();
}
class _SearchScreenState extends ConsumerState<SearchScreen>{
  final controller=TextEditingController();String query='';
  @override void dispose(){controller.dispose();super.dispose();}
  @override Widget build(BuildContext context){
    final c=Theme.of(context).colorScheme;
    final result=query.length<2?null:ref.watch(tmdbSearchProvider(query));
    return Scaffold(appBar:AppBar(title:const Text('Search')),body:SafeArea(child:Column(children:[
      Padding(padding:const EdgeInsets.fromLTRB(20,8,20,16),child:TextField(controller:controller,autofocus:true,textInputAction:TextInputAction.search,onSubmitted:(v)=>setState(()=>query=v.trim()),decoration:InputDecoration(hintText:'Movies, series, people...',prefixIcon:const Icon(Icons.search_rounded),suffixIcon:IconButton(onPressed:(){controller.clear();setState(()=>query='');},icon:const Icon(Icons.close_rounded))))),
      Expanded(child:result==null?Center(child:Text('Search for a movie or series',style:TextStyle(color:c.onSurfaceVariant))):result.when(
        loading:()=>const Center(child:CircularProgressIndicator()),
        error:(e,s)=>Center(child:Text('Search failed. Try again.',style:TextStyle(color:c.onSurfaceVariant))),
        data:(items)=>items.isEmpty?Center(child:Text('No results found.',style:TextStyle(color:c.onSurfaceVariant))):ListView.separated(padding:const EdgeInsets.fromLTRB(20,0,20,24),itemCount:items.length,separatorBuilder:(_,__)=>const Divider(height:20),itemBuilder:(context,i){final item=items[i];return ListTile(contentPadding:EdgeInsets.zero,leading:ClipRRect(borderRadius:BorderRadius.circular(8),child:item.posterUrl.isEmpty?Container(width:52,height:76,color:c.surfaceContainerHighest):CachedNetworkImage(imageUrl:item.posterUrl,width:52,height:76,fit:BoxFit.cover)),title:Text(item.title,maxLines:1,overflow:TextOverflow.ellipsis),subtitle:Text(item.mediaType=='tv'?'TV series':'Movie'),trailing:const Icon(Icons.chevron_right_rounded),onTap:()=>context.push('/title/${item.mediaType}/${item.id}'));}),
      )),
    ])));
  }
}
