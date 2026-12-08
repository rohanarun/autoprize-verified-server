namespace Autoprize

def xorBits : List Bool → List Bool → List Bool
  | [], _ => []
  | _, [] => []
  | a :: as, b :: bs => (a != b) :: xorBits as bs

def Statement : Prop :=
  ∀ iv s1 s2 : List Bool,
    s1.length = iv.length →
    s2.length = iv.length →
    xorBits iv s1 = xorBits iv s2 →
    s1 = s2

end Autoprize