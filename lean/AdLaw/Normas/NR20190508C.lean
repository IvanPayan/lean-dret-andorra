import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 8 de maig del 2019, de desenvolupament de la Llei 12/2017, del 22 de juny, d’ordenació i supervisió d’assegurances i reassegurances del Principat d’Andorra per a certes delegacions en el Principat d’Andorra (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20190508C» : Norma where
  articulos := [
    ⟨2097152000, [1, 2, 3, 4, 5, 6, 7], false, true⟩,
    ⟨4194304000, [1], false, true⟩,
    ⟨6291456000, [1, 2], false, true⟩,
    ⟨8388608000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨10485760000, [], false, true⟩,
    ⟨12582912000, [], false, true⟩]
  citas := [
    ⟨0, 4194304000, none, true⟩,
    ⟨1, 4194304000, some 1, false⟩,
    ⟨2, 4194304000, some 1, false⟩,
    ⟨3, 4194304000, some 2, false⟩,
    ⟨4, 4194304000, some 2, false⟩,
    ⟨6, 4194304000, none, false⟩,
    ⟨5, 6291456000, some 1, true⟩]

/-- Reglament, del 8 de maig del 2019, de desenvolupament de la Llei 12/2017, del 22 de juny, d’ordenació i supervisió d’assegurances i reassegurances del Principat d’Andorra per a certes delegacions en el Principat d’Andorra

7 remisiones internas, 2 no resuelven:
* cita 3: Article 3. Competències del director general de l’AFA en relació amb la subjecció al règim de supervisió simplificada → «article 2, apartat 2» (implícita): `apartadoNoExiste`
* cita 4: Article 3. Competències del director general de l’AFA en relació amb la subjecció al règim de supervisió simplificada → «article 2, apartat 2» (implícita): `apartadoNoExiste` -/
theorem «R20190508C».remisiones : bienFormada «R20190508C» = true ∧ fallos «R20190508C» = [
      ⟨3, .apartadoNoExiste⟩,
      ⟨4, .apartadoNoExiste⟩] := by
  decide +kernel

end AdLaw.Normas
