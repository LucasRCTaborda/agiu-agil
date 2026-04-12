# 🔐 Configurar Google Sign In

Guia passo a passo para ativar autenticação com Google.

---

## 📋 Pré-requisitos

- Uma conta **Google Cloud Console** (https://console.cloud.google.com)
- Um projeto criado no Google Cloud
- **Android Studio** ou **adb** para obter SHA-1
- **Xcode** (para iOS, macOS necessário)

---

## 🤖 Configuração Android

### 1. Obter SHA-1 do seu projeto

Execute no terminal:

```bash
cd android
./gradlew signingReport
# ou (se não funcionar)
keytool -list -v -keystore ~/.android/debug.keystore -alias androiddebugkey -storepass android -keypass android
```

**Procure por:** `SHA-1: XX:XX:XX:...`

### 2. Criar OAuth 2.0 no Google Cloud

1. Acesse: https://console.cloud.google.com
2. Novo Projeto → **"Agiu Ágil"**
3. Menu → APIs & Services → Credentials
4. **Create Credentials** → OAuth 2.0 Client ID
5. Tipo: **Android**
6. Preencha:
   - **Package name:** `com.agiuagil.app`
   - **SHA-1:** (cole o SHA-1 obtido acima)
7. **Create** → Copie o **Client ID**

### 3. Adicionar dependência (já feito)

O `google_sign_in: ^6.2.1` já está no `pubspec.yaml`.

```bash
flutter pub get
```

### 4. Testar no Android

```bash
flutter run -d android
```

Clique no botão **Google** na tela de login!

---

## 🍎 Configuração iOS (macOS necessário)

### 1. Obter Client ID do Google

Mesmo processo acima, mas tipo **iOS**:

1. Acesse: https://console.cloud.google.com
2. APIs & Services → Credentials
3. **Create Credentials** → OAuth 2.0 Client ID
4. Tipo: **iOS**
5. Preencha:
   - **Bundle ID:** `com.agiuagil.app`
6. **Create** → Copie o **Client ID** (algo como `xxx.apps.googleusercontent.com`)

### 2. Adicionar Client ID ao Info.plist

Edite `ios/Runner/Info.plist`:

```xml
<key>CFBundleURLTypes</key>
<array>
    <dict>
        <key>CFBundleTypeRole</key>
        <string>Editor</string>
        <key>CFBundleURLName</key>
        <string>com.agiuagil.app</string>
        <key>CFBundleURLSchemes</key>
        <array>
            <string>com.googleusercontent.apps.YOUR_CLIENT_ID_HERE</string>
        </array>
    </dict>
</array>
<key>GIDClientID</key>
<string>YOUR_CLIENT_ID_HERE.apps.googleusercontent.com</string>
```

Substitua `YOUR_CLIENT_ID_HERE` pelo valor obtido.

### 3. Instalar CocoaPods

```bash
cd ios
pod install
cd ..
```

### 4. Testar no iOS Simulator

```bash
flutter run -d iPhone
```

---

## 🌐 Configuração Web (Chrome)

### 1. Criar OAuth Web Client ID

1. Google Cloud Console
2. Credentials → **New Credential** → OAuth 2.0 Client ID
3. Tipo: **Web application**
4. **Authorized JavaScript origins:**
   ```
   http://localhost:7357
   http://localhost:8080
   https://seu-dominio.com (produção)
   ```
5. **Authorized redirect URIs:**
   ```
   http://localhost:7357
   http://localhost:8080
   https://seu-dominio.com/auth (produção)
   ```
6. **Create** → Copie o **Client ID**

### 2. Já funciona!

O `google_sign_in` package cuida automaticamente da web. Nenhuma configuração adicional é necessária.

---

## 🧪 Testar Localmente

Com as configurações acima, você pode testar:

```bash
# Android
flutter run -d android

# iOS (macOS)
flutter run -d iPhone

# Web
flutter run -d chrome
```

Na tela de login, clique em **Google** e você verá:

✅ Popup de login do Google  
✅ SnackBar verde com nome do usuário após sucesso  
✅ Logs com email, ID Token, Access Token no console

---

## 🔗 Integrar com Backend (Spring Boot)

No seu backend, valide o `idToken` recebido:

```java
// Controller
@PostMapping("/auth/google")
public ResponseEntity<?> googleLogin(@RequestBody GoogleLoginRequest request) {
    // 1. Validar idToken com Google
    GoogleIdTokenVerifier verifier = new GoogleIdTokenVerifier.Builder(...)
        .setAudience(Arrays.asList("YOUR_CLIENT_ID.apps.googleusercontent.com"))
        .build();
    
    GoogleIdToken idToken = verifier.verify(request.getIdToken());
    
    if (idToken != null) {
        // 2. Extrair email e criar/atualizar usuário no banco
        Payload payload = idToken.getPayload();
        String email = payload.getEmail();
        
        // 3. Gerar JWT e retornar
        return ResponseEntity.ok(jwtService.generateToken(email));
    }
    
    return ResponseEntity.badRequest().build();
}
```

No app, envie o token:

```dart
final result = await GoogleAuthService.signInWithGoogle();
if (result.success) {
    // Enviar idToken para seu backend
    await dio.post(
        '/auth/google',
        data: {'idToken': result.idToken},
    );
}
```

---

## ⚠️ Troubleshooting

| Erro | Solução |
|------|---------|
| **"SHA-1 não encontrado"** | Certifique-se de executar `signingReport` no diretório `android/` |
| **"Client ID inválido"** | Verifique se o Package Name/Bundle ID correspondem à configuração do Google |
| **"Login cancelado"** | Usuário clicou "Cancel" no popup — isso é normal |
| **"Internet required"** | Certifique-se de que a permissão `INTERNET` está em `AndroidManifest.xml` |
| **iOS: Popup não abre** | Verifique se `CFBundleURLSchemes` e `GIDClientID` estão no `Info.plist` |

---

## 📚 Referências

- Documentação oficial: https://pub.dev/packages/google_sign_in
- Google Cloud Console: https://console.cloud.google.com
- Autenticação Firebase (alternativa): https://firebase.google.com/docs/auth

---

**Status:** ✅ Pronto para integração com backend
