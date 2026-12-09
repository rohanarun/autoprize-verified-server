namespace Autoprize

def PH3GoawayIdDec3Step (st : Nat) : Nat := if st < 12 then st + 1 else 12

def PH3GoawayIdDec3Run : Nat → Nat → Nat
  | 0, s => s
  | n + 1, s => PH3GoawayIdDec3Run n (PH3GoawayIdDec3Step s)

def Statement : Prop :=
  ∀ n s : Nat, s ≤ 12 → PH3GoawayIdDec3Run n s = min (s + n) 12

end Autoprize
