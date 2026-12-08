namespace Autoprize

structure KeyState where
  epoch : Nat
  seq : Nat
  emitted : List (Nat × Nat)

inductive KeyStep (qMax : Nat) : KeyState → KeyState → Prop where
  | encrypt (s : KeyState) (h : s.seq < qMax) :
      KeyStep qMax s { epoch := s.epoch, seq := s.seq + 1, emitted := (s.epoch, s.seq) :: s.emitted }
  | rotate (s : KeyState) :
      KeyStep qMax s { epoch := s.epoch + 1, seq := 0, emitted := s.emitted }

inductive KeyReach (qMax : Nat) : KeyState → Prop where
  | init : KeyReach qMax { epoch := 0, seq := 0, emitted := [] }
  | step {s1 s2} : KeyReach qMax s1 → KeyStep qMax s1 s2 → KeyReach qMax s2

def allDistinct : List (Nat × Nat) → Prop
  | [] => True
  | x :: xs => (∀ y ∈ xs, x ≠ y) ∧ allDistinct xs

def Statement : Prop :=
  ∀ (qMax : Nat) (s : KeyState),
    KeyReach qMax s →
    s.seq ≤ qMax ∧
    allDistinct s.emitted ∧
    (∀ p ∈ s.emitted, p.2 < qMax)

end Autoprize