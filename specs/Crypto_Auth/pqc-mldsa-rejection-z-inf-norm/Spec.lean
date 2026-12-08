namespace Autoprize

def checkInfBound (B : Int) : List Int → Bool
  | [] => true
  | c :: cs => decide (-B < c ∧ c < B) && checkInfBound B cs

def Statement : Prop :=
  ∀ (B1 B2 : Int) (cs : List Int),
    (checkInfBound B1 cs = true ↔ ∀ c ∈ cs, -B1 < c ∧ c < B1) ∧
    (B1 ≤ B2 → checkInfBound B1 cs = true → checkInfBound B2 cs = true)

end Autoprize