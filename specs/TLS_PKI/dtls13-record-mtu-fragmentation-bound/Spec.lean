namespace Autoprize

def mtuChunkAux : Nat → Nat → List UInt8 → List (List UInt8)
  | 0, _, [] => []
  | 0, _, xs => [xs]
  | _ + 1, _, [] => []
  | fuel + 1, cap, xs =>
    if xs.length ≤ cap then [xs]
    else xs.take cap :: mtuChunkAux fuel cap (xs.drop cap)

def mtuFragment (mtu overhead : Nat) (xs : List UInt8) : List (List UInt8) :=
  mtuChunkAux xs.length (mtu - overhead) xs

def Statement : Prop :=
  ∀ (mtu overhead : Nat) (xs : List UInt8),
    overhead < mtu →
    (mtuFragment mtu overhead xs).flatten = xs ∧
    (∀ frag ∈ mtuFragment mtu overhead xs, frag.length + overhead ≤ mtu)

end Autoprize