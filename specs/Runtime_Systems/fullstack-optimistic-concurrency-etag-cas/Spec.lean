namespace Autoprize

structure CasRow where
  ver : Nat
  val : Nat
  deriving DecidableEq

def putIfMatch (s : CasRow) (ifMatch newVal : Nat) : CasRow × Bool :=
  if ifMatch = s.ver then
    ({ ver := s.ver + 1, val := newVal }, true)
  else
    (s, false)

def Statement : Prop :=
  ∀ (s : CasRow) (v val1 val2 : Nat),
    (putIfMatch s v val1).2 = true ->
    let s1 := (putIfMatch s v val1).1
    putIfMatch s1 v val2 = (s1, false) ∧ s1.ver = s.ver + 1

end Autoprize
