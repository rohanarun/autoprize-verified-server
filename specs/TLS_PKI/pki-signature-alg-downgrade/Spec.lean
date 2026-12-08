namespace Autoprize

inductive SigAlg where
  | md5
  | sha1
  | sha256
  | sha384
  | ed25519
  deriving DecidableEq, Repr

def algStrength : SigAlg → Nat
  | SigAlg.md5 => 0
  | SigAlg.sha1 => 1
  | SigAlg.sha256 => 2
  | SigAlg.sha384 => 3
  | SigAlg.ed25519 => 3

def chainSigOk (minStrength : Nat) (nonRoots : List SigAlg) (_root : SigAlg) : Bool :=
  nonRoots.all (fun a => decide (minStrength <= algStrength a))

def Statement : Prop :=
  (∀ (m1 m2 : Nat) (nr : List SigAlg) (r : SigAlg),
    m1 <= m2 → chainSigOk m2 nr r = true → chainSigOk m1 nr r = true) ∧
  (∀ (m : Nat) (nr : List SigAlg) (r1 r2 : SigAlg),
    chainSigOk m nr r1 = chainSigOk m nr r2) ∧
  (∀ (m : Nat) (nr : List SigAlg) (r a : SigAlg),
    chainSigOk m nr r = true → a ∈ nr → m <= algStrength a)

end Autoprize
