namespace Autoprize

inductive BufOp where
  | allocTls
  | tlsToHttp
  | tlsDrop
  | httpToWrite
  | httpDrop
  | writeDone

structure BufPool where
  freeBufs  : Nat
  tlsBufs   : Nat
  httpBufs  : Nat
  writeBufs : Nat

def stepBuf (s : BufPool) : BufOp -> BufPool
  | .allocTls =>
      if 0 < s.freeBufs then { s with freeBufs := s.freeBufs - 1, tlsBufs := s.tlsBufs + 1 } else s
  | .tlsToHttp =>
      if 0 < s.tlsBufs then { s with tlsBufs := s.tlsBufs - 1, httpBufs := s.httpBufs + 1 } else s
  | .tlsDrop =>
      if 0 < s.tlsBufs then { s with tlsBufs := s.tlsBufs - 1, freeBufs := s.freeBufs + 1 } else s
  | .httpToWrite =>
      if 0 < s.httpBufs then { s with httpBufs := s.httpBufs - 1, writeBufs := s.writeBufs + 1 } else s
  | .httpDrop =>
      if 0 < s.httpBufs then { s with httpBufs := s.httpBufs - 1, freeBufs := s.freeBufs + 1 } else s
  | .writeDone =>
      if 0 < s.writeBufs then { s with writeBufs := s.writeBufs - 1, freeBufs := s.freeBufs + 1 } else s

def runBuf (total : Nat) (ops : List BufOp) : BufPool :=
  ops.foldl stepBuf { freeBufs := total, tlsBufs := 0, httpBufs := 0, writeBufs := 0 }

def Statement : Prop :=
  ∀ (total : Nat) (ops : List BufOp),
    let sf := runBuf total ops
    sf.freeBufs + sf.tlsBufs + sf.httpBufs + sf.writeBufs = total

end Autoprize
