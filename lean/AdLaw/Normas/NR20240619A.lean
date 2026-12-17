import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 19 de juny del 2024, dels espais compartits de treball o coworking (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20240619A» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [], false, true⟩,
    ⟨8388608000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨10485760000, [1, 2], false, true⟩,
    ⟨12582912000, [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11], false, true⟩,
    ⟨14680064000, [1, 2, 3], false, true⟩]
  citas := [
    ⟨0, 4194304000, none, true⟩,
    ⟨2, 4194304000, none, true⟩,
    ⟨5, 4194304000, none, true⟩,
    ⟨1, 6291456000, none, true⟩,
    ⟨3, 6291456000, none, true⟩,
    ⟨4, 8388608000, none, true⟩]

/-- Reglament, del 19 de juny del 2024, dels espais compartits de treball o coworking

6 remisiones internas, 0 no resuelven. -/
theorem «R20240619A».remisiones : bienFormada «R20240619A» = true ∧ fallos «R20240619A» = [] := by
  decide +kernel

end AdLaw.Normas
