namespace Autoprize

structure ArcObj where
  strong : Nat
  weak : Nat
  payloadAlive : Bool
  ctrlAlive : Bool

inductive ArcStep : ArcObj → ArcObj → Prop
  | cloneStrong (s : ArcObj) (h : s.strong > 0) :
      ArcStep s ⟨s.strong + 1, s.weak, s.payloadAlive, s.ctrlAlive⟩
  | downgrade (s : ArcObj) (h : s.strong > 0) :
      ArcStep s ⟨s.strong, s.weak + 1, s.payloadAlive, s.ctrlAlive⟩
  | cloneWeak (s : ArcObj) (h : s.weak > 0) :
      ArcStep s ⟨s.strong, s.weak + 1, s.payloadAlive, s.ctrlAlive⟩
  | upgrade (s : ArcObj) (hW : s.weak > 0) (hS : s.strong > 0) :
      ArcStep s ⟨s.strong + 1, s.weak, s.payloadAlive, s.ctrlAlive⟩
  | dropStrongKeep (s : ArcObj) (h : s.strong > 1) :
      ArcStep s ⟨s.strong - 1, s.weak, s.payloadAlive, s.ctrlAlive⟩
  | dropStrongLastWithWeak (s : ArcObj) (hS : s.strong = 1) (hW : s.weak > 0) :
      ArcStep s ⟨0, s.weak, false, true⟩
  | dropStrongLastNoWeak (s : ArcObj) (hS : s.strong = 1) (hW : s.weak = 0) :
      ArcStep s ⟨0, 0, false, false⟩
  | dropWeakKeep (s : ArcObj) (h : s.weak > 1) :
      ArcStep s ⟨s.strong, s.weak - 1, s.payloadAlive, s.ctrlAlive⟩
  | dropWeakLastWithStrong (s : ArcObj) (hW : s.weak = 1) (hS : s.strong > 0) :
      ArcStep s ⟨s.strong, 0, s.payloadAlive, true⟩
  | dropWeakLastNoStrong (s : ArcObj) (hW : s.weak = 1) (hS : s.strong = 0) :
      ArcStep s ⟨0, 0, false, false⟩

inductive ArcReach : ArcObj → ArcObj → Prop
  | refl (s : ArcObj) : ArcReach s s
  | step {s1 s2 s3 : ArcObj} : ArcReach s1 s2 → ArcStep s2 s3 → ArcReach s1 s3

def Statement : Prop :=
  ∀ s : ArcObj,
    ArcReach ⟨1, 0, true, true⟩ s →
    (s.payloadAlive = true ↔ s.strong > 0) ∧
    (s.ctrlAlive = true ↔ (s.strong > 0 ∨ s.weak > 0))

end Autoprize