namespace Autoprize

def isSafeByte (b : Nat) : Bool :=
  b != 0 && b != 10 && b != 13

def isSafeField (kv : List Nat × List Nat) : Bool :=
  kv.1.all isSafeByte && kv.2.all isSafeByte

def translateH2ToH1 (hs : List (List Nat × List Nat)) : Option (List (List Nat × List Nat)) :=
  if hs.all isSafeField then some hs else none

def Statement : Prop :=
  ∀ hs,
    (translateH2ToH1 hs = some hs ↔
      ∀ kv ∈ hs, (∀ b ∈ kv.1, b ≠ 0 ∧ b ≠ 10 ∧ b ≠ 13) ∧ (∀ b ∈ kv.2, b ≠ 0 ∧ b ≠ 10 ∧ b ≠ 13)) ∧
    (∀ out, translateH2ToH1 hs = some out -> out = hs)

end Autoprize
