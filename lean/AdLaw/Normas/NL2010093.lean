import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Llei 93/2010, del 16 de desembre, de mesures de promoció de l’activitat econòmica i social, i de racionalització i d’optimització dels recursos de l’Administració (Text refós sense caràcter oficial) (texto servido por el Portal Jurídic el 2026-12-17) -/
def «L2010093» : Norma where
  articulos := [
    ⟨2097152000, [1, 2, 3], false, true⟩,
    ⟨4194304000, [1, 2], false, true⟩,
    ⟨6291456000, [], true, true⟩,
    ⟨8388608000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨10485760000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨12582912000, [], true, true⟩,
    ⟨14680064000, [], false, true⟩,
    ⟨16777216000, [1, 2], false, true⟩,
    ⟨18874368000, [], true, true⟩,
    ⟨20971520000, [], false, true⟩,
    ⟨23068672000, [1, 2], false, true⟩,
    ⟨25165824000, [], true, true⟩,
    ⟨27262976000, [], true, true⟩,
    ⟨29360128000, [], false, true⟩,
    ⟨31457280000, [], false, true⟩,
    ⟨33554432000, [1, 2], false, true⟩,
    ⟨35651584000, [1, 2], false, true⟩,
    ⟨37748736000, [1, 3], false, true⟩,
    ⟨39845888000, [], true, true⟩,
    ⟨41943040000, [1, 2], false, true⟩,
    ⟨44040192000, [], false, true⟩,
    ⟨46137344000, [], true, true⟩,
    ⟨48234496000, [1, 2, 3], false, true⟩,
    ⟨50331648000, [1, 2, 3, 4, 5, 6, 7, 8, 9], false, true⟩,
    ⟨52428800000, [1, 2, 3, 5], false, true⟩,
    ⟨54525952000, [1, 2, 3], false, true⟩,
    ⟨56623104000, [1, 2, 3], false, true⟩,
    ⟨58720256000, [], false, true⟩,
    ⟨60817408000, [1, 2, 3, 4, 5, 6], true, true⟩,
    ⟨62914560000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨65011712000, [1, 2], false, true⟩,
    ⟨67108864000, [1, 2], false, true⟩]
  citas := [
    ⟨1, 27262976000, none, false⟩,
    ⟨2, 37748736000, none, false⟩,
    ⟨3, 39845888000, none, false⟩,
    ⟨0, 62914560000, none, false⟩]

/-- Llei 93/2010, del 16 de desembre, de mesures de promoció de l’activitat econòmica i social, i de racionalització i d’optimització dels recursos de l’Administració (Text refós sense caràcter oficial)

4 remisiones internas, 2 no resuelven:
* cita 1: Disposició addicional. Autorització per concertar operacions de crèdit mitjançant un aval → «articles 13, 18 i 19» (implícita): `sinContenido`
* cita 3: Disposició addicional. Autorització per concertar operacions de crèdit mitjançant un aval → «articles 13, 18 i 19» (implícita): `sinContenido` -/
theorem «L2010093».remisiones : bienFormada «L2010093» = true ∧ fallos «L2010093» = [
      ⟨1, .sinContenido⟩,
      ⟨3, .sinContenido⟩] := by
  decide +kernel

end AdLaw.Normas
