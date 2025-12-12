# Training Calendar

## Требования
- Xcode 16.1+ (проект создан в Xcode 16)
- iOS 18.6+ (целевой таргет), iPadOS 18.6+, macOS 15.6 (Mac Catalyst)

## Что реализовано
- Экран календаря месяца с подсветкой сегодняшнего дня и индикаторами дней с тренировками.
- Переключение месяцев вперед/назад.
- Список тренировок выбранного дня с заголовком, временем и типом.
- Экран деталей тренировки с дистанцией, длительностью, типом и описанием.
- Бонус: график пульса по данным `get_diagram_data`.

## Архитектура
- MVVM + Coordinator. Корневой `AppCoordinator`.
- `CalendarViewModel` управляет состоянием календаря, выбором даты и фильтрацией тренировок.
- Слой данных отделен сервисом `MockAPIService`, реализующим протокол `WorkoutAPIService`. Данные лежат локально в бандле как имитация ответа сервера (`list_workouts.json`, `metadata.json`, `diagram_data.json`).
- Модели: `Workout`, `WorkoutMetadata`, `HeartRatePoint`; вспомогательное форматирование дат в `Date+Extensions`.
- UI: SwiftUI-Views в `Views/*`, без сторонних UI-библиотек.

## Запуск
1. Открыть `Training calendar.xcodeproj` в Xcode.
2. Выбрать схему `Training calendar` и устройство (iPhone/iPad/Simulator/Mac Catalyst).
3. Запустить `Run` (`⌘R`) — мок-JSONы берутся из бандла автоматически.

## Тесты
- Unit-тест: проверка форматирования даты/времени метаданных в русской локали (`Training calendarTests/Training_calendarTests.swift`).
- Запуск: выбрать схему `Training calendar` и выполнить `Test` (`⌘U`).
