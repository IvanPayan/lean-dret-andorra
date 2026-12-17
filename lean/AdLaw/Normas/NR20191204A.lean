import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 4 de desembre del 2019, sobre les particularitats i les funcions dels policies auxiliars (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20191204A» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [], false, true⟩,
    ⟨8388608000, [], false, true⟩,
    ⟨10485760000, [], false, true⟩,
    ⟨12582912000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨14680064000, [1, 2, 3], false, true⟩,
    ⟨16777216000, [], false, true⟩,
    ⟨18874368000, [1, 2, 3], false, true⟩]
  citas := []

/-- Reglament, del 4 de desembre del 2019, sobre les particularitats i les funcions dels policies auxiliars

0 remisiones internas, 0 no resuelven. -/
theorem «R20191204A».remisiones : bienFormada «R20191204A» = true ∧ fallos «R20191204A» = [] := by
  decide +kernel

end AdLaw.Normas
