namespace Autoprize

def pkceVerify (sha256 : Nat -> Nat) (challenge verifier : Nat) : Bool :=
  decide (sha256 verifier = challenge)

def Statement : Prop :=
  ∀ (sha256 : Nat -> Nat) (origVerifier candidate : Nat),
    (∀ a b, sha256 a = sha256 b -> a = b) ->
    (pkceVerify sha256 (sha256 origVerifier) origVerifier = true) ∧
    (pkceVerify sha256 (sha256 origVerifier) candidate = true -> candidate = origVerifier)

end Autoprize
