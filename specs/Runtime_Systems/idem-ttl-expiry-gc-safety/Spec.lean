namespace Autoprize

structure TtlEntry where
  keyId     : Nat
  expiresAt : Nat
  deriving DecidableEq

def gcEntries (now : Nat) (entries : List TtlEntry) : List TtlEntry :=
  entries.filter (fun e => decide (now < e.expiresAt))

def Statement : Prop :=
  ∀ (now : Nat) (entries : List TtlEntry),
    (gcEntries now entries).length ≤ entries.length ∧
    ∀ e, e ∈ gcEntries now entries ↔ (e ∈ entries ∧ now < e.expiresAt)

end Autoprize
