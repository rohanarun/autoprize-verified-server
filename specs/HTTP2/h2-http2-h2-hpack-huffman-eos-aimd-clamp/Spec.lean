namespace Autoprize

def PH2HpackHuffmanEos8Aimd (cur : Nat) (ok : Bool) : Nat :=
  if ok then min (cur + 1) 256 else max (cur / 2) 1

def Statement : Prop :=
  ∀ cur : Nat, ∀ ok : Bool, 1 ≤ cur → cur ≤ 256 →
    1 ≤ PH2HpackHuffmanEos8Aimd cur ok ∧ PH2HpackHuffmanEos8Aimd cur ok ≤ 256

end Autoprize
