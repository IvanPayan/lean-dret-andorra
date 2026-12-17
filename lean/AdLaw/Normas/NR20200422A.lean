import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 22 d'abril del 2020, sobre la informació de preus dels productes, la informació de preus per unitat de mesura i la informació de preus dels productes exposats als aparadors exteriors dels establiments comercials (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20200422A» : Norma where
  articulos := [
    ⟨2097152000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [1, 2, 3, 4, 5, 6, 7, 8, 9], false, true⟩,
    ⟨8388608000, [1, 2], false, true⟩,
    ⟨10485760000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨12582912000, [1, 2, 3], false, true⟩,
    ⟨14680064000, [], false, true⟩,
    ⟨16777216000, [], false, true⟩]
  citas := [
    ⟨4, 4194304000, none, false⟩,
    ⟨0, 8388608000, none, true⟩,
    ⟨2, 8388608000, none, true⟩,
    ⟨3, 8388608000, none, true⟩,
    ⟨1, 10485760000, none, false⟩,
    ⟨5, 10485760000, none, false⟩]

/-- Reglament, del 22 d'abril del 2020, sobre la informació de preus dels productes, la informació de preus per unitat de mesura i la informació de preus dels productes exposats als aparadors exteriors dels establiments comercials

6 remisiones internas, 0 no resuelven. -/
theorem «R20200422A».remisiones : bienFormada «R20200422A» = true ∧ fallos «R20200422A» = [] := by
  decide +kernel

end AdLaw.Normas
