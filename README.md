# LPRT-GNN: Trojan-Aware Resynthesis-Robust Graph Neural Network Evaluation

This repository contains the source code and experimental artifacts for **LPRT-GNN**, a gate-level hardware Trojan detection and circuit-identity retrieval framework. The pipeline starts from clean Verilog benchmark circuits, normalizes them, injects TrustHub-style Trojan templates, applies logic-preserving Yosys/ABC resynthesis transformations, converts the resulting netlists into graph datasets, and evaluates multiple GNN backbones under benchmark-held-out, resynthesis-held-out, and custom resynthesis-held-out protocols.

## Supplementary Document

The [supplementary document](Supplementary_Document.pdf) provides additional details that help explain the paper and experimental setup.

`Supplementary_Document.pdf`

## Repository Structure

```text
.
├── verilog_benchmark_circuits/
│   └── Clean source Verilog benchmark circuits.
├── normalized_clean_netlists/
│   └── Yosys-normalized clean Verilog/JSON netlists, manifests, and logs.
├── trojan_injected_netlists/
│   └── Trojan-injected Verilog/JSON netlists, template summaries, manifests, and logs.
├── resynthesized_netlists/
│   └── Logic-preserving resynthesis outputs for clean and Trojan-infected netlists.
├── graph_dataset/
│   ├── graphs_pt/
│   └── metadata/
├── normalization_to_netlists.ipynb
├── trojan injection.ipynb
├── Resynthesis_trojan_injected_netlists.ipynb
├── netlist_to_graph_parsing.ipynb
├── GCN_train_eval_Trojan_detection.ipynb
├── GCN_cell3_gcn_vs_structural_retrieval.ipynb
├── GraphSAGE_train_eval_Trojan_detection.ipynb.ipynb
├── GIN_train_eval_Trojan_detection.ipynb.ipynb
├── GAT_train_eval_Trojan_detection.ipynb.ipynb
├── MPNN_train_eval_Trojan_detection.ipynb.ipynb
├── APPNP_train_eval_Trojan_detection.ipynb.ipynb
├── g-u-net_train_eval_Trojan_detection.ipynb.ipynb
├── HetGNN_train_eval_Trojan_detection.ipynb.ipynb
├── SGNN_train_eval_Trojan_detection.ipynb.ipynb
├── GTN_train_eval_Trojan_detection.ipynb.ipynb
├── ROC AUC calculation.ipynb
└── README.md
```

The GNN experiment notebooks create model-specific output directories during execution:

```text
gcn_experiments/
graphsage_experiments/
gin_experiments/
gat_experiments/
mpnn_experiments/
appnp_experiments/
graphunet_experiments/
hetgnn_experiments/
sgnn_experiments/
gtn_experiments/
```

These folders store split files, feature-normalization statistics, trained checkpoints, training histories, prediction files, retrieval summaries, query/gallery indices, rank files, similarity matrices, and CSV/JSON metric summaries.

## Pipeline Overview

The repository implements the following workflow:

1. Normalize clean benchmark circuits into a consistent gate-level representation.
2. Inject TrustHub-style Trojan templates into normalized clean netlists.
3. Apply logic-preserving resynthesis transformations to clean and Trojan-infected netlists.
4. Convert resynthesized Yosys JSON netlists into PyTorch Geometric graph objects.
5. Train and evaluate multiple GNNs for binary Trojan classification.
6. Train retrieval-oriented projections and evaluate circuit-identity retrieval.
7. Compare learned GNN representations against a non-neural structural similarity baseline.
8. Compute threshold-independent classification metrics (ROC-AUC and AUPRC) from saved Trojan probability outputs.

## Dataset Summary

| Item | Value |
|---|---:|
| Total graph samples | 7,370 |
| Clean graphs | 670 |
| Trojan-infected graphs | 6,700 |
| Node feature dimension | 69 |
| Edge feature dimension | 59 |
| Global feature dimension | 12 |
| Classification labels | `0 = clean`, `1 = Trojan-infected` |
| Circuit-identity retrieval target | `benchmark_name` |
| Retrieval gallery convention | clean `01_original` / original graphs |

