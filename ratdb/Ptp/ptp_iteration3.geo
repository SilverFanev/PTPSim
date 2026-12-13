// Iteration 3: LAr + pTP + silice fondue + gap LAr + PMMA-BBT FB118.
// Le PMMA absorbe une partie de la lumiere du pTP et la reemet vers 435 nm.
// Les reflecteurs et les SiPM ne sont pas encore inclus.
//
// Toutes les dimensions sont en mm. Les volumes de type "box" utilisent
// des demi-longueurs dans le champ "size"; PTPCoating utilise ses propres
// demi-dimensions.

{
  name: "GEO",
  index: "world",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "",
  type: "box",
  size: [1000.0, 1000.0, 1000.0],
  material: "air",
  invisible: 1
}

// Volume d'argon liquide commun qui contient la source et les composants.
{
  name: "GEO",
  index: "LAr_main",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "world",
  type: "box",
  size: [20.0, 250.0, 250.0],
  position: [0.0, 0.0, 0.0],
  material: "LAr",
  color: [0.35, 0.55, 0.8, 0.15],
  drawstyle: "solid"
}

// Film pTP existant, epaisseur totale 0.002 mm (2 um).
{
  name: "GEO",
  index: "PTP",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "PTPCoating",
  box_length: 0.001,
  box_width: 225.0,
  box_thickness: 247.5,
  position: [-5.0, 0.0, 0.0],
  material: "PTP",
  coating_material: "PTP",
  finish: "polished",
  model: "unified",
  surfaceType: "dielectric_dielectric",
  polish: 1.0,
  sigma_alpha: 0.0,
  coating_color: [0.9, 0.15, 0.15, 0.8],
  drawstyle: "solid"
}

// Silice fondue de 1.75 mm, en contact avec la face +X du pTP.
// Elle occupe x = [-4.999, -3.249] mm.
{
  name: "GEO",
  index: "Fused_Silica_Substrate",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [0.875, 225.0, 247.5],
  position: [-4.124, 0.0, 0.0],
  material: "delta_fused_silica",
  color: [0.65, 0.8, 0.95, 0.45],
  drawstyle: "solid"
}

// L'interstice LAr de 1.0 mm est laisse vide explicitement dans la table GEO:
// il est rempli par le materiau du volume parent LAr_main.
// Le gap occupe x = [-3.249, -2.249] mm.

// PMMA FB118 / BBT de 5.5 mm, apres l'interstice LAr.
// Il occupe x = [-2.249, 3.251] mm et utilise les proprietes optiques
// de delta_pmma_bbt definies dans ptp.ratdb.
{
  name: "GEO",
  index: "PMMA_BBT_FB118",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [2.75, 225.0, 247.5],
  position: [0.501, 0.0, 0.0],
  material: "delta_pmma_bbt",
  color: [0.1, 0.1, 0.1, 0.35],
  drawstyle: "solid"
}

// Volume repere du point de depart, a 0.1 mm en amont du pTP.
//{
//  name: "GEO",
//  index: "genVol",
//  valid_begin: [0, 0],
//  valid_end: [0, 0],
//  mother: "LAr_main",
//  type: "box",
//  size: [0.001, 1.0, 1.0],
//  position: [-5.101, 0.0, 0.0],
//  material: "air",
//  color: [1.0, 0.8, 0.1, 0.8],
//  drawstyle: "solid"
//}
