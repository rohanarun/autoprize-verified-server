namespace Autoprize

structure KeyIdCert where
  ski : Nat
  aki : Nat
  deriving DecidableEq, Repr

def akiLinked : List KeyIdCert → Prop
  | [] => True
  | [_] => True
  | c :: parent :: rest => c.aki = parent.ski ∧ akiLinked (parent :: rest)

def Statement : Prop :=
  ∀ (xs ys : List KeyIdCert) (mid : KeyIdCert),
    akiLinked (xs ++ [mid]) →
    akiLinked (mid :: ys) →
    akiLinked (xs ++ mid :: ys)

end Autoprize
