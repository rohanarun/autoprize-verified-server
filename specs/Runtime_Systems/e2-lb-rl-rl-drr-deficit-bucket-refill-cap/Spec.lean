namespace Autoprize

def PRlDrrDeficit2Refill (tokens added : Nat) : Nat := min (tokens + added) 4096

def Statement : Prop :=
  ∀ t a : Nat, t ≤ 4096 →
    t ≤ PRlDrrDeficit2Refill t a ∧ PRlDrrDeficit2Refill t a ≤ 4096

end Autoprize
