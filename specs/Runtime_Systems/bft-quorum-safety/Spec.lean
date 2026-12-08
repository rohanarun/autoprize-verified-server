namespace Autoprize

/-- Count how many elements of Fin n satisfy a boolean predicate p. -/
def countFin : (n : Nat) -> (Fin n -> Bool) -> Nat
  | 0, _ => 0
  | n + 1, p =>
      (if p ⟨n, Nat.lt_succ_self n⟩ then 1 else 0) +
      countFin n (fun i => p ⟨i.1, Nat.lt_succ_of_lt i.2⟩)

/-- BFT quorum safety for arbitrary n, f with 3 * f < n. -/
def Statement : Prop :=
  ∀ (n f : Nat)
    (byzantine q1 q2 : Fin n -> Bool)
    (vote : Fin n -> Nat -> Prop)
    (v1 v2 : Nat),
    3 * f < n ->
    countFin n byzantine ≤ f ->
    n - f ≤ countFin n q1 ->
    n - f ≤ countFin n q2 ->
    (∀ i a b, byzantine i = false -> vote i a -> vote i b -> a = b) ->
    (∀ i, q1 i = true -> vote i v1) ->
    (∀ i, q2 i = true -> vote i v2) ->
    v1 = v2

end Autoprize
