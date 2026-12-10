namespace Autoprize

def PQ1MsgSchemaRegCompat6NextDelay (d : Nat) : Nat := min (d * 2) 64

def Statement : Prop :=
  ∀ d : Nat, d ≤ 64 → d ≤ PQ1MsgSchemaRegCompat6NextDelay d ∧ PQ1MsgSchemaRegCompat6NextDelay d ≤ 64

end Autoprize
