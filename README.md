# Rick and Morty Explorer

Мобильное iOS-приложение для просмотра персонажей из [Rick and Morty API](https://rickandmortyapi.com/api/character).

## Технологии
Компонент: Используется
UI: UIKit (список) + SwiftUI (детальный экран)
Архитектура: MVVM + Coordinator
Связь ViewModel и View: Combine
Сеть: URLSession (async/await)
Загрузка изображений: Kingfisher (Swift Package Manager)
Целевая платформа: iOS 18.6+
Язык: Swift 5

## Основной функционал
Список персонажей:
- отображение списка на главном экране
- поля: имя, статус, изображение
- динамическая подсветка карточек по статусу персонажа

Поиск и фильтрация:
- поиск по имени персонажа
- фильтрация по статусу (`All`, `Alive`, `Dead`, `Unknown`)

Детальный экран:
- переход по нажатию на персонажа
- подробная информация: имя, статус, вид, тип, пол, origin, location, эпизоды
- загрузка изображения с индикатором (`ProgressView`)

Данные:
- загрузка списка персонажей из `https://rickandmortyapi.com/api/character`
- декодирование JSON через `Decodable`

## Структура проекта
- `Rick and Morty exp/MainModule` - главный экран (UIKit)
- `Rick and Morty exp/MainModule/ViewModel` - логика списка и фильтров
- `Rick and Morty exp/MainModule/Model` - модели персонажей и store
- `Rick and Morty exp/DetailModule` - детальный экран (SwiftUI)
- `Rick and Morty exp/Service Layer` - сеть и репозиторий
- `Rick and Morty exp/Coordinator.swift` - навигация между экранами
- `Rick and Morty exp/AssemblyModuleBuilder.swift` - сборка модулей

## Как запустить
1. Открой `Rick and Morty exp.xcodeproj` в Xcode.
2. Дождись загрузки Swift Package зависимостей.
3. Выбери iOS Simulator (iOS 18.6+).
4. Нажми `Run`.

## Скриншоты
![Главный экран](Images/MainList.png)
![Поиск по имени](Images/SearchByName.png)
![Меню фильтра](Images/FilterMenu.png)
![Результат фильтрации](Images/FilteredList.png)
![Детальный экран](Images/DetailScreen.png)

## Что можно улучшить
- добавить кастомный push-переход между списком и деталями
- добавить явный loading-state для главного списка
- добавить unit-тесты для `MainViewModel` и `CharactersRepository`
