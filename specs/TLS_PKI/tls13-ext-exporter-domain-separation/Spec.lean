namespace Autoprize

structure ExporterScheme where
  hash : List Nat → Nat
  hash_inj : ∀ a b, hash a = hash b → a = b

def exporterInput (E : ExporterScheme) (label ctx : List Nat) : List Nat :=
  (label.length :: label) ++ [E.hash ctx]

def Statement : Prop :=
  ∀ (E : ExporterScheme) (l1 l2 c1 c2 : List Nat),
    exporterInput E l1 c1 = exporterInput E l2 c2 →
    l1 = l2 ∧ c1 = c2

end Autoprize