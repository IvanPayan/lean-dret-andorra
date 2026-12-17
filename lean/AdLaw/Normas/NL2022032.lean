import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Llei 32/2022, del 14 de setembre, per a la promoció de la sostenibilitat del desenvolupament urbanístic i del turisme, i de modificació de la Llei general d’ordenació del territori i urbanisme, del 29 de desembre del 2000, i de la Llei 16/2017, del 13 de juliol, general de l’allotjament turístic (Text refós sense caràcter oficial) (texto servido por el Portal Jurídic el 2026-12-17) -/
def «L2022032» : Norma where
  articulos := [
    ⟨2097152000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨4194304000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨6291456000, [], true, true⟩,
    ⟨8388608000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨10485760000, [], false, true⟩,
    ⟨12582912000, [2], false, true⟩]
  citas := [
    ⟨0, 6291456000, none, false⟩,
    ⟨1, 6291456000, none, false⟩]

/-- Llei 32/2022, del 14 de setembre, per a la promoció de la sostenibilitat del desenvolupament urbanístic i del turisme, i de modificació de la Llei general d’ordenació del territori i urbanisme, del 29 de desembre del 2000, i de la Llei 16/2017, del 13 de juliol, general de l’allotjament turístic (Text refós sense caràcter oficial)

2 remisiones internas, 2 no resuelven:
* cita 0: Disposició transitòria segona. Sol·licituds d’autorització dels habitatges d’ús turístic presentades abans de l’entrada en vigor d’aquesta Llei → «article 3» (implícita): `sinContenido`
* cita 1: Disposició transitòria segona. Sol·licituds d’autorització dels habitatges d’ús turístic presentades abans de l’entrada en vigor d’aquesta Llei → «article 3» (implícita): `sinContenido` -/
theorem «L2022032».remisiones : bienFormada «L2022032» = true ∧ fallos «L2022032» = [
      ⟨0, .sinContenido⟩,
      ⟨1, .sinContenido⟩] := by
  decide +kernel

end AdLaw.Normas
