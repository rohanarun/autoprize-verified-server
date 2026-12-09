namespace Autoprize

def PH2HpackDynEvict2Refill (tokens added : Nat) : Nat := min (tokens + added) 4096

def Statement : Prop :=
  ∀ t a : Nat, t ≤ 4096 →
    t ≤ PH2HpackDynEvict2Refill t a ∧ PH2HpackDynEvict2Refill t a ≤ 4096

end Autoprize
