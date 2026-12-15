```plantuml
@startuml Activity_Diagram

skinparam dpi 300
skinparam backgroundColor white
skinparam shadowing false
skinparam defaultFontName Arial
skinparam defaultFontSize 11

skinparam swimlane {
    TitleFontSize 11
    TitleFontStyle bold
    BorderColor #ABB2B9
    BorderThickness 1
}

skinparam wrapWidth 130
skinparam maxMessageSize 130

skinparam activity {
    BackgroundColor #EAF2F8
    BorderColor #2874A6
    FontColor #1B2631
    DiamondBackgroundColor #FCF3CF
    DiamondBorderColor #B7950B
    Padding 6
}
skinparam ArrowColor #566573

|Experiment\nManager|
start
:Ініціалізація експерименту;
:Зчитування конфігурації;

|Dataset\nManager|
:Завантаження набору фактів;
:Перевірка та підготовка даних;
:Формування вибірок;

|Resource\nManager|
:Перевірка доступних обчислювальних ресурсів;
:Визначення параметрів обробки даних;

|Qwen\nModel|
:Завантаження Qwen2.5-3B;

|Activation\nExtractor|
:Формування запитів;
:Отримання прихованих станів;
:Вилучення векторів останнього токена;

|Storage\nManager|
:Збереження прихованих представлень;

|Probe\nTrainer|
:Навчання окремих проб для кожного шару;
:Оцінювання якості декодування;
:Збереження навчених проб;

|Generation\nEvaluator|
:Генерація відповідей моделі;
:Визначення правильності відповідей;

|Results\nAnalyzer|
:Порівняння прогнозів проб і відповідей моделі;
:Обчислення метрик;
:Побудова таблиць та графіків;

|Storage\nManager|
:Збереження результатів експерименту;

|Experiment\nManager|
:Завершення експерименту;

stop

@enduml
```
