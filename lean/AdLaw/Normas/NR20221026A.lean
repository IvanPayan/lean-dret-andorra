import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 26 d’octubre del 2022, que desenvolupa la Llei 17/2013, del 10 d’octubre, sobre la introducció de l’euro en el marc de l’Acord monetari signat entre el Principat d’Andorra i la Unió Europea (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20221026A» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨8388608000, [], false, true⟩,
    ⟨10485760000, [1, 2, 4], false, true⟩,
    ⟨12582912000, [1, 2, 3, 4], false, true⟩,
    ⟨14680064000, [], false, true⟩]
  citas := [
    ⟨0, 2097152000, none, false⟩,
    ⟨1, 4194304000, none, false⟩,
    ⟨2, 6291456000, none, false⟩,
    ⟨3, 8388608000, none, false⟩,
    ⟨4, 10485760000, none, false⟩,
    ⟨5, 12582912000, none, false⟩,
    ⟨6, 14680064000, none, false⟩]

/-- Reglament, del 26 d’octubre del 2022, que desenvolupa la Llei 17/2013, del 10 d’octubre, sobre la introducció de l’euro en el marc de l’Acord monetari signat entre el Principat d’Andorra i la Unió Europea

7 remisiones internas, 0 no resuelven. -/
theorem «R20221026A».remisiones : bienFormada «R20221026A» = true ∧ fallos «R20221026A» = [] := by
  decide +kernel

end AdLaw.Normas
