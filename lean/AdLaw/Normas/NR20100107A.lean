import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 07 de gener del 2010, d’accés als serveis de telecomunicacions sobre fibra òptica (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20100107A» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [], false, true⟩,
    ⟨8388608000, [], false, true⟩,
    ⟨10485760000, [], false, true⟩]
  citas := []

/-- Reglament, del 07 de gener del 2010, d’accés als serveis de telecomunicacions sobre fibra òptica

0 remisiones internas, 0 no resuelven. -/
theorem «R20100107A».remisiones : bienFormada «R20100107A» = true ∧ fallos «R20100107A» = [] := by
  decide +kernel

end AdLaw.Normas
