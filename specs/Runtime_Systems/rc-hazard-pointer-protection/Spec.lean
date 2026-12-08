namespace Autoprize

structure HazState where
  hazard : Nat → Option Nat
  freed : Nat → Bool

inductive HazStep : HazState → HazState → Prop
  | protect (s : HazState) (t p : Nat) (hLive : s.freed p = false) :
      HazStep s ⟨fun x => if x == t then some p else s.hazard x, s.freed⟩
  | clear (s : HazState) (t : Nat) :
      HazStep s ⟨fun x => if x == t then none else s.hazard x, s.freed⟩
  | reclaim (s : HazState) (p : Nat) (hUnprot : ∀ t, s.hazard t ≠ some p) :
      HazStep s ⟨s.hazard, fun q => if q == p then true else s.freed q⟩

inductive HazReach : HazState → HazState → Prop
  | refl (s : HazState) : HazReach s s
  | step {s1 s2 s3 : HazState} : HazReach s1 s2 → HazStep s2 s3 → HazReach s1 s3

def Statement : Prop :=
  ∀ (s : HazState) (t p : Nat),
    HazReach ⟨fun _ => none, fun _ => false⟩ s →
    s.hazard t = some p →
    s.freed p = false

end Autoprize