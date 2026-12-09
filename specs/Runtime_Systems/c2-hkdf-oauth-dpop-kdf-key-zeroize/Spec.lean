namespace Autoprize

structure POauthDpopKdf4Ratchet where
  gen : Nat
  curKey : Nat
  prevKey : Nat

def POauthDpopKdf4Step (r : POauthDpopKdf4Ratchet) (nextKey : Nat) : POauthDpopKdf4Ratchet :=
  { gen := r.gen + 1, curKey := nextKey, prevKey := 0 }

def Statement : Prop :=
  ∀ r : POauthDpopKdf4Ratchet, ∀ k : Nat,
    (POauthDpopKdf4Step r k).prevKey = 0 ∧ (POauthDpopKdf4Step r k).gen = r.gen + 1

end Autoprize
