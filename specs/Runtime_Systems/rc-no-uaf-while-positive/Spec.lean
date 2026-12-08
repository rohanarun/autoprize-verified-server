namespace Autoprize

structure RcObj where
  rc : Nat
  alive : Bool

inductive RcStep : RcObj → RcObj → Prop
  | clone (s : RcObj) (hPos : s.rc > 0) :
      RcStep s ⟨s.rc + 1, s.alive⟩
  | dropNonLast (s : RcObj) (hGt : s.rc > 1) :
      RcStep s ⟨s.rc - 1, s.alive⟩
  | dropLast (s : RcObj) (hOne : s.rc = 1) :
      RcStep s ⟨0, false⟩

inductive RcReach : RcObj → RcObj → Prop
  | refl (s : RcObj) : RcReach s s
  | step {s1 s2 s3 : RcObj} : RcReach s1 s2 → RcStep s2 s3 → RcReach s1 s3

def Statement : Prop :=
  ∀ s : RcObj,
    RcReach ⟨1, true⟩ s →
    (s.alive = true ↔ s.rc > 0)

end Autoprize