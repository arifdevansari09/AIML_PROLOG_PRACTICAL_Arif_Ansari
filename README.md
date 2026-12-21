# Artificial Intelligence & Machine Learning (Prolog) Practical

**Name:** Arif Ansari  
**Roll Number:** Ru-26-02883

This repository contains the AIML / Prolog practical experiments, organised unit-wise.
Each program starts with a header containing the experiment title, student name, and roll number.

- **Unit 1 and Unit 2 (Prolog experiments 1-11)** are written for **SWI-Prolog**. They can be run
  locally with SWI-Prolog or online at [SWISH](https://swish.swi-prolog.org/).
- **Unit 3 (Python experiments 13-18)** uses only the Python standard library.
- **Unit 1:** Experiments 1-6
- **Unit 2:** Experiments 7-11 (Experiment 12 was not present in the source repository)
- **Unit 3:** Experiments 13-18

## Experiments

| Unit | Experiment | Title | Language | Source file | Sample output |
|:---:|:---:|---|---|---|---|
| Unit 1 | 1 | Knowledge Base of Facts in Prolog | Prolog | `Unit_1/Experiment_01_Knowledge_Base_of_Facts.pl` | `Unit_1/sample_output_01.txt` |
| Unit 1 | 2 | Basic Arithmetic Operations (Program 1) | Prolog | `Unit_1/Experiment_02_Basic_Arithmetic_Operations.pl` | `Unit_1/sample_output_02.txt` |
| Unit 1 | 3 | List Manipulation in Prolog | Prolog | `Unit_1/Experiment_03_List_Manipulation.pl` | `Unit_1/sample_output_03.txt` |
| Unit 1 | 4 | Develop a Timetable Database in Prolog and Answer Queries | Prolog | `Unit_1/Experiment_04_Timetable_Database.pl` | `Unit_1/sample_output_04.txt` |
| Unit 1 | 5 | Student Performance Analysis | Prolog | `Unit_1/Experiment_05_Student_Performance_Analysis.pl` | `Unit_1/sample_output_05.txt` |
| Unit 1 | 6 | Graph Traversal using Breadth-First Search (BFS) in Prolog to find the Shortest Path between two nodes | Prolog | `Unit_1/Experiment_06_BFS_Shortest_Path.pl` | `Unit_1/sample_output_06.txt` |
| Unit 2 | 7 | Best First Search in Prolog | Prolog | `Unit_2/Experiment_07_Best_First_Search.pl` | `Unit_2/sample_output_07.txt` |
| Unit 2 | 8 | Depth First Search (DFS) in Prolog | Prolog | `Unit_2/Experiment_08_DFS.pl` | `Unit_2/sample_output_08.txt` |
| Unit 2 | 9 | Implement the Hill Climbing Algorithm to find the Optimum Solution for a Numerical Optimization Problem | Prolog | `Unit_2/Experiment_09_Hill_Climbing.pl` | `Unit_2/sample_output_09.txt` |
| Unit 2 | 10 | Implement Simulated Annealing in Prolog and Compare its Ability to Escape Local Optima against Plain Hill Climbing | Prolog | `Unit_2/Experiment_10_Simulated_Annealing.pl` | `Unit_2/sample_output_10.txt` |
| Unit 2 | 11 | Represent the Map-Coloring Problem in Prolog as a CSP and Solve it using Backtracking Search | Prolog | `Unit_2/Experiment_11_Map_Coloring_CSP.pl` | `Unit_2/sample_output_11.txt` |
| Unit 3 | 13 | Blocks World Problem using STRIPS | Python | `Unit_3/Experiment_13_Blocks_World_STRIPS.py` | `Unit_3/sample_output_13.txt` |
| Unit 3 | 14 | University Course Advisory System | Python | `Unit_3/Experiment_14_University_Course_Advisory_System.py` | `Unit_3/sample_output_14.txt` |
| Unit 3 | 15 | Unification and Resolution | Python | `Unit_3/Experiment_15_Unification_and_Resolution.py` | `Unit_3/sample_output_15.txt` |
| Unit 3 | 16 | Represent Knowledge using a Semantic Network and Infer New Facts using Forward Chaining | Python | `Unit_3/Experiment_16_Semantic_Network_Forward_Chaining.py` | `Unit_3/sample_output_16.txt` |
| Unit 3 | 17 | Legal Eligibility Checker using Rule-Based Reasoning | Python | `Unit_3/Experiment_17_Legal_Eligibility_Checker.py` | `Unit_3/sample_output_17.txt` |
| Unit 3 | 18 | Rule-Based Expert System for Fault Diagnosis (Car Trouble) using IF-THEN Production Rules | Python | `Unit_3/Experiment_18_Car_Fault_Diagnosis_Expert_System.py` | `Unit_3/sample_output_18.txt` |

> **Note:** Experiment 12 was not present in the source repository, so it is not included.

## Repository Structure

```text
AIML_PROLOG_PRACTICAL_Arif_Ansari/
|-- README.md
|-- Unit_1/
|   |-- Experiment_01_Knowledge_Base_of_Facts.pl
|   |-- Experiment_02_Basic_Arithmetic_Operations.pl
|   |-- Experiment_03_List_Manipulation.pl
|   |-- Experiment_04_Timetable_Database.pl
|   |-- Experiment_05_Student_Performance_Analysis.pl
|   |-- Experiment_06_BFS_Shortest_Path.pl
|   `-- sample_output_01.txt ... sample_output_06.txt
|-- Unit_2/
|   |-- Experiment_07_Best_First_Search.pl
|   |-- Experiment_08_DFS.pl
|   |-- Experiment_09_Hill_Climbing.pl
|   |-- Experiment_10_Simulated_Annealing.pl
|   |-- Experiment_11_Map_Coloring_CSP.pl
|   `-- sample_output_07.txt ... sample_output_11.txt
`-- Unit_3/
    |-- Experiment_13_Blocks_World_STRIPS.py
    |-- Experiment_14_University_Course_Advisory_System.py
    |-- Experiment_15_Unification_and_Resolution.py
    |-- Experiment_16_Semantic_Network_Forward_Chaining.py
    |-- Experiment_17_Legal_Eligibility_Checker.py
    |-- Experiment_18_Car_Fault_Diagnosis_Expert_System.py
    `-- sample_output_13.txt ... sample_output_18.txt
```

## Requirements

- **SWI-Prolog** (tested with SWI-Prolog 11.0.3) or an online SWI-Prolog environment such as [SWISH](https://swish.swi-prolog.org/)
- **Python 3.10 or newer** (tested with Python 3.14); no third-party packages are needed

## How to Run

### Prolog experiments (Unit 1 and Unit 2)

Run any Prolog file from the repository root with SWI-Prolog:

```bash
swipl -q -s Unit_1/Experiment_01_Knowledge_Base_of_Facts.pl -t halt
swipl -q -s Unit_1/Experiment_06_BFS_Shortest_Path.pl -t halt
swipl -q -s Unit_2/Experiment_09_Hill_Climbing.pl -t halt
swipl -q -s Unit_2/Experiment_10_Simulated_Annealing.pl -t halt
swipl -q -s Unit_2/Experiment_11_Map_Coloring_CSP.pl -t halt
```

Each file calls `main` automatically on load. You can also open a file in SWISH or SWI-Prolog
and call its predicates directly, for example:

```prolog
?- likes(ravi, X).
?- classmates(ravi, X).
?- map(A, B, C, D).
?- hill_climb(a).
?- simulated_annealing(a, 10.0, 0.9, 0.01).
```

### Python experiments (Unit 3)

```bash
python Unit_3/Experiment_13_Blocks_World_STRIPS.py

python Unit_3/Experiment_14_University_Course_Advisory_System.py
python Unit_3/Experiment_14_University_Course_Advisory_System.py --demo

python Unit_3/Experiment_15_Unification_and_Resolution.py
python Unit_3/Experiment_16_Semantic_Network_Forward_Chaining.py

python Unit_3/Experiment_17_Legal_Eligibility_Checker.py
python Unit_3/Experiment_17_Legal_Eligibility_Checker.py --demo

python Unit_3/Experiment_18_Car_Fault_Diagnosis_Expert_System.py
python Unit_3/Experiment_18_Car_Fault_Diagnosis_Expert_System.py --demo
```

Experiments 14, 17, and 18 are interactive by default. Pass `--demo` to run their built-in
sample cases non-interactively. All other scripts produce their output directly.

## Sample Outputs

The recorded output of every program is included next to it as `sample_output_XX.txt`
(for example `Unit_1/sample_output_01.txt` and `Unit_3/sample_output_16.txt`).

## Notes

- **Student:** Arif Ansari
- **Roll Number:** Ru-26-02883
- **GitHub repository:** `AIML_PROLOG_PRACTICAL_Arif_Ansari`
- **Unit grouping:** Unit 1 = Experiments 1-6; Unit 2 = Experiments 7-11;
  Unit 3 = Experiments 13-18.
- Experiment 7 had no title in the source file; based on its implementation it is titled
  **Best First Search in Prolog**.
- Experiment 15 was supplied without a file extension in the source repository and is included
  here as a Python file.
- A few source programs were incomplete (Experiments 4, 5, and 16) or used Turbo Prolog syntax
  (Experiments 2 and 6). They were cleaned up and completed so that every program runs on
  SWI-Prolog / Python.
- The sample outputs were generated by running every file with SWI-Prolog 11.0.3 and Python 3.14.
