"""
Artificial Intelligence Practice - UNIT V, Practice 3
Aim: Using PYTHON, develop an expert system to help users plan
     travel itineraries, including transportation, accommodation
     and activities. Utilize knowledge about travel destinations,
     transportation options and user preferences.
Author: Nikhil Malakala, CSE, Aditya University
Run: python3 03-travel-expert-system.py            (demo mode)
     python3 03-travel-expert-system.py --interactive

An expert system = Knowledge Base (facts + IF-THEN rules)
                 + Inference Engine (applies rules to user input)
                 + Explanation (shows which rules fired).
"""

import sys

# ---------------- Knowledge Base: facts ----------------
# destination: type, best season, famous activities, stay options
DESTINATIONS = {
    "Goa": {
        "type": "beach", "season": "winter",
        "activities": ["beach relaxation", "water sports", "night market"],
        "stay": {"budget": "hostel near Baga", "comfort": "beach resort",
                 "luxury": "5-star beach villa"},
    },
    "Manali": {
        "type": "hill station", "season": "summer",
        "activities": ["trekking", "river rafting", "snow point visit"],
        "stay": {"budget": "backpacker hostel", "comfort": "mountain-view hotel",
                 "luxury": "luxury cottage"},
    },
    "Jaipur": {
        "type": "heritage", "season": "winter",
        "activities": ["fort visits", "palace tour", "local bazaar shopping"],
        "stay": {"budget": "budget hotel", "comfort": "heritage haveli",
                 "luxury": "palace hotel"},
    },
    "Kerala Backwaters": {
        "type": "nature", "season": "winter",
        "activities": ["houseboat cruise", "ayurvedic spa", "village walk"],
        "stay": {"budget": "homestay", "comfort": "houseboat",
                 "luxury": "luxury houseboat"},
    },
    "Rishikesh": {
        "type": "adventure", "season": "summer",
        "activities": ["river rafting", "bungee jumping", "yoga session"],
        "stay": {"budget": "yoga hostel", "comfort": "riverside camp",
                 "luxury": "wellness resort"},
    },
}

# transport rules data: (mode, suitable up to km, approx cost per km in Rs.)
TRANSPORT = [
    ("bus", 300, 2),
    ("train", 1500, 3),
    ("flight", 100000, 8),
]

# ---------------- Inference Engine: IF-THEN rules ----------------

def recommend_destination(preference, season, fired_rules):
    """Rule: IF user likes X and season matches THEN recommend place."""
    for name, info in DESTINATIONS.items():
        if info["type"] == preference and info["season"] == season:
            fired_rules.append(
                f"IF preference={preference} AND season={season} "
                f"THEN destination = {name}")
            return name
    # Fallback rule: match preference only
    for name, info in DESTINATIONS.items():
        if info["type"] == preference:
            fired_rules.append(
                f"IF preference={preference} THEN destination = {name} "
                f"(best in {info['season']})")
            return name
    fired_rules.append("No exact rule matched -> default destination = Goa")
    return "Goa"


def recommend_transport(distance_km, budget_level, fired_rules):
    """Rules based on distance and budget."""
    if distance_km <= 300:
        mode, cost_per_km = "bus", 2
        fired_rules.append("IF distance <= 300 km THEN transport = bus")
    elif distance_km <= 1500 and budget_level != "luxury":
        mode, cost_per_km = "train", 3
        fired_rules.append("IF 300 < distance <= 1500 km THEN transport = train")
    else:
        mode, cost_per_km = "flight", 8
        fired_rules.append("IF distance > 1500 km OR luxury THEN transport = flight")
    return mode, distance_km * cost_per_km


def recommend_stay(destination, budget_level, fired_rules):
    stay = DESTINATIONS[destination]["stay"][budget_level]
    fired_rules.append(
        f"IF budget={budget_level} THEN stay at {destination} = {stay}")
    return stay


def plan_trip(preference, season, distance_km, budget_level, days):
    fired_rules = []
    destination = recommend_destination(preference, season, fired_rules)
    transport, transport_cost = recommend_transport(
        distance_km, budget_level, fired_rules)
    stay = recommend_stay(destination, budget_level, fired_rules)
    activities = DESTINATIONS[destination]["activities"]

    print("\n========== YOUR TRAVEL ITINERARY ==========")
    print(f"Destination     : {destination} "
          f"({DESTINATIONS[destination]['type']})")
    print(f"Transport       : {transport} "
          f"(approx. Rs. {transport_cost} one way)")
    print(f"Accommodation   : {stay} for {days} day(s)")
    print("Suggested plan  :")
    for day in range(1, days + 1):
        activity = activities[(day - 1) % len(activities)]
        print(f"  Day {day}: {activity}")
    print("\n--- Explanation: rules fired by the inference engine ---")
    for rule in fired_rules:
        print(" *", rule)
    print("===================================================")


def interactive():
    print("Travel Expert System")
    print("Preferences:", ", ".join(sorted({d['type'] for d in DESTINATIONS.values()})))
    preference = input("What type of place do you like? ").strip().lower()
    season = input("Season (summer/winter): ").strip().lower()
    distance = int(input("Distance from your city in km: "))
    budget = input("Budget (budget/comfort/luxury): ").strip().lower()
    days = int(input("Number of days: "))
    plan_trip(preference, season, distance, budget, days)


if __name__ == "__main__":
    if "--interactive" in sys.argv:
        interactive()
    else:
        # Demo user preferences
        print("Demo: beach lover, winter, 600 km away, comfort budget, 3 days")
        plan_trip(preference="beach", season="winter",
                  distance_km=600, budget_level="comfort", days=3)
        print("\nDemo: adventure lover, summer, 1200 km away, budget, 2 days")
        plan_trip(preference="adventure", season="summer",
                  distance_km=1200, budget_level="budget", days=2)
