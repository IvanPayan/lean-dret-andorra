import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 17 de febrer del 2010, regulador del contingut dels programes de formació per desenvolupar activitats preventives en matèria de seguretat i salut en el treball (Text refós sense caràcter oficial) (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20100217B» : Norma where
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
    ⟨29360128000, [], false, true⟩,
    ⟨31457280000, [], false, true⟩,
    ⟨33554432000, [], false, true⟩]
  citas := [
    ⟨4, 14680064000, none, true⟩,
    ⟨1, 16777216000, none, false⟩,
    ⟨0, 20971520000, none, false⟩,
    ⟨3, 25165824000, none, true⟩,
    ⟨2, 29360128000, none, false⟩]

/-- Reglament, del 17 de febrer del 2010, regulador del contingut dels programes de formació per desenvolupar activitats preventives en matèria de seguretat i salut en el treball (Text refós sense caràcter oficial)

5 remisiones internas, 0 no resuelven. -/
theorem «R20100217B».remisiones : bienFormada «R20100217B» = true ∧ fallos «R20100217B» = [] := by
  decide +kernel

end AdLaw.Normas
