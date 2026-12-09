namespace Autoprize

def PH3GoawayIdDec1Step (st : Nat) : Nat := if st < 12 then st + 1 else 12

def PH3GoawayIdDec1Run : Nat → Nat → Nat
  | 0, s => s
  | n + 1, s => PH3GoawayIdDec1Run n (PH3GoawayIdDec1Step s)

def Statement : Prop :=
  ∀ n : Nat, PH3GoawayIdDec1Run n 12 = 12

end Autoprize
