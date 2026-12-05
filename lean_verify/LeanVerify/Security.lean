import LeanVerify.Invariants
namespace LeanVerify
theorem herbert_boyer_ai_curve_price_nonzero (supply : Nat) :
    herbert_boyer_aiCurvePrice supply > 0 := by
  unfold herbert_boyer_aiCurvePrice herbert_boyer_aiInitialPrice
  omega

theorem herbert_boyer_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : herbert_boyer_aiDisburse st caller amt = none := by
  simp [herbert_boyer_aiDisburse, hAuth]

theorem herbert_boyer_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : herbert_boyer_aiDisburse st caller amt = none := by
  unfold herbert_boyer_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
