import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 17 d’agost del 2022, relatiu als requisits de les instal·lacions de mineria de criptoactius en allò referent al seu impacte sobre el sistema elèctric (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20220817B» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [1, 2], false, true⟩,
    ⟨6291456000, [1, 2, 3, 4, 5, 6, 7], false, true⟩,
    ⟨8388608000, [1, 2, 3], false, true⟩,
    ⟨10485760000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨12582912000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨14680064000, [], false, true⟩,
    ⟨16777216000, [1, 2], false, true⟩,
    ⟨18874368000, [1, 2], false, true⟩,
    ⟨20971520000, [], false, true⟩]
  citas := [
    ⟨0, 6291456000, none, false⟩,
    ⟨3, 8388608000, none, false⟩,
    ⟨2, 10485760000, some 1, false⟩,
    ⟨1, 14680064000, none, false⟩]

/-- Reglament, del 17 d’agost del 2022, relatiu als requisits de les instal·lacions de mineria de criptoactius en allò referent al seu impacte sobre el sistema elèctric

4 remisiones internas, 0 no resuelven. -/
theorem «R20220817B».remisiones : bienFormada «R20220817B» = true ∧ fallos «R20220817B» = [] := by
  decide +kernel

end AdLaw.Normas
