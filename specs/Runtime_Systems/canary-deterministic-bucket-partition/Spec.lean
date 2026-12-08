namespace Autoprize

def sumWeights : List Nat → Nat
  | [] => 0
  | w :: ws => w + sumWeights ws

def pickBucketAux (idx b : Nat) : List Nat → Option Nat
  | [] => none
  | w :: ws => if b < w then some idx else pickBucketAux (idx + 1) (b - w) ws

def pickBucket (b : Nat) (ws : List Nat) : Option Nat :=
  pickBucketAux 0 b ws

def Statement : Prop :=
  ∀ (ws : List Nat) (b : Nat),
    b < sumWeights ws →
    ∃ idx w : Nat, pickBucket b ws = some idx ∧ idx < ws.length ∧ ws[idx]? = some w ∧ 0 < w

end Autoprize