namespace Autoprize

structure PH2HpackHuffmanEos0Flow where
  sent : Nat
  rem : Nat

def PH2HpackHuffmanEos0Send (f : PH2HpackHuffmanEos0Flow) (n : Nat) : PH2HpackHuffmanEos0Flow :=
  let take := min f.rem n
  { sent := f.sent + take, rem := f.rem - take }

def Statement : Prop :=
  ∀ f : PH2HpackHuffmanEos0Flow, ∀ n : Nat,
    (PH2HpackHuffmanEos0Send f n).sent + (PH2HpackHuffmanEos0Send f n).rem = f.sent + f.rem

end Autoprize
