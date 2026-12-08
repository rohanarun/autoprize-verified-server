namespace Autoprize

structure PkceRecord where
  challenge : Nat
  redeemed : Bool
  redeemedBy : Option Nat
  deriving DecidableEq, Repr

inductive PkceStep (hashFn : Nat → Nat) : PkceRecord → PkceRecord → Prop where
  | redeem (r : PkceRecord) (verifier : Nat)
      (hUnused : r.redeemed = false)
      (hHash : hashFn verifier = r.challenge) :
      PkceStep hashFn r { r with redeemed := true, redeemedBy := some verifier }

inductive PkceReach (hashFn : Nat → Nat) : PkceRecord → PkceRecord → Prop where
  | refl (r : PkceRecord) : PkceReach hashFn r r
  | step {r1 r2 r3 : PkceRecord} : PkceStep hashFn r1 r2 → PkceReach hashFn r2 r3 → PkceReach hashFn r1 r3

def Statement : Prop :=
  ∀ (hashFn : Nat → Nat) (origVerifier : Nat) (r : PkceRecord),
    (∀ x y : Nat, hashFn x = hashFn y → x = y) →
    PkceReach hashFn { challenge := hashFn origVerifier, redeemed := false, redeemedBy := none } r →
    (∀ v : Nat, r.redeemedBy = some v → v = origVerifier ∧ r.redeemed = true)

end Autoprize