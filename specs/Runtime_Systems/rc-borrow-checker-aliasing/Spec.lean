namespace Autoprize

structure BorrowState where
  shared : Nat
  excl : Bool

inductive BorrowStep : BorrowState → BorrowState → Prop
  | borrowShared (s : BorrowState) (hNoExcl : s.excl = false) :
      BorrowStep s ⟨s.shared + 1, false⟩
  | endShared (s : BorrowState) (hPos : s.shared > 0) :
      BorrowStep s ⟨s.shared - 1, s.excl⟩
  | borrowMut (s : BorrowState) (hZero : s.shared = 0) (hNoExcl : s.excl = false) :
      BorrowStep s ⟨0, true⟩
  | endMut (s : BorrowState) (hExcl : s.excl = true) :
      BorrowStep s ⟨0, false⟩

inductive BorrowReach : BorrowState → BorrowState → Prop
  | refl (s : BorrowState) : BorrowReach s s
  | step {s1 s2 s3 : BorrowState} : BorrowReach s1 s2 → BorrowStep s2 s3 → BorrowReach s1 s3

def Statement : Prop :=
  ∀ s : BorrowState,
    BorrowReach ⟨0, false⟩ s →
    s.excl = true → s.shared = 0

end Autoprize