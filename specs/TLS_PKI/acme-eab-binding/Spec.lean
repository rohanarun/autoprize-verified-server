namespace Autoprize

structure EABToken where
  kid : Nat
  macValid : Bool
  boundKey : Nat
  deriving DecidableEq, Repr

def verifyEAB (allowedKids : List Nat) (acctKey : Nat) (tok : EABToken) : Bool :=
  tok.macValid && allowedKids.contains tok.kid && (tok.boundKey == acctKey)

def Statement : Prop :=
  (∀ (kids : List Nat) (k1 k2 : Nat) (tok : EABToken),
    verifyEAB kids k1 tok = true → k2 ≠ k1 → verifyEAB kids k2 tok = false) ∧
  (∀ (kids : List Nat) (k : Nat) (tok : EABToken),
    verifyEAB kids k tok = true → tok.macValid = true ∧ kids.contains tok.kid = true ∧ tok.boundKey = k)

end Autoprize
