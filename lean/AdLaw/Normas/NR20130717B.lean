import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 17 de juliol del 2013, pel qual s’estableixen els requisits per al funcionament i l’obtenció de l’autorització administrativa sanitària dels establiments d’ortopèdia i d’audiopròtesis (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20130717B» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [1, 2, 3, 4, 5, 6, 7], false, true⟩,
    ⟨8388608000, [1, 2], false, true⟩,
    ⟨10485760000, [1, 2, 3, 4], false, true⟩,
    ⟨12582912000, [], false, true⟩,
    ⟨14680064000, [], false, true⟩]
  citas := [
    ⟨0, 8388608000, none, true⟩,
    ⟨1, 8388608000, some 2, true⟩]

/-- Reglament, del 17 de juliol del 2013, pel qual s’estableixen els requisits per al funcionament i l’obtenció de l’autorització administrativa sanitària dels establiments d’ortopèdia i d’audiopròtesis

2 remisiones internas, 0 no resuelven. -/
theorem «R20130717B».remisiones : bienFormada «R20130717B» = true ∧ fallos «R20130717B» = [] := by
  decide +kernel

end AdLaw.Normas
