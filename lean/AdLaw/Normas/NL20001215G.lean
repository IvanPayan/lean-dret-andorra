import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Llei dels agents i gestors immobiliaris, del 15 de desembre del 2000 (Text refós sense caràcter oficial) (texto servido por el Portal Jurídic el 2026-12-17) -/
def «L20001215G» : Norma where
  articulos := [
    ⟨2097152000, [1, 2, 3, 4], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨8388608000, [], false, true⟩,
    ⟨10485760000, [], false, true⟩,
    ⟨12582912000, [1, 2, 3, 4], false, true⟩,
    ⟨14680064000, [1, 2], false, true⟩,
    ⟨16777216000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨18874368000, [1, 2, 3, 4, 5, 6, 7], false, true⟩]
  citas := [
    ⟨1, 2097152000, none, false⟩,
    ⟨3, 2097152000, none, false⟩,
    ⟨11, 2097152000, none, false⟩,
    ⟨14, 2097152000, none, false⟩,
    ⟨2, 6291456000, none, false⟩,
    ⟨5, 6291456000, some 1, false⟩,
    ⟨6, 6291456000, some 2, false⟩,
    ⟨7, 6291456000, some 3, false⟩,
    ⟨8, 6291456000, some 5, false⟩,
    ⟨9, 6291456000, some 4, false⟩,
    ⟨10, 6291456000, some 2, false⟩,
    ⟨12, 6291456000, none, true⟩,
    ⟨16, 6291456000, none, true⟩,
    ⟨18, 6291456000, none, false⟩,
    ⟨19, 6291456000, none, false⟩,
    ⟨20, 6291456000, some 4, false⟩,
    ⟨21, 6291456000, some 5, false⟩,
    ⟨13, 8388608000, none, true⟩,
    ⟨17, 8388608000, none, true⟩,
    ⟨15, 10485760000, none, false⟩,
    ⟨0, 16777216000, none, true⟩,
    ⟨4, 16777216000, none, false⟩]

/-- Llei dels agents i gestors immobiliaris, del 15 de desembre del 2000 (Text refós sense caràcter oficial)

22 remisiones internas, 0 no resuelven. -/
theorem «L20001215G».remisiones : bienFormada «L20001215G» = true ∧ fallos «L20001215G» = [] := by
  decide +kernel

end AdLaw.Normas
