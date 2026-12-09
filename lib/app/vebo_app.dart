import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import '../core/config/app_config.dart';
import '../features/discovery/presentation/discovery_screen.dart';
import '../features/discovery/presentation/search_screen.dart';
import '../features/discovery/presentation/title_detail_screen.dart';
import 'theme/vebo_theme.dart';

final _router=GoRouter(initialLocation:'/discover',routes:[
  ShellRoute(builder:(context,state,child)=>_AppShell(child:child),routes:[
    GoRoute(path:'/discover',builder:(context,state)=>const DiscoveryScreen()),
    GoRoute(path:'/search',builder:(context,state)=>const SearchScreen()),
    GoRoute(path:'/watchlist',builder:(context,state)=>const _WatchlistPlaceholder()),
  ]),
  GoRoute(path:'/title/:mediaType/:id',builder:(context,state)=>TitleDetailScreen(mediaType:state.pathParameters['mediaType']!,id:int.parse(state.pathParameters['id']!))),
]);
class VeboApp extends StatelessWidget {
  const VeboApp({super.key});
  @override Widget build(BuildContext context)=>MaterialApp.router(title:'VEBO',debugShowCheckedModeBanner:false,theme:VeboTheme.light(),darkTheme:VeboTheme.dark(),themeMode:ThemeMode.system,routerConfig:_router);
}
class _AppShell extends StatelessWidget {
  const _AppShell({required this.child});final Widget child;
  @override Widget build(BuildContext context){
    final path=GoRouterState.of(context).uri.path;
    final selected=path.startsWith('/watchlist')?2:path.startsWith('/search')?1:0;
    return Scaffold(body:child,bottomNavigationBar:NavigationBar(selectedIndex:selected,onDestinationSelected:(i){if(i==0)context.go('/discover');if(i==1)context.go('/search');if(i==2)context.go('/watchlist');},destinations:const[
      NavigationDestination(icon:Icon(Icons.explore_outlined),selectedIcon:Icon(Icons.explore_rounded),label:'Discover'),
      NavigationDestination(icon:Icon(Icons.search_rounded),label:'Search'),
      NavigationDestination(icon:Icon(Icons.bookmark_border_rounded),selectedIcon:Icon(Icons.bookmark_rounded),label:'Watchlist'),
    ]));
  }
}
class _WatchlistPlaceholder extends StatelessWidget {
  const _WatchlistPlaceholder();
  @override Widget build(BuildContext context){final c=Theme.of(context).colorScheme;return Scaffold(appBar:AppBar(title:const Text('Watchlist')),body:Center(child:Padding(padding:const EdgeInsets.all(28),child:Column(mainAxisSize:MainAxisSize.min,children:[
    Icon(Icons.bookmark_add_outlined,size:42,color:c.onSurfaceVariant),const SizedBox(height:14),
    Text('Your watchlist starts here',style:Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight:FontWeight.w800)),
    const SizedBox(height:8),Text('Save movies and series you want to watch. VEBO account sync is coming next.',textAlign:TextAlign.center,style:Theme.of(context).textTheme.bodyMedium?.copyWith(color:c.onSurfaceVariant)),
  ]))));}
}
