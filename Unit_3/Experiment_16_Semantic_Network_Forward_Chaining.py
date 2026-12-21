"""
Experiment 16: Semantic Network and Forward Chaining
Name        : Arif Ansari
Roll Number : Ru-26-02883

Represent knowledge using a Semantic Network (a dictionary of
object -> relation -> value) and infer new facts using Forward Chaining.
"""

# Knowledge representation: semantic network
semantic_network = {
    "Dog": {
        "is_a": "Animal",
        "has": "Tail",
        "can": "Bark",
    },
    "Cat": {
        "is_a": "Animal",
        "has": "Tail",
        "can": "Meow",
    },
    "Animal": {
        "needs": "Food",
        "can": "Move",
    },
}


def network_to_facts(network):
    """Convert the nested semantic network into (object, relation, value) facts."""
    facts = set()
    for obj, relations in network.items():
        for relation, value in relations.items():
            facts.add((obj, relation, value))
    return facts


# Forward-chaining rules: IF ... THEN ...
def rule_inherit_relation(facts):
    """IF X is_a Y AND Y has/can/needs Z THEN X has/can/needs Z."""
    new_facts = set()
    for x, relation, y in facts:
        if relation == "is_a":
            for y2, parent_relation, z in facts:
                if y2 == y and parent_relation in ("has", "can", "needs"):
                    new_facts.add((x, parent_relation, z))
    return new_facts


def rule_transitive_is_a(facts):
    """IF X is_a Y AND Y is_a Z THEN X is_a Z."""
    new_facts = set()
    for x, relation, y in facts:
        if relation == "is_a":
            for y2, relation2, z in facts:
                if y2 == y and relation2 == "is_a":
                    new_facts.add((x, "is_a", z))
    return new_facts


RULES = [
    ("IF X is_a Y AND Y rel Z THEN X rel Z (rel in has/can/needs)", rule_inherit_relation),
    ("IF X is_a Y AND Y is_a Z THEN X is_a Z", rule_transitive_is_a),
]


def forward_chaining(facts, rules):
    """Apply rules repeatedly until no new facts can be inferred."""
    facts = set(facts)
    rounds = 0
    changed = True
    while changed:
        changed = False
        for _, rule in rules:
            for fact in rule(facts):
                if fact not in facts:
                    facts.add(fact)
                    changed = True
        if changed:
            rounds += 1
    return facts, rounds


def main():
    print("Experiment 16: Semantic Network and Forward Chaining")
    print("\n--- Semantic Network (original facts) ---")
    for obj, relations in semantic_network.items():
        for relation, value in relations.items():
            print(f"{obj} ---- {relation} ----> {value}")

    initial_facts = network_to_facts(semantic_network)

    print("\n--- Forward Chaining Rules ---")
    for description, _ in RULES:
        print(" ", description)

    facts, rounds = forward_chaining(initial_facts, RULES)
    new_facts = sorted(facts - initial_facts)

    print(f"\nForward chaining finished after {rounds} round(s).")
    print("New facts inferred:")
    if new_facts:
        for obj, relation, value in new_facts:
            print(f"  {obj} ---- {relation} ----> {value}")
    else:
        print("  None")


if __name__ == "__main__":
    main()
