{
  name: "GEO",
  index: "world",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "",
  type: "box",
  size: [300.0, 120.0, 280.0],
  material: "air",
  invisible: 1
}

{
  name: "GEO",
  index: "LAr_main",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "world",
  type: "box",
  size: [255.0, 80.0, 235.0],
  position: [0.0, 0.0, 0.0],
  material: "delta_lar",
  color: [0.35, 0.55, 0.8, 0.12],
  drawstyle: "solid"
}

{
  name: "GEO",
  index: "PTFE_Back_Reflector",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [247.5, 1.0, 225.0],
  position: [0.0, -4.75, 0.0],
  material: "delta_ptfe",
  coating_material: "delta_ptfe",
  color: [0.9, 0.9, 0.9, 0.5],
  drawstyle: "solid"
}

{
  name: "GEO",
  index: "Lower_LAr_Gap",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [247.5, 0.5, 225.0],
  position: [0.0, -3.25, 0.0],
  material: "delta_lar",
  color: [0.3, 0.6, 0.9, 0.1],
  drawstyle: "solid"
}

{
  name: "GEO",
  index: "PMMA_BBT_Waveguide",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [247.5, 2.75, 225.0],
  position: [0.0, 0.0, 0.0],
  material: "delta_pmma_bbt",
  color: [0.1, 0.75, 0.35, 0.25],
  drawstyle: "solid"
}

{
  name: "GEO",
  index: "Upper_LAr_Gap",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [247.5, 0.5, 225.0],
  position: [0.0, 3.25, 0.0],
  material: "delta_lar",
  color: [0.3, 0.6, 0.9, 0.1],
  drawstyle: "solid"
}

{
  name: "GEO",
  index: "Fused_Silica_Substrate",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [247.5, 0.875, 225.0],
  position: [0.0, 4.625, 0.0],
  material: "delta_fused_silica",
  color: [0.65, 0.8, 0.95, 0.25],
  drawstyle: "solid"
}

{
  name: "GEO",
  index: "PTP",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [247.5, 0.00025, 225.0],
  position: [0.0, 5.50025, 0.0],
  material: "delta_ptp",
  surface_type: "dielectric_dielectric",
  finish: "polished",
  model: "unified",
  polish: 1.0,
  sigma_alpha: 0.0,
  color: [0.9, 0.15, 0.15, 0.5],
  drawstyle: "solid"
}

{
  name: "GEO",
  index: "genVol",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [247.5, 25.0, 225.0],
  position: [0.0, 30.5005, 0.0],
  material: "delta_lar",
  color: [1.0, 0.8, 0.1, 0.08],
  drawstyle: "solid"
}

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
  pos_table: "PMTINFO_advanced_delta",
  orientation: "manual",
  color: [0.8, 0.85, 0.9, 0.9]
}

{
  name: "GEO",
  index: "ESR_xneg",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [0.05, 4.125, 229.0],
  position: [-247.55, 1.375, 0.0],
  material: "delta_esr",
  coating_material: "delta_esr",
  color: [0.85, 0.85, 0.9, 0.35],
  drawstyle: "solid"
}

{
  name: "GEO",
  index: "ESR_xpos",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [0.05, 4.125, 229.0],
  position: [247.55, 1.375, 0.0],
  material: "delta_esr",
  coating_material: "delta_esr",
  color: [0.85, 0.85, 0.9, 0.35],
  drawstyle: "solid"
}

{
  name: "GEO",
  index: "ESR_zneg",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [247.5, 4.125, 0.1],
  position: [0.0, 1.375, -229.1],
  material: "delta_esr",
  coating_material: "delta_esr",
  color: [0.85, 0.85, 0.9, 0.35],
  drawstyle: "solid"
}

{
  name: "GEO",
  index: "ESR_zpos",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [247.5, 4.125, 0.1],
  position: [0.0, 1.375, 229.1],
  material: "delta_esr",
  coating_material: "delta_esr",
  color: [0.85, 0.85, 0.9, 0.35],
  drawstyle: "solid"
}
