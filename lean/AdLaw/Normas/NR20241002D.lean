import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 2 d’octubre del 2024, del procediment de mobilitat dels funcionaris del Cos Especial de la Carrera Diplomàtica (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20241002D» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [1, 2], false, true⟩,
    ⟨6291456000, [1, 2, 3, 4], false, true⟩,
    ⟨8388608000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨10485760000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨12582912000, [1, 2, 3, 4, 5, 6, 7, 8], false, true⟩,
    ⟨14680064000, [1, 2, 3, 4, 5], false, true⟩]
  citas := [
    ⟨3, 8388608000, some 3, false⟩,
    ⟨0, 10485760000, some 3, false⟩,
    ⟨1, 10485760000, some 4, false⟩,
    ⟨2, 10485760000, some 1, false⟩]

/-- Reglament, del 2 d’octubre del 2024, del procediment de mobilitat dels funcionaris del Cos Especial de la Carrera Diplomàtica

4 remisiones internas, 0 no resuelven. -/
theorem «R20241002D».remisiones : bienFormada «R20241002D» = true ∧ fallos «R20241002D» = [] := by
  decide +kernel

end AdLaw.Normas
