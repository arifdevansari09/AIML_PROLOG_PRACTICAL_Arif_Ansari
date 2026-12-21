"""
Experiment 17: Legal Eligibility Checker
Name        : Arif Ansari
Roll Number : Ru-26-02883

Rule-based reasoning: determine voting, driving, or employment
eligibility from a person's age.
Run with --demo to see a sample non-interactive demonstration.
"""

import sys

VOTING_AGE = 18
DRIVING_AGE = 18
EMPLOYMENT_AGE = 18


def eligibility_rules(age):
    """Return (eligibility, eligible) pairs using rule-based reasoning."""
    return [
        ("Voting", age >= VOTING_AGE),
        ("Driving", age >= DRIVING_AGE),
        ("Employment", age >= EMPLOYMENT_AGE),
    ]


def show_result(age):
    for name, eligible in eligibility_rules(age):
        if eligible:
            print(f"Eligible for {name}")
        else:
            print(f"Not Eligible for {name}")


def interactive():
    age = int(input("Enter your age: "))
    show_result(age)


def demo():
    for age in (16, 18, 21):
        print(f"Age: {age}")
        show_result(age)
        print()


if __name__ == "__main__":
    if "--demo" in sys.argv:
        demo()
    else:
        interactive()
