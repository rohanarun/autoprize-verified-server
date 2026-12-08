namespace Autoprize

structure BatchRing where
  cap : Nat
  head : Nat
  tail : Nat
  pushed : Nat
  drained : Nat

inductive BatchStep : BatchRing → BatchRing → Prop
  | pushBatch (s : BatchRing) (b : Nat) (hFit : (s.tail - s.head) + b ≤ s.cap) :
      BatchStep s ⟨s.cap, s.head, s.tail + b, s.pushed + b, s.drained⟩
  | drainBatch (s : BatchRing) (d : Nat) (hAvail : d ≤ s.tail - s.head) :
      BatchStep s ⟨s.cap, s.head + d, s.tail, s.pushed, s.drained + d⟩

inductive BatchReach : BatchRing → BatchRing → Prop
  | refl (s : BatchRing) : BatchReach s s
  | step {s1 s2 s3 : BatchRing} : BatchReach s1 s2 → BatchStep s2 s3 → BatchReach s1 s3

def Statement : Prop :=
  ∀ (cap : Nat) (s : BatchRing),
    BatchReach ⟨cap, 0, 0, 0, 0⟩ s →
    s.head ≤ s.tail ∧
    s.tail - s.head ≤ cap ∧
    (s.tail - s.head) + s.drained = s.pushed

end Autoprize