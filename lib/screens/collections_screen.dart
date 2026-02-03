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
        'https://images.unsplash.com/photo-1521572163474-6864f9cf17ab?w=300&h=300&fit=crop',
        'https://images.unsplash.com/photo-1516826957135-700dedea698c?w=300&h=300&fit=crop',
        'https://images.unsplash.com/photo-1520975916090-3105956dac38?w=300&h=300&fit=crop',
        'https://images.unsplash.com/photo-1503342217505-b0a15ec3261c?w=300&h=300&fit=crop',
        'https://images.unsplash.com/photo-1492447166138-50c3889fccb1?w=300&h=300&fit=crop',
      ],
    ),
    CollectionModel(
      id: 2,
      title: 'Collection 2',
      productImages: [
        'https://images.unsplash.com/photo-1521572163474-6864f9cf17ab?w=300&h=300&fit=crop',
        'https://images.unsplash.com/photo-1516826957135-700dedea698c?w=300&h=300&fit=crop',
        'https://images.unsplash.com/photo-1520975916090-3105956dac38?w=300&h=300&fit=crop',
        'https://images.unsplash.com/photo-1503342217505-b0a15ec3261c?w=300&h=300&fit=crop',
        'https://images.unsplash.com/photo-1492447166138-50c3889fccb1?w=300&h=300&fit=crop',
      ],
    ),
    CollectionModel(
      id: 3,
      title: 'Collection 3',
      productImages: [
        'https://images.unsplash.com/photo-1521572163474-6864f9cf17ab?w=300&h=300&fit=crop',
        'https://images.unsplash.com/photo-1516826957135-700dedea698c?w=300&h=300&fit=crop',
        'https://images.unsplash.com/photo-1520975916090-3105956dac38?w=300&h=300&fit=crop',
        'https://images.unsplash.com/photo-1503342217505-b0a15ec3261c?w=300&h=300&fit=crop',
        'https://images.unsplash.com/photo-1492447166138-50c3889fccb1?w=300&h=300&fit=crop',
      ],
    ),
    CollectionModel(
      id: 4,
      title: 'Collection 4',
      productImages: [
        'https://images.unsplash.com/photo-1521572163474-6864f9cf17ab?w=300&h=300&fit=crop',
        'https://images.unsplash.com/photo-1516826957135-700dedea698c?w=300&h=300&fit=crop',
        'https://images.unsplash.com/photo-1520975916090-3105956dac38?w=300&h=300&fit=crop',
        'https://images.unsplash.com/photo-1503342217505-b0a15ec3261c?w=300&h=300&fit=crop',
        'https://images.unsplash.com/photo-1492447166138-50c3889fccb1?w=300&h=300&fit=crop',
      ],
    ),
    CollectionModel(
      id: 5,
      title: 'Collection 5',
      productImages: [
        'https://images.unsplash.com/photo-1521572163474-6864f9cf17ab?w=300&h=300&fit=crop',
        'https://images.unsplash.com/photo-1516826957135-700dedea698c?w=300&h=300&fit=crop',
        'https://images.unsplash.com/photo-1520975916090-3105956dac38?w=300&h=300&fit=crop',
        'https://images.unsplash.com/photo-1503342217505-b0a15ec3261c?w=300&h=300&fit=crop',
        'https://images.unsplash.com/photo-1492447166138-50c3889fccb1?w=300&h=300&fit=crop',
      ],
    ),
    CollectionModel(
      id: 6,
      title: 'Collection 6',
      productImages: [
        'https://images.unsplash.com/photo-1521572163474-6864f9cf17ab?w=300&h=300&fit=crop',
        'https://images.unsplash.com/photo-1516826957135-700dedea698c?w=300&h=300&fit=crop',
        'https://images.unsplash.com/photo-1520975916090-3105956dac38?w=300&h=300&fit=crop',
        'https://images.unsplash.com/photo-1503342217505-b0a15ec3261c?w=300&h=300&fit=crop',
        'https://images.unsplash.com/photo-1492447166138-50c3889fccb1?w=300&h=300&fit=crop',
      ],
    ),
    CollectionModel(
      id: 7,
      title: 'Collection 7',
      productImages: [
        'https://images.unsplash.com/photo-1521572163474-6864f9cf17ab?w=300&h=300&fit=crop',
        'https://images.unsplash.com/photo-1516826957135-700dedea698c?w=300&h=300&fit=crop',
        'https://images.unsplash.com/photo-1520975916090-3105956dac38?w=300&h=300&fit=crop',
        'https://images.unsplash.com/photo-1503342217505-b0a15ec3261c?w=300&h=300&fit=crop',
        'https://images.unsplash.com/photo-1492447166138-50c3889fccb1?w=300&h=300&fit=crop',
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
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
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
