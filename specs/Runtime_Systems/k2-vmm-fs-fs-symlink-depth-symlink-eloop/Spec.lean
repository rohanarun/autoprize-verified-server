namespace Autoprize

def PK2VmmFsFsSymlinkDepth5Follow (depth : Nat) : Option Nat := if depth < 40 then some (depth + 1) else none

def Statement : Prop :=
  ∀ d d' : Nat, PK2VmmFsFsSymlinkDepth5Follow d = some d' → d < d' ∧ d' ≤ 40

end Autoprize
