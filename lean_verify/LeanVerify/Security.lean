import LeanVerify.Invariants
namespace LeanVerify
theorem felix_bloch_ai_curve_price_nonzero (supply : Nat) :
    felix_bloch_aiCurvePrice supply > 0 := by
  unfold felix_bloch_aiCurvePrice felix_bloch_aiInitialPrice
  omega

theorem felix_bloch_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : felix_bloch_aiDisburse st caller amt = none := by
  simp [felix_bloch_aiDisburse, hAuth]

theorem felix_bloch_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : felix_bloch_aiDisburse st caller amt = none := by
  unfold felix_bloch_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
