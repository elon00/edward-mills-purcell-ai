import LeanVerify.Invariants
namespace LeanVerify
theorem edward_mills_purcell_ai_curve_price_nonzero (supply : Nat) :
    edward_mills_purcell_aiCurvePrice supply > 0 := by
  unfold edward_mills_purcell_aiCurvePrice edward_mills_purcell_aiInitialPrice
  omega

theorem edward_mills_purcell_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : edward_mills_purcell_aiDisburse st caller amt = none := by
  simp [edward_mills_purcell_aiDisburse, hAuth]

theorem edward_mills_purcell_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : edward_mills_purcell_aiDisburse st caller amt = none := by
  unfold edward_mills_purcell_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
