namespace Autoprize

structure Field where
  k : Nat
  v : Nat
  deriving DecidableEq

def scrubList (sensitive : List Nat) (mask : Nat) (fs : List Field) : List Field :=
  fs.map (fun f => if sensitive.contains f.k then { f with v := mask } else f)

def exportHttpLog (sensitive : List Nat) (mask : Nat)
    (hdrs body errs : List Field) : List Field :=
  scrubList sensitive mask hdrs ++ scrubList sensitive mask body ++ scrubList sensitive mask errs

def Statement : Prop :=
  ∀ (sensitive : List Nat) (mask : Nat) (hdrs body errs : List Field) (f : Field),
    f ∈ exportHttpLog sensitive mask hdrs body errs ->
    sensitive.contains f.k = true ->
    f.v = mask

end Autoprize
