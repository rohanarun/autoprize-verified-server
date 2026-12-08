namespace Autoprize

inductive StageTag where
  | early
  | handshake
  | application
deriving DecidableEq

structure DerivedKey where
  stage : StageTag
  isClient : Bool
  secretId : Nat
  transcript : List Nat
deriving DecidableEq

def deriveClientHandshake (sid : Nat) (tr : List Nat) : DerivedKey :=
  { stage := .handshake, isClient := true, secretId := sid, transcript := tr }

def deriveClientApp (sid : Nat) (tr : List Nat) : DerivedKey :=
  { stage := .application, isClient := true, secretId := sid, transcript := tr }

def deriveServerApp (sid : Nat) (tr : List Nat) : DerivedKey :=
  { stage := .application, isClient := false, secretId := sid, transcript := tr }

def Statement : Prop :=
  ∀ (s1 s2 : Nat) (t1 t2 : List Nat),
    deriveClientHandshake s1 t1 ≠ deriveClientApp s2 t2 ∧
    deriveClientApp s1 t1 ≠ deriveServerApp s2 t2 ∧
    (deriveClientApp s1 t1 = deriveClientApp s2 t2 → s1 = s2 ∧ t1 = t2)

end Autoprize