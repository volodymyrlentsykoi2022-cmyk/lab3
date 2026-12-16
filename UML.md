```plantuml


@startuml System_Architecture

title Структурна схема експериментальної системи

left to right direction
skinparam backgroundColor white
skinparam shadowing false
skinparam defaultFontName Arial
skinparam componentStyle rectangle
skinparam packageStyle rectangle
skinparam ArrowColor #566573
skinparam package {
    BackgroundColor #F8F9F9
    BorderColor #AAB7B8
}
skinparam component {
    BackgroundColor #EAF2F8
    BorderColor #2874A6
}

rectangle "Користувач" as User
rectangle "Конфігурація\nексперименту" as Config
rectangle "Набір\nфактів" as Dataset

package "Експериментальна система" {
    component "ExperimentManager" as EM

    package "Обробка даних" {
        component "DatasetManager" as DM
        component "ActivationExtractor" as AE
    }

    package "Модулі аналізу" {
        component "ProbeTrainer" as PT
        component "GenerationEvaluator" as GE
        component "ResultsAnalyzer" as RA
    }

    component "ResourceManager" as RM
    component "StorageManager" as SM
}

package "Мовна модель" {
    component "Qwen2.5-3B" as Qwen
}

database "Файлове сховище\n(CSV, NPY, JSON,\nмоделі проб, графіки)" as Storage

User --> EM
Config --> EM
Dataset --> DM

EM --> DM
EM --> AE
EM --> PT
EM --> GE
EM --> RA
EM --> RM

DM --> AE
AE --> Qwen
AE --> SM
PT --> SM
GE --> Qwen
RA --> SM
SM --> Storage
RM ..> Qwen : керування\nресурсами

@enduml

```
