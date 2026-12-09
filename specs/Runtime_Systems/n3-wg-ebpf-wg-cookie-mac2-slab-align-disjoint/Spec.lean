namespace Autoprize

def PWgCookieMac23SlotStart (idx : Nat) : Nat := idx * 16

def Statement : Prop :=
  ∀ i j : Nat, i < j → PWgCookieMac23SlotStart i + 16 ≤ PWgCookieMac23SlotStart j

end Autoprize
