# Artificial Intelligence & Machine Learning (Prolog) Practical

**Name:** Arif Ansari  
**Roll Number:** Ru-26-02883

This repository contains the AIML / Prolog practical experiments.
The code is kept as provided in the source repository, with only the student details header
added at the top of each file. All files are placed directly at the repository root.

- **Prolog experiments (1-11)**
- **Python experiments (13-18)**
- **Unit 1:** Experiments 1-6
- **Unit 2:** Experiments 7-11 (Experiment 12 was not present in the source repository)
- **Unit 3:** Experiments 13-18

## Experiments

| Unit | Experiment | Title | Language | File |
|:---:|:---:|---|---|---|
| Unit 1 | 1 | Knowledge Base of Facts in Prolog | Prolog | `Experiment_01_Knowledge_Base_of_Facts.pl` |
| Unit 1 | 2 | Basic Arithmetic Operations (Program 1) | Prolog | `Experiment_02_Basic_Arithmetic_Operations.pl` |
| Unit 1 | 3 | List Manipulation in Prolog | Prolog | `Experiment_03_List_Manipulation.pl` |
| Unit 1 | 4 | Develop a Timetable Database in Prolog and Answer Queries | Prolog | `Experiment_04_Timetable_Database.pl` |
| Unit 1 | 5 | Student Performance Analysis | Prolog | `Experiment_05_Student_Performance_Analysis.pl` |
| Unit 1 | 6 | Graph Traversal using Breadth-First Search (BFS) in Prolog to find the Shortest Path between two nodes | Prolog | `Experiment_06_BFS_Shortest_Path.pl` |
| Unit 2 | 7 | Best First Search in Prolog | Prolog | `Experiment_07_Best_First_Search.pl` |
| Unit 2 | 8 | Depth First Search (DFS) in Prolog | Prolog | `Experiment_08_DFS.pl` |
| Unit 2 | 9 | Implement the Hill Climbing Algorithm to find the Optimum Solution for a Numerical Optimization Problem | Prolog | `Experiment_09_Hill_Climbing.pl` |
| Unit 2 | 10 | Implement Simulated Annealing in Prolog and Compare its Ability to Escape Local Optima against Plain Hill Climbing | Prolog | `Experiment_10_Simulated_Annealing.pl` |
| Unit 2 | 11 | Represent the Map-Coloring Problem in Prolog as a CSP and Solve it using Backtracking Search | Prolog | `Experiment_11_Map_Coloring_CSP.pl` |
| Unit 3 | 13 | Blocks World Problem using STRIPS | Python | `Experiment_13_Blocks_World_STRIPS.py` |
| Unit 3 | 14 | University Course Advisory System | Python | `Experiment_14_University_Course_Advisory_System.py` |
| Unit 3 | 15 | Unification and Resolution | Python | `Experiment_15_Unification_and_Resolution.py` |
| Unit 3 | 16 | Represent Knowledge using a Semantic Network and Infer New Facts using Forward Chaining | Python | `Experiment_16_Semantic_Network_Forward_Chaining.py` |
| Unit 3 | 17 | Legal Eligibility Checker using Rule-Based Reasoning | Python | `Experiment_17_Legal_Eligibility_Checker.py` |
| Unit 3 | 18 | Rule-Based Expert System for Fault Diagnosis (Car Trouble) using IF-THEN Production Rules | Python | `Experiment_18_Car_Fault_Diagnosis_Expert_System.py` |

> **Note:** Experiment 12 was not present in the source repository, so it is not included.

## Repository Structure

```text
AIML_PROLOG_PRACTICAL_Arif_Ansari/
|-- README.md
|-- Experiment_01_Knowledge_Base_of_Facts.pl
|-- Experiment_02_Basic_Arithmetic_Operations.pl
|-- Experiment_03_List_Manipulation.pl
|-- Experiment_04_Timetable_Database.pl
|-- Experiment_05_Student_Performance_Analysis.pl
|-- Experiment_06_BFS_Shortest_Path.pl
|-- Experiment_07_Best_First_Search.pl
|-- Experiment_08_DFS.pl
|-- Experiment_09_Hill_Climbing.pl
|-- Experiment_10_Simulated_Annealing.pl
|-- Experiment_11_Map_Coloring_CSP.pl
|-- Experiment_13_Blocks_World_STRIPS.py
|-- Experiment_14_University_Course_Advisory_System.py
|-- Experiment_15_Unification_and_Resolution.py
|-- Experiment_16_Semantic_Network_Forward_Chaining.py
|-- Experiment_17_Legal_Eligibility_Checker.py
`-- Experiment_18_Car_Fault_Diagnosis_Expert_System.py
```

## Requirements

- A **Prolog** environment (most files use standard Prolog / SWI-Prolog syntax; Experiments 2 and 6 use Turbo Prolog syntax)
- **Python 3** for the Python experiments; no third-party packages are needed

## How to Run

### Prolog experiments

Open any `.pl` file in your Prolog environment (for example SWI-Prolog) and run its queries:

```bash
swipl Experiment_01_Knowledge_Base_of_Facts.pl
swipl Experiment_03_List_Manipulation.pl
swipl Experiment_08_DFS.pl
swipl Experiment_09_Hill_Climbing.pl
swipl Experiment_10_Simulated_Annealing.pl
swipl Experiment_11_Map_Coloring_CSP.pl
```

### Python experiments

```bash
python Experiment_13_Blocks_World_STRIPS.py
python Experiment_14_University_Course_Advisory_System.py
python Experiment_15_Unification_and_Resolution.py
python Experiment_16_Semantic_Network_Forward_Chaining.py
python Experiment_17_Legal_Eligibility_Checker.py
python Experiment_18_Car_Fault_Diagnosis_Expert_System.py
```

Experiments 14, 17, and 18 ask for input from the keyboard when run.

## Notes

- **Student:** Arif Ansari
- **Roll Number:** Ru-26-02883
- **GitHub repository:** `AIML_PROLOG_PRACTICAL_Arif_Ansari`
- **Unit grouping:** Unit 1 = Experiments 1-6; Unit 2 = Experiments 7-11;
  Unit 3 = Experiments 13-18.
- The code is kept the same as the source repository; only the Name / Roll Number header was
  added at the top of each file. File names were normalised (extra characters removed), and the
  four files without an extension in the source (Experiments 15, 16, 17, 18) are included with
  a `.py` extension.
- Some programs in the source repository are partial or use Turbo Prolog syntax
  (Experiments 2 and 6 use Turbo Prolog; Experiments 4, 5, and 16 contain partial code), so they
  may need environment-specific adjustments to run.
- Experiment 7 had no title in the source file; based on its implementation it is titled
  **Best First Search in Prolog**.
