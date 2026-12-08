namespace Autoprize

abbrev RevDomain := List String

def isListPrefix : List String → List String → Bool
  | [], _ => true
  | _ :: _, [] => false
  | x :: xs, y :: ys => (x == y) && isListPrefix xs ys

structure NameConstraint where
  permitted : List RevDomain
  excluded : List RevDomain
  deriving DecidableEq, Repr

def satisfiesNC (nc : NameConstraint) (d : RevDomain) : Bool :=
  let permOk := nc.permitted.isEmpty || nc.permitted.any (fun p => isListPrefix p d)
  let exclOk := !(nc.excluded.any (fun e => isListPrefix e d))
  permOk && exclOk

def satisfiesChainNC (ncs : List NameConstraint) (d : RevDomain) : Bool :=
  ncs.all (fun nc => satisfiesNC nc d)

def Statement : Prop :=
  (∀ (ncs1 ncs2 : List NameConstraint) (nc : NameConstraint) (e d : RevDomain),
    e ∈ nc.excluded → isListPrefix e d = true →
    satisfiesChainNC (ncs1 ++ nc :: ncs2) d = false) ∧
  (∀ (ncs : List NameConstraint) (nc : NameConstraint) (d : RevDomain),
    satisfiesChainNC (nc :: ncs) d = true → satisfiesChainNC ncs d = true)

end Autoprize
