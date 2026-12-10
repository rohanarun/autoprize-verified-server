namespace Autoprize

def PQ1MsgSchemaRegCompat3Deliver (seen : Bool) (applied : Nat) : Bool × Nat :=
  if seen then (true, applied) else (true, applied + 1)

def Statement : Prop :=
  ∀ n : Nat,
    let s1 := PQ1MsgSchemaRegCompat3Deliver false n
    let s2 := PQ1MsgSchemaRegCompat3Deliver s1.1 s1.2
    s1.2 = n + 1 ∧ s2.2 = n + 1

end Autoprize
