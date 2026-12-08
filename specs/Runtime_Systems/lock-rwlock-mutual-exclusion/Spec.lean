namespace Autoprize

structure RwLockState where
  readers : Nat
  writers : Nat

inductive RwStep : RwLockState → RwLockState → Prop
  | acquireRead (s : RwLockState) (hNoW : s.writers = 0) :
      RwStep s ⟨s.readers + 1, 0⟩
  | releaseRead (s : RwLockState) (hR : s.readers > 0) :
      RwStep s ⟨s.readers - 1, s.writers⟩
  | acquireWrite (s : RwLockState) (hNoR : s.readers = 0) (hNoW : s.writers = 0) :
      RwStep s ⟨0, 1⟩
  | releaseWrite (s : RwLockState) (hW : s.writers = 1) :
      RwStep s ⟨s.readers, 0⟩

inductive RwReach : RwLockState → RwLockState → Prop
  | refl (s : RwLockState) : RwReach s s
  | step {s1 s2 s3 : RwLockState} : RwReach s1 s2 → RwStep s2 s3 → RwReach s1 s3

def Statement : Prop :=
  ∀ s : RwLockState,
    RwReach ⟨0, 0⟩ s →
    s.writers ≤ 1 ∧ (s.writers > 0 → s.readers = 0)

end Autoprize