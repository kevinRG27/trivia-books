# Cuentas de tienda: validar o registrar

Costos que el grupo familiar no evita:

- Apple Developer Program individual: 99 USD al año
- Google Play Console personal: 25 USD, pago único
- TestFlight: incluido en Apple

## Apple / TestFlight

1. Abrir https://appleid.apple.com e iniciar sesión. Si entra, el Apple Account ya existe.
2. Activar autenticación de dos factores. Usar el nombre legal real.
3. Abrir https://developer.apple.com/account
   - Si pide unirse al programa, todavía no hay membresía de pago.
   - Si muestra Membership activa, la cuenta de pago ya existe.
4. Si no hay membresía: https://developer.apple.com/programs/enroll como Individual.
5. Pagar 99 USD y esperar la aprobación.
6. Abrir https://appstoreconnect.apple.com y crear la app con bundle id `com.kevinrestrepo.triviaBooks`.

## Google Play

1. Abrir https://play.google.com/console
2. Si pide pagar 25 USD y verificar identidad, todavía no hay cuenta de desarrollador.
3. Si abre el Console, la cuenta ya existe.
4. Crear cuenta personal, verificar identidad y activar 2FA.
5. Crear la app con application id `com.kevinrestrepo.trivia_books`.

## Familia (3 a 5 personas, 13+)

- iOS: TestFlight externo por email. El primer build pasa Beta Review. Cada tester instala la app TestFlight.
- Android: pista Internal testing. Hasta 100 correos. Instalación casi inmediata.
- Production pública queda fuera de este MVP. En cuentas personales nuevas, Production exige closed testing con 12 testers durante 14 días. Internal no cuenta para ese requisito.

## Formularios de privacidad

- Play Data safety: no se recopilan datos.
- Apple Privacy Nutrition Labels: Data Not Collected.
- URL de privacidad: https://kevinrg27.github.io/trivia-books/privacy.html
- Clasificación: trivia literaria, 13+.
