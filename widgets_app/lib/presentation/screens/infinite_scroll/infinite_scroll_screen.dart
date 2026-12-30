import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class InfiniteScrollScreen extends StatefulWidget {

  static const name = 'infinite_scroll_screen';

  const InfiniteScrollScreen({super.key});

  @override
  State<InfiniteScrollScreen> createState() => _InfiniteScrollScreenState();
}

class _InfiniteScrollScreenState extends State<InfiniteScrollScreen> {

  List<int> imagesIds = [1,2,3,4,5];
  final scrollController = ScrollController();
  bool isLoading = false;
  bool isMounted = true;

  @override
  void initState() { 
    super.initState();
    
    scrollController.addListener(() {
      
      // Si la posición actual + 500 es mayor o igual al máximo
      // disponible
      if( scrollController.position.pixels + 500 
        >= scrollController.position.maxScrollExtent) {

          loadNextPage();

        }

    });
  }

  @override
  void dispose() { 
    scrollController.dispose();
    isMounted = false;
    super.dispose();
  }

  Future loadNextPage() async {

    if( isLoading ) return;

    setState(() {
      isLoading = true;
    });

    await Future.delayed(
      Duration(seconds: 5)
    );

    // Comprobar si el componente fue borrado
    if( !isMounted ) return;

    addFiveImages();
    setState(() {
      isLoading = false;
    });

    moveScrollToBottom();

  }

  void addFiveImages() {

    final lastId = imagesIds.last;
    imagesIds.addAll(
      [1,2,3,4,5].map((element) => lastId + element)
    );

  }

  Future<void> onRefresh() async {

    await Future.delayed(
      Duration(seconds: 3)
    );

    if( !isMounted ) return;
    
    final lastId = imagesIds.last;

    imagesIds.clear();

    imagesIds.add(lastId + 1);
    addFiveImages();

    setState(() {});

  }

  void moveScrollToBottom() {

    // Si la posición actual no es cerca del final, return
    if( scrollController.position.pixels + 150 <=
    scrollController.position.maxScrollExtent ) return;

    scrollController.animateTo(
      scrollController.position.pixels + 120,
      duration: Duration(milliseconds: 300),
      curve: Curves.fastOutSlowIn
    );
    
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: MediaQuery.removePadding(
        context: context,
        removeTop: true,
        child: RefreshIndicator(
          onRefresh: onRefresh,
          edgeOffset: 10,
          strokeWidth: 2,
          child: ListView.builder(
            controller: scrollController,
            itemCount: imagesIds.length,
            itemBuilder: (context, index) {
          
              return FadeInImage(
                fit: BoxFit.cover,
                width: double.infinity,
                height: 300,
                placeholder: AssetImage(
                  'assets/images/jar-loading.gif'
                ),
                image: NetworkImage(
                  'https://picsum.photos/id/${ imagesIds[index] }/200/300'
                ),
              );
          
            },
          ),
        ),
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () => context.pop(),
        child: Icon(
          Icons.arrow_back,
          color: Colors.red,
        ),
      ),
    );
  }
}