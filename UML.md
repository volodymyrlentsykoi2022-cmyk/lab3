```plantuml
@startuml Activity_Diagram

skinparam backgroundColor white
skinparam shadowing false
skinparam defaultFontName Arial
skinparam activity {
    BackgroundColor #EAF2F8
    BorderColor #2874A6
    FontColor #1B2631
    DiamondBackgroundColor #FCF3CF
    DiamondBorderColor #B7950B
}
skinparam ArrowColor #566573

start

|ExperimentManager|
:Ініціалізація експерименту;
:Зчитування конфігурації;

|DatasetManager|
:Завантаження набору фактів;
:Перевірка та підготовка даних;
:Формування вибірок;

|ResourceManager|
:Перевірка доступних\nобчислювальних ресурсів;
:Визначення параметрів\nобробки даних;

|QwenModel|
:Завантаження Qwen2.5-3B;

|ActivationExtractor|
:Формування запитів;
:Отримання прихованих станів;
:Вилучення векторів останнього токена;

|StorageManager|
:Збереження прихованих представлень;

|ProbeTrainer|
:Навчання окремих проб\nдля кожного шару;
:Оцінювання якості декодування;
:Збереження навчених проб;

|GenerationEvaluator|
:Генерація відповідей моделі;
:Визначення правильності відповідей;

|ResultsAnalyzer|
:Порівняння прогнозів проб\nі відповідей моделі;
:Обчислення метрик;
:Побудова таблиць та графіків;

|StorageManager|
:Збереження результатів експерименту;

|ExperimentManager|
:Завершення експерименту;

stop

@enduml
```
