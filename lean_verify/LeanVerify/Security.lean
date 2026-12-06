import LeanVerify.Invariants
namespace LeanVerify
theorem uae_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : uae_sovereign_aiExecute st n c sig = none := by
  simp [uae_sovereign_aiExecute, hP]

theorem uae_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    uae_sovereign_aiExecute st n c false = none := by
  simp [uae_sovereign_aiExecute]

theorem uae_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : uae_sovereign_aiExecute st n c sig = none := by
  unfold uae_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify
