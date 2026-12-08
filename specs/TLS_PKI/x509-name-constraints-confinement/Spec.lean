namespace Autoprize

def isSubtreeOf (sub host : List Nat) : Bool :=
  sub.reverse.isPrefixOf host.reverse

structure NameConstraint where
  permitted : List (List Nat)
  excluded  : List (List Nat)
  deriving DecidableEq

def satisfiesNC (nc : NameConstraint) (host : List Nat) : Bool :=
  let permOk := nc.permitted.isEmpty || nc.permitted.any (fun p => isSubtreeOf p host)
  let exclOk := !nc.excluded.any (fun e => isSubtreeOf e host)
  permOk && exclOk

def checkChainNC (chain : List NameConstraint) (host : List Nat) : Bool :=
  chain.all (fun nc => satisfiesNC nc host)

def Statement : Prop :=
  ∀ chain host, checkChainNC chain host = true ->
    (∀ nc ∈ chain, ∀ e ∈ nc.excluded, isSubtreeOf e host = false) ∧
    (∀ nc ∈ chain, nc.permitted ≠ [] -> ∃ p ∈ nc.permitted, isSubtreeOf p host = true)

end Autoprize
