"""
Experiment 15: Unification and Resolution
Name        : Arif Ansari
Roll Number : Ru-26-02883

Example: prove that "Ram is Mortal" using unification and resolution.
"""


def main():
    # Step 1: Knowledge Base (clauses in clause form)
    # C1: NOT Human(x) OR Mortal(x)
    # C2: Human(Ram)
    C1 = ["NOT Human(x)", "Mortal(x)"]
    C2 = ["Human(Ram)"]
    Goal = "Mortal(Ram)"

    print("Knowledge Base:")
    print("C1:", C1)
    print("C2:", C2)
    print("Goal:", Goal)

    # Step 2: Unification
    print("\n--- Unification ---")

    substitution = {"x": "Ram"}
    print("Substitution:", substitution)

    # Apply substitution in C1
    C1_new = ["NOT Human(Ram)", "Mortal(Ram)"]
    print("After Unification:", C1_new)

    # Step 3: Resolution
    print("\n--- Resolution ---")

    # Resolve NOT Human(Ram) with Human(Ram)
    print("C1:", C1_new)
    print("C2:", C2)

    result = ["Mortal(Ram)"]
    print("After First Resolution:", result)

    # Resolve Mortal(Ram) with NOT Mortal(Ram)
    negated_goal = "NOT Mortal(Ram)"

    print("\nNegated Goal:", negated_goal)

    # Final Resolution
    if result[0] == "Mortal(Ram)" and negated_goal == "NOT Mortal(Ram)":
        print("After Second Resolution: Empty Clause (NIL)")
        print("\nRam is Mortal is PROVED!")


if __name__ == "__main__":
    main()
