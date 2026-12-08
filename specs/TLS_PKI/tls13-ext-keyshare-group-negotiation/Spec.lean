namespace Autoprize

inductive NegotiateRes where
  | direct (g : Nat)
  | hrr (g : Nat)
  | handshakeFailure
deriving DecidableEq

def firstCommon (pref offered : List Nat) : Option Nat :=
  pref.find? (fun g => offered.contains g)

def negotiateGroup (serverGroups clientShares clientGroups : List Nat) : NegotiateRes :=
  match firstCommon serverGroups clientShares with
  | some g => .direct g
  | none =>
    match firstCommon serverGroups clientGroups with
    | some g => .hrr g
    | none => .handshakeFailure

def Statement : Prop :=
  ∀ (sGroups cShares cGroups : List Nat) (g : Nat),
    (negotiateGroup sGroups cShares cGroups = .direct g → g ∈ sGroups ∧ g ∈ cShares) ∧
    (negotiateGroup sGroups cShares cGroups = .hrr g →
      g ∈ sGroups ∧ g ∈ cGroups ∧ (∀ x ∈ sGroups, x ∉ cShares))

end Autoprize