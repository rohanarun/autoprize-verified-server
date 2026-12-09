-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: daniel (proof #1096)

import Spec

namespace Autoprize

end Autoprize

theorem solution : Autoprize.Statement := by
  intro voteA voteB
  cases voteA <;> cases voteB <;> simp [Autoprize.run2pc]
