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
Прокрутка при длинном контенте через ScrollView.



<img width="459" height="960" alt="Снимок экрана 2025-10-14 в 04 40 16" src="https://github.com/user-attachments/assets/1d2e3648-ccf3-40f1-bb2e-7fae6d41a257" />


<img width="466" height="960" alt="Снимок экрана 2025-10-14 в 04 40 37" src="https://github.com/user-attachments/assets/a98d2558-8ea2-40b4-b341-9248a30e3633" />


<img width="488" height="947" alt="Снимок экрана 2025-10-14 в 04 41 16" src="https://github.com/user-attachments/assets/a399c799-c82c-4ae4-a0b4-e02f9a4d93b9" />


<img width="432" height="948" alt="Снимок экрана 2025-10-14 в 04 41 34" src="https://github.com/user-attachments/assets/a5d74e2e-136c-4bc7-90e6-a14c41bc2807" />
