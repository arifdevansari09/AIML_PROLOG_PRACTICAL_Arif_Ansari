"""
Experiment 13: Blocks World Problem using STRIPS
Name        : Arif Ansari
Roll Number : Ru-26-02883

Goal state: ON(C,TABLE), ON(B,C), ON(A,B), HAND_EMPTY, CLEAR(A)
Each action is described by its preconditions and its STRIPS
delete list and add list.
"""

# Initial state represented as a set of STRIPS predicates.
state = {
    "ON(B,TABLE)",
    "ON(A,TABLE)",
    "ON(C,A)",
    "HAND_EMPTY",
    "CLEAR(C)",
    "CLEAR(B)",
}


def move_C_to_table():
    """Move block C from block A to the table."""
    if "ON(C,A)" in state and "CLEAR(C)" in state:
        # Delete list
        state.discard("ON(C,A)")
        state.discard("CLEAR(A)")

        # Add list
        state.add("ON(C,TABLE)")
        state.add("CLEAR(A)")
        print("Action: Move C to Table")


def move_B_on_C():
    """Move block B from the table onto block C."""
    if ("ON(B,TABLE)" in state and "CLEAR(B)" in state
            and "CLEAR(C)" in state and "HAND_EMPTY" in state):
        # Delete list
        state.discard("ON(B,TABLE)")
        state.discard("CLEAR(C)")

        # Add list
        state.add("ON(B,C)")
        state.add("CLEAR(B)")
        print("Action: Move B on C")


def move_A_on_B():
    """Move block A from the table onto block B."""
    if ("ON(A,TABLE)" in state and "CLEAR(A)" in state
            and "CLEAR(B)" in state and "HAND_EMPTY" in state):
        # Delete list
        state.discard("ON(A,TABLE)")
        state.discard("CLEAR(B)")

        # Add list
        state.add("ON(A,B)")
        state.add("CLEAR(A)")
        print("Action: Move A on B")


def main():
    print("Initial State:", sorted(state))

    move_C_to_table()
    move_B_on_C()
    move_A_on_B()

    goal = {
        "ON(C,TABLE)",
        "ON(B,C)",
        "ON(A,B)",
        "HAND_EMPTY",
        "CLEAR(A)",
    }

    print("\nFinal State:", sorted(state))
    print("Goal Achieved:", goal.issubset(state))


if __name__ == "__main__":
    main()
