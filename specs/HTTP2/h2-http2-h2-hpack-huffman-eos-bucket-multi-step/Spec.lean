namespace Autoprize

def PH2HpackHuffmanEos3Step (tokens : Nat) (ev : Bool × Nat) : Nat :=
  if ev.1 then min (tokens + ev.2) 256
  else if ev.2 ≤ tokens then tokens - ev.2 else tokens

def PH2HpackHuffmanEos3Run (t : Nat) (evs : List (Bool × Nat)) : Nat :=
  evs.foldl PH2HpackHuffmanEos3Step t

def Statement : Prop :=
  ∀ evs : List (Bool × Nat), ∀ t : Nat, t ≤ 256 → PH2HpackHuffmanEos3Run t evs ≤ 256

end Autoprize
