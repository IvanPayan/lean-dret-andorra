import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 23 de novembre del 2022, del règim sancionador del Codi de la circulació (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20221123F» : Norma where
  articulos := [
    ⟨2097152000, [1, 2], false, true⟩,
    ⟨4194304000, [4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 72, 73, 75, 76, 77, 78, 79, 80, 82, 83, 86, 87, 88, 89, 90, 91, 93, 95, 96, 97, 98, 99, 100, 103, 104, 105, 106, 107, 108], false, true⟩]
  citas := []

/-- Reglament, del 23 de novembre del 2022, del règim sancionador del Codi de la circulació

0 remisiones internas, 0 no resuelven. -/
theorem «R20221123F».remisiones : bienFormada «R20221123F» = true ∧ fallos «R20221123F» = [] := by
  decide +kernel

end AdLaw.Normas
