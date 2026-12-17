import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, de 2 de juny de 1993, d'estructura, organització i règim de funcionament del Laboratori Central de Salut Pública (LCSP) (texto servido por el Portal Jurídic el 2026-12-16) -/
def «R19930602A» : Norma where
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
    ⟨25165824000, [], false, true⟩,
    ⟨27262976000, [], false, true⟩,
    ⟨29360128000, [], false, true⟩]
  citas := [
    ⟨0, 16777216000, none, false⟩,
    ⟨1, 16777216000, none, false⟩,
    ⟨2, 18874368000, none, false⟩]

/-- Reglament, de 2 de juny de 1993, d'estructura, organització i règim de funcionament del Laboratori Central de Salut Pública (LCSP)

3 remisiones internas, 0 no resuelven. -/
theorem «R19930602A».remisiones : bienFormada «R19930602A» = true ∧ fallos «R19930602A» = [] := by
  decide +kernel

end AdLaw.Normas
