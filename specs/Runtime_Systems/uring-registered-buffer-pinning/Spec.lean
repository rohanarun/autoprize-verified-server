namespace Autoprize

structure RegBuf where
  registered : Bool
  pinnedCount : Nat

inductive RegBufStep : RegBuf → RegBuf → Prop
  | register (s : RegBuf) (hNot : s.registered = false) :
      RegBufStep s ⟨true, 0⟩
  | pin (s : RegBuf) (hReg : s.registered = true) :
      RegBufStep s ⟨true, s.pinnedCount + 1⟩
  | unpin (s : RegBuf) (hPos : s.pinnedCount > 0) :
      RegBufStep s ⟨s.registered, s.pinnedCount - 1⟩
  | unregister (s : RegBuf) (hZero : s.pinnedCount = 0) :
      RegBufStep s ⟨false, 0⟩

inductive RegBufReach : RegBuf → RegBuf → Prop
  | refl (s : RegBuf) : RegBufReach s s
  | step {s1 s2 s3 : RegBuf} : RegBufReach s1 s2 → RegBufStep s2 s3 → RegBufReach s1 s3

def Statement : Prop :=
  ∀ s : RegBuf,
    RegBufReach ⟨true, 0⟩ s →
    s.pinnedCount > 0 → s.registered = true

end Autoprize