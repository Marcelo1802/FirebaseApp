import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/product.dart';

class ProductService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final String _collection = 'products';

  // Stream de produtos em tempo real (atualiza automaticamente)
  Stream<List<Product>> getProductsStream() {
    try {
      return _firestore
          .collection(_collection)
          .orderBy('createdAt', descending: true)
          .snapshots()
          .map((snapshot) {
        return snapshot.docs.map((doc) {
          return Product.fromFirestore(doc.data() as Map<String, dynamic>, doc.id);
        }).toList();
      });
    } catch (e) {
      // Se der erro com orderBy (ex: índice não criado), busca sem ordenação
      print('Erro ao ordenar, usando stream sem ordenação: $e');
      return _firestore
          .collection(_collection)
          .snapshots()
          .map((snapshot) {
        return snapshot.docs.map((doc) {
          return Product.fromFirestore(doc.data() as Map<String, dynamic>, doc.id);
        }).toList();
      });
    }
  }

  // Buscar produtos uma vez (sem atualização automática)
  Future<List<Product>> getProducts() async {
    try {
      QuerySnapshot snapshot;
      try {
        // Tenta buscar com ordenação
        snapshot = await _firestore
            .collection(_collection)
            .orderBy('createdAt', descending: true)
            .get();
      } catch (e) {
        // Se der erro (ex: índice não criado), busca sem ordenação
        print('Erro ao ordenar, buscando sem ordenação: $e');
        snapshot = await _firestore
            .collection(_collection)
            .get();
      }

      return snapshot.docs.map((doc) {
        return Product.fromFirestore(doc.data() as Map<String, dynamic>, doc.id);
      }).toList();
    } catch (e) {
      print('Erro ao buscar produtos: $e');
      return [];
    }
  }

  // Buscar produto por ID (opcional)
  Future<Product?> getProductById(String id) async {
    try {
      final doc = await _firestore.collection(_collection).doc(id).get();
      if (doc.exists) {
        return Product.fromFirestore(doc.data()!, doc.id);
      }
      return null;
    } catch (e) {
      print('Erro ao buscar produto: $e');
      return null;
    }
  }
}
