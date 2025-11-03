import 'dart:convert';
import 'dart:io';

void main() {
  // Read existing products
  final inputFile = File('../assets/data/products.json');
  List<dynamic> productList = json.decode(inputFile.readAsStringSync());
  
  // Product categories with their respective image URLs
  final Map<String, Map<String, List<List<String>>>> imageCategories = {
    'Electronics': {
      'Smartphones': [
        ['https://images.pexels.com/photos/15775048/pexels-photo-15775048.jpeg?auto=compress&cs=tinysrgb&w=800', 'https://images.pexels.com/photos/16116010/pexels-photo-16116010.jpeg?auto=compress&cs=tinysrgb&w=800'],
        ['https://images.pexels.com/photos/13911325/pexels-photo-13911325.jpeg?auto=compress&cs=tinysrgb&w=800', 'https://images.pexels.com/photos/13911544/pexels-photo-13911544.jpeg?auto=compress&cs=tinysrgb&w=800'],
        ['https://images.pexels.com/photos/13911479/pexels-photo-13911479.jpeg?auto=compress&cs=tinysrgb&w=800', 'https://images.pexels.com/photos/13911472/pexels-photo-13911472.jpeg?auto=compress&cs=tinysrgb&w=800'],
      ],
      'Laptops': [
        ['https://images.pexels.com/photos/303383/pexels-photo-303383.jpeg?auto=compress&cs=tinysrgb&w=800', 'https://images.pexels.com/photos/5474294/pexels-photo-5474294.jpeg?auto=compress&cs=tinysrgb&w=800'],
        ['https://images.pexels.com/photos/2528118/pexels-photo-2528118.jpeg?auto=compress&cs=tinysrgb&w=800', 'https://images.pexels.com/photos/2047905/pexels-photo-2047905.jpeg?auto=compress&cs=tinysrgb&w=800'],
        ['https://images.pexels.com/photos/1229861/pexels-photo-1229861.jpeg?auto=compress&cs=tinysrgb&w=800', 'https://images.pexels.com/photos/3815750/pexels-photo-3815750.jpeg?auto=compress&cs=tinysrgb&w=800'],
      ],
      'TVs': [
        ['https://images.pexels.com/photos/6976094/pexels-photo-6976094.jpeg?auto=compress&cs=tinysrgb&w=800', 'https://images.pexels.com/photos/4009402/pexels-photo-4009402.jpeg?auto=compress&cs=tinysrgb&w=800'],
        ['https://images.pexels.com/photos/5721869/pexels-photo-5721869.jpeg?auto=compress&cs=tinysrgb&w=800', 'https://images.pexels.com/photos/5721867/pexels-photo-5721867.jpeg?auto=compress&cs=tinysrgb&w=800'],
        ['https://images.pexels.com/photos/6782571/pexels-photo-6782571.jpeg?auto=compress&cs=tinysrgb&w=800', 'https://images.pexels.com/photos/6782581/pexels-photo-6782581.jpeg?auto=compress&cs=tinysrgb&w=800'],
      ],
    },
    'Fashion': {
      'Shoes': [
        ['https://images.pexels.com/photos/2529148/pexels-photo-2529148.jpeg?auto=compress&cs=tinysrgb&w=800', 'https://images.pexels.com/photos/1598508/pexels-photo-1598508.jpeg?auto=compress&cs=tinysrgb&w=800'],
        ['https://images.pexels.com/photos/1464625/pexels-photo-1464625.jpeg?auto=compress&cs=tinysrgb&w=800', 'https://images.pexels.com/photos/1464624/pexels-photo-1464624.jpeg?auto=compress&cs=tinysrgb&w=800'],
        ['https://images.pexels.com/photos/2529157/pexels-photo-2529157.jpeg?auto=compress&cs=tinysrgb&w=800', 'https://images.pexels.com/photos/2529146/pexels-photo-2529146.jpeg?auto=compress&cs=tinysrgb&w=800'],
      ],
      'Bags': [
        ['https://images.pexels.com/photos/2905238/pexels-photo-2905238.jpeg?auto=compress&cs=tinysrgb&w=800', 'https://images.pexels.com/photos/1546003/pexels-photo-1546003.jpeg?auto=compress&cs=tinysrgb&w=800'],
        ['https://images.pexels.com/photos/934673/pexels-photo-934673.jpeg?auto=compress&cs=tinysrgb&w=800', 'https://images.pexels.com/photos/1152077/pexels-photo-1152077.jpeg?auto=compress&cs=tinysrgb&w=800'],
        ['https://images.pexels.com/photos/1001996/pexels-photo-1001996.jpeg?auto=compress&cs=tinysrgb&w=800', 'https://images.pexels.com/photos/1039518/pexels-photo-1039518.jpeg?auto=compress&cs=tinysrgb&w=800'],
      ],
      'Watches': [
        ['https://images.pexels.com/photos/190819/pexels-photo-190819.jpeg?auto=compress&cs=tinysrgb&w=800', 'https://images.pexels.com/photos/9978722/pexels-photo-9978722.jpeg?auto=compress&cs=tinysrgb&w=800'],
        ['https://images.pexels.com/photos/1697214/pexels-photo-1697214.jpeg?auto=compress&cs=tinysrgb&w=800', 'https://images.pexels.com/photos/1697218/pexels-photo-1697218.jpeg?auto=compress&cs=tinysrgb&w=800'],
        ['https://images.pexels.com/photos/9978681/pexels-photo-9978681.jpeg?auto=compress&cs=tinysrgb&w=800', 'https://images.pexels.com/photos/9978677/pexels-photo-9978677.jpeg?auto=compress&cs=tinysrgb&w=800'],
      ],
    },
    'Home & Kitchen': {
      'Coffee Makers': [
        ['https://images.pexels.com/photos/6400721/pexels-photo-6400721.jpeg?auto=compress&cs=tinysrgb&w=800', 'https://images.pexels.com/photos/7658164/pexels-photo-7658164.jpeg?auto=compress&cs=tinysrgb&w=800'],
        ['https://images.pexels.com/photos/2608515/pexels-photo-2608515.jpeg?auto=compress&cs=tinysrgb&w=800', 'https://images.pexels.com/photos/2608517/pexels-photo-2608517.jpeg?auto=compress&cs=tinysrgb&w=800'],
        ['https://images.pexels.com/photos/6400630/pexels-photo-6400630.jpeg?auto=compress&cs=tinysrgb&w=800', 'https://images.pexels.com/photos/6400631/pexels-photo-6400631.jpeg?auto=compress&cs=tinysrgb&w=800'],
      ],
      'Kitchen Appliances': [
        ['https://images.pexels.com/photos/6996084/pexels-photo-6996084.jpeg?auto=compress&cs=tinysrgb&w=800', 'https://images.pexels.com/photos/6996085/pexels-photo-6996085.jpeg?auto=compress&cs=tinysrgb&w=800'],
        ['https://images.pexels.com/photos/6996157/pexels-photo-6996157.jpeg?auto=compress&cs=tinysrgb&w=800', 'https://images.pexels.com/photos/6996159/pexels-photo-6996159.jpeg?auto=compress&cs=tinysrgb&w=800'],
        ['https://images.pexels.com/photos/6996228/pexels-photo-6996228.jpeg?auto=compress&cs=tinysrgb&w=800', 'https://images.pexels.com/photos/6996229/pexels-photo-6996229.jpeg?auto=compress&cs=tinysrgb&w=800'],
      ],
      'Furniture': [
        ['https://images.pexels.com/photos/1866149/pexels-photo-1866149.jpeg?auto=compress&cs=tinysrgb&w=800', 'https://images.pexels.com/photos/1866145/pexels-photo-1866145.jpeg?auto=compress&cs=tinysrgb&w=800'],
        ['https://images.pexels.com/photos/6198654/pexels-photo-6198654.jpeg?auto=compress&cs=tinysrgb&w=800', 'https://images.pexels.com/photos/6198656/pexels-photo-6198656.jpeg?auto=compress&cs=tinysrgb&w=800'],
        ['https://images.pexels.com/photos/6198658/pexels-photo-6198658.jpeg?auto=compress&cs=tinysrgb&w=800', 'https://images.pexels.com/photos/6198660/pexels-photo-6198660.jpeg?auto=compress&cs=tinysrgb&w=800'],
      ],
    },
  };

  // Update product images based on category
  for (var product in productList) {
    final category = product['category'] as String;
    final subcategory = product['subcategory'] as String;
    
    if (imageCategories.containsKey(category) && 
        imageCategories[category]!.containsKey(subcategory)) {
      final images = imageCategories[category]![subcategory]!;
      final randomImageSet = images[productList.indexOf(product) % images.length];
      product['imageUrl'] = randomImageSet[0];
      product['imageUrls'] = randomImageSet;
    }
  }

  // Write the updated product data to products.json
  final outputFile = File('../assets/data/products.json');
  outputFile.writeAsStringSync(const JsonEncoder.withIndent('  ').convert(productList));
  print('Updated products.json with ${productList.length} products');
}
