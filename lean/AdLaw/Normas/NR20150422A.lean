import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 22 d’abril del 2015, de revisió en via administrativa dels actes d’aplicació dels tributs (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20150422A» : Norma where
  articulos := [
    ⟨2097152000, [1, 2], false, true⟩,
    ⟨4194304000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨6291456000, [1, 2, 3, 4], false, true⟩,
    ⟨8388608000, [1, 2], false, true⟩,
    ⟨10485760000, [1, 2, 3, 4], false, true⟩,
    ⟨12582912000, [1, 2], false, true⟩,
    ⟨14680064000, [], false, true⟩,
    ⟨16777216000, [1, 2], false, true⟩,
    ⟨18874368000, [1, 2, 3], false, true⟩,
    ⟨20971520000, [1, 2, 3], false, true⟩,
    ⟨23068672000, [1, 2], false, true⟩,
    ⟨25165824000, [1, 2, 3], false, true⟩,
    ⟨27262976000, [1, 2, 3, 4], false, true⟩,
    ⟨29360128000, [], false, true⟩,
    ⟨31457280000, [1, 2, 3, 4], false, true⟩,
    ⟨33554432000, [], false, true⟩,
    ⟨35651584000, [1, 2, 3], false, true⟩,
    ⟨37748736000, [1, 2, 3], false, true⟩,
    ⟨39845888000, [1, 2, 3], false, true⟩,
    ⟨41943040000, [], false, true⟩,
    ⟨44040192000, [1, 2, 3], false, true⟩,
    ⟨46137344000, [1, 2, 3], false, true⟩,
    ⟨48234496000, [1, 2], false, true⟩,
    ⟨50331648000, [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12], false, true⟩,
    ⟨52428800000, [1, 2, 3, 4, 5, 6, 7, 8], false, true⟩,
    ⟨54525952000, [1, 2], false, true⟩,
    ⟨56623104000, [1, 2, 3, 4], false, true⟩,
    ⟨58720256000, [1, 2], false, true⟩,
    ⟨60817408000, [], false, true⟩,
    ⟨62914560000, [1, 2], false, true⟩,
    ⟨65011712000, [1, 2, 3], false, true⟩,
    ⟨67108864000, [1, 2, 3, 4], false, true⟩]
  citas := [
    ⟨5, 4194304000, none, false⟩,
    ⟨6, 4194304000, some 2, false⟩,
    ⟨7, 4194304000, none, false⟩,
    ⟨8, 4194304000, none, false⟩,
    ⟨2, 29360128000, none, false⟩,
    ⟨4, 29360128000, none, false⟩,
    ⟨1, 31457280000, some 3, false⟩,
    ⟨3, 48234496000, some 7, false⟩,
    ⟨0, 50331648000, none, true⟩,
    ⟨9, 58720256000, none, false⟩]

/-- Reglament, del 22 d’abril del 2015, de revisió en via administrativa dels actes d’aplicació dels tributs

10 remisiones internas, 1 no resuelven:
* cita 3: Article 16 → «article 23, apartat 7» (implícita): `apartadoNoExiste` -/
theorem «R20150422A».remisiones : bienFormada «R20150422A» = true ∧ fallos «R20150422A» = [
      ⟨3, .apartadoNoExiste⟩] := by
  decide +kernel

end AdLaw.Normas
