namespace Autoprize

def hasNoDups : List Nat → Bool
  | [] => true
  | x :: xs => !(xs.contains x) && hasNoDups xs

def allOffered (chExts : List Nat) : List Nat → Bool
  | [] => true
  | x :: xs => chExts.contains x && allOffered chExts xs

def validateServerExts (chExts shExts : List Nat) : Bool :=
  hasNoDups shExts && allOffered chExts shExts

def nodupProp : List Nat → Prop
  | [] => True
  | x :: xs => x ∉ xs ∧ nodupProp xs

def Statement : Prop :=
  ∀ chExts shExts : List Nat,
    validateServerExts chExts shExts = true →
    nodupProp shExts ∧ (∀ e ∈ shExts, e ∈ chExts)

end Autoprize