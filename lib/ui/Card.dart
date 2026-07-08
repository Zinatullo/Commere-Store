import 'package:flutter/material.dart';
import '../favoriteStorage.dart';

class Card extends StatefulWidget {
  const Card({super.key, required this.imageUrl, required this.items});
  final String imageUrl;
  final dynamic items;

  @override
  State<Card> createState() => _ProductCardState();
}

class _ProductCardState extends State<Card> {
  @override
  Widget build(BuildContext context) {
    bool liked = isLiked(widget.items);
    return Container(
      width: 180,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 142,
            child: Stack(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(20),
                    topRight: Radius.circular(20),
                  ),
                  child: Image.asset(
                    'images/${widget.imageUrl}',
                    height: 189,
                    fit: BoxFit.cover,
                    width: double.infinity,
                  ),
                ),
                Positioned(
                  top: 8,
                  right: 8,
                  child: IconButton(
                    icon: Icon(
                      liked ? Icons.favorite : Icons.favorite_border,
                      color: liked ? Colors.white : Colors.white,
                      size: 40,
                    ),
                    onPressed: () {
                      WidgetsBinding.instance.addPostFrameCallback((_) {
                      setState(() {
                        toggleLike(widget.items);
                        
                      });
                      });
                    },
                  ),
                ),
              ],
            ),
          ),
             Container(
              width: double.infinity,

              padding: EdgeInsetsGeometry.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: const Color(0xfff8f8f8),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(20),
                  bottomRight: Radius.circular(20),
                ),
              ),
            child : Row(
                children: [
               Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.items.title,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w900,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text(
                    "\$${widget.items.price.toString()}",
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF6055D8),
                    ),
                  ),
                ],
              ),
              FloatingActionButton(
                
                onPressed:(){
                  print('lpvsd');
                },
                backgroundColor: const Color(0xff6055D8),
                child: const Icon(Icons.add),
              )

              ],
              )

            ),
        ],
      ),
    );
  }
}
