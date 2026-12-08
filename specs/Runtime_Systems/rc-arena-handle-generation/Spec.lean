namespace Autoprize

structure GenSlot where
  gen : Nat
  occupied : Bool

def handleValid (hGen : Nat) (s : GenSlot) : Prop :=
  s.occupied = true ∧ hGen = s.gen

inductive GenStep : GenSlot → GenSlot → Prop
  | alloc (s : GenSlot) (hFree : s.occupied = false) :
      GenStep s ⟨s.gen, true⟩
  | free (s : GenSlot) (hOcc : s.occupied = true) :
      GenStep s ⟨s.gen + 1, false⟩

inductive GenReach : GenSlot → GenSlot → Prop
  | refl (s : GenSlot) : GenReach s s
  | step {s1 s2 s3 : GenSlot} : GenReach s1 s2 → GenStep s2 s3 → GenReach s1 s3

def Statement : Prop :=
  ∀ (hGen : Nat) (s0 s1 s2 : GenSlot),
    handleValid hGen s0 →
    GenStep s0 s1 →
    GenReach s1 s2 →
    ¬ handleValid hGen s2

end Autoprize