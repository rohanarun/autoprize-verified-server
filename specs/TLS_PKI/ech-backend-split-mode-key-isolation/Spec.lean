namespace Autoprize

inductive SplitRole where
  | clientFacing
  | backend
deriving DecidableEq

def holdsEchKey : SplitRole → Bool
  | .clientFacing => true
  | .backend => false

def holdsTlsSignKey : SplitRole → Bool
  | .clientFacing => false
  | .backend => true

def Statement : Prop :=
  ∀ r : SplitRole,
    ¬ (holdsEchKey r = true ∧ holdsTlsSignKey r = true) ∧
    (holdsEchKey r = true ↔ r = .clientFacing) ∧
    (holdsTlsSignKey r = true ↔ r = .backend)

end Autoprize