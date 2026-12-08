namespace Autoprize

inductive RegKind where
  | scalar
  | ptrOrNull
  | ptrNonNull
  | nullPtr
  deriving DecidableEq, Repr

structure VerifierState where
  reg : RegKind
  checkedNonNull : Bool
  safeDerefs : Nat
  deriving DecidableEq, Repr

inductive VerStep : VerifierState → VerifierState → Prop where
  | mapLookup (s : VerifierState) :
      VerStep s { s with reg := .ptrOrNull, checkedNonNull := false }
  | branchNonNull (s : VerifierState) (h : s.reg = .ptrOrNull) :
      VerStep s { s with reg := .ptrNonNull, checkedNonNull := true }
  | branchNull (s : VerifierState) (h : s.reg = .ptrOrNull) :
      VerStep s { s with reg := .nullPtr, checkedNonNull := false }
  | derefPtr (s : VerifierState) (h : s.reg = .ptrNonNull) :
      VerStep s { s with safeDerefs := s.safeDerefs + 1 }

inductive VerReach : VerifierState → VerifierState → Prop where
  | refl (s : VerifierState) : VerReach s s
  | step {s1 s2 s3 : VerifierState} : VerStep s1 s2 → VerReach s2 s3 → VerReach s1 s3

def Statement : Prop :=
  ∀ s : VerifierState,
    VerReach { reg := .scalar, checkedNonNull := false, safeDerefs := 0 } s →
    (s.reg = .ptrNonNull → s.checkedNonNull = true) ∧
    (s.reg = .nullPtr → s.checkedNonNull = false)

end Autoprize