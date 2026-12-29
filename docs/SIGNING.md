# Firma sin Mac

## Android

En WSL:

```bash
keytool -genkey -v -keystore android/app/upload-keystore.jks -keyalg RSA -keysize 2048 -validity 10000 -alias upload
```

Crear `android/key.properties` (no se sube a git):

```
storePassword=...
keyPassword=...
keyAlias=upload
storeFile=upload-keystore.jks
```

Secrets de GitHub:

- `ANDROID_KEYSTORE_BASE64`
- `ANDROID_KEYSTORE_PASSWORD`
- `ANDROID_KEY_ALIAS`
- `ANDROID_KEY_PASSWORD`

## iOS desde Windows/WSL

1. Generar CSR con OpenSSL.
2. Crear certificado Apple Distribution en developer.apple.com.
3. Exportar `.p12`.
4. Crear perfil App Store para `com.kevinrestrepo.triviaBooks`.
5. Guardar secrets:
   - `IOS_P12_BASE64`
   - `IOS_P12_PASSWORD`
   - `IOS_PROVISIONING_PROFILE_BASE64`
   - `KEYCHAIN_PASSWORD`
6. Reemplazar `TEAMID` en `ios/ExportOptions.plist`.
7. El workflow de macOS en GitHub Actions firma y genera el IPA.

CSR:

```bash
openssl req -new -newkey rsa:2048 -nodes -keyout ios_distribution.key -out ios_distribution.csr -subj "/CN=Trivia Books/C=US"
```