Each graph retains metadata including benchmark name, source kind, Trojan template, resynthesis task, graph path, and source JSON path.

## Notebook Descriptions

### Dataset Construction Notebooks

| Notebook | Description |
|---|---|
| `normalization_to_netlists.ipynb` | Reads clean Verilog benchmarks from `verilog_benchmark_circuits/`, normalizes them using Yosys, and writes normalized Verilog/JSON netlists under `normalized_clean_netlists/`. |
| `trojan injection.ipynb` | Injects portable TrustHub-style Trojan templates into normalized clean netlists and writes Trojan-infected Verilog/JSON files under `trojan_injected_netlists/`. |
| `Resynthesis_trojan_injected_netlists.ipynb` | Applies logic-preserving Yosys/ABC resynthesis transformations to clean and Trojan-infected netlists and writes outputs under `resynthesized_netlists/`. |
| `netlist_to_graph_parsing.ipynb` | Converts resynthesized Yosys JSON netlists into cached PyTorch Geometric graph objects and writes the graph dataset index, feature schema, and graph metadata. |

### GNN Experiment Notebooks

Each GNN notebook is organized into four main experiment cells:

| Cell | Experiment | Description |
|---:|---|---|
| Cell 1 | Netlist-held-out classification | Trains and evaluates clean/Trojan classification using a leakage-safe split by `benchmark_name`. All clean, Trojan-infected, and resynthesized variants of the same benchmark are kept in one split. |
| Cell 2 | Resynthesis-held-out classification | Trains and evaluates clean/Trojan classification using a split by `task_name`, so the validation/test sets contain resynthesis transformations not observed during training. |
| Cell 3 | Circuit-identity retrieval | Computes retrieval using learned GNN representations and a structural-similarity baseline. The retrieval identity is `benchmark_name`. |
| Cell 4 | Custom resynthesis-held-out retrieval | Repeats retrieval under an alternative resynthesis split to test whether retrieval conclusions depend on one transformation partition. |

The GNN notebooks are:

| Notebook | Model |
|---|---|
| `GCN_train_eval_Trojan_detection.ipynb` | Graph Convolutional Network |
| `GCN_cell3_gcn_vs_structural_retrieval.ipynb` | Standalone GCN learned-versus-structural retrieval evaluation |
| `GraphSAGE_train_eval_Trojan_detection.ipynb.ipynb` | Graph Sample and Aggregate |
| `GIN_train_eval_Trojan_detection.ipynb.ipynb` | Graph Isomorphism Network |
| `GAT_train_eval_Trojan_detection.ipynb.ipynb` | Graph Attention Network |
| `MPNN_train_eval_Trojan_detection.ipynb.ipynb` | Message Passing Neural Network |
| `APPNP_train_eval_Trojan_detection.ipynb.ipynb` | Approximate Personalized Propagation of Neural Predictions |
| `g-u-net_train_eval_Trojan_detection.ipynb.ipynb` | Graph U-Net |
| `HetGNN_train_eval_Trojan_detection.ipynb.ipynb` | Heterogeneous Graph Neural Network |
| `SGNN_train_eval_Trojan_detection.ipynb.ipynb` | Signed Graph Neural Network |
| `GTN_train_eval_Trojan_detection.ipynb.ipynb` | Graph Transformer Network |

### ROC-AUC and AUPRC Notebook

`ROC AUC calculation.ipynb` is a standalone post-processing notebook. It does not retrain any model and does not depend on variables from the GNN notebooks. It reads the saved `predictions_test.csv` files produced by the classification experiments and uses the saved continuous Trojan probability `prob_trojan_1`.

