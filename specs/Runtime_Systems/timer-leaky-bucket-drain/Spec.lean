namespace Autoprize

structure LeakyBucket where
  cap : Nat
  level : Nat
  admitted : Nat
  drained : Nat

inductive LeakyStep : LeakyBucket → LeakyBucket → Prop
  | admit (s : LeakyBucket) (a : Nat) (hFit : s.level + a ≤ s.cap) :
      LeakyStep s ⟨s.cap, s.level + a, s.admitted + a, s.drained⟩
  | drain (s : LeakyBucket) (d : Nat) (hAvail : d ≤ s.level) :
      LeakyStep s ⟨s.cap, s.level - d, s.admitted, s.drained + d⟩

inductive LeakyReach : LeakyBucket → LeakyBucket → Prop
  | refl (s : LeakyBucket) : LeakyReach s s
  | step {s1 s2 s3 : LeakyBucket} : LeakyReach s1 s2 → LeakyStep s2 s3 → LeakyReach s1 s3

def Statement : Prop :=
  ∀ (cap : Nat) (s : LeakyBucket),
    LeakyReach ⟨cap, 0, 0, 0⟩ s →
    s.level ≤ cap ∧ s.admitted = s.level + s.drained

end Autoprize