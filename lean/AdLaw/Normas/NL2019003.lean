import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Llei 3/2019, del 17 de gener, de mesures urgents relatives a l’arrendament d’habitatges (Text refós sense caràcter oficial) (texto servido por el Portal Jurídic el 2026-12-17) -/
def «L2019003» : Norma where
  articulos := [
    ⟨2097152000, [], true, true⟩,
    ⟨4194304000, [], true, true⟩,
    ⟨6291456000, [], true, true⟩,
    ⟨8388608000, [], true, true⟩,
    ⟨10485760000, [], true, true⟩,
    ⟨12582912000, [], true, true⟩,
    ⟨14680064000, [], true, true⟩,
    ⟨16777216000, [], true, true⟩,
    ⟨18874368000, [], true, true⟩,
    ⟨20971520000, [], true, true⟩,
    ⟨23068672000, [], true, true⟩,
    ⟨25165824000, [], true, true⟩,
    ⟨27262976000, [], true, true⟩,
    ⟨29360128000, [], true, true⟩,
    ⟨31457280000, [], true, true⟩,
    ⟨33554432000, [], true, true⟩,
    ⟨35651584000, [], true, true⟩,
    ⟨37748736000, [], true, true⟩,
    ⟨39845888000, [], true, true⟩,
    ⟨41943040000, [13], false, true⟩,
    ⟨44040192000, [1, 2], false, true⟩,
    ⟨46137344000, [2, 5], false, true⟩,
    ⟨48234496000, [3], false, true⟩,
    ⟨50331648000, [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13], false, true⟩,
    ⟨52428800000, [2], false, true⟩,
    ⟨54525952000, [1, 2, 3, 4, 5, 6, 7, 8, 9, 10], false, true⟩]
  citas := [
    ⟨0, 20971520000, none, true⟩,
    ⟨1, 23068672000, none, true⟩,
    ⟨2, 39845888000, none, true⟩,
    ⟨4, 44040192000, none, false⟩,
    ⟨3, 54525952000, some 8, true⟩,
    ⟨5, 54525952000, none, false⟩]

/-- Llei 3/2019, del 17 de gener, de mesures urgents relatives a l’arrendament d’habitatges (Text refós sense caràcter oficial)

6 remisiones internas, 3 no resuelven:
* cita 0: Disposició transitòria primera. Normes aplicables de la Llei d’arrendaments de finques urbanes → «articles 10, 11 i 19» (explícita): `sinContenido`
* cita 1: Disposició transitòria primera. Normes aplicables de la Llei d’arrendaments de finques urbanes → «articles 10, 11 i 19» (explícita): `sinContenido`
* cita 2: Disposició transitòria primera. Normes aplicables de la Llei d’arrendaments de finques urbanes → «articles 10, 11 i 19» (explícita): `sinContenido` -/
theorem «L2019003».remisiones : bienFormada «L2019003» = true ∧ fallos «L2019003» = [
      ⟨0, .sinContenido⟩,
      ⟨1, .sinContenido⟩,
      ⟨2, .sinContenido⟩] := by
  decide +kernel

end AdLaw.Normas
