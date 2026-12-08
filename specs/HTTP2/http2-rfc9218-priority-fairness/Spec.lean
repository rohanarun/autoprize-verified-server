namespace Autoprize

structure H2Stream where
  sid     : Nat
  urgency : Nat
  deriving DecidableEq

def pickUrgent : List H2Stream -> Option H2Stream
  | [] => none
  | s :: rest =>
      match pickUrgent rest with
      | none => some s
      | some best => if s.urgency ≤ best.urgency then some s else some best

def Statement : Prop :=
  (∀ q, pickUrgent q = none ↔ q = []) ∧
  (∀ q, q ≠ [] -> ∃ s, pickUrgent q = some s ∧ s ∈ q ∧ ∀ s' ∈ q, s.urgency ≤ s'.urgency)

end Autoprize
