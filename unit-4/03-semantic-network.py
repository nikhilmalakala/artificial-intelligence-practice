"""
Artificial Intelligence Practice - UNIT IV, Practice 3
Aim: Design a semantic network to represent knowledge about a
     specific domain (animals); experiment with node types,
     relationships and attributes. Implement in Python.
Author: Nikhil Malakala, CSE, Aditya University
Run: python3 03-semantic-network.py

A semantic network represents knowledge as a graph:
  - Nodes  = concepts / objects (Animal, Mammal, Dog, ...)
  - Arcs   = relationships (is-a, has-a, can, eats, ...)
Inheritance: a node inherits attributes of its parent (is-a) nodes,
e.g. a Dog breathes because Animal breathes.
"""

# Node types: "class" (general concept) and "instance" (specific object)
# Each node: type, attributes dict, relationships list of (relation, node)
NETWORK = {
    "Animal": {
        "type": "class",
        "attributes": {"breathes": True, "alive": True},
        "relations": [("can", "move")],
    },
    "Mammal": {
        "type": "class",
        "attributes": {"warm_blooded": True, "has_fur": True},
        "relations": [("is-a", "Animal"), ("feeds_young_with", "milk")],
    },
    "Bird": {
        "type": "class",
        "attributes": {"has_feathers": True, "lays_eggs": True},
        "relations": [("is-a", "Animal"), ("can", "fly")],
    },
    "Dog": {
        "type": "class",
        "attributes": {"legs": 4, "sound": "bark"},
        "relations": [("is-a", "Mammal"), ("eats", "meat"),
                      ("known_as", "man's best friend")],
    },
    "Cat": {
        "type": "class",
        "attributes": {"legs": 4, "sound": "meow"},
        "relations": [("is-a", "Mammal"), ("eats", "fish"),
                      ("can", "climb trees")],
    },
    "Eagle": {
        "type": "class",
        "attributes": {"legs": 2, "vision": "very sharp"},
        "relations": [("is-a", "Bird"), ("eats", "small animals")],
    },
    "Penguin": {
        "type": "class",
        "attributes": {"legs": 2, "can_fly": False},
        "relations": [("is-a", "Bird"), ("can", "swim"),
                      ("lives_in", "Antarctica")],
    },
    # Instances (specific objects)
    "Tommy": {
        "type": "instance",
        "attributes": {"age": 3, "colour": "brown"},
        "relations": [("is-a", "Dog"), ("owned_by", "Nikhil")],
    },
    "Mithu": {
        "type": "instance",
        "attributes": {"age": 1, "colour": "green"},
        "relations": [("is-a", "Bird")],
    },
}


def parents(node):
    """Direct is-a parents of a node."""
    return [target for relation, target in NETWORK[node]["relations"]
            if relation == "is-a" and target in NETWORK]


def ancestors(node):
    """All ancestors through is-a links (inheritance chain)."""
    result = []
    for parent in parents(node):
        result.append(parent)
        result.extend(ancestors(parent))
    return result


def inherited_attributes(node):
    """Own attributes + attributes inherited from ancestors.
    A node's own attribute overrides an inherited one
    (e.g. Penguin can_fly=False overrides Bird's can-fly idea)."""
    attributes = {}
    for ancestor in reversed(ancestors(node)):
        attributes.update(NETWORK[ancestor]["attributes"])
    attributes.update(NETWORK[node]["attributes"])
    return attributes


def describe(node):
    info = NETWORK[node]
    print(f"\n{node}  ({info['type']})")
    chain = " -> ".join([node] + ancestors(node))
    print(f"  Inheritance chain : {chain}")
    print(f"  Attributes        : {inherited_attributes(node)}")
    others = [(r, t) for r, t in info["relations"] if r != "is-a"]
    if others:
        print("  Relationships     : " +
              ", ".join(f"{r} {t}" for r, t in others))


def query(node, attribute):
    """Answer a question using inheritance."""
    value = inherited_attributes(node).get(attribute, "unknown")
    print(f"Q: What is '{attribute}' of {node}?  A: {value}")


if __name__ == "__main__":
    print("=== Semantic Network: Animals ===")
    for node in NETWORK:
        describe(node)

    print("\n=== Queries (answered by inheritance) ===")
    query("Tommy", "warm_blooded")   # inherited Dog <- Mammal
    query("Tommy", "breathes")       # inherited Dog <- Mammal <- Animal
    query("Tommy", "sound")          # own class attribute of Dog
    query("Penguin", "has_feathers") # inherited from Bird
    query("Penguin", "can_fly")      # overridden: False
    query("Eagle", "lays_eggs")      # inherited from Bird
