import '../models/product.dart';

class MockProducts {
  static List<Product> getProducts() {
    return [
      Product(
        id: '1',
        title: 'Smartphone Pro Max',
        description: 'Smartphone com tela de 6.7 polegadas, 256GB de armazenamento, câmera tripla de 108MP e bateria de longa duração.',
        price: 2999.99,
        imageUrl: 'https://images.unsplash.com/photo-1511707171634-5f897ff02aa9?w=400',
        category: 'Eletrônicos',
      ),
      Product(
        id: '2',
        title: 'Notebook Ultra Slim',
        description: 'Notebook com processador de última geração, 16GB RAM, SSD 512GB e tela Full HD de 15.6 polegadas.',
        price: 4499.99,
        imageUrl: 'https://images.unsplash.com/photo-1496181133206-80ce9b88a853?w=400',
        category: 'Eletrônicos',
      ),
      Product(
        id: '3',
        title: 'Fone Bluetooth Premium',
        description: 'Fone de ouvido sem fio com cancelamento de ruído ativo, bateria de 30h e som de alta qualidade.',
        price: 599.99,
        imageUrl: 'https://images.unsplash.com/photo-1505740420928-5e560c06d30e?w=400',
        category: 'Áudio',
      ),
      Product(
        id: '4',
        title: 'Smartwatch Fitness',
        description: 'Relógio inteligente com monitoramento de saúde, GPS integrado, resistente à água e bateria de 7 dias.',
        price: 1299.99,
        imageUrl: 'https://images.unsplash.com/photo-1523275335684-37898b6baf30?w=400',
        category: 'Wearables',
      ),
      Product(
        id: '5',
        title: 'Tablet Pro 12',
        description: 'Tablet com tela de 12.9 polegadas, processador potente, 128GB de armazenamento e caneta stylus incluída.',
        price: 3499.99,
        imageUrl: 'https://images.unsplash.com/photo-1544244015-0df4b3ffc6b0?w=400',
        category: 'Eletrônicos',
      ),
      Product(
        id: '6',
        title: 'Câmera Digital 4K',
        description: 'Câmera profissional com gravação em 4K, lente intercambiável, estabilização de imagem e tela touchscreen.',
        price: 5999.99,
        imageUrl: 'https://images.unsplash.com/photo-1516035069371-29a1b244cc32?w=400',
        category: 'Fotografia',
      ),
      Product(
        id: '7',
        title: 'Mouse Gamer RGB',
        description: 'Mouse gamer com iluminação RGB, sensor de alta precisão, 8 botões programáveis e design ergonômico.',
        price: 299.99,
        imageUrl: 'https://images.unsplash.com/photo-1527814050087-3793815479db?w=400',
        category: 'Periféricos',
      ),
      Product(
        id: '8',
        title: 'Teclado Mecânico',
        description: 'Teclado mecânico com switches Cherry MX, retroiluminação RGB, layout completo e construção em alumínio.',
        price: 799.99,
        imageUrl: 'https://images.unsplash.com/photo-1587829741301-dc798b83add3?w=400',
        category: 'Periféricos',
      ),
      Product(
        id: '9',
        title: 'Monitor 4K 27"',
        description: 'Monitor Ultra HD de 27 polegadas, taxa de atualização de 144Hz, HDR e conexões USB-C e HDMI.',
        price: 2499.99,
        imageUrl: 'https://images.unsplash.com/photo-1527443224154-c4a3942d3acf?w=400',
        category: 'Monitores',
      ),
      Product(
        id: '10',
        title: 'Caixa de Som Bluetooth',
        description: 'Caixa de som portátil com som estéreo de alta qualidade, bateria de 20h e resistente à água IPX7.',
        price: 399.99,
        imageUrl: 'https://images.unsplash.com/photo-1608043152269-423dbba4e7e1?w=400',
        category: 'Áudio',
      ),
    ];
  }
}

