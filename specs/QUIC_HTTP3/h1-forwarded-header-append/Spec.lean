namespace Autoprize

structure ForwardedHop where
  forAddr : Nat
  byAddr : Nat
  deriving DecidableEq, Repr

def appendHop (chain : List ForwardedHop) (hop : ForwardedHop) : List ForwardedHop :=
  chain ++ [hop]

def Statement : Prop :=
  (∀ (first : ForwardedHop) (rest : List ForwardedHop) (hop : ForwardedHop),
    (appendHop (first :: rest) hop).head? = some first) ∧
  (∀ (chain : List ForwardedHop) (hop : ForwardedHop),
    (appendHop chain hop).getLast? = some hop ∧
    (appendHop chain hop).length = chain.length + 1)

end Autoprize
