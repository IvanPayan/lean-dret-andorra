import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 12 de febrer del 2025, de publicació dels documents descriptius de les proves oficials de batxillerat professional del sistema educatiu andorrà de les branques amb programes educatius renovats (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20250212A» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [1, 2], false, true⟩,
    ⟨6291456000, [], false, true⟩,
    ⟨8388608000, [], false, true⟩,
    ⟨10485760000, [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11], false, true⟩,
    ⟨12582912000, [1, 2], false, true⟩]
  citas := []

/-- Reglament, del 12 de febrer del 2025, de publicació dels documents descriptius de les proves oficials de batxillerat professional del sistema educatiu andorrà de les branques amb programes educatius renovats

0 remisiones internas, 0 no resuelven. -/
theorem «R20250212A».remisiones : bienFormada «R20250212A» = true ∧ fallos «R20250212A» = [] := by
  decide +kernel

end AdLaw.Normas
