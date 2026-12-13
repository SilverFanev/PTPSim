// Iteration 5: pile optique de l'iteration 4 avec 108 SiPM sur deux bords.
// Les volumes et le reflecteur sont conserves; les coordonnees des SiPM sont
// adaptees a cette pile dont l'axe d'epaisseur est X.
//
// Les tableaux PMTINFO_iteration5 placent 54 capteurs a y=-227 mm et 54 a
// y=+227 mm. Leurs normales sont respectivement -Y et +Y.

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

// Volume commun de LAr, suffisamment grand pour contenir la pile et les SiPM.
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

// Film pTP existant, epaisseur totale 0.002 mm.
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

// Silice fondue de 1.75 mm, accollee au pTP.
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

// Gap LAr de 1.0 mm entre silice et PMMA: il est rempli par LAr_main.

// Guide PMMA FB118 / BBT de 5.5 mm.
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
  color: [0.1, 0.75, 0.35, 0.35],
  drawstyle: "solid"
}

// Reflecteur PTFE de 2 mm, avec 1 mm de LAr entre lui et le PMMA.
{
  name: "GEO",
  index: "PTFE_back_reflector",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [1.0, 225.0, 247.5],
  position: [5.251, 0.0, 0.0],
  material: "delta_ptfe",
  surface: "delta_ptfe",
  color: [0.95, 0.95, 0.95, 0.6],
  drawstyle: "solid"
}

// 108 capteurs, 54 par bord, aux coordonnees transformees depuis l'ancienne
// table PMTINFO_advanced_delta. Les faces sensibles regardent les bords +/-Y.
{
  name: "GEO",
  index: "sipm_edges",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "pmtarray",
  pmt_model: "advanced_delta_sipm",
  pmt_detector_type: "idpmt",
  sensitive_detector: "/mydet/pmt/inner",
  pos_table: "PMTINFO_iteration5",
  orientation: "manual",
  color: [0.8, 0.85, 0.9, 0.9]
}

// Source reperee a 0.1 mm en amont du pTP.
{
  name: "GEO",
  index: "genVol",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [0.001, 1.0, 1.0],
  position: [-5.101, 0.0, 0.0],
  material: "air",
  color: [1.0, 0.8, 0.1, 0.8],
  drawstyle: "solid"
}
