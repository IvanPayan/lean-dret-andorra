import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament Regulador de les prestacions de reembossament fins al 100% de les tarifes de responsabilitat de la Caixa Andorrana de Seguretat Social (Text refós sense caràcter oficial) (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20110216E» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [1, 2], false, true⟩,
    ⟨8388608000, [1, 2], false, true⟩,
    ⟨10485760000, [], false, true⟩,
    ⟨12582912000, [1, 2], false, true⟩,
    ⟨14680064000, [], false, true⟩,
    ⟨16777216000, [1, 2], false, true⟩,
    ⟨18874368000, [], false, true⟩,
    ⟨20971520000, [1, 2, 3, 4, 5, 6], false, true⟩]
  citas := [
    ⟨3, 6291456000, some 2, false⟩,
    ⟨4, 6291456000, none, false⟩,
    ⟨5, 6291456000, some 1, true⟩,
    ⟨6, 6291456000, some 1, false⟩,
    ⟨7, 6291456000, some 1, false⟩,
    ⟨8, 6291456000, some 2, false⟩,
    ⟨10, 6291456000, some 1, false⟩,
    ⟨11, 6291456000, some 2, false⟩,
    ⟨12, 8388608000, none, false⟩,
    ⟨0, 10485760000, none, true⟩,
    ⟨1, 12582912000, none, true⟩,
    ⟨2, 14680064000, none, true⟩,
    ⟨9, 16777216000, some 2, true⟩,
    ⟨13, 16777216000, some 2, false⟩]

/-- Reglament Regulador de les prestacions de reembossament fins al 100% de les tarifes de responsabilitat de la Caixa Andorrana de Seguretat Social (Text refós sense caràcter oficial)

14 remisiones internas, 0 no resuelven. -/
theorem «R20110216E».remisiones : bienFormada «R20110216E» = true ∧ fallos «R20110216E» = [] := by
  decide +kernel

end AdLaw.Normas
