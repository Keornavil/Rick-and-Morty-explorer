# Rick-and-Morty-explorer
Приложение на iOS, показывающее персонажей мультсериала Rick and Morty с использованием паттерна MVVM, SwiftUI и Combine. Позволяет фильтровать персонажей по статусу, искать по имени и просматривать детальную информацию о каждом персонаже.

Технологии и паттерны
Swift 5+
UIKit + SwiftUI
Combine для реактивного биндинга
MVVM + Coordinator для навигации
Repository/Store для управления данными
Kingfisher для загрузки изображений
Async/Await для работы с сетью

Главный экран (MainViewController)
Список персонажей с изображением, именем и статусом.
Поддержка поиска по имени.
Фильтры по статусу (Alive, Dead, Unknown).
При нажатии на ячейку открывается детальный экран.
Детальный экран (DetailView)
Отображение изображения персонажа с закругленными углами.
Имя, статус, species, type (если есть), gender, origin, location.
Список эпизодов, в которых встречается персонаж.
Прокрутка при длинном контенте через ScrollView.<img width="432" height="948" alt="Снимок экрана 2025-10-14 в 04 41 34" src="https://github.com/user-attachments/assets/62ed071c-a6e1-4c59-a9ab-eb18ba69ac20" />
<img width="488" height="947" alt="Снимок экрана 2025-10-14 в 04 41 16" src="https://github.com/user-attachments/assets/ca848f9f-a7fc-4033-b939-35d34d8f9450" />
<img width="466" height="960" alt="Снимок экрана 2025-10-14 в 04 40 37" src="https://github.com/user-attachments/assets/a2984486-eac1-411a-a580-1dd6d9b5d6df" />
<img width="459" height="960" alt="Снимок экрана 2025-10-14 в 04 40 16" src="https://github.com/user-attachments/assets/ce67ab65-b981-480d-a801-ceb5971b25ec" />
