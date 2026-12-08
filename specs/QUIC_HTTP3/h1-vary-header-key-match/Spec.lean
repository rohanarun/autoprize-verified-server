namespace Autoprize

inductive VarySpec where
  | star
  | fields (fs : List Nat)
  deriving DecidableEq, Repr

def varyMatches (v : VarySpec) (req1 req2 : Nat → Option Nat) : Bool :=
  match v with
  | VarySpec.star => false
  | VarySpec.fields fs => fs.all (fun k => req1 k == req2 k)

def Statement : Prop :=
  (∀ (r1 r2 : Nat → Option Nat), varyMatches VarySpec.star r1 r2 = false) ∧
  (∀ (fs : List Nat) (r : Nat → Option Nat), varyMatches (VarySpec.fields fs) r r = true) ∧
  (∀ (fs : List Nat) (r1 r2 : Nat → Option Nat),
    varyMatches (VarySpec.fields fs) r1 r2 = varyMatches (VarySpec.fields fs) r2 r1) ∧
  (∀ (fs : List Nat) (r1 r2 r3 : Nat → Option Nat),
    varyMatches (VarySpec.fields fs) r1 r2 = true →
    varyMatches (VarySpec.fields fs) r2 r3 = true →
    varyMatches (VarySpec.fields fs) r1 r3 = true)

end Autoprize
