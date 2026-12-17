import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 4 de desembre del 2019, regulador de les especialitats que desenvolupen els membres del Cos de Policia (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20191204B» : Norma where
  articulos := [
    ⟨2097152000, [1, 2], false, true⟩,
    ⟨4194304000, [1, 2, 3], false, true⟩,
    ⟨6291456000, [1, 2], false, true⟩,
    ⟨8388608000, [], false, true⟩,
    ⟨10485760000, [1, 2, 3], false, true⟩,
    ⟨12582912000, [1, 2, 3, 4, 5, 6, 7], false, true⟩,
    ⟨14680064000, [1, 2, 3, 4, 5], false, true⟩]
  citas := [
    ⟨0, 6291456000, none, false⟩,
    ⟨1, 6291456000, none, false⟩,
    ⟨2, 6291456000, none, false⟩,
    ⟨3, 6291456000, none, false⟩,
    ⟨4, 6291456000, none, false⟩,
    ⟨5, 6291456000, none, false⟩,
    ⟨6, 6291456000, none, false⟩,
    ⟨7, 6291456000, none, false⟩,
    ⟨8, 6291456000, none, false⟩,
    ⟨9, 6291456000, none, false⟩,
    ⟨10, 6291456000, none, false⟩,
    ⟨11, 6291456000, none, false⟩,
    ⟨12, 6291456000, none, false⟩,
    ⟨13, 6291456000, none, false⟩,
    ⟨14, 6291456000, none, true⟩,
    ⟨15, 6291456000, none, true⟩,
    ⟨19, 8388608000, none, true⟩,
    ⟨20, 8388608000, none, true⟩,
    ⟨16, 10485760000, none, true⟩,
    ⟨17, 10485760000, some 3, false⟩,
    ⟨18, 14680064000, none, true⟩]

/-- Reglament, del 4 de desembre del 2019, regulador de les especialitats que desenvolupen els membres del Cos de Policia

21 remisiones internas, 0 no resuelven. -/
theorem «R20191204B».remisiones : bienFormada «R20191204B» = true ∧ fallos «R20191204B» = [] := by
  decide +kernel

end AdLaw.Normas
