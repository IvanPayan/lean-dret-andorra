import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Llei 1/2021, del 28 de gener, de modificació de la Llei 16/2020, del 4 de desembre, de noves mesures excepcionals i urgents per la situació d’emergència sanitària causada per la pandèmia del SARS-CoV-2 (Text refós sense caràcter oficial) (texto servido por el Portal Jurídic el 2026-12-17) -/
def «L2021001» : Norma where
  articulos := [
    ⟨2097152000, [2], false, true⟩,
    ⟨4194304000, [6], false, true⟩,
    ⟨6291456000, [3], false, true⟩,
    ⟨8388608000, [1, 2, 7], false, true⟩,
    ⟨10485760000, [4], false, true⟩,
    ⟨12582912000, [5, 6], false, true⟩,
    ⟨14680064000, [11], false, true⟩,
    ⟨16777216000, [6], false, true⟩,
    ⟨18874368000, [3], false, true⟩,
    ⟨20971520000, [2, 3], false, true⟩]
  citas := [
    ⟨0, 2097152000, none, true⟩,
    ⟨1, 8388608000, none, true⟩,
    ⟨4, 8388608000, none, true⟩,
    ⟨2, 12582912000, none, true⟩,
    ⟨3, 33554432000, none, false⟩]

/-- Llei 1/2021, del 28 de gener, de modificació de la Llei 16/2020, del 4 de desembre, de noves mesures excepcionals i urgents per la situació d’emergència sanitària causada per la pandèmia del SARS-CoV-2 (Text refós sense caràcter oficial)

5 remisiones internas, 1 no resuelven:
* cita 3: Disposició transitòria única. Suspensions temporals dels contractes de treball o reduccions de la jornada laboral autoritzades amb anterioritat → «article 16» (implícita): `articuloNoExiste` -/
theorem «L2021001».remisiones : bienFormada «L2021001» = true ∧ fallos «L2021001» = [
      ⟨3, .articuloNoExiste⟩] := by
  decide +kernel

end AdLaw.Normas
