namespace Autoprize

def PDtls13CookieDos9SafeShift (sh : Nat) : Nat := min sh 64

def Statement : Prop :=
  ∀ sh : Nat, PDtls13CookieDos9SafeShift sh ≤ 64 ∧ PDtls13CookieDos9SafeShift sh ≤ sh

end Autoprize
