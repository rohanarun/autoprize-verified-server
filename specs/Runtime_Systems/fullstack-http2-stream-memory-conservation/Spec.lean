namespace Autoprize

def sumStreams : List Nat -> Nat
  | [] => 0
  | c :: cs => c + sumStreams cs

def Statement : Prop :=
  ∀ (maxConns maxStreams : Nat) (conns : List Nat),
    conns.length ≤ maxConns ->
    (∀ c, c ∈ conns -> c ≤ maxStreams) ->
    sumStreams conns ≤ maxConns * maxStreams

end Autoprize
