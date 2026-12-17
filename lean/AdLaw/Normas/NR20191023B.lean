import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 23 d’octubre del 2019, d’acreditació dels professionals sanitaris per signar conveni amb la Caixa Andorrana de Seguretat Social (Text refós sense caràcter oficial) (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20191023B» : Norma where
  articulos := [
    ⟨2097152000, [1, 2], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨8388608000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨10485760000, [], false, true⟩]
  citas := [
    ⟨3, 4194304000, none, false⟩,
    ⟨11, 4194304000, none, false⟩,
    ⟨0, 6291456000, some 1, false⟩,
    ⟨1, 6291456000, some 2, false⟩,
    ⟨2, 6291456000, some 6, false⟩,
    ⟨4, 6291456000, none, false⟩,
    ⟨5, 6291456000, some 3, false⟩,
    ⟨6, 6291456000, some 3, true⟩,
    ⟨7, 6291456000, some 3, true⟩,
    ⟨8, 6291456000, some 3, true⟩,
    ⟨9, 6291456000, some 3, false⟩,
    ⟨10, 6291456000, some 4, false⟩,
    ⟨14, 6291456000, some 3, false⟩,
    ⟨15, 6291456000, none, false⟩,
    ⟨16, 6291456000, some 3, false⟩,
    ⟨12, 8388608000, some 4, false⟩,
    ⟨13, 10485760000, none, false⟩,
    ⟨17, 10485760000, none, true⟩]

/-- Reglament, del 23 d’octubre del 2019, d’acreditació dels professionals sanitaris per signar conveni amb la Caixa Andorrana de Seguretat Social (Text refós sense caràcter oficial)

18 remisiones internas, 0 no resuelven. -/
theorem «R20191023B».remisiones : bienFormada «R20191023B» = true ∧ fallos «R20191023B» = [] := by
  decide +kernel

end AdLaw.Normas
