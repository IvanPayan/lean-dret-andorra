import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 20 de juliol del 2016, regulador de la Comissió de Participació de les Entitats Cíviques en l’àmbit dels serveis socials i sociosanitaris (Text refós sense caràcter oficial) (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20160720A» : Norma where
  articulos := [
    ⟨2097152000, [1, 2], false, true⟩,
    ⟨4194304000, [1, 2], false, true⟩,
    ⟨6291456000, [1], false, true⟩,
    ⟨8388608000, [1], false, true⟩,
    ⟨10485760000, [1, 2, 3, 4, 5, 6, 7], false, true⟩]
  citas := [
    ⟨0, 8388608000, some 4, true⟩]

/-- Reglament, del 20 de juliol del 2016, regulador de la Comissió de Participació de les Entitats Cíviques en l’àmbit dels serveis socials i sociosanitaris (Text refós sense caràcter oficial)

1 remisiones internas, 1 no resuelven:
* cita 0: Disposició transitòria → «apartat 4 de l’article 4» (explícita): `apartadoNoExiste` -/
theorem «R20160720A».remisiones : bienFormada «R20160720A» = true ∧ fallos «R20160720A» = [
      ⟨0, .apartadoNoExiste⟩] := by
  decide +kernel

end AdLaw.Normas
