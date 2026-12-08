namespace Autoprize

def isGrease (v : Nat) : Bool :=
  v < 65536 && (v / 256 == v % 256) && ((v % 256) % 16 == 10)

def filterNonGrease (xs : List Nat) : List Nat :=
  xs.filter (fun v => !isGrease v)

def negotiateNonGrease (serverPrefs clientOffered : List Nat) : Option Nat :=
  (filterNonGrease serverPrefs).find? (fun v => (filterNonGrease clientOffered).contains v)

def Statement : Prop :=
  isGrease 0x0a0a = true ∧
  isGrease 0xfafa = true ∧
  isGrease 0x1301 = false ∧
  ∀ (sPrefs cOff : List Nat) (v : Nat),
    negotiateNonGrease sPrefs cOff = some v →
    isGrease v = false ∧ v ∈ sPrefs ∧ v ∈ cOff

end Autoprize