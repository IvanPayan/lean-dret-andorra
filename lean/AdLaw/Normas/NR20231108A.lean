import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 8 de novembre del 2023, del preu públic i del cost de referència del servei de rehabilitació funcional (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20231108A» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [1, 2], false, true⟩,
    ⟨8388608000, [], false, true⟩,
    ⟨10485760000, [1, 2], false, true⟩,
    ⟨12582912000, [], false, true⟩,
    ⟨14680064000, [1, 2, 3], false, true⟩,
    ⟨16777216000, [1, 2], false, true⟩,
    ⟨18874368000, [], false, true⟩,
    ⟨20971520000, [], false, true⟩]
  citas := []

/-- Reglament, del 8 de novembre del 2023, del preu públic i del cost de referència del servei de rehabilitació funcional

0 remisiones internas, 0 no resuelven. -/
theorem «R20231108A».remisiones : bienFormada «R20231108A» = true ∧ fallos «R20231108A» = [] := by
  decide +kernel

end AdLaw.Normas