| Cell | Purpose | Description |
|---:|---|---|
| Cell 1 | ROC-AUC calculation | Recursively finds saved test prediction files for the GNN experiment directories, identifies the netlist-held-out and resynthesis-held-out classification runs, and computes ROC-AUC from `y_true` and `prob_trojan_1`. |
| Cell 2 | AUPRC calculation | Uses the same saved prediction files and computes AUPRC from the continuous Trojan probability scores without retraining. |
| Cell 3 | Consolidated visualization | Generates the consolidated comparison plot for the resynthesis-held-out ROC-AUC and AUPRC values across all GNN backbones. |

## Experimental Protocols

### Netlist-Held-Out Classification

The split is performed by `benchmark_name`. All graphs derived from the same original benchmark circuit are assigned to the same train, validation, or test split. This evaluates generalization to unseen circuit identities.

### Resynthesis-Held-Out Classification

The split is performed by `task_name`. Training, validation, and test sets are separated by resynthesis transformation type. This evaluates generalization to unseen logic-preserving synthesis transformations.

### Circuit-Identity Retrieval

The query set contains resynthesized clean or Trojan-infected graphs. The gallery contains clean original implementations. A query is considered correctly retrieved when the top-ranked gallery graph has the same `benchmark_name`, i.e., the same host-circuit identity.

### Structural Similarity Baseline

A non-neural structural fingerprint is computed from graph-level statistics. Query and gallery fingerprints are compared using cosine similarity. This baseline tests whether retrieval performance can be explained by explicit graph statistics rather than learned GNN representations.

### Custom Resynthesis-Held-Out Retrieval

An additional held-out resynthesis split is used for retrieval to test whether conclusions remain stable under a different set of held-out transformations.

## Prerequisites

The code was developed for a Linux environment with Python, PyTorch, PyTorch Geometric, Yosys, and ABC/Yosys-ABC.

Recommended software stack:

```text
Python >= 3.10
PyTorch
PyTorch Geometric
NumPy
pandas
scikit-learn
matplotlib
tqdm
networkx
Yosys
ABC or Yosys-ABC
Jupyter Notebook / JupyterLab
```

A typical conda-style setup is:

```bash
conda create -n gnn_circuits python=3.10
conda activate gnn_circuits

pip install numpy pandas scikit-learn matplotlib tqdm networkx
pip install torch
pip install torch-geometric
pip install jupyter
```

Install Yosys and ABC/Yosys-ABC according to your system configuration.

Before running the notebooks, check and update path variables such as:

```text
PROJECT_ROOT
YOSYS_BIN
GRAPH_ROOT
EXPERIMENT_ROOT
```

## How to Run

Run the notebooks from the repository root in the following order.

### Step 1: Normalize Clean Netlists

Open and run:

```text
normalization_to_netlists.ipynb
```

Input:

```text
verilog_benchmark_circuits/
```

Output:

```text
normalized_clean_netlists/
```

### Step 2: Inject Trojan Templates

Open and run:

```text
trojan injection.ipynb
```

Input:

```text
normalized_clean_netlists/
```

Output:

```text
trojan_injected_netlists/
```

### Step 3: Apply Logic-Preserving Resynthesis

Open and run:

```text
Resynthesis_trojan_injected_netlists.ipynb
```

Inputs:

```text
normalized_clean_netlists/
trojan_injected_netlists/
```

Output:

```text
resynthesized_netlists/
```

### Step 4: Convert Netlists to Graphs

Open and run:

```text
netlist_to_graph_parsing.ipynb
```

Input:

```text
resynthesized_netlists/
```

Output:

```text
graph_dataset/
├── graphs_pt/
└── metadata/
    ├── graph_dataset_index.csv
    ├── feature_schema.json
    ├── build_config.json
    └── build_summary.csv
```

### Step 5: Run GNN Experiments

Open a GNN notebook and execute its four experiment cells in order. For example:

