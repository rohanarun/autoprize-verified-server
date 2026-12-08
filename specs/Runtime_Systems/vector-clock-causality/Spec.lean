namespace Autoprize

abbrev VClock (n : Nat) := Fin n -> Nat

def vcLe {n : Nat} (a b : VClock n) : Prop :=
  ∀ i : Fin n, a i ≤ b i

def vcLt {n : Nat} (a b : VClock n) : Prop :=
  vcLe a b ∧ ∃ i : Fin n, a i < b i

def tick {n : Nat} (vc : VClock n) (self : Fin n) : VClock n :=
  fun i => if i = self then vc i + 1 else vc i

def mergeTick {n : Nat} (localVC msgVC : VClock n) (self : Fin n) : VClock n :=
  fun i =>
    let m := max (localVC i) (msgVC i)
    if i = self then m + 1 else m

/-- Vector Clock Causality & Transitivity Theorem:
    (1) Local tick strictly increases the clock;
    (2) Receive mergeTick strictly dominates both the local clock and the incoming message clock;
    (3) Strict vector-clock ordering vcLt is irreflexive and transitive across arbitrary causal chains. -/
def Statement : Prop :=
  (∀ (n : Nat) (vc : VClock n) (self : Fin n), vcLt vc (tick vc self)) ∧
  (∀ (n : Nat) (l m : VClock n) (self : Fin n), vcLt l (mergeTick l m self) ∧ vcLt m (mergeTick l m self)) ∧
  (∀ (n : Nat) (a b c : VClock n), vcLt a b -> vcLt b c -> vcLt a c) ∧
  (∀ (n : Nat) (a : VClock n), ¬ vcLt a a)

end Autoprize
