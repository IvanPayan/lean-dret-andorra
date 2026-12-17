import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Llei 2/2012, del 15 de març, de mesures de contenció de la despesa pública en matèria de personal (Text refós sense caràcter oficial) (texto servido por el Portal Jurídic el 2026-12-17) -/
def «L2012002» : Norma where
  articulos := [
    ⟨2097152000, [1, 2, 3], false, true⟩,
    ⟨4194304000, [], true, true⟩,
    ⟨6291456000, [1, 2, 3], false, true⟩,
    ⟨8388608000, [], false, true⟩,
    ⟨10485760000, [1, 2, 3], false, true⟩,
    ⟨12582912000, [1, 2, 3, 4], false, true⟩,
    ⟨14680064000, [], false, true⟩,
    ⟨16777216000, [1, 2], false, true⟩,
    ⟨18874368000, [1, 2, 3], false, true⟩,
    ⟨20971520000, [1, 2, 3], false, true⟩]
  citas := [
    ⟨3, 2097152000, none, false⟩,
    ⟨0, 4194304000, none, false⟩,
    ⟨1, 4194304000, none, false⟩,
    ⟨5, 4194304000, none, false⟩,
    ⟨8, 4194304000, none, false⟩,
    ⟨4, 6291456000, some 1, false⟩,
    ⟨2, 8388608000, none, false⟩,
    ⟨6, 16777216000, none, false⟩,
    ⟨7, 16777216000, none, false⟩]

/-- Llei 2/2012, del 15 de març, de mesures de contenció de la despesa pública en matèria de personal (Text refós sense caràcter oficial)

9 remisiones internas, 4 no resuelven:
* cita 0: Article 3. Criteris d’aplicació → «article 2» (implícita): `sinContenido`
* cita 1: Article 3. Criteris d’aplicació → «article 2» (implícita): `sinContenido`
* cita 5: Disposicions addicionals. Cinquena → «article 2» (implícita): `sinContenido`
* cita 8: Disposicions finals. Segona → «article 2» (implícita): `sinContenido` -/
theorem «L2012002».remisiones : bienFormada «L2012002» = true ∧ fallos «L2012002» = [
      ⟨0, .sinContenido⟩,
      ⟨1, .sinContenido⟩,
      ⟨5, .sinContenido⟩,
      ⟨8, .sinContenido⟩] := by
  decide +kernel

end AdLaw.Normas
