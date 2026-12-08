namespace Autoprize

def noCrlf (bs : List Nat) : Prop :=
  13 ∉ bs ∧ 10 ∉ bs

def encodeHeader (h : List Nat × List Nat) : List Nat :=
  h.1 ++ [58, 32] ++ h.2 ++ [13, 10]

def encodeHeaders (hs : List (List Nat × List Nat)) : List Nat :=
  (hs.map encodeHeader).flatten

def countByte (b : Nat) (bs : List Nat) : Nat :=
  bs.count b

def Statement : Prop :=
  ∀ hs : List (List Nat × List Nat),
    (∀ h ∈ hs, noCrlf h.1 ∧ noCrlf h.2) ->
    countByte 10 (encodeHeaders hs) = hs.length ∧
    countByte 13 (encodeHeaders hs) = hs.length

end Autoprize
