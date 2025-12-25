import 'package:flutter/material.dart';
import 'package:news_app/pages/details.dart';
import 'package:news_app/pages/saved.dart';
import 'package:news_app/pages/search.dart';
import 'package:news_app/articles.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _MyHomePageState();
}


class _MyHomePageState extends State<HomePage> {
  int navIndex=0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(
          'NewsApp',
          style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold
          ),
        ),
        actions: [
          IconButton(
              onPressed: (){
                Navigator.pushNamed(context, '/profile');
              },
              icon: Icon()
          )
        ],
      ),

      body: IndexedStack(
        index: navIndex,
        children: <Widget>[
          Home(onReturnNavIndex: (index){
            setState(() {
              navIndex = index;
            });
          }),
          Search(),
          Saved()
        ],
      ),

      bottomNavigationBar: BottomNavigationBar(
        onTap: (index){
          setState(() {
            navIndex = index;
          });
        },
        backgroundColor: Theme.of(context).colorScheme.surfaceContainerHighest,
        currentIndex: navIndex,
        items: <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home'
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search),
            label: 'Search'
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: 'Saved'
          ),
        ],
      ),
    );
  }
}


class Home extends StatefulWidget {
  final void Function(int index) onReturnNavIndex;

  const Home({super.key, required this.onReturnNavIndex});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final List<String> _categories = ['All', 'Tech', 'Sports', 'Politics', 'Cinema', 'Economics'];
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 70,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: _categories.length,
            itemBuilder: (context, index){
              final isSelected = _index == index;
              return Padding(
                padding: const EdgeInsets.all(10.0),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor:
                    isSelected ? Colors.blue : Colors.grey.shade300,
                    foregroundColor:
                    isSelected ? Colors.white : Colors.black,
                  ),
                  onPressed: (){
                    setState(() {
                      _index = index;
                    });
                  },
                  child: Text(_categories[index])),
              );
            }
          ),
        ),

        Expanded(
          child: ListView.builder(
            itemCount: articles.length,
            itemBuilder: (context, index){
              return ElevatedButton(
                // style: ,
                onPressed: () async {
                  final int? result = await Navigator.push<int>(
                    context,
                    MaterialPageRoute(
                      builder: (context){
                        return Details(index: index);
                      }
                    )
                  );
                  if(!context.mounted) return;
                  print(result);
                  widget.onReturnNavIndex(result!);
                },
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.all(8),
                  elevation: 0
                ),
                child: ArticleCard(article: articles[index]),
              );
            }
          ),
        )
      ],
    );
  }
}


class ArticleCard extends StatelessWidget {
  final Article article;

  const ArticleCard({super.key, required this.article});

  @override
  Widget build(BuildContext context) {
    return Card(
      // margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      elevation: 4,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                child: Image.asset(
                  article.imageURL,
                  // height: 180,
                  // width: double.infinity,
                  fit: BoxFit.fill,
                ),
              ),

              Positioned(
                top: 10,
                left: 10,
                child: Text(
                  article.source.name,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white
                  ),
                )
              )
            ]
          ),

          const SizedBox(height: 10),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Text(
              article.title,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          const SizedBox(height: 8),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  article.author,
                  style: TextStyle(color: Colors.grey[600]),
                ),
                Text(
                  article.getDate(),
                  style: TextStyle(color: Colors.grey[600]),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