```text
GCN_train_eval_Trojan_detection.ipynb
GraphSAGE_train_eval_Trojan_detection.ipynb.ipynb
GIN_train_eval_Trojan_detection.ipynb.ipynb
GAT_train_eval_Trojan_detection.ipynb.ipynb
MPNN_train_eval_Trojan_detection.ipynb.ipynb
APPNP_train_eval_Trojan_detection.ipynb.ipynb
g-u-net_train_eval_Trojan_detection.ipynb.ipynb
HetGNN_train_eval_Trojan_detection.ipynb.ipynb
SGNN_train_eval_Trojan_detection.ipynb.ipynb
GTN_train_eval_Trojan_detection.ipynb.ipynb
```

Each GNN notebook produces classification and retrieval outputs under its corresponding experiment folder.

### Step 6: Compute ROC-AUC and AUPRC

After the GNN classification outputs have been generated, open:

```text
ROC AUC calculation.ipynb
```

Run its cells in order:

1. Cell 1 computes ROC-AUC for the saved classification test predictions.
2. Cell 2 computes AUPRC for the same saved predictions.
3. Cell 3 generates the consolidated resynthesis-held-out comparison plot.

The notebook uses the saved fields:

```text
y_true
y_pred
prob_trojan_1
```

ROC-AUC and AUPRC are computed from `y_true` and the continuous `prob_trojan_1` values; hard predictions are not used for these threshold-independent metrics.

## Output Artifacts

Each classification experiment typically saves:

```text
runs/<run_name>/
├── best_<model>_model.pt
├── final_<model>_model.pt
├── training_history.csv
├── metrics_summary.json
├── predictions_train.csv
├── predictions_val.csv
└── predictions_test.csv
```

The test prediction file contains the information needed for threshold-independent metrics, including the ground-truth label and saved Trojan probability:

```text
y_true
y_pred
prob_trojan_1
```

Each retrieval experiment typically saves:

```text
retrieval_<model>_vs_structural/
├── retrieval_summary.csv
├── retrieval_summary.json
├── query_index.csv
├── gallery_index.csv
├── query_ranks_<method>.csv
├── similarity_<method>.npy
└── retrieval_<model>_best.pt
```

Custom resynthesis retrieval experiments save analogous files under model-specific custom retrieval folders.

## Reproducibility Notes

All experiments use fixed random seed `42` where applicable. Feature normalization statistics are computed from the training split only to avoid leakage. Netlist-held-out splits are performed by `benchmark_name`, while resynthesis-held-out splits are performed by `task_name`.

Classification uses class-weighted cross-entropy with weights computed from the training split. No balanced sampling or post-hoc threshold tuning is used.

Large resynthesized EPFL graphs can stress CPU and memory resources. The GNN implementations therefore use memory-safe settings such as small batch sizes, cached graph loading, chunked edge processing, explicit garbage collection, and CPU thread caps where needed.

## Main Results Produced by the Repository

The notebooks generate results for:

- Trojan classification under netlist-held-out splits.
- Trojan classification under resynthesis-held-out splits.
- Majority-class baseline analysis and confusion matrices.
- Balanced classification metrics including clean recall, balanced accuracy, and macro-F1.
- Threshold-independent classification analysis using ROC-AUC and AUPRC.
- Circuit-identity retrieval using learned GNN representations.
- Circuit-identity retrieval using structural fingerprints.
- Custom resynthesis-held-out retrieval.
- Learned-versus-structural retrieval difference plots.
- Per-model comparisons across GCN, GraphSAGE, GIN, GAT, MPNN, APPNP, Graph U-Net, HetGNN, SGNN, and GTN.

## Citation

If you use this repository, please cite the associated LPRT-GNN paper and repository release.

```bibtex
@misc{Trojan_retrieval,
  title        = {Trojan Resynthesis Retrieval},
  howpublished = {\url{https://anonymous.4open.science/r/Trojan-resynthesis-retrieval-DDFE/README.md}},
  year         = {2026}
}
```
