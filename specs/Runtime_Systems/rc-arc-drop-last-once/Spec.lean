namespace Autoprize

structure DropTracker where
  rc : Nat
  destroyedCount : Nat

inductive DropStep : DropTracker → DropTracker → Prop
  | clone (s : DropTracker) (hPos : s.rc > 0) :
      DropStep s ⟨s.rc + 1, s.destroyedCount⟩
  | dropKeep (s : DropTracker) (hGt : s.rc > 1) :
      DropStep s ⟨s.rc - 1, s.destroyedCount⟩
  | dropFree (s : DropTracker) (hOne : s.rc = 1) :
      DropStep s ⟨0, s.destroyedCount + 1⟩

inductive DropReach : DropTracker → DropTracker → Prop
  | refl (s : DropTracker) : DropReach s s
  | step {s1 s2 s3 : DropTracker} : DropReach s1 s2 → DropStep s2 s3 → DropReach s1 s3

def Statement : Prop :=
  ∀ (k : Nat) (s : DropTracker),
    k > 0 →
    DropReach ⟨k, 0⟩ s →
    s.destroyedCount ≤ 1 ∧ (s.rc > 0 → s.destroyedCount = 0)

end Autoprize