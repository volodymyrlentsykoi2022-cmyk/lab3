```plantuml

@startuml Class_Diagram

title UML-діаграма класів системи

skinparam backgroundColor white
skinparam shadowing false
skinparam defaultFontName Arial
skinparam class {
    BackgroundColor #EAF2F8
    BorderColor #2874A6
    FontColor #1B2631
    ArrowColor #566573
}
skinparam package {
    BackgroundColor #F8F9F9
    BorderColor #AAB7B8
}
skinparam ArrowColor #566573

package "Керування експериментом" {
    class ExperimentManager {
        - config: dict
        - dataset_manager: DatasetManager
        - resource_manager: ResourceManager
        - storage_manager: StorageManager
        + run_experiment(): void
        + initialize(): void
        + finalize(): void
    }
}

package "Робота з даними" {
    class DatasetManager {
        - dataset: DataFrame
        - train_data: DataFrame
        - validation_data: DataFrame
        - test_data: DataFrame
        + load_dataset(): void
        + preprocess_data(): void
        + split_dataset(): void
        + create_prompts(): list
    }

    class StorageManager {
        + save_activations(): void
        + load_activations(): ndarray
        + save_probe(): void
        + save_metrics(): void
        + save_results(): void
    }
}

package "Мовна модель та представлення" {
    abstract class BaseModel {
        + load_model(): void
        + generate(prompt): str
        + get_hidden_states(prompt): list
    }

    class QwenModel {
        - model_name: str
        - tokenizer: object
        - model: object
        + load_model(): void
        + generate(prompt): str
        + get_hidden_states(prompt): list
    }

    class ActivationExtractor {
        - model: BaseModel
        + extract( prompts ): ndarray
        + extract_last_token(): ndarray
        + save_activations(): void
    }
}

package "Аналіз та оцінювання" {
    class ProbeTrainer {
        - probes: dict
        + train_probe(layer, X, y): object
        + validate_probe(): dict
        + evaluate_probe(): dict
    }

    class GenerationEvaluator {
        - model: BaseModel
        + generate_answers(): list
        + evaluate_answers(): dict
        + compare_predictions(): dict
    }

    class ResultsAnalyzer {
        + calculate_metrics(): dict
        + compare_layers(): DataFrame
        + build_tables(): void
        + plot_layer_performance(): void
    }
}

package "Керування ресурсами" {
    class ResourceManager {
        - device: str
        - batch_size: int
        + detect_resources(): dict
        + configure_device(): str
        + manage_memory(): void
    }
}

BaseModel <|-- QwenModel

ExperimentManager *-- DatasetManager
ExperimentManager *-- ResourceManager
ExperimentManager *-- StorageManager

ExperimentManager --> ActivationExtractor
ExperimentManager --> ProbeTrainer
ExperimentManager --> GenerationEvaluator
ExperimentManager --> ResultsAnalyzer

ActivationExtractor --> BaseModel
ProbeTrainer --> StorageManager
ActivationExtractor --> StorageManager
GenerationEvaluator --> BaseModel
ResultsAnalyzer --> StorageManager

ResourceManager ..> BaseModel : керує ресурсами

@enduml


@enduml
```
