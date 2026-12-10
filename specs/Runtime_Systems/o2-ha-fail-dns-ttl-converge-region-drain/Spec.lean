namespace Autoprize

def PO2HaFailDnsTtlConverge9Drain : Nat → Nat → Nat
  | 0, a => a
  | k + 1, a => PO2HaFailDnsTtlConverge9Drain k (a - 1)

def Statement : Prop :=
  ∀ n : Nat, PO2HaFailDnsTtlConverge9Drain n n = 0

end Autoprize
