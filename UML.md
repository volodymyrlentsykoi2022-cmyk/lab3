```plantuml
@startuml File_Structure

title Файлова структура програмного проєкту

top to bottom direction

' Crisp export and compact spacing for Word
skinparam dpi 300
skinparam backgroundColor white
skinparam shadowing false
skinparam defaultFontName Arial
skinparam defaultFontSize 11
skinparam nodesep 15
skinparam ranksep 20
skinparam Padding 4

skinparam folder {
    BackgroundColor #EAF2F8
    BorderColor #2874A6
    FontColor #1B2631
}
skinparam file {
    BackgroundColor #FFFFFF
    BorderColor #566573
    FontColor #1B2631
}

folder "project/" as Root {

    ' Column 1: Core Modules & Entry Points
    folder "modules/" as Modules {
        file "dataset_manager.py" as f_dm
        file "activation_extractor.py" as f_ae
        file "probe_trainer.py" as f_pt
        file "generation_evaluator.py" as f_ge
        file "results_analyzer.py" as f_ra
        f_dm -[hidden]-> f_ae
        f_ae -[hidden]-> f_pt
        f_pt -[hidden]-> f_ge
        f_ge -[hidden]-> f_ra
    }

    file "main.py" as Main
    file "config.yaml" as Config

    ' Column 2: Models, Utils & Data
    folder "models/" as Models {
        file "base_model.py" as f_bm
        file "qwen_model.py" as f_qm
        f_bm -[hidden]-> f_qm
    }

    folder "utils/" as Utils {
        file "storage.py" as f_st
        file "visualization.py" as f_vis
        f_st -[hidden]-> f_vis
    }

    folder "data/" as Data {
        folder "raw/" as Raw
        folder "processed/" as Processed
        Raw -[hidden]-> Processed
    }

    ' Column 3: Experiment Results
    folder "results/" as Results {
        folder "experiment_001/" as Exp {
            folder "activations/" as Activations
            folder "probes/" as Probes
            folder "predictions/" as Predictions
            folder "metrics/" as Metrics
            folder "plots/" as Plots
            Activations -[hidden]-> Probes
            Probes -[hidden]-> Predictions
            Predictions -[hidden]-> Metrics
            Metrics -[hidden]-> Plots
        }
    }

    ' Stack folders vertically within each column
    Modules -[hidden]-> Main
    Main -[hidden]-> Config

    Models -[hidden]-> Utils
    Utils -[hidden]-> Data
}

@enduml

```
