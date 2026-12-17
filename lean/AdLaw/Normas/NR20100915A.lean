import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 15 de setembre del 2010, de transferències de documents del Govern d’Andorra (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20100915A» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [], false, true⟩,
    ⟨8388608000, [], false, true⟩,
    ⟨10485760000, [], false, true⟩,
    ⟨12582912000, [], false, true⟩,
    ⟨14680064000, [], false, true⟩,
    ⟨16777216000, [], false, true⟩,
    ⟨18874368000, [], false, true⟩]
  citas := [
    ⟨2, 4194304000, none, false⟩,
    ⟨1, 16777216000, none, false⟩,
    ⟨0, 18874368000, none, true⟩]

/-- Reglament, del 15 de setembre del 2010, de transferències de documents del Govern d’Andorra

3 remisiones internas, 0 no resuelven. -/
theorem «R20100915A».remisiones : bienFormada «R20100915A» = true ∧ fallos «R20100915A» = [] := by
  decide +kernel

end AdLaw.Normas
