import 'dart:convert';
import 'dart:io';
import 'dart:math';

void main() {
  final random = Random();

  // Product categories with their respective image URLs
  final categories = {
    'Electronics': {
      'Smartphones': [
        [
          'https://images.pexels.com/photos/15775048/pexels-photo-15775048.jpeg?auto=compress&cs=tinysrgb&w=800',
          'https://images.pexels.com/photos/16116010/pexels-photo-16116010.jpeg?auto=compress&cs=tinysrgb&w=800'
        ],
        [
          'https://images.pexels.com/photos/13911325/pexels-photo-13911325.jpeg?auto=compress&cs=tinysrgb&w=800',
          'https://images.pexels.com/photos/13911544/pexels-photo-13911544.jpeg?auto=compress&cs=tinysrgb&w=800'
        ],
        [
          'https://images.pexels.com/photos/13911479/pexels-photo-13911479.jpeg?auto=compress&cs=tinysrgb&w=800',
          'https://images.pexels.com/photos/13911472/pexels-photo-13911472.jpeg?auto=compress&cs=tinysrgb&w=800'
        ],
      ],
      'Laptops': [
        [
          'https://images.pexels.com/photos/303383/pexels-photo-303383.jpeg?auto=compress&cs=tinysrgb&w=800',
          'https://images.pexels.com/photos/5474294/pexels-photo-5474294.jpeg?auto=compress&cs=tinysrgb&w=800'
        ],
        [
          'https://images.pexels.com/photos/2528118/pexels-photo-2528118.jpeg?auto=compress&cs=tinysrgb&w=800',
          'https://images.pexels.com/photos/2047905/pexels-photo-2047905.jpeg?auto=compress&cs=tinysrgb&w=800'
        ],
        [
          'https://images.pexels.com/photos/1229861/pexels-photo-1229861.jpeg?auto=compress&cs=tinysrgb&w=800',
          'https://images.pexels.com/photos/3815750/pexels-photo-3815750.jpeg?auto=compress&cs=tinysrgb&w=800'
        ],
      ],
      'TVs': [
        [
          'https://images.pexels.com/photos/6976094/pexels-photo-6976094.jpeg?auto=compress&cs=tinysrgb&w=800',
          'https://images.pexels.com/photos/4009402/pexels-photo-4009402.jpeg?auto=compress&cs=tinysrgb&w=800'
        ],
        [
          'https://images.pexels.com/photos/5721869/pexels-photo-5721869.jpeg?auto=compress&cs=tinysrgb&w=800',
          'https://images.pexels.com/photos/5721867/pexels-photo-5721867.jpeg?auto=compress&cs=tinysrgb&w=800'
        ],
        [
          'https://images.pexels.com/photos/6782571/pexels-photo-6782571.jpeg?auto=compress&cs=tinysrgb&w=800',
          'https://images.pexels.com/photos/6782581/pexels-photo-6782581.jpeg?auto=compress&cs=tinysrgb&w=800'
        ],
      ],
    },
    'Fashion': {
      'Shoes': [
        [
          'https://images.pexels.com/photos/2529148/pexels-photo-2529148.jpeg?auto=compress&cs=tinysrgb&w=800',
          'https://images.pexels.com/photos/1598508/pexels-photo-1598508.jpeg?auto=compress&cs=tinysrgb&w=800'
        ],
        [
          'https://images.pexels.com/photos/1464625/pexels-photo-1464625.jpeg?auto=compress&cs=tinysrgb&w=800',
          'https://images.pexels.com/photos/1464624/pexels-photo-1464624.jpeg?auto=compress&cs=tinysrgb&w=800'
        ],
        [
          'https://images.pexels.com/photos/2529157/pexels-photo-2529157.jpeg?auto=compress&cs=tinysrgb&w=800',
          'https://images.pexels.com/photos/2529146/pexels-photo-2529146.jpeg?auto=compress&cs=tinysrgb&w=800'
        ],
      ],
      'Bags': [
        [
          'https://images.pexels.com/photos/2905238/pexels-photo-2905238.jpeg?auto=compress&cs=tinysrgb&w=800',
          'https://images.pexels.com/photos/1546003/pexels-photo-1546003.jpeg?auto=compress&cs=tinysrgb&w=800'
        ],
        [
          'https://images.pexels.com/photos/934673/pexels-photo-934673.jpeg?auto=compress&cs=tinysrgb&w=800',
          'https://images.pexels.com/photos/1152077/pexels-photo-1152077.jpeg?auto=compress&cs=tinysrgb&w=800'
        ],
        [
          'https://images.pexels.com/photos/1001996/pexels-photo-1001996.jpeg?auto=compress&cs=tinysrgb&w=800',
          'https://images.pexels.com/photos/1039518/pexels-photo-1039518.jpeg?auto=compress&cs=tinysrgb&w=800'
        ],
      ],
      'Watches': [
        [
          'https://images.pexels.com/photos/190819/pexels-photo-190819.jpeg?auto=compress&cs=tinysrgb&w=800',
          'https://images.pexels.com/photos/9978722/pexels-photo-9978722.jpeg?auto=compress&cs=tinysrgb&w=800'
        ],
        [
          'https://images.pexels.com/photos/1697214/pexels-photo-1697214.jpeg?auto=compress&cs=tinysrgb&w=800',
          'https://images.pexels.com/photos/1697218/pexels-photo-1697218.jpeg?auto=compress&cs=tinysrgb&w=800'
        ],
        [
          'https://images.pexels.com/photos/9978681/pexels-photo-9978681.jpeg?auto=compress&cs=tinysrgb&w=800',
          'https://images.pexels.com/photos/9978677/pexels-photo-9978677.jpeg?auto=compress&cs=tinysrgb&w=800'
        ],
      ],
    },
    'Home & Kitchen': {
      'Coffee Makers': [
        [
          'https://images.pexels.com/photos/6400721/pexels-photo-6400721.jpeg?auto=compress&cs=tinysrgb&w=800',
          'https://images.pexels.com/photos/7658164/pexels-photo-7658164.jpeg?auto=compress&cs=tinysrgb&w=800'
        ],
        [
          'https://images.pexels.com/photos/2608515/pexels-photo-2608515.jpeg?auto=compress&cs=tinysrgb&w=800',
          'https://images.pexels.com/photos/2608517/pexels-photo-2608517.jpeg?auto=compress&cs=tinysrgb&w=800'
        ],
        [
          'https://images.pexels.com/photos/6400630/pexels-photo-6400630.jpeg?auto=compress&cs=tinysrgb&w=800',
          'https://images.pexels.com/photos/6400631/pexels-photo-6400631.jpeg?auto=compress&cs=tinysrgb&w=800'
        ],
      ],
      'Kitchen Appliances': [
        [
          'https://images.pexels.com/photos/6996084/pexels-photo-6996084.jpeg?auto=compress&cs=tinysrgb&w=800',
          'https://images.pexels.com/photos/6996085/pexels-photo-6996085.jpeg?auto=compress&cs=tinysrgb&w=800'
        ],
        [
          'https://images.pexels.com/photos/6996157/pexels-photo-6996157.jpeg?auto=compress&cs=tinysrgb&w=800',
          'https://images.pexels.com/photos/6996159/pexels-photo-6996159.jpeg?auto=compress&cs=tinysrgb&w=800'
        ],
        [
          'https://images.pexels.com/photos/6996228/pexels-photo-6996228.jpeg?auto=compress&cs=tinysrgb&w=800',
          'https://images.pexels.com/photos/6996229/pexels-photo-6996229.jpeg?auto=compress&cs=tinysrgb&w=800'
        ],
      ],
      'Furniture': [
        [
          'https://images.pexels.com/photos/1866149/pexels-photo-1866149.jpeg?auto=compress&cs=tinysrgb&w=800',
          'https://images.pexels.com/photos/1866145/pexels-photo-1866145.jpeg?auto=compress&cs=tinysrgb&w=800'
        ],
        [
          'https://images.pexels.com/photos/6198654/pexels-photo-6198654.jpeg?auto=compress&cs=tinysrgb&w=800',
          'https://images.pexels.com/photos/6198656/pexels-photo-6198656.jpeg?auto=compress&cs=tinysrgb&w=800'
        ],
        [
          'https://images.pexels.com/photos/6198658/pexels-photo-6198658.jpeg?auto=compress&cs=tinysrgb&w=800',
          'https://images.pexels.com/photos/6198660/pexels-photo-6198660.jpeg?auto=compress&cs=tinysrgb&w=800'
        ],
      ],
    },
  };

  // Product names and descriptions
  final productTemplates = {
    'Smartphones': [
      [
        'iPhone 14 Pro',
        'Latest iPhone with A16 chip, ProMotion display, and advanced camera system'
      ],
      [
        'Samsung Galaxy S23 Ultra',
        'Premium Android smartphone with S Pen and 200MP camera'
      ],
      [
        'Google Pixel 7 Pro',
        'Flagship phone with advanced AI features and exceptional camera'
      ],
      ['OnePlus 11', '5G smartphone with Hasselblad camera system'],
      [
        'Xiaomi 13 Pro',
        'Premium phone with Leica optics and Snapdragon 8 Gen 2'
      ],
    ],
    'Laptops': [
      [
        'MacBook Pro 16"',
        'Powerful laptop with M2 chip, stunning Retina display, and all-day battery life'
      ],
      ['Dell XPS 15', 'Premium Windows laptop with 4K OLED display'],
      [
        'Lenovo ThinkPad X1 Carbon',
        'Business laptop with exceptional build quality'
      ],
      [
        'ASUS ROG Zephyrus',
        'Gaming laptop with RTX 4090 and high refresh rate display'
      ],
      [
        'HP Spectre x360',
        'Convertible laptop with OLED display and pen support'
      ],
    ],
    'TVs': [
      [
        'Samsung 65" QLED TV',
        'Premium 4K Smart TV with Quantum HDR and Object Tracking Sound'
      ],
      ['LG 77" OLED TV', 'OLED TV with perfect blacks and infinite contrast'],
      ['Sony 65" Bravia XR', 'LED TV with cognitive processor XR'],
      ['TCL 75" Mini-LED TV', 'Mini-LED TV with Google TV and gaming features'],
      ['Hisense 65" ULED TV', 'ULED TV with quantum dot technology'],
    ],
    'Shoes': [
      ['Nike Air Max', 'Comfortable running shoes with responsive cushioning'],
      ['Adidas Ultraboost', 'Premium running shoes with Boost technology'],
      ['Puma RS-X', 'Lifestyle sneakers with retro design'],
      ['New Balance 990v5', 'Classic sneakers made in USA'],
      ['ASICS Gel-Nimbus', 'Long-distance running shoes with GEL cushioning'],
    ],
    'Bags': [
      ['Leather Backpack', 'Premium leather backpack with laptop compartment'],
      ['Travel Duffel Bag', 'Spacious duffel bag with shoe compartment'],
      ['Messenger Bag', 'Professional messenger bag for daily commute'],
      ['Hiking Backpack', 'Durable backpack for outdoor adventures'],
      ['Camera Bag', 'Protective bag for camera gear'],
    ],
    'Watches': [
      ['Smart Watch Pro', 'Advanced smartwatch with health monitoring'],
      ['Chronograph Watch', 'Premium analog watch with chronograph'],
      ['Dive Watch', 'Professional dive watch with 300m water resistance'],
      ['Fitness Watch', 'Sports watch with GPS and heart rate monitoring'],
      ['Luxury Watch', 'Swiss-made automatic luxury timepiece'],
    ],
    'Coffee Makers': [
      [
        'Smart Coffee Maker',
        'WiFi-enabled coffee maker with mobile app control'
      ],
      ['Espresso Machine', 'Professional espresso machine with milk frother'],
      ['Pour Over Coffee Maker', 'Manual coffee maker for perfect brew'],
      ['Cold Brew Coffee Maker', 'Specialty coffee maker for cold brew'],
      ['Coffee Pod Machine', 'Pod-based coffee maker for convenience'],
    ],
    'Kitchen Appliances': [
      ['Stand Mixer', 'Professional stand mixer for baking'],
      ['Air Fryer', 'Digital air fryer with multiple cooking modes'],
      ['Food Processor', 'Versatile food processor with attachments'],
      ['Smart Oven', 'Convection oven with smart features'],
      ['Blender', 'High-performance blender for smoothies'],
    ],
    'Furniture': [
      ['Ergonomic Chair', 'Office chair with lumbar support'],
      ['Sofa Set', 'Modern 3-seater sofa with ottoman'],
      ['Dining Table Set', '6-seater dining table with chairs'],
      ['Bed Frame', 'Queen size bed frame with storage'],
      ['Wardrobe', 'Spacious wardrobe with mirror'],
    ],
  };

  final products = [];
  var productId = 1;

  // Generate products for each category and subcategory
  categories.forEach((category, subcategories) {
    subcategories.forEach((subcategory, images) {
      final templates = productTemplates[subcategory]!;

      // Generate variations for each template
      for (var i = 0; i < templates.length; i++) {
        // Generate multiple color/size/variant options for each product
        for (var variant = 0; variant < 3; variant++) {
          final basePrice = subcategory == 'Smartphones' ||
                  subcategory == 'Laptops' ||
                  subcategory == 'TVs'
              ? 50000 + random.nextInt(150000)
              : 5000 + random.nextInt(25000);

          final discountPercent = 5 + random.nextInt(20);
          final discountedPrice =
              (basePrice * (100 - discountPercent) / 100).round();

          final imageSet = images[random.nextInt(images.length)];
          final variantDesc = variant == 0 ? '' : ' (Variant ${variant + 1})';

          products.add({
            'id': 'p${productId}',
            'title': '${templates[i][0]}$variantDesc',
            'description': templates[i][1],
            'price': basePrice,
            'discountedPrice': discountedPrice,
            'category': category,
            'subcategory': subcategory,
            'imageUrls': imageSet,
            'rating': (4.0 + random.nextDouble()).clamp(4.0, 5.0),
            'reviewCount': 100 + random.nextInt(1000),
            'isAvailable': true,
          });

          productId++;
        }
      }
    });
  });

  // Shuffle products to randomize the order
  products.shuffle(random);

  // Write to products.json
  final file = File('../assets/data/products.json');
  file.writeAsStringSync(JsonEncoder.withIndent('  ').convert(products));

  print('Updated products.json with ${products.length} products');
}
