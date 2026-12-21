"""
Experiment 14: University Course Advisory System
Name        : Arif Ansari
Roll Number : Ru-26-02883

Recommends an elective course based on the student's area of interest.
Run with --demo to see a sample non-interactive demonstration.
"""

import sys

MENU = [
    ("Artificial Intelligence", "Machine Learning"),
    ("Data Analysis", "Data Science"),
    ("Cyber Security", "Network Security"),
    ("Web Development", "Full Stack Development"),
]


def show_menu():
    print("Welcome to Course Advisory System")
    print("Choose your interest:")
    for number, (interest, _) in enumerate(MENU, start=1):
        print(f"{number}. {interest}")


def recommend(interest):
    """Return the recommended elective for the given interest, or None."""
    choice = interest.strip().lower()
    for number, (name, elective) in enumerate(MENU, start=1):
        if choice in (str(number), name.lower()):
            return elective
    return None


def show_recommendation(interest):
    recommendation = recommend(interest)
    if recommendation:
        print(f"Recommended Elective: {recommendation}")
    else:
        print("Sorry, no course recommendation available.")


def interactive():
    show_menu()
    interest = input("Enter your interest: ")
    show_recommendation(interest)


def demo():
    show_menu()
    for interest in ("1", "Artificial Intelligence", "Data Analysis",
                     "Cyber Security", "Web Development", "5"):
        print(f"\nEnter your interest: {interest}")
        show_recommendation(interest)


if __name__ == "__main__":
    if "--demo" in sys.argv:
        demo()
    else:
        interactive()
