namespace Autoprize

inductive Scheme where
  | http
  | https
  | fileUri
  | gopher
  | dict
  deriving DecidableEq, Repr

def allowFetch (sc : Scheme) (port : Nat) : Bool :=
  match sc with
  | .http => port == 80
  | .https => port == 443
  | _ => false

def Statement : Prop :=
  (∀ (sc : Scheme) (p : Nat), allowFetch sc p = true → (sc = .http ∧ p = 80) ∨ (sc = .https ∧ p = 443)) ∧
  (∀ sc : Scheme, allowFetch sc 22 = false ∧ allowFetch sc 6379 = false ∧ allowFetch sc 2375 = false) ∧
  (∀ p : Nat, allowFetch .fileUri p = false ∧ allowFetch .gopher p = false ∧ allowFetch .dict p = false)

end Autoprize