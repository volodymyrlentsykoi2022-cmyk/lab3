```plantuml

@startuml File_Structure

title Файлова структура програмного проєкту

top to bottom direction
skinparam backgroundColor white
skinparam shadowing false
skinparam defaultFontName Arial
skinparam packageStyle rectangle
skinparam ArrowColor #566573
skinparam package {
    BackgroundColor #F8F9F9
    BorderColor #AAB7B8
}
skinparam folder {
    BackgroundColor #EAF2F8
    BorderColor #2874A6
}

folder "project/" as Root {
    folder "models/" as Models {
        file "base_model.py"
        file "qwen_model.py"
    }

    folder "modules/" as Modules {
        file "dataset_manager.py"
        file "activation_extractor.py"
        file "probe_trainer.py"
        file "generation_evaluator.py"
        file "results_analyzer.py"
    }

    folder "data/" as Data {
        folder "raw/" as Raw
        folder "processed/" as Processed
    }

    folder "results/" as Results {
        folder "experiment_001/" as Exp {
            folder "activations/" as Activations
            folder "probes/" as Probes
            folder "predictions/" as Predictions
            folder "metrics/" as Metrics
            folder "plots/" as Plots
        }
    }

    folder "utils/" as Utils {
        file "storage.py"
        file "visualization.py"
    }

    file "main.py"
    file "config.yaml"
}

@enduml

```
