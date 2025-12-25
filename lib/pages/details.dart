import 'package:flutter/material.dart';
import 'package:news_app/articles.dart';

class Details extends StatefulWidget {
  int index;
  Article? article;
  Details({super.key, required this.index}){
    article = articles[index];
  }

  @override
  State<Details> createState() => _DetailsState();
}

class _DetailsState extends State<Details> {
  int _index=0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        centerTitle: true,
        title: Text(
          'NewsApp',
          style: TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.bold
          ),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: ListView(
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.all(Radius.circular(12)),
                  child: Image.asset(
                    widget.article!.imageURL,
                    // height: 180,
                    // width: double.infinity,
                    fit: BoxFit.fill,
                  ),
                ),

                Positioned(
                    top: 10,
                    left: 10,
                    child: Text(
                      widget.article!.source.name,
                      style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.white
                      ),
                    )
                )
              ]
            ),

            Padding(
              padding: const EdgeInsets.all(10),
              child: Text(
                widget.article!.title,
                style: const TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            Padding(
              padding: EdgeInsets.all(8),
              child: Text(
                widget.article!.content,
                style: TextStyle(
                  color: Colors.grey[600],
                  fontSize: 18
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    widget.article!.author,
                    style: TextStyle(color: Colors.grey[600]),
                  ),
                  Text(
                    widget.article!.getDate(),
                    style: TextStyle(color: Colors.grey[600]),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),

      bottomNavigationBar: BottomNavigationBar(
        onTap: (index){
          setState(() {
            _index = index;
            Navigator.pop(context, _index);
          });
        },
        backgroundColor: Theme.of(context).colorScheme.surfaceContainerHighest,
        currentIndex: 0,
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
