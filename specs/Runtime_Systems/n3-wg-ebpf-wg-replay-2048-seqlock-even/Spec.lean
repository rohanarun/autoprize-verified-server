namespace Autoprize

def PWgReplay20488WriteEnd (v : Nat) : Nat := (v + 1) + 1

def Statement : Prop :=
  ∀ v : Nat, v % 2 = 0 →
    (v + 1) % 2 = 1 ∧ PWgReplay20488WriteEnd v % 2 = 0 ∧ v < PWgReplay20488WriteEnd v

end Autoprize
