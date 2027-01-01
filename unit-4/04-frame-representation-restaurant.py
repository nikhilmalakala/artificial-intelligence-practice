"""
Artificial Intelligence Practice - UNIT IV, Practice 4
Aim: Create a frame based representation for a simple domain
     (restaurant). Define frame templates for menu items,
     customers and orders, with slots for price, ingredients
     and customer preferences.
Author: Nikhil Malakala, CSE, Aditya University
Run: python3 04-frame-representation-restaurant.py

A frame is a data structure for a stereotyped situation:
  - Frame  = a concept (MenuItem, Customer, Order)
  - Slots  = attributes of the concept (name, price, ...)
  - Facets = value / default value / allowed values of a slot
Frames support inheritance: a specific frame (instance) inherits
slot defaults from its template (class frame) and fills its own.
"""


class Frame:
    """A frame with named slots; instances inherit from a template."""

    def __init__(self, frame_name, template=None, **slots):
        self.name = frame_name
        self.template = template          # parent frame (inheritance)
        self.slots = dict(slots)          # slot -> value (facet)

    def get(self, slot):
        """Slot value: own value if present, else inherited default."""
        if slot in self.slots:
            return self.slots[slot]
        if self.template is not None:
            return self.template.get(slot)
        return None

    def set(self, slot, value):
        self.slots[slot] = value

    def describe(self):
        print(f"\nFrame: {self.name}" +
              (f"  (instance of {self.template.name})" if self.template else ""))
        # Show inherited slots first, then own slots
        shown = {}
        if self.template is not None:
            shown.update(self.template.slots)
        shown.update(self.slots)
        for slot, value in shown.items():
            source = "own" if slot in self.slots else "inherited"
            if isinstance(value, Frame):
                value = value.name
            elif isinstance(value, list) and value and isinstance(value[0], Frame):
                value = [item.name for item in value]
            print(f"  {slot:<18} = {value}   [{source}]")


# ---------------- Frame templates (class frames) ----------------

menu_item_template = Frame(
    "MenuItem",
    name="unnamed dish",
    category="main course",
    price=0,                    # in rupees
    ingredients=[],
    is_vegetarian=True,
    spice_level="medium",
    preparation_time="20 minutes",
)

customer_template = Frame(
    "Customer",
    name="guest",
    phone="not given",
    preference="vegetarian",    # customer preference slot
    spice_preference="medium",
    table_number=None,
)

order_template = Frame(
    "Order",
    customer=None,
    items=[],                   # list of MenuItem frames
    status="placed",            # placed -> preparing -> served -> paid
    total=0,
)

# ---------------- Menu item instances ----------------

biryani = Frame("Chicken Biryani", menu_item_template,
                name="Chicken Biryani", price=249,
                ingredients=["rice", "chicken", "spices", "onion"],
                is_vegetarian=False, spice_level="hot")

paneer = Frame("Paneer Butter Masala", menu_item_template,
               name="Paneer Butter Masala", price=199,
               ingredients=["paneer", "tomato", "butter", "cream"])

dosa = Frame("Masala Dosa", menu_item_template,
             name="Masala Dosa", category="breakfast", price=99,
             ingredients=["rice batter", "potato", "mustard seeds"],
             spice_level="mild", preparation_time="10 minutes")

# ---------------- Customer and order instances ----------------

nikhil = Frame("Nikhil", customer_template,
               name="Nikhil Malakala", preference="non-vegetarian",
               spice_preference="hot", table_number=5)

order1 = Frame("Order-101", order_template,
               customer=nikhil, items=[biryani, dosa])


def bill(order):
    """Compute the bill from the price slots of ordered items."""
    total = sum(item.get("price") for item in order.get("items"))
    order.set("total", total)
    return total


def recommend(customer, menu):
    """Recommend dishes matching the customer's preference slot."""
    wants_veg = customer.get("preference") == "vegetarian"
    return [item.get("name") for item in menu
            if item.get("is_vegetarian") == wants_veg
            or not wants_veg]


if __name__ == "__main__":
    print("=== Frame templates ===")
    menu_item_template.describe()
    customer_template.describe()
    order_template.describe()

    print("\n=== Menu item frames ===")
    for dish in (biryani, paneer, dosa):
        dish.describe()

    print("\n=== Customer and order frames ===")
    nikhil.describe()
    order1.describe()

    print(f"\nBill for {order1.name}: Rs. {bill(order1)} "
          f"({', '.join(i.get('name') for i in order1.get('items'))})")
    print(f"Recommendations for {nikhil.get('name')} "
          f"({nikhil.get('preference')}): "
          f"{recommend(nikhil, [biryani, paneer, dosa])}")
