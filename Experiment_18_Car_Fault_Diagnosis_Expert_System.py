"""
Experiment 18: Rule-Based Expert System for Fault Diagnosis (Car Trouble)
Name        : Arif Ansari
Roll Number : Ru-26-02883

Uses IF-THEN production rules to diagnose common car faults.
Run with --demo to see a sample non-interactive demonstration.
"""

import sys

QUESTIONS = [
    ("battery", "Is the battery working properly? (yes/no): "),
    ("fuel", "Is fuel available? (yes/no): "),
    ("engine", "Is the engine overheating? (yes/no): "),
    ("sound", "Is there an unusual noise? (yes/no): "),
    ("start", "Is the car starting? (yes/no): "),
]


def diagnose(answers):
    """Apply the IF-THEN production rules and return (problem, solution) or None."""
    # Rule 1
    if answers["battery"] == "no":
        return ("Battery is weak or dead.", "Charge or replace the battery.")

    # Rule 2
    elif answers["fuel"] == "no":
        return ("Fuel is empty.", "Refill the fuel tank.")

    # Rule 3
    elif answers["engine"] == "yes":
        return ("Engine overheating.", "Check coolant and radiator.")

    # Rule 4
    elif answers["sound"] == "yes":
        return ("Unusual engine noise.", "Check engine components.")

    # Rule 5
    elif answers["start"] == "no":
        return ("Starter motor problem.", "Check the starter motor.")

    return None


def show_diagnosis(answers):
    result = diagnose(answers)
    if result is None:
        print("No major car fault detected.")
    else:
        problem, solution = result
        print("Problem:", problem)
        print("Solution:", solution)


def interactive():
    print("===== CAR FAULT DIAGNOSIS EXPERT SYSTEM =====")
    answers = {}
    for key, question in QUESTIONS:
        answers[key] = input(question).strip().lower()

    print("\n===== DIAGNOSIS RESULT =====")
    show_diagnosis(answers)
    print("\nDiagnosis Completed.")


def demo():
    print("===== CAR FAULT DIAGNOSIS EXPERT SYSTEM =====")
    cases = [
        ("Battery is not working",
         {"battery": "no", "fuel": "yes", "engine": "no", "sound": "no", "start": "no"}),
        ("Engine is overheating",
         {"battery": "yes", "fuel": "yes", "engine": "yes", "sound": "no", "start": "yes"}),
        ("All checks normal",
         {"battery": "yes", "fuel": "yes", "engine": "no", "sound": "no", "start": "yes"}),
    ]

    for label, answers in cases:
        print(f"\n--- Case: {label} ---")
        for key, question in QUESTIONS:
            print(f"{question}{answers[key]}")
        print("\n===== DIAGNOSIS RESULT =====")
        show_diagnosis(answers)

    print("\nDiagnosis Completed.")


if __name__ == "__main__":
    if "--demo" in sys.argv:
        demo()
    else:
        interactive()
