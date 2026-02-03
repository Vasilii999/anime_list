# AnimeListApp

Мобильное приложение, разработанное на Flutter для просмотра списка аниме

Проект разработан с использованием следующих технологий:

- **[Flutter](https://flutter.dev/)** — основной фреймворк для кроссплатформенной разработки мобильных приложений.
- **[graphql_flutter](https://pub.dev/packages/graphql_flutter)** клиент для работы с GraphQL API.
- **[graphql_codegen](https://pub.dev/packages/graphql_codegen)** — генерация моделей и запросов GraphQL.
- **[Dio](https://pub.dev/packages/dio)** — HTTP клиент для выполнения запросов к API.
- **[flutter_bloc](https://pub.dev/packages/flutter_bloc)** — управление состоянием с использованием паттерна BLoC.
- **[json_annotation](https://pub.dev/packages/json_annotation)** — аннотации для генерации JSON сериализации.
- **[json_serializable](https://pub.dev/packages/json_serializable)** — генерация сериализаторов/десериализаторов JSON.
- **[build_runner](https://pub.dev/packages/build_runner)** — генерация кода на этапе сборки.
- **[freezed](https://pub.dev/packages/freezed)** — для удобного создания immutable классов и union типов.
- **[get_it](https://pub.dev/packages/get_it)** — сервис-локатор для управления зависимостями.
- **[flutter_switch](https://pub.dev/packages/flutter_switch)** — кастомный виджет переключателя.
- **[flutter_gen](https://pub.dev/packages/flutter_gen_runner)** — генерация ресурсов проекта.

---

## Реализовано

🔵 **Два экрана:** список элементов и детальный просмотр

🟢 **Переход между экранами с анимацией Hero**

🟢 **Стейт-менеджмент: BLoC / Cubit**

🟢 **Clean Architecture**

🟡 **Загрузка данных через GraphQL API**

---

## Установка и сборка
Flutter 3.38.1 Dart 3.10.0
1. Клонируй репозиторий:
   git clone https://github.com/Vasilii999/anime_list
   cd anime_list
2. Установи зависимости:
   flutter pub get
3. Сгенерируй код
   flutter pub run build_runner build --delete-conflicting-outputs
4. Запусти приложение на эмуляторе или подключенном устройстве:
   flutter run

---

<img src="assets/screenshots/Screenshot2.png" width="300" />
Тёмная тема
<img src="assets/screenshots/Screenshot3.png" width="300" />

<img src="assets/screenshots/gif1.gif" width="300" />