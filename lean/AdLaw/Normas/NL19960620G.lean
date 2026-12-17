import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Llei reguladora de l’ensenyament de l’esquí i de l’exercici de la professió de monitor/a al Principat, del 20 de juny de 1996 (texto servido por el Portal Jurídic el 2026-12-16) -/
def «L19960620G» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [], false, true⟩,
    ⟨8388608000, [], false, true⟩,
    ⟨10485760000, [], false, true⟩,
    ⟨12582912000, [], false, true⟩,
    ⟨14680064000, [], false, true⟩,
    ⟨16777216000, [], false, true⟩,
    ⟨18874368000, [], false, true⟩,
    ⟨20971520000, [], false, true⟩,
    ⟨23068672000, [], false, true⟩,
    ⟨25165824000, [], false, true⟩]
  citas := []

/-- Llei reguladora de l’ensenyament de l’esquí i de l’exercici de la professió de monitor/a al Principat, del 20 de juny de 1996

0 remisiones internas, 0 no resuelven. -/
theorem «L19960620G».remisiones : bienFormada «L19960620G» = true ∧ fallos «L19960620G» = [] := by
  decide +kernel

end AdLaw.Normas
