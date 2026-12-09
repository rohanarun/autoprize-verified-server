namespace Autoprize

def PWgTai64nMono8WriteEnd (v : Nat) : Nat := (v + 1) + 1

def Statement : Prop :=
  ∀ v : Nat, v % 2 = 0 →
    (v + 1) % 2 = 1 ∧ PWgTai64nMono8WriteEnd v % 2 = 0 ∧ v < PWgTai64nMono8WriteEnd v

end Autoprize
