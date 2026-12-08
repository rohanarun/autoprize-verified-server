namespace Autoprize

def isTernary : List Int → Prop
  | [] => True
  | c :: cs => (c = -1 ∨ c = 0 ∨ c = 1) ∧ isTernary cs

def l1Norm : List Int → Nat
  | [] => 0
  | c :: cs => c.natAbs + l1Norm cs

def countNonZero : List Int → Nat
  | [] => 0
  | c :: cs => (if c = 0 then 0 else 1) + countNonZero cs

def Statement : Prop :=
  ∀ cs : List Int,
    isTernary cs →
    l1Norm cs = countNonZero cs ∧
    (∀ c ∈ cs, c.natAbs ≤ 1)

end Autoprize