namespace Autoprize

def POauthDpopKdf8RatchetGen : Nat → Nat → Nat
  | 0, g => g
  | n + 1, g => POauthDpopKdf8RatchetGen n (g + 1)

def Statement : Prop :=
  ∀ n g : Nat, POauthDpopKdf8RatchetGen n g = g + n

end Autoprize
