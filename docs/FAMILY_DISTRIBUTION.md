# Distribución familiar

## Android Internal testing

1. Play Console → Testing → Internal testing.
2. Crear lista de correos de la familia.
3. Subir `app-release.aab`.
4. Copiar el enlace de opt-in y enviarlo a cada tester.
5. Cada persona acepta y instala desde Play Store.

## iOS TestFlight externo

1. App Store Connect → TestFlight.
2. Completar información de beta y contacto.
3. Subir el IPA.
4. Esperar el procesamiento y la Beta Review del primer build.
5. Crear un grupo externo e invitar por email.
6. Cada tester instala TestFlight y acepta la invitación.

## Qué no hacer en este MVP

- No publicar en Production / ficha pública.
- No usar Internal testing de Play para el requisito de 12 testers: ese requisito solo aplica si más adelante se pide Production.
