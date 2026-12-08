namespace Autoprize

def greaseType (n : Nat) : Nat := 31 * n + 33

def isDefinedH3Frame (t : Nat) : Bool :=
  decide (t <= 13)

def Statement : Prop :=
  (∀ n : Nat, greaseType n % 31 = 2 ∧ 33 <= greaseType n ∧ isDefinedH3Frame (greaseType n) = false) ∧
  (∀ n1 n2 : Nat, greaseType n1 = greaseType n2 → n1 = n2)

end Autoprize
