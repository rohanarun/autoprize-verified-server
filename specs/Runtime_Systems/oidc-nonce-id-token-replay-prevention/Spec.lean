namespace Autoprize

structure NonceClient where
  pendingNonce : Option Nat
  consumed : List Nat
  deriving DecidableEq, Repr

def noDupNonces : List Nat → Prop
  | [] => True
  | x :: xs => x ∉ xs ∧ noDupNonces xs

inductive NonceStep : NonceClient → NonceClient → Prop where
  | startAuth (c : NonceClient) (n : Nat) (hFresh : n ∉ c.consumed) :
      NonceStep c { c with pendingNonce := some n }
  | acceptIdToken (c : NonceClient) (n : Nat)
      (hMatch : c.pendingNonce = some n)
      (hFresh : n ∉ c.consumed) :
      NonceStep c { pendingNonce := none, consumed := n :: c.consumed }

inductive NonceReach : NonceClient → NonceClient → Prop where
  | refl (c : NonceClient) : NonceReach c c
  | step {c1 c2 c3 : NonceClient} : NonceStep c1 c2 → NonceReach c2 c3 → NonceReach c1 c3

def Statement : Prop :=
  ∀ c : NonceClient,
    NonceReach { pendingNonce := none, consumed := [] } c →
    noDupNonces c.consumed ∧
    (∀ n : Nat, c.pendingNonce = some n → n ∉ c.consumed)

end Autoprize