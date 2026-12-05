import LeanVerify.Correctness
namespace LeanVerify
def edward_mills_purcell_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (edward_mills_purcell_aiDisburse edward_mills_purcell_aiInitReserve 7 200).isSome = true := by decide
example : edward_mills_purcell_aiDisburse edward_mills_purcell_aiInitReserve 9 200 = none := by decide
example : edward_mills_purcell_aiDisburse edward_mills_purcell_aiInitReserve 7 600 = none := by decide
end LeanVerify
