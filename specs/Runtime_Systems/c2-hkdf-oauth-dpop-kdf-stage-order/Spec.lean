namespace Autoprize

def POauthDpopKdf1Advance (stage : Nat) : Nat :=
  if stage < 22 then stage + 1 else stage

def POauthDpopKdf1Run : Nat → Nat → Nat
  | 0, s => s
  | n + 1, s => POauthDpopKdf1Run n (POauthDpopKdf1Advance s)

def Statement : Prop :=
  ∀ n s : Nat, s ≤ 22 → s ≤ POauthDpopKdf1Run n s ∧ POauthDpopKdf1Run n s ≤ 22

end Autoprize
