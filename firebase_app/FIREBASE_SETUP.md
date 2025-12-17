# Configuração do Firebase

## Passos para configurar o Firebase no projeto

### 1. Criar projeto no Firebase Console

1. Acesse [Firebase Console](https://console.firebase.google.com/)
2. Clique em "Adicionar projeto" ou selecione um projeto existente
3. Siga as instruções para criar/configurar o projeto

### 2. Configurar Android

1. No Firebase Console, clique no ícone do Android
2. Adicione o package name: `com.example.firebase_app`
3. Baixe o arquivo `google-services.json`
4. Coloque o arquivo em: `android/app/google-services.json`

### 3. Configurar iOS

1. No Firebase Console, clique no ícone do iOS
2. Adicione o Bundle ID (verifique no Xcode ou em `ios/Runner.xcodeproj`)
3. Baixe o arquivo `GoogleService-Info.plist`
4. Abra o Xcode: `open ios/Runner.xcworkspace`
5. Arraste o arquivo `GoogleService-Info.plist` para a pasta `Runner` no Xcode
6. Certifique-se de que está marcado para adicionar ao target "Runner"

### 4. Habilitar Authentication no Firebase

1. No Firebase Console, vá em "Authentication"
2. Clique em "Começar"
3. Na aba "Sign-in method", habilite "Email/Password"
4. Salve as alterações

### 5. Testar a aplicação

Após configurar os arquivos, execute:

```bash
flutter clean
flutter pub get
flutter run
```

## Notas Importantes

- Os arquivos `google-services.json` e `GoogleService-Info.plist` contêm informações sensíveis e NÃO devem ser commitados no Git
- Adicione-os ao `.gitignore` se ainda não estiverem lá
- Certifique-se de que o package name/Bundle ID corresponde ao configurado no Firebase

