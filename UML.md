```plantuml

@startuml Representation_Extraction_Compact

title Вилучення прихованих представлень та навчання проб

left to right direction

skinparam backgroundColor white
skinparam shadowing false
skinparam defaultFontName Arial
skinparam activity {
    BackgroundColor #EAF2F8
    BorderColor #2874A6
    FontColor #1B2631
    DiamondBackgroundColor #FCF3CF
    DiamondBorderColor #B7950B
    StartColor #239B56
    EndColor #C0392B
}
skinparam ArrowColor #566573
skinparam activityDiamondFontSize 11
skinparam activityFontSize 12

start

:Завантаження набору фактів\nта підготовка вибірок;

:Завантаження Qwen2.5-3B;

repeat
    :Формування запиту\nта токенізація;
    :Отримання прихованих станів\nh0, h1, ..., hL;
    :Вилучення векторів\nостаннього токена;
    :Збереження представлень\nі міток фактів;
repeat while (Є необроблені факти?) is (Так) not (Ні)

:Формування матриць представлень\nдля кожного шару;

:Навчання окремих лінійних проб\nдля кожного шару;

:Оцінювання проб на тестовій вибірці;
:Порівняння метрик між шарами;
:Побудова графіка якості декодування;

stop

@enduml
```
