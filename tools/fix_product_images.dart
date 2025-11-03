import 'dart:convert';
import 'dart:io';

void main() {
  final file = File('../assets/data/products.json');
  if (!file.existsSync()) {
    print('products.json not found');
    return;
  }

  final List<dynamic> products = jsonDecode(file.readAsStringSync());

  // Mapping of keywords to curated Unsplash images (2 per keyword)
  final Map<String, List<String>> mapping = {
    'iphone': [
      'https://images.unsplash.com/photo-1511707171634-5f897ff02aa9?auto=format&fit=crop&w=1200&q=80',
      'https://images.unsplash.com/photo-1512496015851-a90fb38ba796?auto=format&fit=crop&w=1200&q=80',
    ],
    'macbook': [
      'https://images.unsplash.com/photo-1517336714731-489689fd1ca8?auto=format&fit=crop&w=1200&q=80',
      'https://images.unsplash.com/photo-1515879218367-8466d910aaa4?auto=format&fit=crop&w=1200&q=80',
    ],
    'laptop': [
      'https://images.unsplash.com/photo-1518779578993-ec3579fee39f?auto=format&fit=crop&w=1200&q=80',
      'https://images.unsplash.com/photo-1496104679561-38b3a47a6f6f?auto=format&fit=crop&w=1200&q=80',
    ],
    'tv': [
      'https://images.unsplash.com/photo-1518444028456-92c8b8b69b8b?auto=format&fit=crop&w=1200&q=80',
      'https://images.unsplash.com/photo-1582719478171-5d95b2b4b8b1?auto=format&fit=crop&w=1200&q=80',
    ],
    'headphone': [
      'https://images.unsplash.com/photo-1512496015851-a90fb38ba796?auto=format&fit=crop&w=1200&q=80',
      'https://images.unsplash.com/photo-1511367461989-f85a21fda167?auto=format&fit=crop&w=1200&q=80',
    ],
    'shoe': [
      'https://images.unsplash.com/photo-1528701800489-47614f7d8e5d?auto=format&fit=crop&w=1200&q=80',
      'https://images.unsplash.com/photo-1519741491921-0a4b8f9d3f4d?auto=format&fit=crop&w=1200&q=80',
    ],
    'sneaker': [
      'https://images.unsplash.com/photo-1519741491921-0a4b8f9d3f4d?auto=format&fit=crop&w=1200&q=80',
      'https://images.unsplash.com/photo-1542291026-7eec264c27ff?auto=format&fit=crop&w=1200&q=80',
    ],
    'watch': [
      'https://images.unsplash.com/photo-1524592094714-0f0654e20314?auto=format&fit=crop&w=1200&q=80',
      'https://images.unsplash.com/photo-1533139502658-0198f920d8e8?auto=format&fit=crop&w=1200&q=80',
    ],
    'jacket': [
      'https://images.unsplash.com/photo-1541099649105-f69ad21f3246?auto=format&fit=crop&w=1200&q=80',
      'https://images.unsplash.com/photo-1520975917391-4a9f7f0f8f8d?auto=format&fit=crop&w=1200&q=80',
    ],
    'table': [
      'https://images.unsplash.com/photo-1608889172599-70a0b8efb25d?auto=format&fit=crop&w=1200&q=80',
      'https://images.unsplash.com/photo-1577140917160-47848de5c6ce?auto=format&fit=crop&w=1200&q=80',
    ],
    'mixer': [
      'https://images.unsplash.com/photo-1586201375761-83865001d0e2?auto=format&fit=crop&w=1200&q=80',
      'https://images.unsplash.com/photo-1593015033774-2a3f2b4c3f3b?auto=format&fit=crop&w=1200&q=80',
    ],
    'default_electronics': [
      'https://images.unsplash.com/photo-1498050108023-c5249f4df085?auto=format&fit=crop&w=1200&q=80',
      'https://images.unsplash.com/photo-1541807084-5c52b6b7d9d7?auto=format&fit=crop&w=1200&q=80',
    ],
    'default_fashion': [
      'https://images.unsplash.com/photo-1520975917391-4a9f7f0f8f8d?auto=format&fit=crop&w=1200&q=80',
      'https://images.unsplash.com/photo-1503341455253-b2e723bb3dbb?auto=format&fit=crop&w=1200&q=80',
    ],
    'default_home': [
      'https://images.unsplash.com/photo-1556911220-bff31c812dba?auto=format&fit=crop&w=1200&q=80',
      'https://images.unsplash.com/photo-1586208958839-06c17cacdf08?auto=format&fit=crop&w=1200&q=80',
    ],
  };

  int replaced = 0;

  for (final p in products) {
    final title = (p['title'] as String).toLowerCase();
    final category = (p['category'] as String).toLowerCase();

    List<String>? images;

    // Try keyword matches in title
    for (final key in mappingKeys()) {
      if (title.contains(key)) {
        images = mapping[key];
        break;
      }
    }

    // If not found, fallback to category defaults
    images ??= category.contains('elect')
        ? mapping['default_electronics']
        : category.contains('fashion')
        ? mapping['default_fashion']
        : mapping['default_home'];

    p['imageUrls'] = images;
    replaced++;
  }

  file.writeAsStringSync(JsonEncoder.withIndent('  ').convert(products));
  print('Updated $replaced products with curated images');
}

List<String> mappingKeys() {
  return [
    'iphone',
    'macbook',
    'laptop',
    'tv',
    'headphone',
    'shoe',
    'sneaker',
    'watch',
    'jacket',
    'table',
    'mixer',
  ];
}
