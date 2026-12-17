import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 25 de febrer del 2009, de regulació de la Comissió de Valoració Sociosanitària (COVASS) i d'establiment dels barems per a la valoració de la dependència i dels criteris d'assignació de recursos de suport de la Xarxa d'Atenció Sociosanitària (Text refós sense caràcter oficial) (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20090225B» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [1, 2, 3], false, true⟩,
    ⟨6291456000, [], false, true⟩,
    ⟨8388608000, [1, 2, 3, 4], false, true⟩,
    ⟨10485760000, [1, 2], false, true⟩,
    ⟨12582912000, [], false, true⟩,
    ⟨14680064000, [], false, true⟩,
    ⟨16777216000, [], true, true⟩,
    ⟨18874368000, [], true, true⟩,
    ⟨20971520000, [], true, true⟩,
    ⟨23068672000, [], true, true⟩,
    ⟨25165824000, [], true, true⟩,
    ⟨27262976000, [], false, true⟩,
    ⟨29360128000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨31457280000, [1, 2, 3], false, true⟩,
    ⟨33554432000, [], false, true⟩,
    ⟨35651584000, [1, 2, 3, 4], false, true⟩,
    ⟨37748736000, [], false, true⟩,
    ⟨39845888000, [1, 2, 3, 4], false, true⟩,
    ⟨41943040000, [], false, true⟩,
    ⟨44040192000, [], false, true⟩,
    ⟨46137344000, [], false, true⟩,
    ⟨48234496000, [], false, true⟩,
    ⟨50331648000, [1, 2, 3], false, true⟩,
    ⟨52428800000, [0, 1, 2, 3, 4, 5], false, true⟩,
    ⟨54525952000, [1], false, true⟩,
    ⟨56623104000, [1, 2, 3], false, true⟩,
    ⟨58720256000, [], false, true⟩]
  citas := [
    ⟨3, 8388608000, some 2, true⟩,
    ⟨8, 18874368000, none, false⟩,
    ⟨0, 29360128000, some 6, false⟩,
    ⟨2, 29360128000, some 6, false⟩,
    ⟨4, 52428800000, none, false⟩,
    ⟨6, 52428800000, some 1, false⟩,
    ⟨7, 52428800000, some 2, false⟩,
    ⟨1, 54525952000, none, true⟩,
    ⟨5, 54525952000, none, false⟩]

/-- Reglament, del 25 de febrer del 2009, de regulació de la Comissió de Valoració Sociosanitària (COVASS) i d'establiment dels barems per a la valoració de la dependència i dels criteris d'assignació de recursos de suport de la Xarxa d'Atenció Sociosanitària (Text refós sense caràcter oficial)

9 remisiones internas, 1 no resuelven:
* cita 8: Disposició transitòria → «article 9» (implícita): `sinContenido` -/
theorem «R20090225B».remisiones : bienFormada «R20090225B» = true ∧ fallos «R20090225B» = [
      ⟨8, .sinContenido⟩] := by
  decide +kernel

end AdLaw.Normas
