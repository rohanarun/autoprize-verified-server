namespace Autoprize

def PWgCookieMac13SlotStart (idx : Nat) : Nat := idx * 16

def Statement : Prop :=
  ∀ i j : Nat, i < j → PWgCookieMac13SlotStart i + 16 ≤ PWgCookieMac13SlotStart j

end Autoprize
