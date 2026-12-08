namespace Autoprize

structure KuState where
  gen : Nat
  seq : Nat
  sent : List (Nat × Nat)

inductive KuStep : KuState → KuState → Prop where
  | sendRec (s : KuState) :
      KuStep s { gen := s.gen, seq := s.seq + 1, sent := (s.gen, s.seq) :: s.sent }
  | keyUpdate (s : KuState) :
      KuStep s { gen := s.gen + 1, seq := 0, sent := s.sent }

inductive KuReach : KuState → Prop where
  | init : KuReach { gen := 0, seq := 0, sent := [] }
  | step {s1 s2} : KuReach s1 → KuStep s1 s2 → KuReach s2

def lexLt (a b : Nat × Nat) : Prop :=
  a.1 < b.1 ∨ (a.1 = b.1 ∧ a.2 < b.2)

def Statement : Prop :=
  ∀ s : KuState,
    KuReach s →
    (∀ p ∈ s.sent, lexLt p (s.gen, s.seq))

end Autoprize