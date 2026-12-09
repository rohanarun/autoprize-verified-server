namespace Autoprize

def PLsmManifestVer6Insert (bits mask : Nat) : Nat := bits ||| mask
def PLsmManifestVer6Query (bits mask : Nat) : Bool := decide ((bits &&& mask) = mask)

def Statement : Prop :=
  ∀ bits mask : Nat, PLsmManifestVer6Query (PLsmManifestVer6Insert bits mask) mask = true

end Autoprize
