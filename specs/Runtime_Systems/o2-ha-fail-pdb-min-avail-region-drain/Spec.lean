namespace Autoprize

def PO2HaFailPdbMinAvail9Drain : Nat → Nat → Nat
  | 0, a => a
  | k + 1, a => PO2HaFailPdbMinAvail9Drain k (a - 1)

def Statement : Prop :=
  ∀ n : Nat, PO2HaFailPdbMinAvail9Drain n n = 0

end Autoprize
