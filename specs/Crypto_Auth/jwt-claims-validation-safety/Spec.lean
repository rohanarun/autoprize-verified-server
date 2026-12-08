namespace Autoprize

inductive Alg where
  | none_
  | rs256
  | eddsa
  deriving DecidableEq

structure JWT where
  alg      : Alg
  sigValid : Bool
  aud      : Nat
  nbf      : Nat
  exp      : Nat
  deriving DecidableEq

def verifyJWT (expectedAud now : Nat) (tok : JWT) : Bool :=
  decide (tok.alg ≠ .none_) &&
  tok.sigValid &&
  decide (tok.aud = expectedAud) &&
  decide (tok.nbf ≤ now ∧ now < tok.exp)

def Statement : Prop :=
  ∀ (expectedAud now : Nat) (tok : JWT),
    verifyJWT expectedAud now tok = true ->
    tok.alg ≠ .none_ ∧ tok.sigValid = true ∧ tok.aud = expectedAud ∧ tok.nbf ≤ now ∧ now < tok.exp

end Autoprize
