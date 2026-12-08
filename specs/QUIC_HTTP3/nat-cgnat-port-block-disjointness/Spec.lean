namespace Autoprize

def inSubBlock (basePort blockSize subId port : Nat) : Prop :=
  basePort + subId * blockSize ≤ port ∧ port < basePort + (subId + 1) * blockSize

def Statement : Prop :=
  (∀ (basePort blockSize s1 s2 port : Nat),
    0 < blockSize →
    inSubBlock basePort blockSize s1 port →
    inSubBlock basePort blockSize s2 port →
    s1 = s2) ∧
  (∀ (basePort blockSize numSubs subId port : Nat),
    subId < numSubs →
    inSubBlock basePort blockSize subId port →
    basePort ≤ port ∧ port < basePort + numSubs * blockSize)

end Autoprize