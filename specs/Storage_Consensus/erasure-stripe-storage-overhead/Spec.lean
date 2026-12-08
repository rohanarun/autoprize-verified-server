namespace Autoprize

def erasureBytes (k m blockSize : Nat) : Nat := (k + m) * blockSize
def replicaBytes (r k blockSize : Nat) : Nat := r * k * blockSize

def Statement : Prop :=
  ∀ (k m r blockSize : Nat),
    blockSize > 0 →
    k + m < r * k →
    erasureBytes k m blockSize < replicaBytes r k blockSize ∧
    replicaBytes r k blockSize - erasureBytes k m blockSize = (r * k - (k + m)) * blockSize

end Autoprize