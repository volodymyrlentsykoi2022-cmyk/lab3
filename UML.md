```plantuml

@startuml DFD_Diagram

title DFD-діаграма потоків даних системи

' Flow vertically down the page instead of horizontally
top to bottom direction

' Crisp export and compact spacing for Word
skinparam dpi 300
skinparam backgroundColor white
skinparam shadowing false
skinparam defaultFontName Arial
skinparam defaultFontSize 11
skinparam nodesep 25
skinparam ranksep 30
skinparam wrapWidth 130

skinparam ArrowColor #566573
skinparam ArrowFontSize 10

skinparam rectangle {
    BackgroundColor #EAF2F8
    BorderColor #2874A6
    FontColor #1B2631
}
skinparam database {
    BackgroundColor #FCF3CF
    BorderColor #B7950B
    FontColor #1B2631
}

rectangle "Користувач" as User
rectangle "Набір фактів" as Facts

rectangle "1. Підготовка\nданих" as P1
rectangle "2. Вилучення\nприхованих станів" as P2
rectangle "3. Навчання\nлінійних проб" as P3
rectangle "4. Генерація та\nоцінювання відповідей" as P4
rectangle "5. Аналіз\nрезультатів" as P5

rectangle "Qwen2.5-3B" as Model

database "D1: Приховані\nпредставлення" as D1
database "D2: Навчені\nпроби" as D2
database "D3: Результати\nексперименту" as D3

User --> P1 : конфігурація
Facts --> P1 : фактичні твердження

P1 --> P2 : підготовлені дані
P2 -right-> Model : токенізовані запити
Model -left-> P2 : приховані стани
P2 --> D1 : вектори представлень

D1 --> P3 : матриці ознак
P3 --> D2 : навчені проби
D1 --> P4 : тестові твердження
P4 -right-> Model : запити на генерацію
Model -left-> P4 : відповіді
D2 --> P5 : прогнози проб
P4 --> P5 : оцінки відповідей
P5 --> D3 : метрики та графіки

D1 --> P5 : результати декодування
P5 --> User : підсумкові результати

@enduml

```
