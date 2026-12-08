namespace Autoprize

def isPrintableAscii (b : Nat) : Bool :=
  decide (32 <= b) && decide (b <= 126)

def isBinKey (k : String) : Bool :=
  k.endsWith "-bin"

def validAsciiMeta (k : String) (v : List Nat) : Bool :=
  (!k.isEmpty) && (!isBinKey k) && v.all isPrintableAscii

def validBinMeta (k : String) : Bool :=
  isBinKey k && decide (4 < k.length)

def Statement : Prop :=
  (∀ (k : String) (v : List Nat),
    validAsciiMeta k v = true → validBinMeta k = false) ∧
  (∀ (k : String) (v : List Nat) (b : Nat),
    validAsciiMeta k v = true → b ∈ v → 32 <= b ∧ b <= 126)

end Autoprize
