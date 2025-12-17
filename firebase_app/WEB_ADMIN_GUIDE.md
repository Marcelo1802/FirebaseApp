# Guia: Site Web para Cadastrar Produtos no Firebase

Este guia explica como criar um site web administrativo para cadastrar produtos que aparecerão automaticamente no app Flutter através do Firebase.

## 📋 Visão Geral

A ideia é criar um sistema onde:
1. **Site Web** → Cadastra produtos no Firebase Firestore
2. **App Flutter** → Lê os produtos do Firestore e exibe na listagem

## 🏗️ Arquitetura

```
Site Web (HTML/JS) → Firebase Firestore → App Flutter
```

## 📦 1. Configurar Firebase Firestore

### Passo 1: Habilitar Firestore no Firebase Console

1. Acesse o [Firebase Console](https://console.firebase.google.com/)
2. Selecione seu projeto
3. No menu lateral, clique em **"Firestore Database"**
4. Clique em **"Criar banco de dados"**
5. Escolha o modo:
   - **Modo de teste** (para desenvolvimento)
   - **Modo de produção** (para produção, com regras de segurança)
6. Escolha a localização do banco (ex: `southamerica-east1` para Brasil)
7. Clique em **"Ativar"**

### Passo 2: Criar a Coleção de Produtos

1. No Firestore, clique em **"Iniciar coleção"**
2. **ID da coleção**: `products`
3. Adicione o primeiro documento com os campos:
   - `id` (string): ID único do produto
   - `title` (string): Nome do produto
   - `description` (string): Descrição do produto
   - `price` (number): Preço do produto
   - `imageUrl` (string): URL da imagem
   - `category` (string): Categoria do produto
   - `createdAt` (timestamp): Data de criação

## 🌐 2. Criar o Site Web Administrativo

### Estrutura Básica do Site

Crie um arquivo HTML simples com formulário para cadastrar produtos:

```html
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin - Cadastro de Produtos</title>
    <!-- Firebase SDK -->
    <script src="https://www.gstatic.com/firebasejs/10.7.1/firebase-app-compat.js"></script>
    <script src="https://www.gstatic.com/firebasejs/10.7.1/firebase-firestore-compat.js"></script>
    <style>
        body {
            font-family: Arial, sans-serif;
            max-width: 800px;
            margin: 50px auto;
            padding: 20px;
        }
        .form-group {
            margin-bottom: 20px;
        }
        label {
            display: block;
            margin-bottom: 5px;
            font-weight: bold;
        }
        input, textarea {
            width: 100%;
            padding: 10px;
            border: 1px solid #ddd;
            border-radius: 4px;
            box-sizing: border-box;
        }
        button {
            background-color: #4285f4;
            color: white;
            padding: 12px 24px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            font-size: 16px;
        }
        button:hover {
            background-color: #357ae8;
        }
        .success {
            background-color: #4caf50;
            color: white;
            padding: 10px;
            border-radius: 4px;
            margin-top: 10px;
        }
        .error {
            background-color: #f44336;
            color: white;
            padding: 10px;
            border-radius: 4px;
            margin-top: 10px;
        }
    </style>
</head>
<body>
    <h1>Cadastro de Produtos</h1>
    
    <form id="productForm">
        <div class="form-group">
            <label for="title">Título do Produto:</label>
            <input type="text" id="title" required>
        </div>
        
        <div class="form-group">
            <label for="description">Descrição:</label>
            <textarea id="description" rows="4" required></textarea>
        </div>
        
        <div class="form-group">
            <label for="price">Preço (R$):</label>
            <input type="number" id="price" step="0.01" min="0" required>
        </div>
        
        <div class="form-group">
            <label for="imageUrl">URL da Imagem:</label>
            <input type="url" id="imageUrl" required>
        </div>
        
        <div class="form-group">
            <label for="category">Categoria:</label>
            <input type="text" id="category" required>
        </div>
        
        <button type="submit">Cadastrar Produto</button>
    </form>
    
    <div id="message"></div>
    
    <script>
        // Configuração do Firebase
        const firebaseConfig = {
            apiKey: "SUA_API_KEY",
            authDomain: "SEU_PROJETO.firebaseapp.com",
            projectId: "SEU_PROJECT_ID",
            storageBucket: "SEU_PROJETO.appspot.com",
            messagingSenderId: "SEU_SENDER_ID",
            appId: "SEU_APP_ID"
        };
        
        // Inicializar Firebase
        firebase.initializeApp(firebaseConfig);
        const db = firebase.firestore();
        
        // Manipular envio do formulário
        document.getElementById('productForm').addEventListener('submit', async (e) => {
            e.preventDefault();
            
            const title = document.getElementById('title').value;
            const description = document.getElementById('description').value;
            const price = parseFloat(document.getElementById('price').value);
            const imageUrl = document.getElementById('imageUrl').value;
            const category = document.getElementById('category').value;
            
            try {
                // Adicionar produto ao Firestore
                await db.collection('products').add({
                    title: title,
                    description: description,
                    price: price,
                    imageUrl: imageUrl,
                    category: category,
                    createdAt: firebase.firestore.FieldValue.serverTimestamp()
                });
                
                // Mensagem de sucesso
                document.getElementById('message').innerHTML = 
                    '<div class="success">Produto cadastrado com sucesso!</div>';
                
                // Limpar formulário
                document.getElementById('productForm').reset();
            } catch (error) {
                console.error('Erro ao cadastrar produto:', error);
                document.getElementById('message').innerHTML = 
                    '<div class="error">Erro ao cadastrar produto. Tente novamente.</div>';
            }
        });
    </script>
</body>
</html>
```

## 📱 3. Atualizar o App Flutter para Ler do Firestore

### Passo 1: Adicionar Dependência do Cloud Firestore

No arquivo `pubspec.yaml`, adicione:

```yaml
dependencies:
  cloud_firestore: ^5.4.0
```

Execute:
```bash
flutter pub get
```

### Passo 2: Criar Serviço para Buscar Produtos

Crie o arquivo `lib/services/product_service.dart`:

```dart
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/product.dart';

class ProductService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  
  // Stream de produtos em tempo real
  Stream<List<Product>> getProductsStream() {
    return _firestore
        .collection('products')
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) {
        final data = doc.data();
        return Product(
          id: doc.id,
          title: data['title'] ?? '',
          description: data['description'] ?? '',
          price: (data['price'] ?? 0).toDouble(),
          imageUrl: data['imageUrl'] ?? '',
          category: data['category'] ?? '',
        );
      }).toList();
    });
  }
  
  // Buscar produtos uma vez
  Future<List<Product>> getProducts() async {
    final snapshot = await _firestore
        .collection('products')
        .orderBy('createdAt', descending: true)
        .get();
    
    return snapshot.docs.map((doc) {
      final data = doc.data();
      return Product(
        id: doc.id,
        title: data['title'] ?? '',
        description: data['description'] ?? '',
        price: (data['price'] ?? 0).toDouble(),
        imageUrl: data['imageUrl'] ?? '',
        category: data['category'] ?? '',
      );
    }).toList();
  }
}
```

### Passo 3: Atualizar o Modelo de Produto

Atualize `lib/models/product.dart` para incluir o ID:

```dart
class Product {
  final String id;
  final String title;
  final String description;
  final double price;
  final String imageUrl;
  final String category;

  Product({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.imageUrl,
    required this.category,
  });
}
```

### Passo 4: Atualizar a Tela Home

Atualize `lib/screens/home_screen.dart` para usar o Firestore:

```dart
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/product.dart';
import '../services/product_service.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final productService = ProductService();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Loja'),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.shopping_cart_outlined),
            onPressed: () {},
          ),
        ],
      ),
      body: StreamBuilder<List<Product>>(
        stream: productService.getProductsStream(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          
          if (snapshot.hasError) {
            return Center(
              child: Text('Erro ao carregar produtos: ${snapshot.error}'),
            );
          }
          
          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(
              child: Text('Nenhum produto cadastrado ainda.'),
            );
          }
          
          final products = snapshot.data!;
          
          return GridView.builder(
            padding: const EdgeInsets.all(16),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 0.72,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
            ),
            itemCount: products.length,
            itemBuilder: (context, index) {
              return ProductCard(product: products[index]);
            },
          );
        },
      ),
    );
  }
}
```

## 🔐 4. Configurar Regras de Segurança do Firestore

No Firebase Console → Firestore Database → Regras:

### Para Desenvolvimento (Permissivo):
```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /products/{document=**} {
      allow read: if true;  // Qualquer um pode ler
      allow write: if request.auth != null;  // Só usuários autenticados podem escrever
    }
  }
}
```

### Para Produção (Mais Seguro):
```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /products/{document=**} {
      allow read: if true;  // App pode ler
      allow write: if false;  // Ninguém pode escrever pelo app
      // Escrita só pelo site admin com autenticação
    }
  }
}
```

## 📝 5. Obter Credenciais do Firebase para o Site

1. No Firebase Console, clique no ícone de engrenagem ⚙️
2. Vá em **"Configurações do projeto"**
3. Role até **"Seus apps"**
4. Clique no ícone **`</>`** (Web)
5. Registre o app com um nome (ex: "Admin Web")
6. Copie o objeto `firebaseConfig`
7. Cole no seu arquivo HTML substituindo os valores

## 🚀 6. Hospedar o Site

### Opção 1: Firebase Hosting (Recomendado)

1. Instale o Firebase CLI:
```bash
npm install -g firebase-tools
```

2. Faça login:
```bash
firebase login
```

3. Inicialize o projeto:
```bash
firebase init hosting
```

4. Coloque seu arquivo HTML na pasta `public/`

5. Faça o deploy:
```bash
firebase deploy --only hosting
```

### Opção 2: GitHub Pages

1. Crie um repositório no GitHub
2. Faça upload do arquivo HTML
3. Ative GitHub Pages nas configurações do repositório

### Opção 3: Servidor Próprio

Simplesmente faça upload do arquivo HTML para seu servidor web.

## ✅ 7. Fluxo Completo

1. **Acesse o site admin** → Preencha o formulário → Clique em "Cadastrar"
2. **Produto é salvo** no Firestore
3. **App Flutter** detecta a mudança (Stream) → Atualiza a listagem automaticamente

## 🔄 8. Funcionalidades Adicionais (Opcional)

### Listar Produtos no Site:
```javascript
// Listar produtos cadastrados
db.collection('products').get().then((snapshot) => {
    snapshot.forEach((doc) => {
        console.log(doc.data());
    });
});
```

### Editar Produto:
```javascript
await db.collection('products').doc('ID_DO_PRODUTO').update({
    title: 'Novo título',
    price: 999.99
});
```

### Deletar Produto:
```javascript
await db.collection('products').doc('ID_DO_PRODUTO').delete();
```

## 📚 Recursos Adicionais

- [Documentação Firestore](https://firebase.google.com/docs/firestore)
- [Firebase Hosting](https://firebase.google.com/docs/hosting)
- [Cloud Firestore Flutter](https://firebase.flutter.dev/docs/firestore/overview)

## ⚠️ Importante

- **Nunca exponha suas credenciais do Firebase** publicamente em repositórios Git
- Use variáveis de ambiente ou arquivos de configuração seguros
- Configure regras de segurança adequadas no Firestore
- Considere adicionar autenticação no site admin para maior segurança

