namespace Autoprize

inductive EKU where
  | serverAuth
  | clientAuth
  | codeSigning
  | timeStamping
  | anyEKU
  deriving DecidableEq, Repr

structure KeyUsage where
  digitalSignature : Bool
  keyEncipherment : Bool
  contentCommitment : Bool
  keyCertSign : Bool
  deriving DecidableEq, Repr

def kuCompatible (ku : KeyUsage) (u : EKU) : Bool :=
  match u with
  | EKU.serverAuth => ku.digitalSignature || ku.keyEncipherment
  | EKU.clientAuth => ku.digitalSignature
  | EKU.codeSigning => ku.digitalSignature
  | EKU.timeStamping => ku.digitalSignature || ku.contentCommitment
  | EKU.anyEKU => true

def certAllowsEKU (ekus : List EKU) (u : EKU) : Bool :=
  ekus.isEmpty || ekus.contains EKU.anyEKU || ekus.contains u

def chainAllowsEKU (chain : List (List EKU)) (u : EKU) : Bool :=
  chain.all (fun ekus => certAllowsEKU ekus u)

def Statement : Prop :=
  (∀ (c1 c2 : List (List EKU)) (u : EKU),
    chainAllowsEKU (c1 ++ c2) u = (chainAllowsEKU c1 u && chainAllowsEKU c2 u)) ∧
  (∀ (ku : KeyUsage),
    kuCompatible ku EKU.codeSigning = true → kuCompatible ku EKU.serverAuth = true ∧ kuCompatible ku EKU.timeStamping = true)

end Autoprize
