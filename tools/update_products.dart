import 'dart:convert';
import 'dart:io';

void main() {
  final productImages = {
    'Electronics': [
      'https://images.unsplash.com/photo-1511707171634-5f897ff02aa9?q=80&w=800&auto=format&fit=crop',
      'https://images.unsplash.com/photo-1526738549149-8e07eca6c147?q=80&w=800&auto=format&fit=crop',
      'https://images.unsplash.com/photo-1525598912003-663126343e1f?q=80&w=800&auto=format&fit=crop',
      'https://images.unsplash.com/photo-1505740420928-5e560c06d30e?q=80&w=800&auto=format&fit=crop',
      'https://images.unsplash.com/photo-1546868871-7041f2a55e12?q=80&w=800&auto=format&fit=crop',
    ],
    'Fashion': [
      'https://images.unsplash.com/photo-1515886657613-9f3515b0c78f?q=80&w=800&auto=format&fit=crop',
      'https://images.unsplash.com/photo-1496747611176-843222e1e57c?q=80&w=800&auto=format&fit=crop',
      'https://images.unsplash.com/photo-1483985988355-763728e1935b?q=80&w=800&auto=format&fit=crop',
      'https://images.unsplash.com/photo-1485218173291-62104d18e1c1?q=80&w=800&auto=format&fit=crop',
      'https://images.unsplash.com/photo-1537832816519-689692655e36?q=80&w=800&auto=format&fit=crop',
    ],
    'Home & Kitchen': [
      'https://images.unsplash.com/photo-1556911220-bff31c812dba?q=80&w=800&auto=format&fit=crop',
      'https://images.unsplash.com/photo-1586208958839-06c17cacdf08?q=80&w=800&auto=format&fit=crop',
      'https://images.unsplash.com/photo-1609159085820-d9a6ff0f045d?q=80&w=800&auto=format&fit=crop',
      'https://images.unsplash.com/photo-1584589167171-541ce45f1eea?q=80&w=800&auto=format&fit=crop',
      'https://images.unsplash.com/photo-1547226647-daf2391dce0c?q=80&w=800&auto=format&fit=crop',
    ],
    'Beauty & Personal Care': [
      'https://images.unsplash.com/photo-1571781926291-c477ebfd024b?q=80&w=800&auto=format&fit=crop',
      'https://images.unsplash.com/photo-1612817288484-6f916006741a?q=80&w=800&auto=format&fit=crop',
      'https://images.unsplash.com/photo-1596462502278-27bfdc403348?q=80&w=800&auto=format&fit=crop',
      'https://images.unsplash.com/photo-1598440947619-2c35fc9aa908?q=80&w=800&auto=format&fit=crop',
      'https://images.unsplash.com/photo-1617897903246-719242758050?q=80&w=800&auto=format&fit=crop',
    ],
  };

  final categories = [
    'Electronics',
    'Fashion',
    'Home & Kitchen',
    'Beauty & Personal Care',
  ];

  final allProducts = <Map<String, dynamic>>[];
  var id = 1;

  // Sample product names for each category
  final categoryProducts = {
    'Electronics': [
      'Wireless Headphones',
      'Smart Watch',
      'Bluetooth Speaker',
      'Power Bank',
      'Laptop',
      'Tablet',
      'Camera',
      'Gaming Console',
      'Smart TV',
      'Wireless Earbuds',
    ],
    'Fashion': [
      'Leather Jacket',
      'Denim Jeans',
      'Cotton T-Shirt',
      'Running Shoes',
      'Sunglasses',
      'Watch',
      'Backpack',
      'Dress',
      'Sneakers',
      'Winter Coat',
    ],
    'Home & Kitchen': [
      'Coffee Maker',
      'Air Fryer',
      'Blender',
      'Toaster',
      'Rice Cooker',
      'Vacuum Cleaner',
      'Microwave Oven',
      'Food Processor',
      'Kitchen Scale',
      'Electric Kettle',
    ],
    'Beauty & Personal Care': [
      'Face Cream',
      'Shampoo',
      'Perfume',
      'Hair Dryer',
      'Face Mask',
      'Body Lotion',
      'Makeup Kit',
      'Hair Straightener',
      'Facial Cleanser',
      'Sunscreen',
    ],
  };

  for (final category in categories) {
    final products = categoryProducts[category] ?? [];
    final images = productImages[category] ?? [];

    for (int i = 0; i < products.length; i++) {
      final basePrice = (1000 + (id * 500)).round();
      final discount = (basePrice * 0.15).round();

      final imageIndex1 = i % images.length;
      final imageIndex2 = (i + 1) % images.length;

      final product = {
        'id': 'p$id',
        'title': products[i],
        'description':
            'High-quality ${products[i].toLowerCase()} with premium features and modern design.',
        'price': basePrice,
        'discountedPrice': basePrice - discount,
        'category': category,
        'imageUrls': [images[imageIndex1], images[imageIndex2]],
        'rating': 3.5 + (id % 15) / 10,
        'reviewCount': 100 + (id * 5),
        'isAvailable': true,
      };

      allProducts.add(product);
      id++;
    }
  }

  final encoder = JsonEncoder.withIndent('  ');
  File(
    '../assets/data/products.json',
  ).writeAsStringSync(encoder.convert(allProducts));
  print('Generated ${allProducts.length} products');
}
