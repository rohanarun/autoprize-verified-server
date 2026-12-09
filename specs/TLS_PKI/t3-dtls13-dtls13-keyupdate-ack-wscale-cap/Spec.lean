namespace Autoprize

def PDtls13KeyupdateAck9SafeShift (sh : Nat) : Nat := min sh 64

def Statement : Prop :=
  ∀ sh : Nat, PDtls13KeyupdateAck9SafeShift sh ≤ 64 ∧ PDtls13KeyupdateAck9SafeShift sh ≤ sh

end Autoprize
