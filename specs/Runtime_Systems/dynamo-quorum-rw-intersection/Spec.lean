namespace Autoprize

def countFin : (n : Nat) -> (Fin n -> Bool) -> Nat
  | 0, _ => 0
  | n + 1, p =>
      (if p ⟨n, Nat.lt_succ_self n⟩ then 1 else 0) +
      countFin n (fun i => p ⟨i.1, Nat.lt_succ_of_lt i.2⟩)

def Statement : Prop :=
  ∀ (n r w : Nat) (qR qW : Fin n -> Bool),
    r + w > n ->
    r ≤ countFin n qR ->
    w ≤ countFin n qW ->
    ∃ i : Fin n, qR i = true ∧ qW i = true

end Autoprize
