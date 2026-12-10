namespace Autoprize

def PO2HaFailDnsTtlConverge2Split (w : Nat) : Nat × Nat := (100 - min w 100, min w 100)

def Statement : Prop :=
  ∀ w : Nat, (PO2HaFailDnsTtlConverge2Split w).1 + (PO2HaFailDnsTtlConverge2Split w).2 = 100

end Autoprize
