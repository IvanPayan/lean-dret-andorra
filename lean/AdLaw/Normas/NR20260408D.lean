import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 8 d'abril del 2026, relatiu a la creació de l’ajut al foment de la diversificació agrària per a la producció de productes agraris i productes alimentaris de qualitat (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20260408D» : Norma where
  articulos := [
    ⟨2097152000, [1, 2], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [1, 2], false, true⟩,
    ⟨8388608000, [1, 2, 3], false, true⟩,
    ⟨10485760000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨12582912000, [1, 2], false, true⟩,
    ⟨14680064000, [1, 2, 3, 4, 5, 6, 7, 8, 9, 10], false, true⟩,
    ⟨16777216000, [1, 2], false, true⟩]
  citas := [
    ⟨0, 8388608000, none, false⟩]

/-- Reglament, del 8 d'abril del 2026, relatiu a la creació de l’ajut al foment de la diversificació agrària per a la producció de productes agraris i productes alimentaris de qualitat

1 remisiones internas, 0 no resuelven. -/
theorem «R20260408D».remisiones : bienFormada «R20260408D» = true ∧ fallos «R20260408D» = [] := by
  decide +kernel

end AdLaw.Normas
