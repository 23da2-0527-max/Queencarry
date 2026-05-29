import 'package:cloud_firestore/cloud_firestore.dart';
import 'base_service.dart';

class QueenCarryProductService extends BaseQueenCarryService {
  // Collection reference for products
  CollectionReference get productsCollection => db.collection('products');

  // Fetch products from Firestore
  Stream<QuerySnapshot> getProducts() {
    return productsCollection.snapshots();
  }

  // EASY WAY: Seed products into Firestore
  Future<void> seedProducts() async {
    final List<Map<String, dynamic>> products = [
      {'id': 'HANDBAG ACCENTS',   'name': 'HANDBAG ACCENTS',   'price': 25, 'category': 'Handbags',  'image': 'assets/img/handbag_accents.png',   'description': 'Elegant handbag with accents',   'stock': 100},
      {'id': 'CHIC PINK',         'name': 'CHIC PINK',         'price': 35, 'category': 'Trending',  'image': 'assets/img/chic_pink.png',         'description': 'Chic pink handbag',              'stock': 80},
      {'id': 'PASTEL ACCENTS',    'name': 'PASTEL ACCENTS',    'price': 39, 'category': 'Backpacks', 'image': 'assets/img/pastel_accents.png',    'description': 'Pastel pink backpack',           'stock': 90},
      {'id': 'PASTEL CHARM',      'name': 'PASTEL CHARM',      'price': 42, 'category': 'Backpacks', 'image': 'assets/img/pastel_charm.png',      'description': 'Charming pastel backpack',       'stock': 70},
      {'id': 'PASTEL CROSSBODY',  'name': 'PASTEL CROSSBODY',  'price': 45, 'category': 'Crossbody', 'image': 'assets/img/pastel_crossbody.png',  'description': 'Crossbody pastel bag',           'stock': 85},
      {'id': 'PASTEL ELEGANCE',   'name': 'PASTEL ELEGANCE',   'price': 49, 'category': 'Handbags',  'image': 'assets/img/pastel_elegance.png',   'description': 'Elegant pastel handbag',         'stock': 60},
      {'id': 'PASTEL LACE',       'name': 'PASTEL LACE',       'price': 50, 'category': 'Handbags',  'image': 'assets/img/pastel_lace.png',       'description': 'Lace design handbag',            'stock': 75},
      {'id': 'STYLISH PINK',      'name': 'STYLISH PINK',      'price': 54, 'category': 'Trending',  'image': 'assets/img/stylish_pink.png',      'description': 'Stylish pink bag',               'stock': 65},
      {'id': 'PASTEL LACE 2',     'name': 'PASTEL LACE',       'price': 53, 'category': 'Crossbody', 'image': 'assets/img/pastel_lace.png',       'description': 'Pastel lace crossbody bag',      'stock': 55},
      {'id': 'PASTEL PURSE',      'name': 'PASTEL PURSE',      'price': 55, 'category': 'Handbags',  'image': 'assets/img/pastel_purse.png',      'description': 'Cute pastel purse',              'stock': 70},
      {'id': 'PINK COSMETIC',     'name': 'PINK COSMETIC',     'price': 57, 'category': 'Wallets',   'image': 'assets/img/pink_cosmetic.png',     'description': 'Pink cosmetic pouch',            'stock': 95},
      {'id': 'PASTEL SHOULDER',   'name': 'PASTEL SHOULDER',   'price': 59, 'category': 'Crossbody', 'image': 'assets/img/pastel_shoulder.png',   'description': 'Shoulder pastel bag',            'stock': 50},
      {'id': 'PINK QUILTED',      'name': 'PINK QUILTED',      'price': 53, 'category': 'Handbags',  'image': 'assets/img/pink_quilted.png',      'description': 'Quilted pink handbag',           'stock': 60},
      {'id': 'PASTEL TOTE',       'name': 'PASTEL TOTE',       'price': 53, 'category': 'Handbags',  'image': 'assets/img/pastel_tote.png',       'description': 'Spacious pastel tote',           'stock': 75},
      {'id': 'ROMANTIC LOLITA',   'name': 'ROMANTIC LOLITA',   'price': 60, 'category': 'Trending',  'image': 'assets/img/romantic_lolita.png',   'description': 'Romantic lolita bag',            'stock': 45},
      {'id': 'PASTEL WALLET',     'name': 'PASTEL WALLET',     'price': 63, 'category': 'Wallets',   'image': 'assets/img/pastel_wallet.png',     'description': 'Pastel colored wallet',          'stock': 80},
    ];

    for (var product in products) {
      final id = product['id'] as String;
      final data = Map<String, dynamic>.from(product)..remove('id');
      await productsCollection.doc(id).set({
        ...data,
        'createdAt': FieldValue.serverTimestamp(),
      });
    }
  }
}
