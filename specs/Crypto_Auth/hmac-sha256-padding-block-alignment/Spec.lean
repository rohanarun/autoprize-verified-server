namespace Autoprize

def sha256ZeroBytes (len : Nat) : Nat :=
  (55 + 64 - (len % 64)) % 64

def sha256PaddedLen (len : Nat) : Nat :=
  len + 1 + sha256ZeroBytes len + 8

def Statement : Prop :=
  ∀ len : Nat,
    sha256PaddedLen len % 64 = 0 ∧
    len < sha256PaddedLen len ∧
    64 ≤ sha256PaddedLen len

end Autoprize