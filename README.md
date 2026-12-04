# FastLocation

🇺🇸 [English](#-english) · 🇧🇷 [Português](#-português)

## 🇺🇸 English

A Flutter app to look up Brazilian postal codes (CEP) and addresses, with local history and integration with map apps to plan a route.

### Features

- CEP lookup through a public API
- Local history of searched addresses
- Loading and "not found" states
- Opens the installed map apps with a route to the address

### Tech stack

Flutter · Dart · map_launcher · geocoding

### How to run

```bash
flutter pub get
flutter run
```

## 🇧🇷 Português

[![Flutter](https://img.shields.io/badge/Flutter-3.x-blue?logo=flutter)](https://flutter.dev/)
[![Dart](https://img.shields.io/badge/Dart-3.x-blue?logo=dart)](https://dart.dev/)
[![License](https://img.shields.io/badge/License-MIT-green)](LICENSE)

**FastLocation** é um aplicativo Flutter para consulta de CEPs e endereços, com histórico local e integração com aplicativos de mapas para traçar rotas.

---

### ⚡ Funcionalidades

- Consulta de CEPs usando API pública
- Histórico local de endereços consultados
- Tela de loading durante consultas externas
- Mensagem de erro para CEP não encontrado
- Traçar rota até o endereço usando apps de mapas instalados
- Interface simples e responsiva

---

### 🛠 Pré-requisitos

- Flutter >= 3.x
- Dart >= 3.x
- Android/iOS (emulador ou dispositivo físico)
- Conexão com a internet

---

### 🚀 Instalação Rápida

```bash
git clone https://github.com/Lucas-FernandoJesus/fastlocation.git
cd fastlocation
flutter pub get
flutter run

📂 Estrutura do Projeto
lib/
├─ shared/storage/app_storage.dart
├─ model/address_model.dart
├─ repositories/address_repository.dart
├─ home/page/home_page.dart
├─ history/page/history_page.dart

🎯 Uso
Abra o app e digite um CEP.
Clique em Buscar para consultar o endereço.
Clique em Traçar rota para abrir o app de mapas com a rota.
Consulte histórico em Histórico.


⚠️ Observações
O app precisa de um app de mapas instalado para traçar rotas.
Ícones de mapas são genéricos para evitar erros de assets.
Funcionalidade de rota utiliza a localização atual do dispositivo.

📌 Dependências Principais
map_launcher
geocoding
```

---

**Lucas Fernando de Jesus** · [LinkedIn](https://www.linkedin.com/in/lucas-fernando-jesus) · [GitHub](https://github.com/Lucas-FernandoJesus)
