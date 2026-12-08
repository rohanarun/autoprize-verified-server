namespace Autoprize

def evalAuditPath (H : Nat -> Nat -> Nat) : Nat -> List (Bool × Nat) -> Nat
  | cur, [] => cur
  | cur, (isRight, sib) :: rest =>
      let next := if isRight then H cur sib else H sib cur
      evalAuditPath H next rest

def Statement : Prop :=
  ∀ (H : Nat -> Nat -> Nat),
    (∀ a1 b1 a2 b2, H a1 b1 = H a2 b2 -> a1 = a2 ∧ b1 = b2) ->
    ∀ (leaf1 leaf2 : Nat) (path : List (Bool × Nat)),
      evalAuditPath H leaf1 path = evalAuditPath H leaf2 path ->
      leaf1 = leaf2

end Autoprize
