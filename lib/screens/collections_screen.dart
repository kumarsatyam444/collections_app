import 'package:flutter/material.dart';
import '../models/collection_model.dart';
import '../widgets/collection_card.dart';

class CollectionsScreen extends StatefulWidget {
  const CollectionsScreen({Key? key}) : super(key: key);

  @override
  State<CollectionsScreen> createState() => _CollectionsScreenState();
}

class _CollectionsScreenState extends State<CollectionsScreen> {
  int? expandedIndex;

  final List<CollectionModel> collections = [
    CollectionModel(
      id: 1,
      title: 'Collection 1',
      productImages: [
        'https://images.unsplash.com/photo-1521572163474-6864f9cf17ab?w=400&h=500&fit=crop',
        'https://images.unsplash.com/photo-1552374196-c4e7367bbed9?w=400&h=500&fit=crop',
        'https://images.unsplash.com/photo-1505298346881-b72b27e84530?w=400&h=500&fit=crop',
        'https://images.unsplash.com/photo-1598331668826-f7b4b8c5b992?w=400&h=500&fit=crop',
        'https://images.unsplash.com/photo-1521572163474-6864f9cf17ab?w=400&h=500&fit=crop',
        'https://images.unsplash.com/photo-1527026347158-b4c0b6a39b6f?w=400&h=500&fit=crop',
      ],
    ),
    CollectionModel(
      id: 2,
      title: 'Collection 2',
      productImages: [
        'https://images.unsplash.com/photo-1552374196-c4e7367bbed9?w=400&h=500&fit=crop',
        'https://images.unsplash.com/photo-1505298346881-b72b27e84530?w=400&h=500&fit=crop',
        'https://images.unsplash.com/photo-1598331668826-f7b4b8c5b992?w=400&h=500&fit=crop',
        'https://images.unsplash.com/photo-1521572163474-6864f9cf17ab?w=400&h=500&fit=crop',
      ],
    ),
    CollectionModel(
      id: 3,
      title: 'Collection 3',
      productImages: [
        'https://images.unsplash.com/photo-1505298346881-b72b27e84530?w=400&h=500&fit=crop',
        'https://images.unsplash.com/photo-1598331668826-f7b4b8c5b992?w=400&h=500&fit=crop',
        'https://images.unsplash.com/photo-1521572163474-6864f9cf17ab?w=400&h=500&fit=crop',
        'https://images.unsplash.com/photo-1552374196-c4e7367bbed9?w=400&h=500&fit=crop',
        'https://images.unsplash.com/photo-1527026347158-b4c0b6a39b6f?w=400&h=500&fit=crop',
        'https://images.unsplash.com/photo-1521572163474-6864f9cf17ab?w=400&h=500&fit=crop',
      ],
    ),
    CollectionModel(
      id: 4,
      title: 'Collection 4',
      productImages: [
        'https://images.unsplash.com/photo-1598331668826-f7b4b8c5b992?w=400&h=500&fit=crop',
        'https://images.unsplash.com/photo-1521572163474-6864f9cf17ab?w=400&h=500&fit=crop',
        'https://images.unsplash.com/photo-1552374196-c4e7367bbed9?w=400&h=500&fit=crop',
        'https://images.unsplash.com/photo-1505298346881-b72b27e84530?w=400&h=500&fit=crop',
      ],
    ),
    CollectionModel(
      id: 5,
      title: 'Collection 5',
      productImages: [
        'https://images.unsplash.com/photo-1527026347158-b4c0b6a39b6f?w=400&h=500&fit=crop',
        'https://images.unsplash.com/photo-1521572163474-6864f9cf17ab?w=400&h=500&fit=crop',
        'https://images.unsplash.com/photo-1598331668826-f7b4b8c5b992?w=400&h=500&fit=crop',
        'https://images.unsplash.com/photo-1552374196-c4e7367bbed9?w=400&h=500&fit=crop',
        'https://images.unsplash.com/photo-1505298346881-b72b27e84530?w=400&h=500&fit=crop',
      ],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Collections',
          style: TextStyle(
            color: Colors.black,
            fontSize: 22,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: false,
      ),
      body: ListView.builder(
        itemCount: collections.length,
        itemBuilder: (context, index) {
          return CollectionCard(
            collection: collections[index],
            isExpanded: expandedIndex == index,
            onTap: () {
              setState(() {
                expandedIndex = expandedIndex == index ? null : index;
              });
            },
          );
        },
      ),
    );
  }
}
