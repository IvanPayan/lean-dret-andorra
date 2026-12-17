import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 2 de desembre del 2009, pel qual s’estableixen normes específiques per a l’organització dels controls oficials dels productes d’origen animal (Text refós sense caràcter oficial) (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20091202A» : Norma where
  articulos := [
    ⟨2097152000, [1, 2, 3], false, true⟩,
    ⟨4194304000, [1, 2], false, true⟩,
    ⟨6291456000, [1, 2, 3, 4], false, true⟩,
    ⟨8388608000, [1, 2, 3, 4, 5, 6, 7, 8, 9], false, true⟩,
    ⟨10485760000, [], false, true⟩,
    ⟨12582912000, [], false, true⟩,
    ⟨14680064000, [], false, true⟩,
    ⟨16777216000, [], false, true⟩,
    ⟨18874368000, [1, 2, 3], false, true⟩,
    ⟨20971520000, [], false, true⟩,
    ⟨23068672000, [1, 2, 3, 4], false, true⟩,
    ⟨25165824000, [1, 2, 3, 4, 6], false, true⟩,
    ⟨27262976000, [], false, true⟩,
    ⟨29360128000, [], false, true⟩]
  citas := [
    ⟨0, 8388608000, none, false⟩,
    ⟨6, 8388608000, some 2, false⟩,
    ⟨2, 10485760000, none, false⟩,
    ⟨3, 12582912000, none, false⟩,
    ⟨4, 14680064000, none, false⟩,
    ⟨1, 16777216000, none, false⟩,
    ⟨5, 16777216000, none, false⟩,
    ⟨8, 25165824000, some 1, false⟩,
    ⟨7, 27262976000, some 17, false⟩]

/-- Reglament, del 2 de desembre del 2009, pel qual s’estableixen normes específiques per a l’organització dels controls oficials dels productes d’origen animal (Text refós sense caràcter oficial)

9 remisiones internas, 0 no resuelven. -/
theorem «R20091202A».remisiones : bienFormada «R20091202A» = true ∧ fallos «R20091202A» = [] := by
  decide +kernel

end AdLaw.Normas
