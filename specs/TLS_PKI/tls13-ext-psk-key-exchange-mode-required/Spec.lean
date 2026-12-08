namespace Autoprize

def negotiatePsk (clientOfferedPsk : Bool) (clientModes serverModes : List Nat) : Option Nat :=
  if clientOfferedPsk then
    serverModes.find? (fun m => clientModes.contains m)
  else
    none

def Statement : Prop :=
  ∀ (offered : Bool) (cModes sModes : List Nat) (m : Nat),
    (negotiatePsk offered cModes sModes = some m →
      offered = true ∧ m ∈ cModes ∧ m ∈ sModes) ∧
    (cModes = [] → negotiatePsk offered cModes sModes = none)

end Autoprize