; HEADER_BLOCK_START
; BambuStudio 02.05.00.66
; model printing time: 19m 38s; total estimated time: 26m 54s
; total layer number: 20
; total filament length [mm] : 2603.08
; total filament volume [cm^3] : 6261.15
; total filament weight [g] : 7.95
; filament_density: 1.27
; filament_diameter: 1.75
; max_z_height: 4.00
; filament: 1
; HEADER_BLOCK_END

; CONFIG_BLOCK_START
; accel_to_decel_enable = 0
; accel_to_decel_factor = 50%
; activate_air_filtration = 0
; additional_cooling_fan_speed = 0
; apply_scarf_seam_on_circles = 1
; apply_top_surface_compensation = 0
; auxiliary_fan = 0
; avoid_crossing_wall_includes_support = 0
; bed_custom_model = 
; bed_custom_texture = 
; bed_exclude_area = 
; bed_temperature_formula = by_first_filament
; before_layer_change_gcode = 
; best_object_pos = 0.7,0.5
; bottom_color_penetration_layers = 3
; bottom_shell_layers = 3
; bottom_shell_thickness = 0
; bottom_surface_density = 100%
; bottom_surface_pattern = monotonic
; bridge_angle = 0
; bridge_flow = 1
; bridge_no_support = 0
; bridge_speed = 50
; brim_object_gap = 0.1
; brim_type = auto_brim
; brim_width = 5
; chamber_temperatures = 0
; change_filament_gcode = ;===== A1mini 20251031 =====\nG392 S0\nM1007 S0\nM620 S[next_extruder]A\nM204 S9000\nG1 Z{max_layer_z + 3.0} F1200\n\nM400\nM106 P1 S0\nM106 P2 S0\n{if old_filament_temp > 142 && next_extruder < 255}\nM104 S[old_filament_temp]\n{endif}\n\nG1 X180 F18000\n\n{if long_retractions_when_cut[previous_extruder]}\nM620.11 S1 I[previous_extruder] E-{retraction_distances_when_cut[previous_extruder]} F1200\n{else}\nM620.11 S0\n{endif}\nM400\n\nM620.1 E F{flush_volumetric_speeds[previous_extruder]/2.4053*60} T{flush_temperatures[previous_extruder]}\nM620.10 A0 F{flush_volumetric_speeds[previous_extruder]/2.4053*60}\nT[next_extruder]\nM620.1 E F{flush_volumetric_speeds[next_extruder]/2.4053*60} T{flush_temperatures[next_extruder]}\nM620.10 A1 F{flush_volumetric_speeds[next_extruder]/2.4053*60} L[flush_length] H[nozzle_diameter] T{flush_temperatures[next_extruder]}\n\nG1 Y90 F9000\n\n{if next_extruder < 255}\n\n{if long_retractions_when_cut[previous_extruder]}\nM620.11 S1 I[previous_extruder] E{retraction_distances_when_cut[previous_extruder]} F{flush_volumetric_speeds[previous_extruder]/2.4053*60}\nM628 S1\nG92 E0\nG1 E{retraction_distances_when_cut[previous_extruder]} F{flush_volumetric_speeds[previous_extruder]/2.4053*60}\nM400\nM629 S1\n{else}\nM620.11 S0\n{endif}\n\nM400\nG92 E0\nM628 S0\n\n{if flush_length_1 > 1}\n; FLUSH_START\n; always use highest temperature to flush\nM400\nM1002 set_filament_type:UNKNOWN\nM109 S[flush_temperatures[next_extruder]]\nM106 P1 S60\n{if flush_length_1 > 23.7}\nG1 E23.7 F{flush_volumetric_speeds[previous_extruder]/2.4053*60} ; do not need pulsatile flushing for start part\nG1 E{(flush_length_1 - 23.7) * 0.02} F50\nG1 E{(flush_length_1 - 23.7) * 0.23} F{flush_volumetric_speeds[previous_extruder]/2.4053*60}\nG1 E{(flush_length_1 - 23.7) * 0.02} F50\nG1 E{(flush_length_1 - 23.7) * 0.23} F{flush_volumetric_speeds[next_extruder]/2.4053*60}\nG1 E{(flush_length_1 - 23.7) * 0.02} F50\nG1 E{(flush_length_1 - 23.7) * 0.23} F{flush_volumetric_speeds[next_extruder]/2.4053*60}\nG1 E{(flush_length_1 - 23.7) * 0.02} F50\nG1 E{(flush_length_1 - 23.7) * 0.23} F{flush_volumetric_speeds[next_extruder]/2.4053*60}\n{else}\nG1 E{flush_length_1} F{flush_volumetric_speeds[previous_extruder]/2.4053*60}\n{endif}\n; FLUSH_END\nG1 E-[old_retract_length_toolchange] F1800\nG1 E[old_retract_length_toolchange] F300\nM400\nM1002 set_filament_type:{filament_type[next_extruder]}\n{endif}\n\n{if flush_length_1 > 45 && flush_length_2 > 1}\n; WIPE\nM400\nM106 P1 S178\nM400 S3\nG1 X-3.5 F18000\nG1 X-13.5 F3000\nG1 X-3.5 F18000\nG1 X-13.5 F3000\nG1 X-3.5 F18000\nG1 X-13.5 F3000\nM400\nM106 P1 S0\n{endif}\n\n{if flush_length_2 > 1}\nM106 P1 S60\n; FLUSH_START\nG1 E{flush_length_2 * 0.18} F{flush_volumetric_speeds[next_extruder]/2.4053*60}\nG1 E{flush_length_2 * 0.02} F50\nG1 E{flush_length_2 * 0.18} F{flush_volumetric_speeds[next_extruder]/2.4053*60}\nG1 E{flush_length_2 * 0.02} F50\nG1 E{flush_length_2 * 0.18} F{flush_volumetric_speeds[next_extruder]/2.4053*60}\nG1 E{flush_length_2 * 0.02} F50\nG1 E{flush_length_2 * 0.18} F{flush_volumetric_speeds[next_extruder]/2.4053*60}\nG1 E{flush_length_2 * 0.02} F50\nG1 E{flush_length_2 * 0.18} F{flush_volumetric_speeds[next_extruder]/2.4053*60}\nG1 E{flush_length_2 * 0.02} F50\n; FLUSH_END\nG1 E-[new_retract_length_toolchange] F1800\nG1 E[new_retract_length_toolchange] F300\n{endif}\n\n{if flush_length_2 > 45 && flush_length_3 > 1}\n; WIPE\nM400\nM106 P1 S178\nM400 S3\nG1 X-3.5 F18000\nG1 X-13.5 F3000\nG1 X-3.5 F18000\nG1 X-13.5 F3000\nG1 X-3.5 F18000\nG1 X-13.5 F3000\nM400\nM106 P1 S0\n{endif}\n\n{if flush_length_3 > 1}\nM106 P1 S60\n; FLUSH_START\nG1 E{flush_length_3 * 0.18} F{flush_volumetric_speeds[next_extruder]/2.4053*60}\nG1 E{flush_length_3 * 0.02} F50\nG1 E{flush_length_3 * 0.18} F{flush_volumetric_speeds[next_extruder]/2.4053*60}\nG1 E{flush_length_3 * 0.02} F50\nG1 E{flush_length_3 * 0.18} F{flush_volumetric_speeds[next_extruder]/2.4053*60}\nG1 E{flush_length_3 * 0.02} F50\nG1 E{flush_length_3 * 0.18} F{flush_volumetric_speeds[next_extruder]/2.4053*60}\nG1 E{flush_length_3 * 0.02} F50\nG1 E{flush_length_3 * 0.18} F{flush_volumetric_speeds[next_extruder]/2.4053*60}\nG1 E{flush_length_3 * 0.02} F50\n; FLUSH_END\nG1 E-[new_retract_length_toolchange] F1800\nG1 E[new_retract_length_toolchange] F300\n{endif}\n\n{if flush_length_3 > 45 && flush_length_4 > 1}\n; WIPE\nM400\nM106 P1 S178\nM400 S3\nG1 X-3.5 F18000\nG1 X-13.5 F3000\nG1 X-3.5 F18000\nG1 X-13.5 F3000\nG1 X-3.5 F18000\nG1 X-13.5 F3000\nM400\nM106 P1 S0\n{endif}\n\n{if flush_length_4 > 1}\nM106 P1 S60\n; FLUSH_START\nG1 E{flush_length_4 * 0.18} F{flush_volumetric_speeds[next_extruder]/2.4053*60}\nG1 E{flush_length_4 * 0.02} F50\nG1 E{flush_length_4 * 0.18} F{flush_volumetric_speeds[next_extruder]/2.4053*60}\nG1 E{flush_length_4 * 0.02} F50\nG1 E{flush_length_4 * 0.18} F{flush_volumetric_speeds[next_extruder]/2.4053*60}\nG1 E{flush_length_4 * 0.02} F50\nG1 E{flush_length_4 * 0.18} F{flush_volumetric_speeds[next_extruder]/2.4053*60}\nG1 E{flush_length_4 * 0.02} F50\nG1 E{flush_length_4 * 0.18} F{flush_volumetric_speeds[next_extruder]/2.4053*60}\nG1 E{flush_length_4 * 0.02} F50\n; FLUSH_END\n{endif}\n\nM629\n\nM400\nM106 P1 S60\nM109 S[new_filament_temp]\nG1 E5 F{flush_volumetric_speeds[next_extruder]/2.4053*60} ;Compensate for filament spillage during waiting temperature\nM400\nG92 E0\nG1 E-[new_retract_length_toolchange] F1800\nM400\nM106 P1 S178\nM400 S3\nG1 X-3.5 F18000\nG1 X-13.5 F3000\nG1 X-3.5 F18000\nG1 X-13.5 F3000\nG1 X-3.5 F18000\nG1 X-13.5 F3000\nG1 X-3.5 F18000\nG1 X-13.5 F3000\nM400\nG1 Z{max_layer_z + 3.0} F3000\nM106 P1 S0\n{if layer_z <= (initial_layer_print_height + 0.001)}\nM204 S[initial_layer_acceleration]\n{else}\nM204 S[default_acceleration]\n{endif}\n{else}\nG1 X[x_after_toolchange] Y[y_after_toolchange] Z[z_after_toolchange] F12000\n{endif}\n\nM622.1 S0\nM9833 F{outer_wall_volumetric_speed/2.4} A0.3 ; cali dynamic extrusion compensation\nM1002 judge_flag filament_need_cali_flag\nM622 J1\n  G92 E0\n  G1 E-[new_retract_length_toolchange] F1800\n  M400\n  \n  M106 P1 S178\n  M400 S7\n  G1 X0 F18000\n  G1 X-13.5 F3000\n  G1 X0 F18000 ;wipe and shake\n  G1 X-13.5 F3000\n  G1 X0 F12000 ;wipe and shake\n  G1 X-13.5 F3000\n  G1 X0 F12000 ;wipe and shake\n  M400\n  M106 P1 S0 \nM623\n\nM621 S[next_extruder]A\nG392 S0\n\nM1007 S1\n
; circle_compensation_manual_offset = 0
; circle_compensation_speed = 200
; close_fan_the_first_x_layers = 3
; compatible_printers_condition = 
; complete_print_exhaust_fan_speed = 70
; cool_plate_temp = 0
; cool_plate_temp_initial_layer = 0
; cooling_filter_enabled = 0
; cooling_perimeter_transition_distance = 10
; cooling_slowdown_logic = uniform_cooling
; counter_coef_1 = 0
; counter_coef_2 = 0.008
; counter_coef_3 = -0.041
; counter_limit_max = 0.033
; counter_limit_min = -0.035
; curr_bed_type = Textured PEI Plate
; default_acceleration = 6000
; default_filament_colour = ""
; default_filament_profile = "Bambu PLA Basic @BBL A1M"
; default_jerk = 0
; default_nozzle_volume_type = Standard
; default_print_profile = 0.20mm Standard @BBL A1M
; deretraction_speed = 30
; detect_floating_vertical_shell = 1
; detect_narrow_internal_solid_infill = 1
; detect_overhang_wall = 1
; detect_thin_wall = 0
; diameter_limit = 50
; different_settings_to_system = ;;
; draft_shield = disabled
; during_print_exhaust_fan_speed = 70
; elefant_foot_compensation = 0
; embedding_wall_into_infill = 0
; enable_arc_fitting = 1
; enable_circle_compensation = 0
; enable_height_slowdown = 0
; enable_long_retraction_when_cut = 2
; enable_overhang_bridge_fan = 1
; enable_overhang_speed = 1
; enable_pre_heating = 0
; enable_pressure_advance = 0
; enable_prime_tower = 1
; enable_support = 0
; enable_support_ironing = 0
; enable_tower_interface_features = 0
; enable_wrapping_detection = 0
; enforce_support_layers = 0
; eng_plate_temp = 70
; eng_plate_temp_initial_layer = 70
; ensure_vertical_shell_thickness = enabled
; exclude_object = 1
; extruder_ams_count = 
; extruder_clearance_dist_to_rod = 56.5
; extruder_clearance_height_to_lid = 180
; extruder_clearance_height_to_rod = 25
; extruder_clearance_max_radius = 73
; extruder_colour = #018001
; extruder_max_nozzle_count = 1
; extruder_nozzle_stats = 
; extruder_offset = 0x0
; extruder_printable_area = 
; extruder_type = Direct Drive
; extruder_variant_list = "Direct Drive Standard"
; fan_cooling_layer_time = 30
; fan_direction = undefine
; fan_max_speed = 90
; fan_min_speed = 40
; filament_adaptive_volumetric_speed = 0
; filament_adhesiveness_category = 300
; filament_bridge_speed = 25
; filament_change_length = 10
; filament_change_length_nc = 10
; filament_colour = #00AE42
; filament_cooling_before_tower = 0
; filament_cost = 30
; filament_density = 1.27
; filament_dev_ams_drying_ams_limitations = 1
; filament_dev_ams_drying_heat_distortion_temperature = 75
; filament_dev_ams_drying_temperature = 65
; filament_dev_ams_drying_time = 12
; filament_dev_chamber_drying_bed_temperature = 80
; filament_dev_chamber_drying_time = 12
; filament_dev_drying_cooling_temperature = 55
; filament_dev_drying_softening_temperature = 60
; filament_diameter = 1.75
; filament_enable_overhang_speed = 1
; filament_end_gcode = "; filament end gcode \n\n"
; filament_extruder_variant = "Direct Drive Standard"
; filament_flow_ratio = 0.95
; filament_flush_temp = 0
; filament_flush_volumetric_speed = 0
; filament_ids = GFG99
; filament_is_support = 0
; filament_map = 1
; filament_map_2 = 0
; filament_map_mode = Auto For Flush
; filament_max_volumetric_speed = 8
; filament_minimal_purge_on_wipe_tower = 15
; filament_notes = 
; filament_nozzle_map = 0
; filament_overhang_1_4_speed = 0
; filament_overhang_2_4_speed = 50
; filament_overhang_3_4_speed = 30
; filament_overhang_4_4_speed = 10
; filament_overhang_totally_speed = 10
; filament_pre_cooling_temperature = 0
; filament_pre_cooling_temperature_nc = 0
; filament_prime_volume = 45
; filament_prime_volume_nc = 60
; filament_printable = 3
; filament_ramming_travel_time = 0
; filament_ramming_travel_time_nc = 0
; filament_ramming_volumetric_speed = -1
; filament_ramming_volumetric_speed_nc = -1
; filament_retract_length_nc = 14
; filament_scarf_gap = 0%
; filament_scarf_height = 10%
; filament_scarf_length = 10
; filament_scarf_seam_type = none
; filament_self_index = 1
; filament_settings_id = "Generic PETG @BBL A1M"
; filament_shrink = 100%
; filament_soluble = 0
; filament_start_gcode = "; filament start gcode\n{if (bed_temperature[current_extruder] >80)||(bed_temperature_initial_layer[current_extruder] >80)}M106 P3 S255\n{elsif (bed_temperature[current_extruder] >60)||(bed_temperature_initial_layer[current_extruder] >60)}M106 P3 S180\n{endif}\n\n{if activate_air_filtration[current_extruder] && support_air_filtration}\nM106 P3 S{during_print_exhaust_fan_speed_num[current_extruder]} \n{endif}"
; filament_tower_interface_pre_extrusion_dist = 10
; filament_tower_interface_pre_extrusion_length = 0
; filament_tower_interface_print_temp = -1
; filament_tower_interface_purge_volume = 20
; filament_tower_ironing_area = 4
; filament_type = PETG
; filament_velocity_adaptation_factor = 1
; filament_vendor = Generic
; filament_volume_map = 0
; filename_format = {input_filename_base}_{filament_type[0]}_{print_time}.gcode
; fill_multiline = 1
; filter_out_gap_fill = 0
; first_layer_print_sequence = 0
; first_x_layer_fan_speed = 0
; flush_into_infill = 0
; flush_into_objects = 0
; flush_into_support = 1
; flush_multiplier = 1
; flush_volumes_matrix = 0,280,280,280,280,0,280,280,280,280,0,280,280,280,280,0
; flush_volumes_vector = 140,140,140,140,140,140,140,140
; full_fan_speed_layer = 0
; fuzzy_skin = none
; fuzzy_skin_point_distance = 0.8
; fuzzy_skin_thickness = 0.3
; gap_infill_speed = 250
; gcode_add_line_number = 0
; gcode_flavor = marlin
; grab_length = 17.4
; group_algo_with_time = 0
; has_scarf_joint_seam = 0
; head_wrap_detect_zone = 156x152,180x152,180x180,156x180
; hole_coef_1 = 0
; hole_coef_2 = -0.008
; hole_coef_3 = 0.23415
; hole_limit_max = 0.22
; hole_limit_min = 0.088
; hot_plate_temp = 70
; hot_plate_temp_initial_layer = 70
; hotend_cooling_rate = 2
; hotend_heating_rate = 2
; impact_strength_z = 10
; independent_support_layer_height = 1
; infill_combination = 0
; infill_direction = 45
; infill_instead_top_bottom_surfaces = 0
; infill_jerk = 9
; infill_lock_depth = 1
; infill_rotate_step = 0
; infill_shift_step = 0.4
; infill_wall_overlap = 15%
; inherits_group = ;;
; initial_layer_acceleration = 500
; initial_layer_flow_ratio = 1
; initial_layer_infill_speed = 105
; initial_layer_jerk = 9
; initial_layer_line_width = 0.5
; initial_layer_print_height = 0.2
; initial_layer_speed = 50
; initial_layer_travel_acceleration = 6000
; inner_wall_acceleration = 0
; inner_wall_jerk = 9
; inner_wall_line_width = 0.45
; inner_wall_speed = 300
; interface_shells = 0
; interlocking_beam = 0
; interlocking_beam_layer_count = 2
; interlocking_beam_width = 0.8
; interlocking_boundary_avoidance = 2
; interlocking_depth = 2
; interlocking_orientation = 22.5
; internal_bridge_support_thickness = 0.8
; internal_solid_infill_line_width = 0.42
; internal_solid_infill_pattern = zig-zag
; internal_solid_infill_speed = 250
; ironing_direction = 45
; ironing_flow = 10%
; ironing_inset = 0.21
; ironing_pattern = zig-zag
; ironing_spacing = 0.15
; ironing_speed = 30
; ironing_type = no ironing
; is_infill_first = 0
; layer_change_gcode = ; layer num/total_layer_count: {layer_num+1}/[total_layer_count]\n; update layer progress\nM73 L{layer_num+1}\nM991 S0 P{layer_num} ;notify layer change
; layer_height = 0.2
; line_width = 0.42
; locked_skeleton_infill_pattern = zigzag
; locked_skin_infill_pattern = crosszag
; long_retractions_when_cut = 0
; long_retractions_when_ec = 0
; machine_end_gcode = ;===== date: 20231229 =====================\n;turn off nozzle clog detect\nG392 S0\n\nM400 ; wait for buffer to clear\nG92 E0 ; zero the extruder\nG1 E-0.8 F1800 ; retract\nG1 Z{max_layer_z + 0.5} F900 ; lower z a little\nG1 X0 Y{first_layer_center_no_wipe_tower[1]} F18000 ; move to safe pos\nG1 X-13.0 F3000 ; move to safe pos\n{if !spiral_mode && print_sequence != "by object"}\nM1002 judge_flag timelapse_record_flag\nM622 J1\nM400 P100\nM971 S11 C11 O0\nM400 P100\nM971 S11 C11 O0\nM400 P100\nM971 S11 C11 O0\nM400 P100\nM971 S11 C11 O0\nM400 P100\nM971 S11 C11 O0\nM400 P100\nM971 S11 C11 O0\nM400 P100\nM971 S11 C11 O0\nM400 P100\nM971 S11 C11 O0\nM400 P100\nM971 S11 C11 O0\nM400 P100\nM971 S11 C11 O0\nM400 P100\nM971 S11 C11 O0\nM400 P100\nM971 S11 C11 O0\nM400 P100\nM971 S11 C11 O0\nM400 P100\nM971 S11 C11 O0\nM400 P100\nM971 S11 C11 O0\nM400 P100\nM971 S11 C11 O0\nM400 P100\nM971 S11 C11 O0\nM400 P100\nM971 S11 C11 O0\nM400 P100\nM971 S11 C11 O0\nM400 P100\nM971 S11 C11 O0\nM400 P100\nM971 S11 C11 O0\nM400 P100\nM971 S11 C11 O0\nM400 P100\nM971 S11 C11 O0\nM400 P100\nM971 S11 C11 O0\nM400 P100\nM971 S11 C11 O0\nM400 P100\nM971 S11 C11 O0\nM400 P100\nM971 S11 C11 O0\nM400 P100\nM971 S11 C11 O0\nM400 P100\nM971 S11 C11 O0\nM400 P100\nM971 S11 C11 O0\nM991 S0 P-1 ;end timelapse at safe pos\nM623\n{endif}\n\nM140 S0 ; turn off bed\nM106 S0 ; turn off fan\nM106 P2 S0 ; turn off remote part cooling fan\nM106 P3 S0 ; turn off chamber cooling fan\n\n;G1 X27 F15000 ; wipe\n\n; pull back filament to AMS\nM620 S255\nG1 X181 F12000\nT255\nG1 X0 F18000\nG1 X-13.0 F3000\nG1 X0 F18000 ; wipe\nM621 S255\n\nM104 S0 ; turn off hotend\n\nM400 ; wait all motion done\nM17 S\nM17 Z0.4 ; lower z motor current to reduce impact if there is something in the bottom\n{if (max_layer_z + 100.0) < 180}\n    G1 Z{max_layer_z + 100.0} F600\n    G1 Z{max_layer_z +98.0}\n{else}\n    G1 Z180 F600\n    G1 Z180\n{endif}\nM400 P100\nM17 R ; restore z current\n\nG90\nG1 X-13 Y180 F3600\n\nG91\nG1 Z-1 F600\nG90\nM83\n\nM220 S100  ; Reset feedrate magnitude\nM201.2 K1.0 ; Reset acc magnitude\nM73.2   R1.0 ;Reset left time magnitude\nM1002 set_gcode_claim_speed_level : 0\n\n;=====printer finish  sound=========\nM17\nM400 S1\nM1006 S1\nM1006 A0 B20 L100 C37 D20 M100 E42 F20 N100\nM1006 A0 B10 L100 C44 D10 M100 E44 F10 N100\nM1006 A0 B10 L100 C46 D10 M100 E46 F10 N100\nM1006 A44 B20 L100 C39 D20 M100 E48 F20 N100\nM1006 A0 B10 L100 C44 D10 M100 E44 F10 N100\nM1006 A0 B10 L100 C0 D10 M100 E0 F10 N100\nM1006 A0 B10 L100 C39 D10 M100 E39 F10 N100\nM1006 A0 B10 L100 C0 D10 M100 E0 F10 N100\nM1006 A0 B10 L100 C44 D10 M100 E44 F10 N100\nM1006 A0 B10 L100 C0 D10 M100 E0 F10 N100\nM1006 A0 B10 L100 C39 D10 M100 E39 F10 N100\nM1006 A0 B10 L100 C0 D10 M100 E0 F10 N100\nM1006 A44 B10 L100 C0 D10 M100 E48 F10 N100\nM1006 A0 B10 L100 C0 D10 M100 E0 F10 N100\nM1006 A44 B20 L100 C41 D20 M100 E49 F20 N100\nM1006 A0 B20 L100 C0 D20 M100 E0 F20 N100\nM1006 A0 B20 L100 C37 D20 M100 E37 F20 N100\nM1006 W\n;=====printer finish  sound=========\nM400 S1\nM18 X Y Z\n
; machine_hotend_change_time = 0
; machine_load_filament_time = 28
; machine_max_acceleration_e = 5000,5000
; machine_max_acceleration_extruding = 20000,20000
; machine_max_acceleration_retracting = 5000,5000
; machine_max_acceleration_travel = 6000,6000
; machine_max_acceleration_x = 6000,6000
; machine_max_acceleration_y = 6000,6000
; machine_max_acceleration_z = 1500,1500
; machine_max_jerk_e = 3,3
; machine_max_jerk_x = 9,9
; machine_max_jerk_y = 9,9
; machine_max_jerk_z = 5,5
; machine_max_speed_e = 30,30
; machine_max_speed_x = 500,200
; machine_max_speed_y = 500,200
; machine_max_speed_z = 30,30
; machine_min_extruding_rate = 0,0
; machine_min_travel_rate = 0,0
; machine_pause_gcode = M400 U1
; machine_prepare_compensation_time = 260
; machine_start_gcode = ;===== machine: A1 mini =========================\n;===== date: 20251031 ==================\n\n;===== start to heat heatbead&hotend==========\nM1002 gcode_claim_action : 2\nM1002 set_filament_type:{filament_type[initial_no_support_extruder]}\nM104 S170\nM140 S[bed_temperature_initial_layer_single]\nG392 S0 ;turn off clog detect\nM9833.2\n;=====start printer sound ===================\nM17\nM400 S1\nM1006 S1\nM1006 A0 B0 L100 C37 D10 M100 E37 F10 N100\nM1006 A0 B0 L100 C41 D10 M100 E41 F10 N100\nM1006 A0 B0 L100 C44 D10 M100 E44 F10 N100\nM1006 A0 B10 L100 C0 D10 M100 E0 F10 N100\nM1006 A43 B10 L100 C39 D10 M100 E46 F10 N100\nM1006 A0 B0 L100 C0 D10 M100 E0 F10 N100\nM1006 A0 B0 L100 C39 D10 M100 E43 F10 N100\nM1006 A0 B0 L100 C0 D10 M100 E0 F10 N100\nM1006 A0 B0 L100 C41 D10 M100 E41 F10 N100\nM1006 A0 B0 L100 C44 D10 M100 E44 F10 N100\nM1006 A0 B0 L100 C49 D10 M100 E49 F10 N100\nM1006 A0 B0 L100 C0 D10 M100 E0 F10 N100\nM1006 A44 B10 L100 C39 D10 M100 E48 F10 N100\nM1006 A0 B0 L100 C0 D10 M100 E0 F10 N100\nM1006 A0 B0 L100 C39 D10 M100 E44 F10 N100\nM1006 A0 B0 L100 C0 D10 M100 E0 F10 N100\nM1006 A43 B10 L100 C39 D10 M100 E46 F10 N100\nM1006 W\nM18\n;=====avoid end stop =================\nG91\nG380 S2 Z30 F1200\nG380 S3 Z-20 F1200\nG1 Z5 F1200\nG90\n\n;===== reset machine status =================\nM204 S6000\n\nM630 S0 P0\nG91\nM17 Z0.3 ; lower the z-motor current\n\nG90\nM17 X0.7 Y0.9 Z0.5 ; reset motor current to default\nM960 S5 P1 ; turn on logo lamp\nG90\nM83\nM220 S100 ;Reset Feedrate\nM221 S100 ;Reset Flowrate\nM73.2   R1.0 ;Reset left time magnitude\n;====== cog noise reduction=================\nM982.2 S1 ; turn on cog noise reduction\n\n;===== prepare print temperature and material ==========\nM400\nM18\nM109 S100 H170\nM104 S170\nM400\nM17\nM400\nG28 X\n\nM211 X0 Y0 Z0 ;turn off soft endstop ; turn off soft endstop to prevent protential logic problem\n\nM975 S1 ; turn on\n\nG1 X0.0 F30000\nG1 X-13.5 F3000\n\nM620 M ;enable remap\nM620 S[initial_no_support_extruder]A   ; switch material if AMS exist\n    G392 S0 ;turn on clog detect\n    M1002 gcode_claim_action : 4\n    M400\n    M1002 set_filament_type:UNKNOWN\n    M109 S[nozzle_temperature_initial_layer]\n    M104 S250\n    M400\n    T[initial_no_support_extruder]\n    G1 X-13.5 F3000\n    M400\n    M620.1 E F{flush_volumetric_speeds[initial_no_support_extruder]/2.4053*60} T{flush_temperatures[initial_no_support_extruder]}\n    M109 S250 ;set nozzle to common flush temp\n    M106 P1 S0\n    G92 E0\n    G1 E50 F200\n    M400\n    M1002 set_filament_type:{filament_type[initial_no_support_extruder]}\n    M104 S{flush_temperatures[initial_no_support_extruder]}\n    G92 E0\n    G1 E50 F{flush_volumetric_speeds[initial_no_support_extruder]/2.4053*60}\n    M400\n    M106 P1 S178\n    G92 E0\n    G1 E5 F{flush_volumetric_speeds[initial_no_support_extruder]/2.4053*60}\n    M109 S{nozzle_temperature_initial_layer[initial_no_support_extruder]-20} ; drop nozzle temp, make filament shink a bit\n    M104 S{nozzle_temperature_initial_layer[initial_no_support_extruder]-40}\n    G92 E0\n    G1 E-0.5 F300\n\n    G1 X0 F30000\n    G1 X-13.5 F3000\n    G1 X0 F30000 ;wipe and shake\n    G1 X-13.5 F3000\n    G1 X0 F12000 ;wipe and shake\n    G1 X0 F30000\n    G1 X-13.5 F3000\n    M109 S{nozzle_temperature_initial_layer[initial_no_support_extruder]-40}\n    G392 S0 ;turn off clog detect\nM621 S[initial_no_support_extruder]A\n\nM400\nM106 P1 S0\n;===== prepare print temperature and material end =====\n\n\n;===== mech mode fast check============================\nM1002 gcode_claim_action : 3\nG0 X25 Y175 F20000 ; find a soft place to home\n;M104 S0\nG28 Z P0 T300; home z with low precision,permit 300deg temperature\nG29.2 S0 ; turn off ABL\nM104 S170\n\n; build plate detect\nM1002 judge_flag build_plate_detect_flag\nM622 S1\n  G39.4\n  M400\nM623\n\nG1 Z5 F3000\nG1 X90 Y-1 F30000\nM400 P200\nM970.3 Q1 A7 K0 O2\nM974 Q1 S2 P0\n\nG1 X90 Y0 Z5 F30000\nM400 P200\nM970 Q0 A10 B50 C90 H15 K0 M20 O3\nM974 Q0 S2 P0\n\nM975 S1\nG1 F30000\nG1 X-1 Y10\nG28 X ; re-home XY\n\n;===== wipe nozzle ===============================\nM1002 gcode_claim_action : 14\nM975 S1\n\nM104 S170 ; set temp down to heatbed acceptable\nM106 S255 ; turn on fan (G28 has turn off fan)\nM211 S; push soft endstop status\nM211 X0 Y0 Z0 ;turn off Z axis endstop\n\nM83\nG1 E-1 F500\nG90\nM83\n\nM109 S170\nM104 S140\nG0 X90 Y-4 F30000\nG380 S3 Z-5 F1200\nG1 Z2 F1200\nG1 X91 F10000\nG380 S3 Z-5 F1200\nG1 Z2 F1200\nG1 X92 F10000\nG380 S3 Z-5 F1200\nG1 Z2 F1200\nG1 X93 F10000\nG380 S3 Z-5 F1200\nG1 Z2 F1200\nG1 X94 F10000\nG380 S3 Z-5 F1200\nG1 Z2 F1200\nG1 X95 F10000\nG380 S3 Z-5 F1200\nG1 Z2 F1200\nG1 X96 F10000\nG380 S3 Z-5 F1200\nG1 Z2 F1200\nG1 X97 F10000\nG380 S3 Z-5 F1200\nG1 Z2 F1200\nG1 X98 F10000\nG380 S3 Z-5 F1200\nG1 Z2 F1200\nG1 X99 F10000\nG380 S3 Z-5 F1200\nG1 Z2 F1200\nG1 X99 F10000\nG380 S3 Z-5 F1200\nG1 Z2 F1200\nG1 X99 F10000\nG380 S3 Z-5 F1200\nG1 Z2 F1200\nG1 X99 F10000\nG380 S3 Z-5 F1200\nG1 Z2 F1200\nG1 X99 F10000\nG380 S3 Z-5 F1200\n\nG1 Z5 F30000\n;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;\nG1 X25 Y175 F30000.1 ;Brush material\nG1 Z0.2 F30000.1\nG1 Y185\nG91\nG1 X-30 F30000\nG1 Y-2\nG1 X27\nG1 Y1.5\nG1 X-28\nG1 Y-2\nG1 X30\nG1 Y1.5\nG1 X-30\nG90\nM83\n\nG1 Z5 F3000\nG0 X50 Y175 F20000 ; find a soft place to home\nG28 Z P0 T300; home z with low precision, permit 300deg temperature\nG29.2 S0 ; turn off ABL\n\nG0 X85 Y185 F10000 ;move to exposed steel surface and stop the nozzle\nG0 Z-1.01 F10000\nG91\n\nG2 I1 J0 X2 Y0 F2000.1\nG2 I-0.75 J0 X-1.5\nG2 I1 J0 X2\nG2 I-0.75 J0 X-1.5\nG2 I1 J0 X2\nG2 I-0.75 J0 X-1.5\nG2 I1 J0 X2\nG2 I-0.75 J0 X-1.5\nG2 I1 J0 X2\nG2 I-0.75 J0 X-1.5\nG2 I1 J0 X2\nG2 I-0.75 J0 X-1.5\nG2 I1 J0 X2\nG2 I-0.75 J0 X-1.5\nG2 I1 J0 X2\nG2 I-0.75 J0 X-1.5\nG2 I1 J0 X2\nG2 I-0.75 J0 X-1.5\nG2 I1 J0 X2\nG2 I-0.75 J0 X-1.5\n\nG90\nG1 Z5 F30000\nG1 X25 Y175 F30000.1 ;Brush material\nG1 Z0.2 F30000.1\nG1 Y185\nG91\nG1 X-30 F30000\nG1 Y-2\nG1 X27\nG1 Y1.5\nG1 X-28\nG1 Y-2\nG1 X30\nG1 Y1.5\nG1 X-30\nG90\nM83\n\nG1 Z5\nG0 X55 Y175 F20000 ; find a soft place to home\nG28 Z P0 T300; home z with low precision, permit 300deg temperature\nG29.2 S0 ; turn off ABL\n\nG1 Z10\nG1 X85 Y185\nG1 Z-1.01\nG1 X95\nG1 X90\n\nM211 R; pop softend status\n\nM106 S0 ; turn off fan , too noisy\n;===== wipe nozzle end ================================\n\n\n;===== wait heatbed  ====================\nM1002 gcode_claim_action:54\nM104 S0\nM190 S[bed_temperature_initial_layer_single];set bed temp\nM109 S140\n\nG1 Z5 F3000\nG29.2 S1\nG1 X10 Y10 F20000\n\n;===== bed leveling ==================================\n;M1002 set_flag g29_before_print_flag=1\nM1002 judge_flag g29_before_print_flag\nM622 J1\n    M1002 gcode_claim_action : 1\n    G29 A1 X{first_layer_print_min[0]} Y{first_layer_print_min[1]} I{first_layer_print_size[0]} J{first_layer_print_size[1]}\n    M400\n    M500 ; save cali data\nM623\n;===== bed leveling end ================================\n\n;===== home after wipe mouth============================\nM1002 judge_flag g29_before_print_flag\nM622 J0\n\n    M1002 gcode_claim_action : 13\n    G28 T145\n\nM623\n\n;===== home after wipe mouth end =======================\n\nM975 S1 ; turn on vibration supression\n;===== nozzle load line ===============================\nM975 S1\nG90\nM83\nT1000\n\nG1 X-13.5 Y0 Z10 F10000\nG1 E1.2 F500\nM400\nM1002 set_filament_type:UNKNOWN\nM109 S{nozzle_temperature[initial_extruder]}\nM400\n\nM412 S1 ;    ===turn on  filament runout detection===\nM400 P10\n\nG392 S0 ;turn on clog detect\n\nM620.3 W1; === turn on filament tangle detection===\nM400 S2\n\nM1002 set_filament_type:{filament_type[initial_no_support_extruder]}\n;M1002 set_flag extrude_cali_flag=1\nM1002 judge_flag extrude_cali_flag\nM622 J1\n    M1002 gcode_claim_action : 8\n    \n    M400\n    M900 K0.0 L1000.0 M1.0\n    G90\n    M83\n    G0 X68 Y-4 F30000\n    G0 Z0.3 F18000 ;Move to start position\n    M400\n    G0 X88 E10  F{outer_wall_volumetric_speed/(24/20)    * 60}\n    G0 X93 E.3742  F{outer_wall_volumetric_speed/(0.3*0.5)/4     * 60}\n    G0 X98 E.3742  F{outer_wall_volumetric_speed/(0.3*0.5)     * 60}\n    G0 X103 E.3742  F{outer_wall_volumetric_speed/(0.3*0.5)/4     * 60}\n    G0 X108 E.3742  F{outer_wall_volumetric_speed/(0.3*0.5)     * 60}\n    G0 X113 E.3742  F{outer_wall_volumetric_speed/(0.3*0.5)/4     * 60}\n    G0 Y0 Z0 F20000\n    M400\n    \n    G1 X-13.5 Y0 Z10 F10000\n    M400\n    \n    G1 E10 F{outer_wall_volumetric_speed/2.4*60}\n    M983 F{outer_wall_volumetric_speed/2.4} A0.3 H[nozzle_diameter]; cali dynamic extrusion compensation\n    M106 P1 S178\n    M400 S7\n    G1 X0 F18000\n    G1 X-13.5 F3000\n    G1 X0 F18000 ;wipe and shake\n    G1 X-13.5 F3000\n    G1 X0 F12000 ;wipe and shake\n    G1 X-13.5 F3000\n    M400\n    M106 P1 S0\n\n    M1002 judge_last_extrude_cali_success\n    M622 J0\n        M983 F{outer_wall_volumetric_speed/2.4} A0.3 H[nozzle_diameter]; cali dynamic extrusion compensation\n        M106 P1 S178\n        M400 S7\n        G1 X0 F18000\n        G1 X-13.5 F3000\n        G1 X0 F18000 ;wipe and shake\n        G1 X-13.5 F3000\n        G1 X0 F12000 ;wipe and shake\n        M400\n        M106 P1 S0\n    M623\n    \n    G1 X-13.5 F3000\n    M400\n    M984 A0.1 E1 S1 F{outer_wall_volumetric_speed/2.4} H[nozzle_diameter]\n    M106 P1 S178\n    M400 S7\n    G1 X0 F18000\n    G1 X-13.5 F3000\n    G1 X0 F18000 ;wipe and shake\n    G1 X-13.5 F3000\n    G1 X0 F12000 ;wipe and shake\n    G1 X-13.5 F3000\n    M400\n    M106 P1 S0\n\nM623 ; end of "draw extrinsic para cali paint"\n\n;===== extrude cali test ===============================\nM104 S{nozzle_temperature_initial_layer[initial_extruder]}\nG90\nM83\nG0 X68 Y-2.5 F30000\nG0 Z0.3 F18000 ;Move to start position\nG0 X88 E10  F{outer_wall_volumetric_speed/(24/20)    * 60}\nG0 X93 E.3742  F{outer_wall_volumetric_speed/(0.3*0.5)/4     * 60}\nG0 X98 E.3742  F{outer_wall_volumetric_speed/(0.3*0.5)     * 60}\nG0 X103 E.3742  F{outer_wall_volumetric_speed/(0.3*0.5)/4     * 60}\nG0 X108 E.3742  F{outer_wall_volumetric_speed/(0.3*0.5)     * 60}\nG0 X113 E.3742  F{outer_wall_volumetric_speed/(0.3*0.5)/4     * 60}\nG0 X115 Z0 F20000\nG0 Z5\nM400\n\n;========turn off light and wait extrude temperature =============\nM1002 gcode_claim_action : 0\n\nM400 ; wait all motion done before implement the emprical L parameters\n\n;===== for Textured PEI Plate , lower the nozzle as the nozzle was touching topmost of the texture when homing ==\n;curr_bed_type={curr_bed_type}\n{if curr_bed_type=="Textured PEI Plate"}\nG29.1 Z{-0.02} ; for Textured PEI Plate\n{endif}\n\nM960 S1 P0 ; turn off laser\nM960 S2 P0 ; turn off laser\nM106 S0 ; turn off fan\nM106 P2 S0 ; turn off big fan\nM106 P3 S0 ; turn off chamber fan\n\nM975 S1 ; turn on mech mode supression\nG90\nM83\nT1000\n\nM211 X0 Y0 Z0 ;turn off soft endstop\nM1007 S1\n\n\n\n
; machine_switch_extruder_time = 0
; machine_unload_filament_time = 34
; master_extruder_id = 1
; max_bridge_length = 0
; max_layer_height = 0.28
; max_travel_detour_distance = 0
; min_bead_width = 85%
; min_feature_size = 25%
; min_layer_height = 0.08
; minimum_sparse_infill_area = 15
; mmu_segmented_region_interlocking_depth = 0
; mmu_segmented_region_max_width = 0
; no_slow_down_for_cooling_on_outwalls = 0
; nozzle_diameter = 0.4
; nozzle_flush_dataset = 0
; nozzle_height = 4.76
; nozzle_temperature = 255
; nozzle_temperature_initial_layer = 255
; nozzle_temperature_range_high = 270
; nozzle_temperature_range_low = 220
; nozzle_type = stainless_steel
; nozzle_volume = 92
; nozzle_volume_type = Standard
; only_one_wall_first_layer = 0
; ooze_prevention = 0
; other_layers_print_sequence = 0
; other_layers_print_sequence_nums = 0
; outer_wall_acceleration = 5000
; outer_wall_jerk = 9
; outer_wall_line_width = 0.42
; outer_wall_speed = 200
; overhang_1_4_speed = 0
; overhang_2_4_speed = 50
; overhang_3_4_speed = 30
; overhang_4_4_speed = 10
; overhang_fan_speed = 90
; overhang_fan_threshold = 10%
; overhang_threshold_participating_cooling = 95%
; overhang_totally_speed = 10
; override_filament_scarf_seam_setting = 0
; override_process_overhang_speed = 0
; physical_extruder_map = 0
; post_process = 
; pre_start_fan_time = 0
; precise_outer_wall = 0
; precise_z_height = 0
; pressure_advance = 0.02
; prime_tower_brim_width = 3
; prime_tower_enable_framework = 0
; prime_tower_extra_rib_length = 0
; prime_tower_fillet_wall = 1
; prime_tower_flat_ironing = 0
; prime_tower_infill_gap = 150%
; prime_tower_lift_height = -1
; prime_tower_lift_speed = 90
; prime_tower_max_speed = 90
; prime_tower_rib_wall = 1
; prime_tower_rib_width = 8
; prime_tower_skip_points = 1
; prime_tower_width = 35
; prime_volume_mode = Default
; print_compatible_printers = "Bambu Lab A1 mini 0.4 nozzle"
; print_extruder_id = 1
; print_extruder_variant = "Direct Drive Standard"
; print_flow_ratio = 1
; print_sequence = by layer
; print_settings_id = 0.20mm Standard @BBL A1M
; printable_area = 0x0,180x0,180x180,0x180
; printable_height = 180
; printer_extruder_id = 1
; printer_extruder_variant = "Direct Drive Standard"
; printer_model = Bambu Lab A1 mini
; printer_notes = 
; printer_settings_id = Bambu Lab A1 mini 0.4 nozzle
; printer_structure = i3
; printer_technology = FFF
; printer_variant = 0.4
; printing_by_object_gcode = 
; process_notes = 
; raft_contact_distance = 0.1
; raft_expansion = 1.5
; raft_first_layer_density = 90%
; raft_first_layer_expansion = -1
; raft_layers = 0
; reduce_crossing_wall = 0
; reduce_fan_stop_start_freq = 1
; reduce_infill_retraction = 1
; required_nozzle_HRC = 3
; resolution = 0.012
; retract_before_wipe = 0%
; retract_length_toolchange = 2
; retract_lift_above = 0
; retract_lift_below = 179
; retract_restart_extra = 0
; retract_restart_extra_toolchange = 0
; retract_when_changing_layer = 1
; retraction_distances_when_cut = 18
; retraction_distances_when_ec = 0
; retraction_length = 0.8
; retraction_minimum_travel = 1
; retraction_speed = 30
; role_base_wipe_speed = 1
; scan_first_layer = 0
; scarf_angle_threshold = 155
; seam_gap = 15%
; seam_placement_away_from_overhangs = 0
; seam_position = aligned
; seam_slope_conditional = 1
; seam_slope_entire_loop = 0
; seam_slope_gap = 0
; seam_slope_inner_walls = 1
; seam_slope_min_length = 10
; seam_slope_start_height = 10%
; seam_slope_steps = 10
; seam_slope_type = none
; silent_mode = 0
; single_extruder_multi_material = 1
; skeleton_infill_density = 15%
; skeleton_infill_line_width = 0.45
; skin_infill_density = 15%
; skin_infill_depth = 2
; skin_infill_line_width = 0.45
; skirt_distance = 2
; skirt_height = 1
; skirt_loops = 0
; slice_closing_radius = 0.049
; slicing_mode = regular
; slow_down_for_layer_cooling = 1
; slow_down_layer_time = 12
; slow_down_min_speed = 20
; slowdown_end_acc = 100000
; slowdown_end_height = 400
; slowdown_end_speed = 1000
; slowdown_start_acc = 100000
; slowdown_start_height = 0
; slowdown_start_speed = 1000
; small_perimeter_speed = 50%
; small_perimeter_threshold = 0
; smooth_coefficient = 80
; smooth_speed_discontinuity_area = 1
; solid_infill_filament = 0
; sparse_infill_acceleration = 100%
; sparse_infill_anchor = 400%
; sparse_infill_anchor_max = 20
; sparse_infill_density = 15%
; sparse_infill_filament = 0
; sparse_infill_lattice_angle_1 = -45
; sparse_infill_lattice_angle_2 = 45
; sparse_infill_line_width = 0.45
; sparse_infill_pattern = grid
; sparse_infill_speed = 270
; spiral_mode = 0
; spiral_mode_max_xy_smoothing = 200%
; spiral_mode_smooth = 0
; standby_temperature_delta = -5
; start_end_points = 30x-3,54x245
; supertack_plate_temp = 70
; supertack_plate_temp_initial_layer = 70
; support_air_filtration = 0
; support_angle = 0
; support_base_pattern = default
; support_base_pattern_spacing = 2.5
; support_bottom_interface_spacing = 0.5
; support_bottom_z_distance = 0.2
; support_chamber_temp_control = 0
; support_cooling_filter = 0
; support_critical_regions_only = 0
; support_expansion = 0
; support_filament = 0
; support_interface_bottom_layers = 2
; support_interface_filament = 0
; support_interface_loop_pattern = 0
; support_interface_not_for_body = 1
; support_interface_pattern = auto
; support_interface_spacing = 0.5
; support_interface_speed = 80
; support_interface_top_layers = 2
; support_ironing_direction = 0
; support_ironing_flow = 10%
; support_ironing_inset = 0
; support_ironing_pattern = zig-zag
; support_ironing_spacing = 0.15
; support_ironing_speed = 30
; support_line_width = 0.42
; support_object_first_layer_gap = 0.2
; support_object_skip_flush = 0
; support_object_xy_distance = 0.35
; support_on_build_plate_only = 0
; support_remove_small_overhang = 1
; support_speed = 150
; support_style = default
; support_threshold_angle = 30
; support_top_z_distance = 0.2
; support_type = tree(auto)
; symmetric_infill_y_axis = 0
; temperature_vitrification = 70
; template_custom_gcode = 
; textured_plate_temp = 70
; textured_plate_temp_initial_layer = 70
; thick_bridges = 0
; thumbnail_size = 50x50
; time_lapse_gcode = ;===================== date: 20250206 =====================\n{if !spiral_mode && print_sequence != "by object"}\n; don't support timelapse gcode in spiral_mode and by object sequence for I3 structure printer\n; SKIPPABLE_START\n; SKIPTYPE: timelapse\nM622.1 S1 ; for prev firmware, default turned on\nM1002 judge_flag timelapse_record_flag\nM622 J1\nG92 E0\nG1 Z{max_layer_z + 0.4}\nG1 X0 Y{first_layer_center_no_wipe_tower[1]} F18000 ; move to safe pos\nG1 X-13.0 F3000 ; move to safe pos\nM400\nM1004 S5 P1  ; external shutter\nM400 P300\nM971 S11 C11 O0\nG92 E0\nG1 X0 F18000\nM623\n\n; SKIPTYPE: head_wrap_detect\nM622.1 S1\nM1002 judge_flag g39_3rd_layer_detect_flag\nM622 J1\n    ; enable nozzle clog detect at 3rd layer\n    {if layer_num == 2}\n      M400\n      G90\n      M83\n      M204 S5000\n      G0 Z2 F4000\n      G0 X187 Y178 F20000\n      G39 S1 X187 Y178\n      G0 Z2 F4000\n    {endif}\n\n\n    M622.1 S1\n    M1002 judge_flag g39_detection_flag\n    M622 J1\n      {if !in_head_wrap_detect_zone}\n        M622.1 S0\n        M1002 judge_flag g39_mass_exceed_flag\n        M622 J1\n        {if layer_num > 2}\n            G392 S0\n            M400\n            G90\n            M83\n            M204 S5000\n            G0 Z{max_layer_z + 0.4} F4000\n            G39.3 S1\n            G0 Z{max_layer_z + 0.4} F4000\n            G392 S0\n          {endif}\n        M623\n    {endif}\n    M623\nM623\n; SKIPPABLE_END\n{endif}\n\n\n
; timelapse_type = 0
; top_area_threshold = 200%
; top_color_penetration_layers = 5
; top_one_wall_type = all top
; top_shell_layers = 5
; top_shell_thickness = 1
; top_solid_infill_flow_ratio = 1
; top_surface_acceleration = 2000
; top_surface_density = 100%
; top_surface_jerk = 9
; top_surface_line_width = 0.42
; top_surface_pattern = monotonicline
; top_surface_speed = 200
; top_z_overrides_xy_distance = 0
; travel_acceleration = 10000
; travel_jerk = 9
; travel_short_distance_acceleration = 250
; travel_speed = 700
; travel_speed_z = 0
; tree_support_branch_angle = 45
; tree_support_branch_diameter = 2
; tree_support_branch_diameter_angle = 5
; tree_support_branch_distance = 5
; tree_support_wall_count = -1
; upward_compatible_machine = "Bambu Lab P1S 0.4 nozzle";"Bambu Lab P1P 0.4 nozzle";"Bambu Lab X1 0.4 nozzle";"Bambu Lab X1 Carbon 0.4 nozzle";"Bambu Lab X1E 0.4 nozzle";"Bambu Lab A1 0.4 nozzle";"Bambu Lab H2D 0.4 nozzle";"Bambu Lab H2D Pro 0.4 nozzle";"Bambu Lab H2S 0.4 nozzle";"Bambu Lab P2S 0.4 nozzle";"Bambu Lab H2C 0.4 nozzle"
; use_firmware_retraction = 0
; use_relative_e_distances = 1
; vertical_shell_speed = 80%
; volumetric_speed_coefficients = "0 0 0 0 0 0"
; wall_distribution_count = 1
; wall_filament = 0
; wall_generator = classic
; wall_loops = 2
; wall_sequence = inner wall/outer wall
; wall_transition_angle = 10
; wall_transition_filter_deviation = 25%
; wall_transition_length = 100%
; wipe = 1
; wipe_distance = 2
; wipe_speed = 80%
; wipe_tower_no_sparse_layers = 0
; wipe_tower_rotation_angle = 0
; wipe_tower_x = 15
; wipe_tower_y = 220
; wrapping_detection_gcode = 
; wrapping_detection_layers = 20
; wrapping_exclude_area = 
; xy_contour_compensation = 0
; xy_hole_compensation = 0
; z_direction_outwall_speed_continuous = 0
; z_hop = 0.4
; z_hop_types = Auto Lift
; CONFIG_BLOCK_END

; EXECUTABLE_BLOCK_START
M73 P0 R26
M201 X6000 Y6000 Z1500 E5000
M203 X500 Y500 Z30 E30
M204 P20000 R5000 T20000
M205 X9.00 Y9.00 Z5.00 E3.00
; FEATURE: Custom
;===== machine: A1 mini =========================
;===== date: 20251031 ==================

;===== start to heat heatbead&hotend==========
M1002 gcode_claim_action : 2
M1002 set_filament_type:PETG
M104 S170
M140 S70
G392 S0 ;turn off clog detect
M9833.2
;=====start printer sound ===================
M17
M400 S1
M1006 S1
M1006 A0 B0 L100 C37 D10 M100 E37 F10 N100
M1006 A0 B0 L100 C41 D10 M100 E41 F10 N100
M1006 A0 B0 L100 C44 D10 M100 E44 F10 N100
M1006 A0 B10 L100 C0 D10 M100 E0 F10 N100
M1006 A43 B10 L100 C39 D10 M100 E46 F10 N100
M1006 A0 B0 L100 C0 D10 M100 E0 F10 N100
M1006 A0 B0 L100 C39 D10 M100 E43 F10 N100
M1006 A0 B0 L100 C0 D10 M100 E0 F10 N100
M1006 A0 B0 L100 C41 D10 M100 E41 F10 N100
M1006 A0 B0 L100 C44 D10 M100 E44 F10 N100
M1006 A0 B0 L100 C49 D10 M100 E49 F10 N100
M1006 A0 B0 L100 C0 D10 M100 E0 F10 N100
M1006 A44 B10 L100 C39 D10 M100 E48 F10 N100
M1006 A0 B0 L100 C0 D10 M100 E0 F10 N100
M1006 A0 B0 L100 C39 D10 M100 E44 F10 N100
M1006 A0 B0 L100 C0 D10 M100 E0 F10 N100
M1006 A43 B10 L100 C39 D10 M100 E46 F10 N100
M1006 W
M18
;=====avoid end stop =================
G91
G380 S2 Z30 F1200
G380 S3 Z-20 F1200
G1 Z5 F1200
G90

;===== reset machine status =================
M204 S6000

M630 S0 P0
G91
M17 Z0.3 ; lower the z-motor current

G90
M17 X0.7 Y0.9 Z0.5 ; reset motor current to default
M960 S5 P1 ; turn on logo lamp
G90
M83
M220 S100 ;Reset Feedrate
M221 S100 ;Reset Flowrate
M73.2   R1.0 ;Reset left time magnitude
;====== cog noise reduction=================
M982.2 S1 ; turn on cog noise reduction

;===== prepare print temperature and material ==========
M400
M18
M109 S100 H170
M104 S170
M400
M17
M400
G28 X

M211 X0 Y0 Z0 ;turn off soft endstop ; turn off soft endstop to prevent protential logic problem

M975 S1 ; turn on

G1 X0.0 F30000
G1 X-13.5 F3000

M620 M ;enable remap
M620 S0A   ; switch material if AMS exist
    G392 S0 ;turn on clog detect
    M1002 gcode_claim_action : 4
    M400
    M1002 set_filament_type:UNKNOWN
    M109 S255
    M104 S250
    M400
    T0
    G1 X-13.5 F3000
    M400
    M620.1 E F199.559 T270
    M109 S250 ;set nozzle to common flush temp
    M106 P1 S0
    G92 E0
M73 P5 R25
    G1 E50 F200
    M400
    M1002 set_filament_type:PETG
    M104 S270
    G92 E0
    G1 E50 F199.559
    M400
    M106 P1 S178
    G92 E0
M73 P6 R25
    G1 E5 F199.559
    M109 S235 ; drop nozzle temp, make filament shink a bit
    M104 S215
    G92 E0
M73 P7 R24
    G1 E-0.5 F300

    G1 X0 F30000
    G1 X-13.5 F3000
    G1 X0 F30000 ;wipe and shake
    G1 X-13.5 F3000
    G1 X0 F12000 ;wipe and shake
    G1 X0 F30000
    G1 X-13.5 F3000
    M109 S215
    G392 S0 ;turn off clog detect
M621 S0A

M400
M106 P1 S0
;===== prepare print temperature and material end =====


;===== mech mode fast check============================
M1002 gcode_claim_action : 3
G0 X25 Y175 F20000 ; find a soft place to home
;M104 S0
G28 Z P0 T300; home z with low precision,permit 300deg temperature
G29.2 S0 ; turn off ABL
M104 S170

; build plate detect
M1002 judge_flag build_plate_detect_flag
M622 S1
  G39.4
  M400
M623

G1 Z5 F3000
G1 X90 Y-1 F30000
M400 P200
M970.3 Q1 A7 K0 O2
M974 Q1 S2 P0

G1 X90 Y0 Z5 F30000
M400 P200
M970 Q0 A10 B50 C90 H15 K0 M20 O3
M974 Q0 S2 P0

M975 S1
G1 F30000
G1 X-1 Y10
G28 X ; re-home XY

;===== wipe nozzle ===============================
M1002 gcode_claim_action : 14
M975 S1

M104 S170 ; set temp down to heatbed acceptable
M106 S255 ; turn on fan (G28 has turn off fan)
M211 S; push soft endstop status
M211 X0 Y0 Z0 ;turn off Z axis endstop

M83
G1 E-1 F500
G90
M83

M109 S170
M104 S140
G0 X90 Y-4 F30000
G380 S3 Z-5 F1200
M73 P23 R20
G1 Z2 F1200
G1 X91 F10000
G380 S3 Z-5 F1200
G1 Z2 F1200
G1 X92 F10000
G380 S3 Z-5 F1200
G1 Z2 F1200
G1 X93 F10000
G380 S3 Z-5 F1200
G1 Z2 F1200
G1 X94 F10000
G380 S3 Z-5 F1200
G1 Z2 F1200
G1 X95 F10000
G380 S3 Z-5 F1200
G1 Z2 F1200
G1 X96 F10000
G380 S3 Z-5 F1200
G1 Z2 F1200
G1 X97 F10000
G380 S3 Z-5 F1200
G1 Z2 F1200
G1 X98 F10000
G380 S3 Z-5 F1200
G1 Z2 F1200
G1 X99 F10000
G380 S3 Z-5 F1200
G1 Z2 F1200
G1 X99 F10000
G380 S3 Z-5 F1200
G1 Z2 F1200
G1 X99 F10000
G380 S3 Z-5 F1200
G1 Z2 F1200
G1 X99 F10000
G380 S3 Z-5 F1200
G1 Z2 F1200
G1 X99 F10000
G380 S3 Z-5 F1200

G1 Z5 F30000
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
G1 X25 Y175 F30000.1 ;Brush material
G1 Z0.2 F30000.1
G1 Y185
G91
G1 X-30 F30000
G1 Y-2
G1 X27
M73 P24 R20
G1 Y1.5
G1 X-28
G1 Y-2
G1 X30
G1 Y1.5
G1 X-30
G90
M83

G1 Z5 F3000
G0 X50 Y175 F20000 ; find a soft place to home
G28 Z P0 T300; home z with low precision, permit 300deg temperature
G29.2 S0 ; turn off ABL

G0 X85 Y185 F10000 ;move to exposed steel surface and stop the nozzle
G0 Z-1.01 F10000
G91

G2 I1 J0 X2 Y0 F2000.1
G2 I-0.75 J0 X-1.5
G2 I1 J0 X2
G2 I-0.75 J0 X-1.5
G2 I1 J0 X2
G2 I-0.75 J0 X-1.5
G2 I1 J0 X2
G2 I-0.75 J0 X-1.5
G2 I1 J0 X2
G2 I-0.75 J0 X-1.5
G2 I1 J0 X2
G2 I-0.75 J0 X-1.5
G2 I1 J0 X2
G2 I-0.75 J0 X-1.5
G2 I1 J0 X2
G2 I-0.75 J0 X-1.5
G2 I1 J0 X2
G2 I-0.75 J0 X-1.5
G2 I1 J0 X2
G2 I-0.75 J0 X-1.5

G90
G1 Z5 F30000
G1 X25 Y175 F30000.1 ;Brush material
G1 Z0.2 F30000.1
G1 Y185
G91
G1 X-30 F30000
G1 Y-2
G1 X27
G1 Y1.5
G1 X-28
G1 Y-2
G1 X30
G1 Y1.5
G1 X-30
G90
M83

G1 Z5
G0 X55 Y175 F20000 ; find a soft place to home
G28 Z P0 T300; home z with low precision, permit 300deg temperature
G29.2 S0 ; turn off ABL

G1 Z10
G1 X85 Y185
G1 Z-1.01
G1 X95
G1 X90

M211 R; pop softend status

M106 S0 ; turn off fan , too noisy
;===== wipe nozzle end ================================


;===== wait heatbed  ====================
M1002 gcode_claim_action:54
M104 S0
M190 S70;set bed temp
M109 S140

G1 Z5 F3000
G29.2 S1
G1 X10 Y10 F20000

;===== bed leveling ==================================
;M1002 set_flag g29_before_print_flag=1
M1002 judge_flag g29_before_print_flag
M622 J1
    M1002 gcode_claim_action : 1
    G29 A1 X28.8 Y37.8 I122.4 J104.4
    M400
    M500 ; save cali data
M623
;===== bed leveling end ================================

;===== home after wipe mouth============================
M1002 judge_flag g29_before_print_flag
M622 J0

    M1002 gcode_claim_action : 13
    G28 T145

M623

;===== home after wipe mouth end =======================

M975 S1 ; turn on vibration supression
;===== nozzle load line ===============================
M975 S1
G90
M83
T1000

G1 X-13.5 Y0 Z10 F10000
G1 E1.2 F500
M400
M1002 set_filament_type:UNKNOWN
M109 S255
M400

M412 S1 ;    ===turn on  filament runout detection===
M400 P10

G392 S0 ;turn on clog detect

M620.3 W1; === turn on filament tangle detection===
M400 S2

M1002 set_filament_type:PETG
;M1002 set_flag extrude_cali_flag=1
M1002 judge_flag extrude_cali_flag
M622 J1
    M1002 gcode_claim_action : 8
    
    M400
    M900 K0.0 L1000.0 M1.0
    G90
    M83
    G0 X68 Y-4 F30000
    G0 Z0.3 F18000 ;Move to start position
    M400
    G0 X88 E10  F480
    G0 X93 E.3742  F800
    G0 X98 E.3742  F3200
    G0 X103 E.3742  F800
    G0 X108 E.3742  F3200
    G0 X113 E.3742  F800
    G0 Y0 Z0 F20000
    M400
    
    G1 X-13.5 Y0 Z10 F10000
    M400
    
    G1 E10 F200
    M983 F3.33333 A0.3 H0.4; cali dynamic extrusion compensation
    M106 P1 S178
    M400 S7
    G1 X0 F18000
    G1 X-13.5 F3000
    G1 X0 F18000 ;wipe and shake
    G1 X-13.5 F3000
    G1 X0 F12000 ;wipe and shake
    G1 X-13.5 F3000
    M400
    M106 P1 S0

    M1002 judge_last_extrude_cali_success
    M622 J0
        M983 F3.33333 A0.3 H0.4; cali dynamic extrusion compensation
        M106 P1 S178
        M400 S7
        G1 X0 F18000
        G1 X-13.5 F3000
        G1 X0 F18000 ;wipe and shake
        G1 X-13.5 F3000
        G1 X0 F12000 ;wipe and shake
        M400
        M106 P1 S0
    M623
    
M73 P25 R20
    G1 X-13.5 F3000
    M400
    M984 A0.1 E1 S1 F3.33333 H0.4
    M106 P1 S178
    M400 S7
    G1 X0 F18000
    G1 X-13.5 F3000
    G1 X0 F18000 ;wipe and shake
    G1 X-13.5 F3000
    G1 X0 F12000 ;wipe and shake
    G1 X-13.5 F3000
    M400
    M106 P1 S0

M623 ; end of "draw extrinsic para cali paint"

;===== extrude cali test ===============================
M104 S255
G90
M83
G0 X68 Y-2.5 F30000
G0 Z0.3 F18000 ;Move to start position
G0 X88 E10  F480
G0 X93 E.3742  F800
G0 X98 E.3742  F3200
G0 X103 E.3742  F800
G0 X108 E.3742  F3200
G0 X113 E.3742  F800
G0 X115 Z0 F20000
G0 Z5
M400

;========turn off light and wait extrude temperature =============
M1002 gcode_claim_action : 0

M400 ; wait all motion done before implement the emprical L parameters

;===== for Textured PEI Plate , lower the nozzle as the nozzle was touching topmost of the texture when homing ==
;curr_bed_type=Textured PEI Plate

G29.1 Z-0.02 ; for Textured PEI Plate


M960 S1 P0 ; turn off laser
M960 S2 P0 ; turn off laser
M106 S0 ; turn off fan
M106 P2 S0 ; turn off big fan
M106 P3 S0 ; turn off chamber fan

M975 S1 ; turn on mech mode supression
G90
M83
T1000

M211 X0 Y0 Z0 ;turn off soft endstop
M1007 S1



; MACHINE_START_GCODE_END
; filament start gcode
M106 P3 S180


;VT0
G90
G21
M83 ; use relative distances for extrusion
M981 S1 P20000 ;open spaghetti detector
; CHANGE_LAYER
; Z_HEIGHT: 0.2
; LAYER_HEIGHT: 0.2
G1 E-.8 F1800
; layer num/total_layer_count: 1/20
; update layer progress
M73 L1
M991 S0 P0 ;notify layer change
M106 S0
; OBJECT_ID: 15
G1 X115.833 Y127.949 F42000
M204 S6000
G1 Z.4
G1 Z.2
M73 P26 R19
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.5
G1 F3000
M204 S500
G1 X115.002 Y128.5 E.03599
G3 X89.399 Y44.097 I-25.003 J-38.5 E6.14023
G1 X89.995 Y44.093 E.02154
G3 X115.881 Y127.914 I.003 J45.907 E4.21449
M204 S6000
G1 X115.558 Y127.583 F42000
; FEATURE: Outer wall
G1 F3000
M204 S500
G1 X114.753 Y128.116 E.03487
G3 X89.405 Y44.554 I-24.754 J-38.117 E6.07908
G1 X89.995 Y44.55 E.02131
G3 X115.607 Y127.548 I.004 J45.45 E4.17329
; WIPE_START
G1 X114.753 Y128.116 E-.38976
G1 X113.93 Y128.637 E-.37024
; WIPE_END
G1 E-.04 F1800
M204 S6000
G1 X106.768 Y125.999 Z.6 F42000
G1 X39.704 Y101.293 Z.6
G1 Z.2
G1 E.8 F1800
; FEATURE: Inner wall
G1 F3000
M204 S500
G1 X29.507 Y101.293 E.36817
G1 X29.507 Y78.707 E.81549
G1 X39.754 Y78.707 E.36997
G3 X91.123 Y38.519 I50.253 J11.311 E2.54996
G3 X140.246 Y78.707 I-1.135 J51.505 E2.46885
G1 X150.493 Y78.707 E.36997
G1 X150.493 Y101.293 E.81549
G1 X140.246 Y101.293 E.36997
G3 X39.757 Y101.302 I-50.246 J-11.303 E5.01856
M204 S6000
G1 X39.395 Y101.75 F42000
; FEATURE: Outer wall
G1 F3000
M204 S500
G1 X29.05 Y101.75 E.37352
G1 X29.05 Y78.25 E.84849
G1 X39.395 Y78.25 E.3735
G3 X91.132 Y38.062 I50.608 J11.756 E2.5593
M73 P27 R19
G3 X140.605 Y78.25 I-1.14 J51.949 E2.47748
G1 X150.95 Y78.25 E.3735
G1 X150.95 Y101.75 E.84849
G1 X140.605 Y101.75 E.3735
G3 X39.409 Y101.808 I-50.605 J-11.754 E5.03459
; WIPE_START
G1 X37.409 Y101.797 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S6000
G17
G3 Z.6 I1.217 J0 P1  F42000
;===================== date: 20250206 =====================

; don't support timelapse gcode in spiral_mode and by object sequence for I3 structure printer
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
G92 E0
G1 Z0.6
G1 X0 Y90 F18000 ; move to safe pos
G1 X-13.0 F3000 ; move to safe pos
M400
M1004 S5 P1  ; external shutter
M400 P300
M971 S11 C11 O0
G92 E0
G1 X0 F18000
M623

; SKIPTYPE: head_wrap_detect
M622.1 S1
M1002 judge_flag g39_3rd_layer_detect_flag
M622 J1
    ; enable nozzle clog detect at 3rd layer
    


    M622.1 S1
    M1002 judge_flag g39_detection_flag
    M622 J1
      
        M622.1 S0
        M1002 judge_flag g39_mass_exceed_flag
        M622 J1
        
        M623
    
    M623
M623
; SKIPPABLE_END




G1 X122.895 Y50.623 F42000
G1 Z.2
G1 E.8 F1800
; FEATURE: Bottom surface
; LINE_WIDTH: 0.50124
G1 F5236.516
M204 S500
G3 X126.901 Y54.645 I-190.5 J193.767 E.20554
G3 X130.629 Y59.005 I-37.678 J35.985 E.20777
G1 X120.993 Y49.369 E.49338
G2 X118.676 Y47.701 I-24.212 J31.178 E.10336
G1 X132.298 Y61.323 E.69743
G3 X133.488 Y63.16 I-37.68 J25.694 E.07926
G1 X116.863 Y46.536 E.85118
M73 P28 R19
G2 X115.263 Y45.584 I-13.613 J21.065 E.0674
G1 X134.422 Y64.743 E.98092
G3 X135.212 Y66.181 I-29.553 J17.172 E.05942
G1 X113.827 Y44.796 E1.09492
G1 X112.5 Y44.117 E.05396
G1 X135.883 Y67.501 E1.19722
G3 X136.467 Y68.733 I-25.431 J12.809 E.04938
G1 X111.28 Y43.546 E1.28959
G2 X110.116 Y43.029 I-7.543 J15.443 E.04612
G1 X136.979 Y69.893 E1.37541
G3 X137.44 Y71.002 I-22.928 J10.18 E.04349
G1 X108.999 Y42.561 E1.45617
G1 X107.948 Y42.158 E.04078
G1 X137.85 Y72.06 E1.53101
G3 X138.219 Y73.077 I-20.965 J8.181 E.03918
G1 X125.826 Y60.684 E.63451
G2 X119.313 Y54.172 I-35.688 J29.175 E.33402
G1 X106.933 Y41.791 E.63389
G1 X105.948 Y41.454 E.03767
G1 X116.62 Y52.127 E.54643
G2 X114.684 Y50.839 I-27.778 J39.655 E.08421
G1 X104.999 Y41.154 E.49587
G1 X104.072 Y40.875 E.03505
G1 X113.053 Y49.856 E.45983
G2 X111.612 Y49.063 I-15.874 J27.141 E.05956
G1 X103.184 Y40.635 E.4315
G1 X102.307 Y40.406 E.03281
G1 X110.287 Y48.386 E.40859
G2 X109.068 Y47.815 I-12.511 J25.117 E.04876
G1 X101.455 Y40.202 E.38977
G1 X100.622 Y40.018 E.03088
G1 X107.923 Y47.318 E.37377
G2 X106.832 Y46.875 I-9.802 J22.585 E.04263
G1 X99.807 Y39.851 E.35965
G1 X99.012 Y39.704 E.02929
G1 X105.794 Y46.486 E.34725
G2 X104.794 Y46.134 I-7.815 J20.629 E.03837
G1 X98.225 Y39.565 E.33634
G1 X97.463 Y39.451 E.02789
G1 X103.835 Y45.823 E.32622
M73 P29 R19
G2 X102.903 Y45.54 I-5.892 J17.7 E.03525
G1 X96.702 Y39.338 E.31754
G2 X95.97 Y39.255 I-1.481 J9.767 E.02665
G1 X102.007 Y45.291 E.30906
G2 X101.135 Y45.067 I-4.703 J16.532 E.03258
G1 X95.241 Y39.173 E.30179
G2 X94.518 Y39.098 I-1.374 J9.734 E.02632
G1 X100.283 Y44.863 E.29517
G2 X99.453 Y44.682 I-4.186 J17.147 E.03075
G1 X93.817 Y39.046 E.28854
G1 X93.117 Y38.994 E.02542
G1 X98.644 Y44.521 E.28296
G2 X97.854 Y44.38 I-3.092 J15 E.02904
G1 X92.435 Y38.96 E.2775
G1 X91.76 Y38.933 E.02444
G1 X97.077 Y44.25 E.27222
G1 X96.317 Y44.138 E.02782
G1 X91.086 Y38.908 E.26779
G1 X90.437 Y38.906 E.02352
G1 X95.576 Y44.045 E.26312
G2 X94.843 Y43.961 I-1.989 J13.987 E.02671
G1 X89.787 Y38.905 E.25885
G1 X89.138 Y38.903 E.02352
G1 X94.126 Y43.891 E.25539
G2 X93.419 Y43.834 I-1.56 J14.672 E.02565
G1 X88.51 Y38.924 E.25135
G1 X87.884 Y38.946 E.02269
G1 X92.724 Y43.786 E.24779
G1 X92.043 Y43.753 E.02468
G1 X87.26 Y38.97 E.24487
G1 X86.655 Y39.014 E.02195
G1 X91.368 Y43.727 E.24129
G1 X90.704 Y43.711 E.02405
G1 X86.051 Y39.058 E.23824
G1 X85.446 Y39.101 E.02195
G1 X90.053 Y43.708 E.23589
G1 X89.405 Y43.708 E.02347
M73 P29 R18
G1 X84.858 Y39.161 E.23282
G1 X84.274 Y39.225 E.02128
G1 X88.772 Y43.723 E.23031
G2 X88.145 Y43.744 I.119 J13.082 E.02273
G1 X83.69 Y39.289 E.2281
G2 X83.116 Y39.363 I1.131 J10.974 E.02095
G1 X87.526 Y43.774 E.22581
G2 X86.914 Y43.81 I.387 J11.727 E.0222
G1 X82.548 Y39.444 E.22355
G1 X81.991 Y39.535 E.02045
G1 X86.311 Y43.855 E.22119
G2 X85.714 Y43.906 I.677 J11.453 E.0217
G1 X81.433 Y39.625 E.21916
G2 X80.877 Y39.717 I1.025 J7.945 E.02042
G1 X85.125 Y43.965 E.2175
G2 X84.541 Y44.029 I1.044 J12.182 E.02127
G1 X80.336 Y39.825 E.21528
G1 X79.796 Y39.932 E.01996
G1 X83.965 Y44.101 E.21346
G2 X83.396 Y44.181 I1.373 J11.838 E.02078
G1 X79.255 Y40.04 E.21204
G2 X78.728 Y40.161 I1.374 J7.166 E.01958
G1 X82.833 Y44.265 E.21014
G2 X82.275 Y44.356 I1.6 J11.643 E.02046
G1 X78.205 Y40.286 E.2084
G1 X77.681 Y40.41 E.01949
G1 X81.723 Y44.452 E.20695
G2 X81.179 Y44.556 I1.902 J11.412 E.02006
G1 X77.159 Y40.536 E.20581
G1 X76.651 Y40.677 E.01907
G1 X80.638 Y44.664 E.20412
G2 X80.104 Y44.777 I1.911 J10.292 E.01978
G1 X76.144 Y40.818 E.20274
G1 X75.636 Y40.958 E.01907
G1 X79.575 Y44.897 E.20166
G2 X79.05 Y45.02 I2.285 J10.984 E.01954
G1 X75.139 Y41.109 E.2002
G1 X74.647 Y41.265 E.01871
G1 X78.532 Y45.15 E.19892
G2 X78.018 Y45.284 I2.545 J10.793 E.01923
G1 X74.154 Y41.42 E.19784
G2 X73.665 Y41.579 I1.907 J6.68 E.01862
G1 X77.51 Y45.425 E.19689
G2 X77.004 Y45.566 I2.725 J10.726 E.01904
G1 X73.187 Y41.75 E.19542
G1 X72.709 Y41.92 E.01837
G1 X76.506 Y45.717 E.19443
G2 X76.011 Y45.87 I2.916 J10.386 E.01878
G1 X72.231 Y42.09 E.1935
G2 X71.758 Y42.265 I2.123 J6.468 E.01827
G1 X75.523 Y46.03 E.19277
G1 X75.036 Y46.191 E.01858
G1 X71.295 Y42.45 E.19154
G1 X70.831 Y42.635 E.01806
G1 X74.556 Y46.359 E.1907
G1 X74.078 Y46.53 E.01836
G1 X70.368 Y42.819 E.18997
G2 X69.914 Y43.014 I2.547 J6.564 E.01787
G1 X73.608 Y46.707 E.18911
G1 X73.139 Y46.887 E.01816
G1 X69.464 Y43.212 E.18817
G1 X69.014 Y43.41 E.0178
G1 X72.674 Y47.07 E.18742
G1 X72.215 Y47.259 E.01798
G1 X68.565 Y43.609 E.18689
G1 X68.128 Y43.82 E.01758
G1 X71.759 Y47.451 E.18593
G1 X71.309 Y47.65 E.0178
G1 X67.69 Y44.031 E.18527
G1 X67.253 Y44.242 E.01758
G1 X70.859 Y47.848 E.18462
G2 X70.417 Y48.054 I3.718 J8.533 E.01765
G1 X66.821 Y44.458 E.1841
G1 X66.397 Y44.683 E.01736
G1 X69.977 Y48.262 E.18326
G2 X69.54 Y48.473 I3.818 J8.447 E.01757
G1 X65.973 Y44.907 E.1826
G1 X65.549 Y45.131 E.01736
G1 X69.109 Y48.69 E.18225
M73 P30 R18
G1 X68.678 Y48.908 E.01747
G1 X65.129 Y45.358 E.18172
G1 X64.718 Y45.596 E.01718
G1 X68.255 Y49.133 E.18111
G1 X67.834 Y49.359 E.01733
G1 X64.307 Y45.833 E.18057
G1 X63.896 Y46.07 E.01718
G1 X67.415 Y49.589 E.18018
G1 X67.003 Y49.825 E.0172
G1 X63.491 Y46.313 E.17979
G1 X63.093 Y46.563 E.01702
G1 X66.59 Y50.061 E.17906
G2 X66.184 Y50.303 I4.842 J8.572 E.01711
G1 X62.695 Y46.813 E.17867
G1 X62.296 Y47.063 E.01702
G1 X65.78 Y50.547 E.17837
G2 X65.383 Y50.798 I3.629 J6.172 E.01701
G1 X61.901 Y47.316 E.17829
G1 X61.515 Y47.578 E.01689
G1 X64.99 Y51.053 E.17792
G1 X64.597 Y51.309 E.01696
G1 X61.13 Y47.841 E.17754
G1 X60.744 Y48.103 E.01689
G1 X64.204 Y51.564 E.17717
G2 X63.815 Y51.823 I3.522 J5.707 E.01693
G1 X60.362 Y48.37 E.17681
G1 X59.986 Y48.642 E.01681
G1 X63.434 Y52.09 E.17655
G1 X63.053 Y52.357 E.01685
G1 X59.61 Y48.914 E.17629
G1 X59.241 Y49.193 E.01675
G1 X62.678 Y52.63 E.17599
G1 X62.306 Y52.906 E.01678
G1 X58.872 Y49.472 E.17581
G2 X58.508 Y49.756 I5.739 J7.741 E.01672
G1 X61.934 Y53.182 E.17544
G1 X61.569 Y53.466 E.01672
G1 X58.146 Y50.043 E.17526
G1 X57.785 Y50.33 E.0167
G1 X61.205 Y53.75 E.17508
G2 X60.848 Y54.04 I5.829 J7.524 E.01668
G1 X57.432 Y50.625 E.17486
G1 X57.083 Y50.924 E.01664
G1 X60.491 Y54.332 E.1745
G2 X60.137 Y54.626 I5.449 J6.924 E.01667
G1 X56.733 Y51.222 E.17428
G1 X56.383 Y51.521 E.01664
G1 X59.789 Y54.926 E.17436
G1 X59.44 Y55.226 E.01664
G1 X56.034 Y51.819 E.17443
G2 X55.693 Y52.127 I4.257 J5.04 E.01662
G1 X59.098 Y55.531 E.17429
G1 X58.757 Y55.839 E.01661
G1 X55.355 Y52.437 E.17418
G1 X55.017 Y52.747 E.01661
G1 X58.42 Y56.15 E.17426
G1 X58.088 Y56.466 E.0166
G1 X54.686 Y53.065 E.17415
G1 X54.357 Y53.383 E.0166
G1 X57.755 Y56.782 E.17401
G2 X57.429 Y57.104 I6.531 J6.942 E.0166
G1 X54.027 Y53.701 E.17419
G1 X53.705 Y54.028 E.01659
G1 X57.104 Y57.427 E.17405
G2 X56.784 Y57.755 I6.683 J6.84 E.0166
G1 X53.383 Y54.354 E.17415
G2 X53.065 Y54.684 I6.743 J6.79 E.0166
G1 X56.467 Y58.086 E.17418
G1 X56.15 Y58.417 E.0166
G1 X52.751 Y55.018 E.17404
G1 X52.437 Y55.352 E.0166
G1 X55.842 Y58.757 E.17433
G1 X55.533 Y59.096 E.01661
G1 X52.128 Y55.691 E.17435
G1 X51.821 Y56.033 E.01662
G1 X55.227 Y59.439 E.17438
G1 X54.926 Y59.786 E.01664
G1 X51.517 Y56.376 E.17458
G1 X51.218 Y56.726 E.01664
G1 X54.627 Y60.135 E.17453
G1 X54.334 Y60.49 E.01667
G1 X50.919 Y57.075 E.17483
G2 X50.623 Y57.427 I7.198 J6.351 E.01666
G1 X54.041 Y60.845 E.17499
G2 X53.752 Y61.205 I6.735 J5.7 E.01669
G1 X50.332 Y57.785 E.17511
G1 X50.041 Y58.142 E.01668
G1 X53.468 Y61.569 E.17544
G1 X53.184 Y61.932 E.01672
G1 X49.757 Y58.506 E.17544
G1 X49.473 Y58.87 E.01672
G1 X52.906 Y62.303 E.17577
G1 X52.63 Y62.675 E.01677
G1 X49.194 Y59.239 E.17594
G1 X48.918 Y59.611 E.01678
G1 X52.359 Y63.052 E.17619
G1 X52.091 Y63.432 E.01684
G1 X48.642 Y59.984 E.17657
G2 X48.371 Y60.361 I7.716 J5.823 E.01682
G1 X51.823 Y63.813 E.17673
G1 X51.563 Y64.201 E.01691
G1 X48.104 Y60.741 E.17712
G2 X47.838 Y61.123 I7.831 J5.735 E.01686
G1 X51.303 Y64.588 E.17741
G2 X51.05 Y64.984 I8.102 J5.462 E.01699
G1 X47.578 Y61.512 E.17776
G1 X47.318 Y61.9 E.01692
G1 X50.797 Y65.38 E.17815
G2 X50.548 Y65.779 I7.499 J4.959 E.01703
G1 X47.062 Y62.292 E.17852
G1 X46.811 Y62.689 E.01701
G1 X50.305 Y66.184 E.17892
G1 X50.062 Y66.588 E.0171
G1 X46.56 Y63.086 E.17931
G2 X46.313 Y63.488 I8.241 J5.336 E.01706
G1 X49.826 Y67 E.17984
G1 X49.591 Y67.414 E.01722
G1 X46.07 Y63.893 E.18027
G2 X45.829 Y64.3 I8.32 J5.21 E.01713
G1 X49.359 Y67.83 E.18074
G1 X49.133 Y68.253 E.01734
G1 X45.595 Y64.714 E.18118
G1 X45.36 Y65.128 E.01722
G1 X48.909 Y68.676 E.18168
G1 X48.691 Y69.107 E.01747
G1 X45.129 Y65.544 E.1824
G1 X44.903 Y65.967 E.01734
G1 X48.474 Y69.538 E.18285
G2 X48.263 Y69.975 I8.23 J4.253 E.01757
G1 X44.677 Y66.389 E.18359
G1 X44.459 Y66.819 E.01746
G1 X48.055 Y70.415 E.18412
G2 X47.848 Y70.857 I9.121 J4.537 E.01765
G1 X44.241 Y67.249 E.18471
G2 X44.029 Y67.685 I9.009 J4.65 E.01756
G1 X47.65 Y71.306 E.18539
G2 X47.451 Y71.756 I9.162 J4.308 E.0178
G1 X43.819 Y68.124 E.18596
G1 X43.61 Y68.562 E.0176
G1 X47.261 Y72.214 E.18697
G1 X47.072 Y72.673 E.01796
G1 X43.409 Y69.01 E.18754
G1 X43.208 Y69.457 E.01775
G1 X46.887 Y73.137 E.18839
G1 X46.707 Y73.604 E.01815
G1 X43.013 Y69.91 E.18913
G1 X42.82 Y70.366 E.01791
G1 X46.532 Y74.077 E.19003
G1 X46.361 Y74.554 E.01835
G1 X42.632 Y70.825 E.19092
G1 X42.448 Y71.29 E.01809
M73 P31 R18
G1 X46.192 Y75.033 E.19166
G1 X46.031 Y75.521 E.01858
G1 X42.265 Y71.755 E.19282
G2 X42.089 Y72.227 I9.746 J3.91 E.01824
G1 X45.87 Y76.008 E.19361
G2 X45.718 Y76.504 I10.324 J3.439 E.01878
G1 X41.915 Y72.701 E.19473
G2 X41.746 Y73.18 I9.918 J3.759 E.0184
G1 X45.567 Y77.002 E.19565
G2 X45.426 Y77.508 I10.464 J3.199 E.01904
G1 X41.581 Y73.664 E.19682
G1 X41.417 Y74.148 E.0185
G1 X45.285 Y78.016 E.19804
G2 X45.151 Y78.53 I9.781 J2.819 E.01924
G1 X41.262 Y74.641 E.1991
G1 X41.109 Y75.136 E.01874
G1 X45.022 Y79.049 E.20035
G2 X44.896 Y79.571 I10.778 J2.866 E.01946
G1 X40.958 Y75.634 E.20162
G1 X40.814 Y76.138 E.01899
G1 X44.777 Y80.101 E.2029
G2 X44.664 Y80.636 I11.064 J2.625 E.01979
G1 X40.674 Y76.645 E.2043
G1 X40.543 Y77.163 E.01933
G1 X44.557 Y81.176 E.20547
G2 X44.452 Y81.72 I11.282 J2.445 E.02005
G1 X40.413 Y77.681 E.20681
G1 X40.283 Y78.199 E.01933
G1 X44.356 Y82.272 E.20857
G2 X44.266 Y82.83 I11.607 J2.168 E.02046
G1 X40.152 Y78.716 E.21062
G1 X40.057 Y79.096 E.01416
G1 X39.883 Y79.096 E.00628
G1 X44.182 Y83.394 E.22007
G2 X44.102 Y83.963 I10.783 J1.797 E.02079
G1 X39.235 Y79.096 E.24919
G1 X38.587 Y79.096 E.02347
G1 X44.031 Y84.54 E.27875
G2 X43.964 Y85.121 I11.108 J1.577 E.02118
G1 X37.939 Y79.096 E.3085
G1 X37.291 Y79.096 E.02347
G1 X43.907 Y85.712 E.33877
G2 X43.853 Y86.306 I12.35 J1.418 E.02161
G1 X36.642 Y79.096 E.3692
G1 X35.994 Y79.096 E.02347
G1 X43.81 Y86.911 E.40015
G2 X43.774 Y87.523 I12.723 J1.05 E.02221
G1 X35.346 Y79.096 E.43151
G1 X34.698 Y79.096 E.02347
G1 X43.744 Y88.142 E.46317
G2 X43.723 Y88.769 I13.024 J.747 E.02272
G1 X34.05 Y79.096 E.49529
G1 X33.402 Y79.096 E.02347
G1 X43.708 Y89.402 E.52771
G1 X43.708 Y90.05 E.02347
G1 X32.753 Y79.096 E.56089
G1 X32.105 Y79.096 E.02347
G1 X43.711 Y90.701 E.5942
G1 X43.727 Y91.365 E.02405
G1 X31.457 Y79.096 E.6282
G1 X30.809 Y79.096 E.02347
G1 X43.753 Y92.04 E.66274
G1 X43.786 Y92.72 E.02468
G1 X30.161 Y79.096 E.6976
G1 X29.896 Y79.096 E.0096
G1 X29.896 Y79.479 E.01387
G1 X43.833 Y93.416 E.71361
G2 X43.891 Y94.122 I14.713 J-.85 E.02565
G1 X29.896 Y80.127 E.71658
G1 X29.896 Y80.775 E.02347
G1 X43.96 Y94.84 E.72011
G2 X44.045 Y95.572 I14.041 J-1.251 E.02671
G1 X29.896 Y81.423 E.72445
G1 X29.896 Y82.071 E.02347
G1 X44.138 Y96.313 E.7292
G1 X44.252 Y97.075 E.0279
G1 X29.896 Y82.719 E.73504
G1 X29.896 Y83.368 E.02347
G1 X44.377 Y97.849 E.74147
G2 X44.52 Y98.64 I16.6 J-2.588 E.0291
G1 X29.896 Y84.016 E.74878
G1 X29.896 Y84.664 E.02347
G1 X44.681 Y99.449 E.75702
G2 X44.864 Y100.281 I15.98 J-3.087 E.03083
G1 X29.896 Y85.312 E.7664
G1 X29.896 Y85.96 E.02347
G1 X45.064 Y101.129 E.77665
G2 X45.29 Y102.003 I18.34 J-4.266 E.03266
G1 X29.896 Y86.608 E.78819
G1 X29.896 Y87.256 E.02347
G1 X45.539 Y102.899 E.80092
G2 X45.822 Y103.831 I17.978 J-4.957 E.03524
G1 X29.896 Y87.905 E.81542
G1 X29.896 Y88.553 E.02347
G1 X46.145 Y104.803 E.83199
G1 X46.486 Y105.791 E.03785
G1 X29.896 Y89.201 E.84942
G1 X29.896 Y89.849 E.02347
G1 X46.875 Y106.828 E.86933
G2 X47.313 Y107.915 I22.847 J-8.583 E.04241
G1 X29.896 Y90.497 E.89176
G1 X29.896 Y91.145 E.02347
G1 X39.655 Y100.904 E.49966
G1 X40.058 Y100.904 E.01461
G1 X40.193 Y101.443 E.02012
G1 X47.813 Y109.063 E.39013
G2 X48.384 Y110.282 I23.551 J-10.282 E.04872
G1 X40.411 Y102.309 E.4082
G1 X40.629 Y103.175 E.03232
G1 X49.059 Y111.606 E.43165
G2 X49.852 Y113.046 I27.888 J-14.403 E.05954
G1 X40.873 Y104.067 E.45972
G2 X41.148 Y104.99 I19.354 J-5.259 E.03486
G1 X50.834 Y114.676 E.49592
G2 X52.124 Y116.615 I36.374 J-22.816 E.08434
G1 X41.128 Y105.619 E.56302
; WIPE_START
M73 P32 R18
G1 X42.542 Y107.033 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S6000
G1 X39.212 Y101.11 Z.6 F42000
G1 Z.2
G1 E.8 F1800
G1 F5236.516
M204 S500
G1 X29.896 Y91.794 E.47701
G1 X29.896 Y92.442 E.02347
G1 X38.358 Y100.904 E.43329
G1 X37.71 Y100.904 E.02347
G1 X29.896 Y93.09 E.4001
G1 X29.896 Y93.738 E.02347
G1 X37.062 Y100.904 E.36692
G1 X36.414 Y100.904 E.02347
G1 X29.896 Y94.386 E.33373
G1 X29.896 Y95.034 E.02347
G1 X35.766 Y100.904 E.30054
G1 X35.117 Y100.904 E.02347
G1 X29.896 Y95.683 E.26736
G1 X29.896 Y96.331 E.02347
G1 X34.469 Y100.904 E.23417
G1 X33.821 Y100.904 E.02347
G1 X29.896 Y96.979 E.20099
G1 X29.896 Y97.627 E.02347
G1 X33.173 Y100.904 E.1678
G1 X32.525 Y100.904 E.02347
G1 X29.896 Y98.275 E.13461
G1 X29.896 Y98.923 E.02347
G1 X31.877 Y100.904 E.10143
G1 X31.228 Y100.904 E.02347
G1 X29.896 Y99.572 E.06824
G1 X29.896 Y100.22 E.02347
G1 X30.58 Y100.904 E.03506
G1 X29.932 Y100.904 E.02347
G1 X29.69 Y100.662 E.0124
; WIPE_START
G1 X29.932 Y100.904 E-.13017
G1 X30.58 Y100.904 E-.2463
G1 X29.896 Y100.22 E-.36795
G1 X29.896 Y100.179 E-.01558
; WIPE_END
G1 E-.04 F1800
M204 S6000
G1 X37.01 Y97.414 Z.6 F42000
G1 X126.949 Y62.456 Z.6
G1 Z.2
G1 E.8 F1800
G1 F5236.516
M204 S500
G1 X138.553 Y74.06 E.59411
G3 X138.854 Y75.008 I-19.591 J6.729 E.03604
G1 X129.166 Y65.32 E.49603
G3 X130.142 Y66.945 I-37.608 J23.707 E.06862
G1 X139.124 Y75.927 E.45987
G3 X139.37 Y76.821 I-13.406 J4.176 E.03361
G1 X130.94 Y68.391 E.43164
G3 X131.614 Y69.713 I-79.338 J41.271 E.05372
G1 X139.872 Y77.971 E.42284
; WIPE_START
G1 X138.458 Y76.557 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S6000
G1 X145.889 Y78.299 Z.6 F42000
G1 X150.31 Y79.335 Z.6
G1 Z.2
G1 E.8 F1800
G1 F5236.516
M204 S500
G1 X150.071 Y79.096 E.01225
G1 X149.423 Y79.096 E.02347
G1 X150.104 Y79.777 E.03491
G1 X150.104 Y80.426 E.02347
G1 X148.774 Y79.096 E.06809
G1 X148.126 Y79.096 E.02347
G1 X150.104 Y81.074 E.10128
G1 X150.104 Y81.722 E.02347
G1 X147.478 Y79.096 E.13447
G1 X146.83 Y79.096 E.02347
G1 X150.104 Y82.37 E.16765
G1 X150.104 Y83.018 E.02347
G1 X146.182 Y79.096 E.20084
G1 X145.534 Y79.096 E.02347
G1 X150.104 Y83.666 E.23402
G1 X150.104 Y84.314 E.02347
G1 X144.886 Y79.096 E.26721
G1 X144.237 Y79.096 E.02347
G1 X150.104 Y84.963 E.3004
G1 X150.104 Y85.611 E.02347
G1 X143.589 Y79.096 E.33358
G1 X142.941 Y79.096 E.02347
G1 X150.104 Y86.259 E.36677
G1 X150.104 Y86.907 E.02347
G1 X142.293 Y79.096 E.39995
G1 X141.645 Y79.096 E.02347
G1 X150.104 Y87.555 E.43314
G1 X150.104 Y88.203 E.02347
G1 X140.791 Y78.89 E.47686
; WIPE_START
G1 X142.205 Y80.304 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S6000
G1 X136.638 Y75.083 Z.6 F42000
G1 X131.762 Y70.509 Z.6
G1 Z.2
G1 E.8 F1800
G1 F5236.516
M204 S500
G1 X139.807 Y78.554 E.41191
G1 X139.943 Y79.096 E.02021
G1 X140.348 Y79.096 E.01466
G1 X150.104 Y88.852 E.49951
G1 X150.104 Y89.5 E.02347
G1 X132.682 Y72.077 E.89205
G1 X133.112 Y73.155 E.04204
G1 X150.104 Y90.148 E.87002
G1 X150.104 Y90.796 E.02347
G1 X133.516 Y74.208 E.84934
G3 X133.863 Y75.203 I-20.59 J7.743 E.03818
G1 X150.104 Y91.444 E.83155
G1 X150.104 Y92.092 E.02347
G1 X134.177 Y76.165 E.81549
G3 X134.46 Y77.097 I-17.628 J5.871 E.03525
G1 X150.104 Y92.741 E.80098
G1 X150.104 Y93.389 E.02347
G1 X134.709 Y77.993 E.78824
G3 X134.933 Y78.865 I-16.534 J4.703 E.03258
G1 X150.104 Y94.037 E.7768
G1 X150.104 Y94.685 E.02347
G1 X135.137 Y79.717 E.76635
G3 X135.318 Y80.547 I-17.184 J4.194 E.03075
G1 X150.104 Y95.333 E.75705
G1 X150.104 Y95.981 E.02347
G1 X135.479 Y81.356 E.74881
G3 X135.622 Y82.147 I-16.394 J3.369 E.0291
G1 X150.104 Y96.63 E.7415
G1 X150.104 Y97.278 E.02347
G1 X135.748 Y82.921 E.73506
G1 X135.862 Y83.683 E.0279
G1 X150.104 Y97.926 E.72923
G1 X150.104 Y98.574 E.02347
G1 X135.956 Y84.426 E.72438
G3 X136.038 Y85.156 I-15.144 J2.063 E.02659
M73 P33 R18
G1 X150.104 Y99.222 E.72021
G1 X150.104 Y99.87 E.02347
G1 X136.111 Y85.876 E.71649
G3 X136.165 Y86.579 I-13.4 J1.394 E.02552
G1 X150.104 Y100.519 E.7137
G1 X150.104 Y100.904 E.01397
G1 X149.842 Y100.904 E.0095
G1 X136.214 Y87.276 E.69775
G1 X136.247 Y87.957 E.02468
G1 X149.194 Y100.904 E.66289
M73 P33 R17
G1 X148.546 Y100.904 E.02347
G1 X136.273 Y88.632 E.62835
G1 X136.289 Y89.296 E.02405
G1 X147.898 Y100.904 E.59435
G1 X147.249 Y100.904 E.02347
G1 X136.292 Y89.947 E.56104
G1 X136.292 Y90.595 E.02347
G1 X146.601 Y100.904 E.52786
G1 X145.953 Y100.904 E.02347
G1 X136.277 Y91.228 E.49544
G3 X136.256 Y91.856 I-14.396 J-.152 E.02274
G1 X145.305 Y100.904 E.46329
G1 X144.657 Y100.904 E.02347
G1 X136.228 Y92.476 E.43156
G3 X136.189 Y93.085 I-12.695 J-.507 E.0221
G1 X144.009 Y100.904 E.40037
G1 X143.361 Y100.904 E.02347
G1 X136.147 Y93.691 E.36935
G3 X136.093 Y94.285 I-11.39 J-.725 E.02162
G1 X142.712 Y100.904 E.3389
G1 X142.064 Y100.904 E.02347
G1 X136.036 Y94.876 E.30863
G3 X135.969 Y95.458 I-11.127 J-.989 E.02118
G1 X141.416 Y100.904 E.27888
G1 X140.768 Y100.904 E.02347
G1 X135.898 Y96.035 E.24932
G3 X135.82 Y96.604 I-11.888 J-1.354 E.02081
G1 X140.12 Y100.904 E.22017
G1 X139.943 Y100.904 E.00638
G1 X139.848 Y101.281 E.01407
G1 X135.736 Y97.169 E.21054
G3 X135.643 Y97.724 I-11.629 J-1.675 E.02037
G1 X139.718 Y101.799 E.20865
G1 X139.588 Y102.317 E.01933
G1 X135.548 Y98.277 E.20684
G3 X135.444 Y98.821 I-10.446 J-1.713 E.02006
G1 X139.457 Y102.835 E.20548
G1 X139.327 Y103.352 E.01933
G1 X135.336 Y99.362 E.20431
G3 X135.223 Y99.896 I-10.269 J-1.906 E.01978
G1 X139.185 Y103.859 E.2029
G1 X139.041 Y104.363 E.01897
G1 X135.103 Y100.425 E.20161
G3 X134.98 Y100.95 I-11.028 J-2.295 E.01954
G1 X138.894 Y104.864 E.20037
G1 X138.739 Y105.357 E.01872
G1 X134.85 Y101.468 E.19912
G3 X134.716 Y101.982 I-10.782 J-2.543 E.01923
G1 X138.584 Y105.85 E.19804
G1 X138.419 Y106.334 E.01849
G1 X134.575 Y102.49 E.19682
G3 X134.433 Y102.996 I-9.75 J-2.454 E.01904
G1 X138.255 Y106.817 E.19565
G3 X138.086 Y107.297 I-10.095 J-3.281 E.0184
G1 X134.282 Y103.493 E.19479
G1 X134.13 Y103.989 E.01879
G1 X137.912 Y107.771 E.19364
G3 X137.736 Y108.243 I-10.937 J-3.808 E.01824
G1 X133.971 Y104.478 E.19278
G1 X133.809 Y104.965 E.01856
G1 X137.553 Y108.709 E.19171
G1 X137.371 Y109.174 E.01811
G1 X133.64 Y105.444 E.19102
G1 X133.469 Y105.92 E.01835
G1 X137.179 Y109.631 E.18997
G1 X136.987 Y110.087 E.01792
G1 X133.294 Y106.394 E.18911
G1 X133.113 Y106.861 E.01815
G1 X136.793 Y110.541 E.1884
G1 X136.592 Y110.988 E.01775
G1 X132.929 Y107.325 E.18754
G1 X132.739 Y107.784 E.01796
G1 X136.391 Y111.436 E.18697
G1 X136.182 Y111.874 E.0176
G1 X132.55 Y108.242 E.18597
G3 X132.351 Y108.692 I-9.385 J-3.869 E.0178
G1 X135.972 Y112.313 E.18539
G3 X135.76 Y112.748 I-7.231 J-3.26 E.01755
G1 X132.153 Y109.141 E.18469
G3 X131.946 Y109.583 I-9.333 J-4.096 E.01765
G1 X135.539 Y113.176 E.18397
G1 X135.319 Y113.604 E.01742
G1 X131.738 Y110.023 E.18331
G3 X131.527 Y110.46 I-9.243 J-4.197 E.01757
G1 X135.098 Y114.031 E.18283
G3 X134.872 Y114.453 I-7.549 J-3.776 E.01733
G1 X131.311 Y110.892 E.18233
G3 X131.092 Y111.321 I-9.046 J-4.342 E.01745
M73 P34 R17
G1 X134.641 Y114.871 E.18173
G3 X134.409 Y115.287 I-9.627 J-5.108 E.01725
G1 X130.867 Y111.745 E.18135
G1 X130.642 Y112.168 E.01735
G1 X134.171 Y115.696 E.18068
G1 X133.932 Y116.106 E.01717
G1 X130.41 Y112.584 E.18036
G1 X130.176 Y112.998 E.01722
G1 X133.687 Y116.509 E.17978
G1 X133.44 Y116.911 E.01706
G1 X129.94 Y113.41 E.17925
G1 X129.697 Y113.816 E.01711
G1 X133.194 Y117.312 E.17902
G1 X132.939 Y117.706 E.01697
G1 X129.454 Y114.221 E.17844
G1 X129.203 Y114.618 E.01701
G1 X132.684 Y118.099 E.17824
G3 X132.424 Y118.487 I-8.227 J-5.232 E.01691
G1 X128.952 Y115.015 E.17776
G3 X128.697 Y115.408 I-7.618 J-4.667 E.01697
G1 X132.161 Y118.873 E.17737
G1 X131.899 Y119.258 E.01689
G1 X128.438 Y115.797 E.17721
G1 X128.178 Y116.185 E.01692
G1 X131.629 Y119.637 E.1767
G1 X131.358 Y120.013 E.01681
G1 X127.91 Y116.566 E.1765
G1 X127.642 Y116.946 E.01684
G1 X131.086 Y120.39 E.17634
G3 X130.807 Y120.759 I-7.863 J-5.646 E.01676
G1 X127.371 Y117.323 E.17593
G1 X127.095 Y117.695 E.01677
G1 X130.528 Y121.128 E.17577
G3 X130.244 Y121.493 I-7.752 J-5.734 E.01672
G1 X126.818 Y118.066 E.17545
G1 X126.533 Y118.43 E.01672
G1 X129.957 Y121.854 E.1753
G1 X129.67 Y122.214 E.0167
G1 X126.249 Y118.794 E.17514
G3 X125.96 Y119.153 I-7.036 J-5.35 E.01669
G1 X129.378 Y122.57 E.17496
G1 X129.082 Y122.923 E.01666
G1 X125.668 Y119.509 E.17484
G1 X125.375 Y119.864 E.01667
G1 X128.786 Y123.275 E.17464
G1 X128.483 Y123.62 E.01663
G1 X125.075 Y120.212 E.17448
G1 X124.774 Y120.56 E.01664
G1 X128.18 Y123.965 E.17436
G3 X127.875 Y124.308 I-7.308 J-6.196 E.01662
G1 X124.468 Y120.902 E.17439
G1 X124.16 Y121.242 E.01661
G1 X127.564 Y124.646 E.17428
G1 X127.253 Y124.983 E.01661
G1 X123.851 Y121.581 E.17417
G1 X123.534 Y121.912 E.0166
G1 X126.936 Y125.314 E.17418
G1 X126.618 Y125.645 E.0166
G1 X123.217 Y122.243 E.17414
G3 X122.897 Y122.572 I-7.011 J-6.518 E.0166
G1 X126.297 Y125.972 E.17408
G1 X125.971 Y126.294 E.01659
G1 X122.572 Y122.895 E.17403
G3 X122.246 Y123.217 I-6.871 J-6.632 E.01659
G1 X125.646 Y126.617 E.17406
G3 X125.316 Y126.935 I-6.802 J-6.705 E.0166
G1 X121.914 Y123.533 E.17421
G1 X121.581 Y123.848 E.0166
G1 X124.983 Y127.25 E.17417
G3 X124.649 Y127.564 I-7.433 J-7.565 E.0166
G1 X121.244 Y124.16 E.17431
G1 X120.904 Y124.467 E.01661
G1 X124.308 Y127.872 E.17431
G1 X123.968 Y128.18 E.01661
G1 X120.561 Y124.773 E.17443
G1 X120.213 Y125.073 E.01664
G1 X123.623 Y128.483 E.17459
G1 X123.275 Y128.783 E.01664
G1 X119.865 Y125.373 E.17462
G3 X119.511 Y125.667 I-6.297 J-7.2 E.01666
G1 X122.926 Y129.082 E.17484
G1 X122.571 Y129.375 E.01667
G1 X119.155 Y125.959 E.17487
G3 X118.795 Y126.248 I-6.17 J-7.335 E.0167
G1 X122.215 Y129.668 E.1751
G3 X121.857 Y129.958 I-5.716 J-6.693 E.01669
G1 X118.431 Y126.532 E.1754
G1 X118.067 Y126.816 E.01672
G1 X121.493 Y130.242 E.17539
G1 X121.129 Y130.526 E.01672
G1 X117.696 Y127.093 E.17577
G1 X117.324 Y127.369 E.01678
G1 X120.762 Y130.807 E.17604
G1 X120.39 Y131.083 E.01677
G1 X116.949 Y127.642 E.17618
G1 X116.568 Y127.909 E.01685
G1 X120.018 Y131.359 E.17665
G1 X119.639 Y131.628 E.01683
G1 X116.186 Y128.176 E.17676
G3 X115.8 Y128.437 I-5.641 J-7.918 E.0169
G1 X119.259 Y131.897 E.17714
G3 X118.875 Y132.161 I-5.703 J-7.882 E.01688
G1 X115.41 Y128.696 E.1774
G3 X115.017 Y128.951 I-5.512 J-8.075 E.01697
G1 X118.488 Y132.422 E.17772
G1 X118.101 Y132.683 E.0169
G1 X114.62 Y129.202 E.17824
G1 X114.222 Y129.453 E.01701
G1 X117.706 Y132.936 E.17836
G1 X117.308 Y133.187 E.01701
G1 X113.817 Y129.696 E.17874
G1 X113.412 Y129.938 E.01711
G1 X116.911 Y133.438 E.17916
G1 X116.513 Y133.688 E.01701
G1 X113 Y130.175 E.1799
G1 X112.586 Y130.409 E.01722
G1 X116.104 Y133.927 E.18012
G1 X115.693 Y134.165 E.01717
G1 X112.17 Y130.641 E.18041
G1 X111.747 Y130.867 E.01734
G1 X115.283 Y134.402 E.18103
G1 X114.873 Y134.64 E.01717
G1 X111.324 Y131.091 E.18171
G1 X110.893 Y131.309 E.01747
G1 X114.453 Y134.869 E.18227
G1 X114.03 Y135.094 E.01735
G1 X110.462 Y131.526 E.18267
G3 X110.025 Y131.737 I-4.261 J-8.245 E.01757
G1 X113.607 Y135.319 E.18336
G3 X113.183 Y135.543 I-3.316 J-5.737 E.01736
G1 X109.585 Y131.945 E.18423
G3 X109.143 Y132.152 I-4.132 J-8.26 E.01765
G1 X112.747 Y135.755 E.18449
G1 X112.31 Y135.966 E.01756
G1 X108.693 Y132.35 E.18518
G1 X108.243 Y132.548 E.0178
G1 X111.873 Y136.178 E.18588
G1 X111.437 Y136.39 E.01756
G1 X107.784 Y132.737 E.18702
G1 X107.321 Y132.922 E.01806
G1 X110.988 Y136.589 E.18777
G1 X110.538 Y136.787 E.0178
G1 X106.858 Y133.107 E.18844
G1 X106.394 Y133.292 E.01806
G1 X110.088 Y136.985 E.18911
G3 X109.634 Y137.18 I-3.015 J-6.401 E.01787
M73 P35 R17
G1 X105.923 Y133.468 E.19004
G1 X105.446 Y133.639 E.01835
G1 X109.171 Y137.365 E.19073
G1 X108.708 Y137.549 E.01806
G1 X104.967 Y133.808 E.19154
G1 X104.479 Y133.969 E.01858
G1 X108.244 Y137.734 E.19277
G3 X107.771 Y137.909 I-2.597 J-6.302 E.01827
G1 X103.992 Y134.13 E.1935
G3 X103.496 Y134.282 I-3.407 J-10.214 E.01878
G1 X107.293 Y138.079 E.19442
G1 X106.815 Y138.25 E.01837
G1 X102.998 Y134.433 E.19542
G3 X102.492 Y134.574 I-3.199 J-10.463 E.01904
G1 X106.337 Y138.42 E.19689
G3 X105.849 Y138.579 I-2.396 J-6.52 E.01862
G1 X101.984 Y134.715 E.19784
G3 X101.47 Y134.849 I-2.813 J-9.763 E.01924
G1 X105.356 Y138.735 E.19894
G1 X104.863 Y138.89 E.01871
G1 X100.951 Y134.978 E.20027
G3 X100.429 Y135.104 I-2.878 J-10.819 E.01946
G1 X104.366 Y139.041 E.20158
G1 X103.858 Y139.182 E.01907
G1 X99.899 Y135.223 E.20271
G3 X99.364 Y135.336 I-2.627 J-11.084 E.0198
G1 X103.351 Y139.322 E.20411
G1 X102.843 Y139.463 E.01907
G1 X98.824 Y135.443 E.20581
G3 X98.28 Y135.548 I-2.442 J-11.279 E.02005
G1 X102.321 Y139.589 E.20693
G1 X101.798 Y139.714 E.01949
G1 X97.728 Y135.644 E.20838
G3 X97.17 Y135.734 I-2.157 J-11.537 E.02046
G1 X101.274 Y139.838 E.21013
G3 X100.748 Y139.96 I-1.904 J-7.04 E.01957
G1 X96.606 Y135.819 E.21204
G3 X96.038 Y135.898 I-1.948 J-11.803 E.02078
G1 X100.207 Y140.067 E.21345
G1 X99.666 Y140.175 E.01996
G1 X95.462 Y135.97 E.21527
G3 X94.878 Y136.035 I-1.627 J-12.116 E.02127
G1 X99.125 Y140.282 E.21749
G3 X98.568 Y140.373 I-1.499 J-7.439 E.02045
G1 X94.289 Y136.094 E.2191
G3 X93.692 Y136.145 I-1.272 J-11.349 E.0217
G1 X98.01 Y140.463 E.22108
G1 X97.451 Y140.553 E.02048
G1 X93.088 Y136.19 E.22337
G3 X92.477 Y136.226 I-1.001 J-11.696 E.02219
G1 X96.885 Y140.635 E.22573
G1 X96.308 Y140.706 E.02106
G1 X91.858 Y136.256 E.22784
G3 X91.231 Y136.277 I-.747 J-13.012 E.02273
G1 X95.731 Y140.777 E.2304
G3 X95.147 Y140.841 I-1.222 J-8.334 E.02125
G1 X90.598 Y136.292 E.23295
G1 X89.95 Y136.292 E.02347
G1 X94.551 Y140.894 E.23562
G1 X93.955 Y140.946 E.02166
G1 X89.299 Y136.289 E.2384
G1 X88.635 Y136.273 E.02405
G1 X93.354 Y140.993 E.24163
G1 X92.744 Y141.03 E.02216
G1 X87.961 Y136.248 E.24484
G3 X87.28 Y136.214 I.358 J-14.209 E.02471
G1 X92.118 Y141.053 E.24771
G1 X91.49 Y141.073 E.02273
G1 X86.583 Y136.166 E.25126
G3 X85.878 Y136.11 I.82 J-14.713 E.02559
G1 X90.862 Y141.094 E.25519
G3 X90.219 Y141.098 I-.381 J-8.67 E.02331
G1 X85.163 Y136.042 E.25886
G1 X84.428 Y135.955 E.0268
G1 X89.568 Y141.095 E.26316
G1 X88.917 Y141.092 E.02357
G1 X83.684 Y135.86 E.26789
G1 X82.926 Y135.75 E.02773
G1 X88.243 Y141.067 E.27222
G1 X87.569 Y141.04 E.02444
G1 X82.149 Y135.621 E.27747
G3 X81.36 Y135.48 I2.304 J-15.159 E.02903
G1 X86.885 Y141.006 E.28291
G1 X86.184 Y140.952 E.02548
G1 X80.551 Y135.319 E.2884
G3 X79.721 Y135.138 I3.364 J-17.372 E.03075
G1 X85.482 Y140.898 E.29494
G3 X84.766 Y140.831 I.551 J-9.681 E.02603
G1 X78.869 Y134.934 E.30194
G3 X77.997 Y134.71 I3.838 J-16.789 E.03257
G1 X84.035 Y140.748 E.30911
G3 X83.302 Y140.663 I.837 J-10.476 E.02671
G1 X77.101 Y134.462 E.31752
G3 X76.157 Y134.166 I3.776 J-13.718 E.0358
G1 X82.54 Y140.549 E.32681
G1 X81.778 Y140.435 E.02789
G1 X75.21 Y133.868 E.33626
G3 X74.212 Y133.518 I4.512 J-14.468 E.0383
G1 X80.992 Y140.297 E.3471
G1 X80.196 Y140.15 E.02929
G1 X73.172 Y133.125 E.35965
G3 X72.082 Y132.684 I7.879 J-21.014 E.04257
G1 X79.381 Y139.983 E.37371
G1 X78.549 Y139.799 E.03088
G1 X70.934 Y132.184 E.38987
G3 X69.718 Y131.616 I11.249 J-25.684 E.04857
G1 X77.697 Y139.595 E.4085
G1 X76.82 Y139.366 E.0328
G1 X68.398 Y130.945 E.43119
G3 X66.954 Y130.148 I15.875 J-30.501 E.05973
G1 X75.932 Y139.127 E.4597
G1 X75.005 Y138.848 E.03505
G1 X65.324 Y129.167 E.49568
G3 X63.385 Y127.876 I24.961 J-39.601 E.08432
G1 X74.056 Y138.547 E.54636
G1 X73.072 Y138.211 E.03767
G1 X60.703 Y125.842 E.63327
G3 X54.161 Y119.299 I29.33 J-35.873 E.33555
G1 X41.777 Y106.916 E.63405
G1 X42.149 Y107.936 E.03932
G1 X72.057 Y137.844 E1.5313
G1 X71.006 Y137.441 E.04078
G1 X42.558 Y108.993 E1.45652
G2 X43.019 Y110.102 I23.317 J-9.039 E.04348
G1 X69.89 Y136.973 E1.37579
G3 X68.725 Y136.457 I6.376 J-15.955 E.04611
G1 X43.53 Y111.262 E1.28999
G2 X44.114 Y112.494 I25.984 J-11.559 E.04936
G1 X67.505 Y135.885 E1.19763
G3 X66.179 Y135.207 I8.496 J-18.252 E.05395
G1 X44.808 Y113.836 E1.09421
G2 X45.574 Y115.25 I20.662 J-10.281 E.05827
G1 X64.743 Y134.419 E.98145
G3 X63.153 Y133.477 I12.703 J-23.256 E.06693
G1 X46.508 Y116.832 E.85222
G2 X47.695 Y118.668 I38.862 J-23.834 E.07913
M73 P36 R17
G1 X61.331 Y132.304 E.69818
G3 X59.011 Y130.631 I21.723 J-32.588 E.10359
G1 X49.368 Y120.989 E.49369
G2 X53.728 Y125.997 I39.495 J-29.982 E.24059
G1 X57.112 Y129.381 E.17324
; CHANGE_LAYER
; Z_HEIGHT: 0.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F5236.516
G1 X55.698 Y127.966 E-.76
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 2/20
; update layer progress
M73 L2
M991 S0 P1 ;notify layer change
; open powerlost recovery
M1003 S1
; OBJECT_ID: 15
M204 S10000
G17
G3 Z.6 I.004 J1.217 P1  F42000
G1 X115.947 Y127.744 Z.6
G1 Z.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F5895.652
M204 S6000
G1 X115.939 Y127.743 E.00024
G3 X89.4 Y44.202 I-25.942 J-37.745 E5.49446
G1 X89.985 Y44.198 E.01879
G3 X116.919 Y127.051 I.013 J45.8 E3.70186
G1 X115.996 Y127.709 E.03645
M204 S250
G1 X115.547 Y127.54 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6364.704
M204 S5000
G1 X114.729 Y128.08 E.02918
G3 X89.405 Y44.594 I-24.732 J-38.082 E5.01056
G1 X89.985 Y44.59 E.01726
G3 X115.718 Y127.42 I.013 J45.408 E3.43509
G1 X115.596 Y127.505 E.00444
; WIPE_START
M204 S6000
G1 X114.729 Y128.08 E-.39508
G1 X113.921 Y128.598 E-.36492
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X106.754 Y125.974 Z.8 F42000
G1 X39.628 Y101.398 Z.8
G1 Z.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F5895.652
M204 S6000
G1 X29.402 Y101.398 E.32883
G1 X29.402 Y78.602 E.73303
G1 X39.671 Y78.602 E.33022
G3 X91.125 Y38.414 I50.335 J11.413 E2.27294
G3 X140.329 Y78.602 I-1.144 J51.616 E2.20046
G1 X150.598 Y78.602 E.33022
G1 X150.598 Y101.398 E.73303
G1 X140.329 Y101.398 E.33022
G3 X39.675 Y101.414 I-50.329 J-11.407 E4.473
M204 S250
G1 X39.363 Y101.79 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6364.704
M204 S5000
G1 X29.01 Y101.79 E.30838
G1 X29.01 Y78.21 E.70237
G1 X39.363 Y78.21 E.30838
G3 X91.133 Y38.022 I50.64 J11.795 E2.11204
G3 X140.637 Y78.21 I-1.148 J51.998 E2.04441
G1 X150.99 Y78.21 E.30838
G1 X150.99 Y101.79 E.70237
G1 X140.637 Y101.79 E.30838
G3 X39.377 Y101.848 I-50.637 J-11.794 E4.15472
; WIPE_START
M204 S6000
G1 X37.377 Y101.837 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G17
M73 P36 R16
G3 Z.8 I1.217 J0 P1  F42000
;===================== date: 20250206 =====================

; don't support timelapse gcode in spiral_mode and by object sequence for I3 structure printer
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
G92 E0
G1 Z0.8
G1 X0 Y90 F18000 ; move to safe pos
G1 X-13.0 F3000 ; move to safe pos
M400
M1004 S5 P1  ; external shutter
M400 P300
M971 S11 C11 O0
G92 E0
G1 X0 F18000
M623

; SKIPTYPE: head_wrap_detect
M622.1 S1
M1002 judge_flag g39_3rd_layer_detect_flag
M622 J1
    ; enable nozzle clog detect at 3rd layer
    


    M622.1 S1
    M1002 judge_flag g39_detection_flag
    M622 J1
      
        M622.1 S0
        M1002 judge_flag g39_mass_exceed_flag
        M622 J1
        
        M623
    
    M623
M623
; SKIPPABLE_END




G1 X29.566 Y79.547 F42000
G1 Z.4
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.42123
G1 F6344.003
M204 S6000
G1 X30.177 Y78.935 E.02585
G1 X30.712 Y78.935 E.01599
G1 X29.735 Y79.912 E.04129
G1 X29.735 Y80.447 E.01599
G1 X31.247 Y78.935 E.0639
M73 P37 R16
G1 X31.782 Y78.935 E.01599
G1 X29.735 Y80.982 E.08651
G1 X29.735 Y81.517 E.01599
G1 X32.317 Y78.935 E.10913
G1 X32.852 Y78.935 E.01599
G1 X29.735 Y82.052 E.13174
G1 X29.735 Y82.587 E.01599
G1 X33.387 Y78.935 E.15435
G1 X33.922 Y78.935 E.01599
G1 X29.735 Y83.122 E.17696
G1 X29.735 Y83.657 E.01599
G1 X34.457 Y78.935 E.19957
G1 X34.992 Y78.935 E.01599
G1 X29.735 Y84.192 E.22218
G1 X29.735 Y84.728 E.01599
G1 X35.528 Y78.935 E.24479
G1 X36.063 Y78.935 E.01599
G1 X29.735 Y85.263 E.2674
G1 X29.735 Y85.798 E.01599
G1 X36.598 Y78.935 E.29001
G1 X37.133 Y78.935 E.01599
G1 X29.735 Y86.333 E.31262
G1 X29.735 Y86.868 E.01599
G1 X37.668 Y78.935 E.33523
G1 X38.203 Y78.935 E.01599
G1 X29.735 Y87.403 E.35784
G1 X29.735 Y87.938 E.01599
G1 X38.738 Y78.935 E.38045
G1 X39.273 Y78.935 E.01599
G1 X29.735 Y88.473 E.40306
G1 X29.735 Y89.008 E.01599
G1 X48.143 Y70.6 E.77793
G2 X47.709 Y71.569 I19.924 J9.503 E.03172
G1 X29.735 Y89.543 E.7596
G1 X29.735 Y90.078 E.01599
G1 X47.319 Y72.494 E.74312
G2 X46.965 Y73.383 I16.777 J7.19 E.02858
G1 X29.735 Y90.613 E.72818
G1 X29.735 Y91.148 E.01599
G1 X46.641 Y74.242 E.71449
G2 X46.348 Y75.07 I17.128 J6.528 E.02625
G1 X29.735 Y91.683 E.7021
G1 X29.735 Y92.218 E.01599
G1 X46.085 Y75.868 E.69099
G2 X45.844 Y76.644 I14.772 J5.013 E.02428
G1 X29.735 Y92.753 E.6808
G1 X29.735 Y93.288 E.01599
G1 X45.619 Y77.404 E.67126
G1 X45.416 Y78.142 E.02287
G1 X29.735 Y93.823 E.66268
G1 X29.735 Y94.358 E.01599
G1 X45.234 Y78.859 E.65501
G2 X45.061 Y79.567 I14.662 J3.957 E.02178
G1 X29.735 Y94.893 E.6477
G1 X29.735 Y95.428 E.01599
G1 X44.907 Y80.256 E.64118
G2 X44.769 Y80.929 I13.947 J3.203 E.02052
G1 X29.735 Y95.963 E.63536
G1 X29.735 Y96.498 E.01599
G1 X44.636 Y81.597 E.62975
G1 X44.524 Y82.244 E.01965
G1 X29.735 Y97.033 E.62499
G1 X29.735 Y97.568 E.01599
G1 X44.42 Y82.883 E.6206
G1 X44.326 Y83.512 E.01901
G1 X29.735 Y98.103 E.61663
G1 X29.735 Y98.638 E.01599
G1 X44.243 Y84.13 E.61312
G1 X44.168 Y84.74 E.01836
G1 X29.735 Y99.173 E.60995
G1 X29.735 Y99.708 E.01599
G1 X44.104 Y85.339 E.60725
G1 X44.047 Y85.931 E.01777
G1 X29.735 Y100.243 E.60484
G1 X29.735 Y100.778 E.01599
G1 X43.999 Y86.514 E.60281
G1 X43.957 Y87.091 E.01728
G1 X29.983 Y101.065 E.59057
G1 X30.518 Y101.065 E.01599
G1 X43.928 Y87.655 E.56671
G1 X43.901 Y88.217 E.01681
G1 X31.054 Y101.065 E.54296
G1 X31.589 Y101.065 E.01599
G1 X43.884 Y88.77 E.51962
G1 X43.87 Y89.318 E.01639
G1 X32.124 Y101.065 E.49645
G1 X32.659 Y101.065 E.01599
G1 X43.869 Y89.855 E.47376
G1 X43.869 Y90.39 E.01599
G1 X33.194 Y101.065 E.45115
G1 X33.729 Y101.065 E.01599
G1 X43.876 Y90.917 E.42886
G1 X43.889 Y91.44 E.01562
G1 X34.264 Y101.065 E.40678
G1 X34.799 Y101.065 E.01599
G1 X43.909 Y91.954 E.38504
G1 X43.934 Y92.464 E.01527
G1 X35.334 Y101.065 E.36346
G1 X35.869 Y101.065 E.01599
G1 X43.962 Y92.971 E.34204
G1 X43.998 Y93.47 E.01495
G1 X36.404 Y101.065 E.32095
G1 X36.939 Y101.065 E.01599
G1 X44.037 Y93.966 E.3
G1 X44.084 Y94.454 E.01465
G1 X37.474 Y101.065 E.27937
G1 X38.009 Y101.065 E.01599
G1 X44.131 Y94.942 E.25875
G2 X44.188 Y95.421 I9.158 J-.841 E.0144
G1 X38.544 Y101.065 E.23853
G1 X39.079 Y101.065 E.01599
G1 X44.246 Y95.897 E.21839
G2 X44.308 Y96.37 I9.875 J-1.048 E.01426
G1 X39.614 Y101.065 E.19839
G1 X39.932 Y101.065 E.00952
G1 X39.975 Y101.238 E.00534
G1 X44.377 Y96.837 E.18602
G2 X44.447 Y97.301 I9.678 J-1.23 E.01404
G1 X40.081 Y101.668 E.18453
G1 X40.187 Y102.097 E.01321
G1 X44.526 Y97.758 E.18337
G1 X44.604 Y98.214 E.01384
G1 X40.292 Y102.526 E.18222
G2 X40.4 Y102.954 I9.206 J-2.086 E.01318
G1 X44.688 Y98.665 E.18124
G1 X44.777 Y99.111 E.0136
G1 X40.514 Y103.374 E.18017
G1 X40.628 Y103.795 E.01303
G1 X44.866 Y99.558 E.17909
G2 X44.963 Y99.995 I9.324 J-1.847 E.0134
G1 X40.747 Y104.211 E.17817
G1 X40.87 Y104.624 E.01286
G1 X45.061 Y100.432 E.17713
G2 X45.165 Y100.864 I8.951 J-1.928 E.01325
G1 X40.992 Y105.036 E.17634
M73 P38 R16
G2 X41.119 Y105.444 I8.637 J-2.458 E.01278
G1 X45.272 Y101.292 E.1755
G1 X45.378 Y101.72 E.01319
G1 X41.25 Y105.849 E.17449
G1 X41.381 Y106.253 E.0127
G1 X45.494 Y102.139 E.17385
G1 X45.61 Y102.558 E.01299
G1 X41.518 Y106.651 E.17296
G1 X41.656 Y107.048 E.01256
G1 X45.728 Y102.976 E.17209
G1 X45.852 Y103.386 E.01282
G1 X41.795 Y107.443 E.17146
G1 X41.941 Y107.832 E.01242
G1 X45.977 Y103.797 E.17055
G2 X46.108 Y104.201 I8.473 J-2.528 E.01269
G1 X42.087 Y108.222 E.16993
G1 X42.233 Y108.611 E.01242
G1 X46.241 Y104.603 E.16937
G1 X46.373 Y105.005 E.01266
G1 X42.389 Y108.99 E.16838
G1 X42.545 Y109.368 E.01224
G1 X46.514 Y105.4 E.16771
G1 X46.654 Y105.794 E.01251
G1 X42.702 Y109.747 E.16705
G1 X42.858 Y110.126 E.01224
G1 X46.799 Y106.184 E.16658
G1 X46.948 Y106.571 E.01238
G1 X43.015 Y110.504 E.16621
G1 X43.18 Y110.873 E.0121
G1 X47.096 Y106.958 E.16548
G2 X47.249 Y107.339 I7.995 J-2.99 E.01229
G1 X43.346 Y111.243 E.16496
G2 X43.514 Y111.61 I8.525 J-3.675 E.01207
G1 X47.405 Y107.718 E.16446
G2 X47.563 Y108.096 I7.958 J-3.089 E.01223
G1 X43.686 Y111.972 E.16382
G1 X43.859 Y112.335 E.012
G1 X47.726 Y108.468 E.16345
G1 X47.89 Y108.839 E.01213
G1 X44.035 Y112.694 E.16291
G1 X44.214 Y113.049 E.0119
G1 X48.055 Y109.209 E.16231
G1 X48.226 Y109.572 E.01201
G1 X44.394 Y113.405 E.16197
G2 X44.574 Y113.759 I7.426 J-3.564 E.01189
G1 X48.398 Y109.936 E.16158
G2 X48.571 Y110.298 I7.581 J-3.399 E.01199
G1 X44.761 Y114.108 E.16101
G1 X44.947 Y114.456 E.01181
G1 X48.749 Y110.654 E.16068
G1 X48.928 Y111.011 E.01191
G1 X45.136 Y114.802 E.16025
G1 X45.33 Y115.144 E.01173
G1 X49.111 Y111.362 E.15981
G1 X49.297 Y111.712 E.01182
G1 X45.523 Y115.485 E.15949
G1 X45.717 Y115.827 E.01173
G1 X49.483 Y112.061 E.15916
G2 X49.673 Y112.405 I6.73 J-3.497 E.01177
G1 X45.917 Y116.162 E.15877
G1 X46.117 Y116.497 E.01166
G1 X49.867 Y112.747 E.15847
G1 X50.06 Y113.089 E.01173
G1 X46.318 Y116.831 E.15815
G1 X46.525 Y117.159 E.01159
G1 X50.257 Y113.427 E.15773
G1 X50.457 Y113.761 E.01166
G1 X46.732 Y117.487 E.15744
G1 X46.939 Y117.815 E.01159
G1 X50.658 Y114.096 E.15714
G2 X50.864 Y114.425 I7.184 J-4.297 E.01159
G1 X47.15 Y118.138 E.15696
G1 X47.364 Y118.46 E.01153
G1 X51.071 Y114.753 E.15667
G1 X51.278 Y115.081 E.01159
G1 X47.578 Y118.781 E.15638
G2 X47.797 Y119.097 I6.686 J-4.384 E.01149
G1 X51.491 Y115.403 E.15613
G1 X51.705 Y115.724 E.01153
G1 X48.017 Y119.412 E.15585
G1 X48.238 Y119.726 E.01148
G1 X51.92 Y116.044 E.15562
G1 X52.14 Y116.359 E.01148
G1 X48.46 Y120.039 E.15556
G1 X48.687 Y120.347 E.01143
G1 X52.361 Y116.673 E.15528
G2 X52.582 Y116.987 I6.183 J-4.121 E.01148
G1 X48.914 Y120.655 E.15502
G2 X49.143 Y120.961 I7.143 J-5.1 E.01142
G1 X52.809 Y117.295 E.15497
G1 X53.037 Y117.602 E.01143
G1 X49.376 Y121.263 E.15474
G1 X49.609 Y121.565 E.0114
G1 X53.264 Y117.91 E.1545
G2 X53.498 Y118.211 I6.278 J-4.63 E.0114
G1 X49.844 Y121.865 E.15444
G1 X50.083 Y122.161 E.01137
G1 X53.732 Y118.512 E.15421
G2 X53.968 Y118.811 I6.334 J-4.76 E.01138
G1 X50.323 Y122.456 E.15406
G1 X50.562 Y122.752 E.01137
G1 X54.209 Y119.105 E.15411
G1 X54.449 Y119.4 E.01136
G1 X50.808 Y123.042 E.15391
G1 X51.053 Y123.331 E.01134
G1 X54.691 Y119.693 E.15373
G1 X54.939 Y119.981 E.01134
G1 X51.299 Y123.62 E.1538
G2 X51.551 Y123.903 I5.983 J-5.064 E.01133
G1 X55.186 Y120.268 E.15362
G1 X55.434 Y120.555 E.01134
G1 X51.804 Y124.186 E.15342
G1 X52.056 Y124.468 E.01132
G1 X55.688 Y120.836 E.1535
G1 X55.943 Y121.116 E.01132
G1 X52.311 Y124.748 E.1535
G1 X52.57 Y125.025 E.01131
G1 X56.197 Y121.397 E.15332
G2 X56.457 Y121.672 I5.893 J-5.293 E.01131
G1 X52.828 Y125.301 E.15335
G2 X53.09 Y125.574 I6.426 J-5.868 E.01131
G1 X56.718 Y121.946 E.15334
G2 X56.98 Y122.219 I5.772 J-5.266 E.01131
G1 X53.354 Y125.845 E.15322
G1 X53.619 Y126.115 E.01131
G1 X57.247 Y122.487 E.15333
G1 X57.515 Y122.754 E.01131
G1 X53.887 Y126.383 E.15333
G1 X54.158 Y126.646 E.01131
G1 X57.782 Y123.022 E.15318
G2 X58.056 Y123.283 I5.163 J-5.14 E.01131
G1 X54.429 Y126.91 E.15329
G1 X54.7 Y127.174 E.01131
G1 X58.331 Y123.544 E.15344
G1 X58.605 Y123.804 E.01131
G1 X54.977 Y127.432 E.15331
G1 X55.256 Y127.689 E.01131
G1 X58.884 Y124.06 E.15336
G1 X59.165 Y124.314 E.01132
G1 X55.534 Y127.946 E.15348
G2 X55.815 Y128.199 I3.762 J-3.893 E.01132
G1 X59.447 Y124.568 E.15347
G1 X59.734 Y124.815 E.01134
G1 X56.103 Y128.447 E.15346
G1 X56.39 Y128.694 E.01134
G1 X60.021 Y125.063 E.15346
G1 X60.309 Y125.311 E.01134
G1 X56.678 Y128.942 E.15346
G1 X56.965 Y129.189 E.01134
G1 X60.602 Y125.553 E.15369
G1 X60.896 Y125.794 E.01136
G1 X57.253 Y129.437 E.15396
G2 X57.544 Y129.68 I3.862 J-4.329 E.01135
G1 X61.191 Y126.033 E.15412
G1 X61.491 Y126.268 E.01139
G1 X57.84 Y129.919 E.15429
G1 X58.137 Y130.158 E.01137
G1 X61.792 Y126.503 E.15446
G2 X62.092 Y126.737 I4.973 J-6.073 E.01139
G1 X58.436 Y130.393 E.15451
G1 X58.739 Y130.626 E.0114
G1 X62.399 Y126.965 E.15471
G1 X62.706 Y127.193 E.01143
G1 X59.041 Y130.859 E.15491
G2 X59.347 Y131.088 I4.944 J-6.282 E.01142
G1 X63.016 Y127.419 E.15506
G1 X63.329 Y127.64 E.01147
G1 X59.656 Y131.314 E.15526
G1 X59.964 Y131.54 E.01144
G1 X63.643 Y127.862 E.15546
G2 X63.958 Y128.081 I4.381 J-5.961 E.01149
G1 X60.274 Y131.766 E.15571
G1 X60.589 Y131.985 E.01148
G1 X64.279 Y128.296 E.15594
G1 X64.6 Y128.51 E.01153
G1 X60.904 Y132.205 E.15617
G2 X61.221 Y132.423 I4.013 J-5.488 E.0115
G1 X64.921 Y128.723 E.15638
G1 X65.249 Y128.93 E.01159
G1 X61.545 Y132.635 E.15658
G1 X61.868 Y132.847 E.01155
G1 X65.578 Y129.137 E.15678
G2 X65.906 Y129.344 I4.483 J-6.755 E.01159
G1 X62.191 Y133.059 E.157
G1 X62.514 Y133.27 E.01155
G1 X66.241 Y129.544 E.15749
G1 X66.575 Y129.744 E.01166
G1 X62.843 Y133.477 E.15774
G1 X63.176 Y133.679 E.01164
G1 X66.913 Y129.941 E.15795
G1 X67.255 Y130.134 E.01173
G1 X63.509 Y133.881 E.15831
G1 X63.842 Y134.082 E.01164
G1 X67.597 Y130.328 E.15868
G2 X67.941 Y130.518 I3.813 J-6.491 E.01177
G1 X64.175 Y134.284 E.15917
G2 X64.518 Y134.477 I2.936 J-4.83 E.01175
G1 X68.291 Y130.704 E.15945
G1 X68.64 Y130.89 E.01182
G1 X64.861 Y134.669 E.15971
G1 X65.204 Y134.861 E.01175
G1 X68.991 Y131.073 E.16007
G1 X69.348 Y131.252 E.01191
G1 X65.547 Y135.053 E.16064
G2 X65.894 Y135.24 I2.864 J-4.882 E.0118
G1 X69.704 Y131.43 E.16102
G2 X70.066 Y131.603 I3.781 J-7.451 E.01199
G1 X66.247 Y135.422 E.1614
G1 X66.601 Y135.604 E.01187
G1 X70.43 Y131.775 E.16183
G1 X70.793 Y131.946 E.01201
G1 X66.954 Y135.786 E.16227
G1 X67.307 Y135.968 E.01187
G1 X71.163 Y132.112 E.16295
G1 X71.534 Y132.276 E.01212
G1 X67.67 Y136.14 E.1633
G1 X68.033 Y136.311 E.01201
G1 X71.907 Y132.438 E.1637
G1 X72.285 Y132.595 E.01224
G1 X68.397 Y136.483 E.16432
G1 X68.761 Y136.654 E.01201
G1 X72.663 Y132.751 E.16494
G2 X73.045 Y132.905 I3.12 J-7.192 E.01229
G1 X69.129 Y136.821 E.16548
G1 X69.503 Y136.981 E.01217
G1 X73.431 Y133.053 E.166
G1 X73.818 Y133.202 E.01238
G1 X69.878 Y137.142 E.16652
G1 X70.252 Y137.303 E.01217
G1 X74.208 Y133.346 E.1672
G1 X74.603 Y133.486 E.01253
G1 X70.627 Y137.463 E.16804
G1 X71.013 Y137.612 E.01236
G1 X74.999 Y133.626 E.16843
G2 X75.398 Y133.762 I3.015 J-8.244 E.01261
G1 X71.399 Y137.761 E.16901
G1 X71.785 Y137.91 E.01236
G1 X75.801 Y133.894 E.16973
G2 X76.206 Y134.024 I2.921 J-8.373 E.01271
G1 X72.171 Y138.059 E.17052
G2 X72.56 Y138.205 I2.165 J-5.154 E.01241
G1 X76.617 Y134.148 E.17148
G1 X77.028 Y134.271 E.01283
G1 X72.958 Y138.342 E.17204
G1 X73.356 Y138.479 E.01258
G1 X77.443 Y134.392 E.17273
G1 X77.862 Y134.507 E.01301
G1 X73.754 Y138.616 E.17364
G1 X74.152 Y138.753 E.01258
G1 X78.283 Y134.622 E.17458
G1 X78.711 Y134.729 E.01319
G1 X74.562 Y138.878 E.17535
G1 X74.972 Y139.003 E.01282
G1 X79.139 Y134.836 E.1761
G2 X79.57 Y134.94 I2.372 J-8.904 E.01325
G1 X75.383 Y139.127 E.17697
G1 X75.793 Y139.252 E.01282
G1 X80.007 Y135.037 E.1781
G2 X80.445 Y135.135 I2.238 J-9.051 E.0134
G1 X76.208 Y139.372 E.17908
G1 X76.631 Y139.484 E.01309
G1 X80.892 Y135.223 E.18005
G1 X81.338 Y135.312 E.0136
G1 X77.055 Y139.595 E.18101
G1 X77.478 Y139.707 E.01309
G1 X81.788 Y135.396 E.18216
G1 X82.245 Y135.475 E.01384
G1 X77.904 Y139.816 E.18345
G1 X78.341 Y139.914 E.01337
G1 X82.702 Y135.553 E.18431
G2 X83.166 Y135.624 I1.699 J-9.646 E.01404
G1 X78.777 Y140.013 E.1855
G1 X79.213 Y140.112 E.01337
G1 X83.633 Y135.692 E.18677
G2 X84.106 Y135.754 I1.524 J-9.851 E.01427
G1 X79.652 Y140.208 E.18822
G1 X80.102 Y140.293 E.01368
G1 X84.582 Y135.813 E.18936
G2 X85.061 Y135.869 I1.418 J-9.913 E.0144
G1 X80.551 Y140.379 E.19057
G1 X81.001 Y140.464 E.01368
G1 X85.548 Y135.917 E.19215
G2 X86.036 Y135.964 I1.213 J-10.104 E.01466
G1 X81.455 Y140.545 E.1936
G1 X81.92 Y140.615 E.01404
G1 X86.534 Y136.001 E.19501
G1 X87.032 Y136.038 E.01492
G1 X82.384 Y140.686 E.19642
G1 X82.849 Y140.756 E.01404
G1 X87.539 Y136.066 E.1982
G1 X88.049 Y136.091 E.01527
G1 X83.313 Y140.827 E.20014
G1 X83.794 Y140.881 E.01445
G1 X88.564 Y136.111 E.20159
G1 X89.086 Y136.124 E.01562
G1 X84.274 Y140.936 E.20337
G1 X84.754 Y140.991 E.01445
G1 X89.614 Y136.131 E.20536
G1 X90.149 Y136.131 E.01599
G1 X85.239 Y141.041 E.20748
G1 X85.735 Y141.08 E.01487
G1 X90.686 Y136.129 E.20921
G1 X91.234 Y136.116 E.01639
G1 X86.231 Y141.119 E.21141
G1 X86.727 Y141.158 E.01487
G1 X91.786 Y136.099 E.2138
G1 X92.348 Y136.072 E.01681
G1 X87.236 Y141.184 E.21606
G1 X87.75 Y141.205 E.01537
G1 X92.913 Y136.042 E.2182
G1 X93.489 Y136.001 E.01728
G1 X88.263 Y141.227 E.22086
G1 X88.777 Y141.248 E.01537
G1 X94.073 Y135.953 E.22379
G1 X94.665 Y135.896 E.01777
G1 X89.306 Y141.254 E.22647
G1 X89.839 Y141.257 E.01592
G1 X95.263 Y135.832 E.22925
G1 X95.871 Y135.759 E.01831
G1 X90.371 Y141.259 E.23245
G2 X90.913 Y141.252 I.182 J-7.301 E.01619
G1 X96.493 Y135.672 E.23582
G1 X97.119 Y135.582 E.0189
G1 X91.466 Y141.234 E.23889
G1 X92.019 Y141.216 E.01654
G1 X97.761 Y135.474 E.24268
G1 X98.407 Y135.363 E.01959
G1 X92.572 Y141.198 E.24661
G2 X93.143 Y141.162 I-.197 J-7.713 E.0171
G1 X99.075 Y135.23 E.25071
G2 X99.748 Y135.092 I-2.524 J-14.041 E.02052
G1 X93.718 Y141.122 E.25483
G1 X94.294 Y141.082 E.01723
G1 X100.438 Y134.938 E.25965
G2 X101.146 Y134.765 I-3.252 J-14.84 E.02179
G1 X94.881 Y141.03 E.26478
G2 X95.476 Y140.969 I-.858 J-11.403 E.01789
G1 X101.862 Y134.583 E.2699
G1 X102.6 Y134.38 E.02287
G1 X96.086 Y140.894 E.27531
G1 X96.696 Y140.82 E.01836
G1 X103.361 Y134.154 E.2817
G2 X104.137 Y133.913 I-4.219 J-14.948 E.02429
G1 X97.313 Y140.737 E.28841
G1 X97.949 Y140.637 E.01924
G1 X104.936 Y133.65 E.29528
G2 X105.767 Y133.354 I-5.247 J-16.05 E.02636
G1 X98.585 Y140.536 E.30352
G2 X99.235 Y140.421 I-1.23 J-8.826 E.01974
G1 X106.621 Y133.034 E.31215
G2 X107.512 Y132.679 I-6.968 J-18.741 E.02867
G1 X99.901 Y140.29 E.32165
G1 X100.567 Y140.158 E.02028
G1 X108.437 Y132.288 E.33261
G2 X109.406 Y131.854 I-8.476 J-20.219 E.03174
G1 X101.252 Y140.008 E.3446
G1 X101.954 Y139.841 E.02156
G1 X110.436 Y131.36 E.35844
G2 X111.53 Y130.801 I-10.188 J-21.286 E.03673
G1 X102.656 Y139.675 E.37503
G2 X103.387 Y139.479 I-2.273 J-9.95 E.02261
G1 X112.709 Y130.156 E.394
G2 X114.007 Y129.394 I-15.206 J-27.362 E.04497
G1 X104.127 Y139.274 E.41755
G2 X104.886 Y139.05 I-2.638 J-10.344 E.02365
G1 X115.477 Y128.459 E.44761
G2 X117.229 Y127.242 I-30.61 J-45.934 E.06376
G1 X105.409 Y139.062 E.49955
M204 S10000
G1 X123.282 Y129.214 F42000
G1 F6344.003
M204 S6000
G1 X126.574 Y125.921 E.13914
G2 X130.376 Y121.585 I-37.347 J-36.573 E.17241
G1 X121.589 Y130.372 E.37135
G3 X119.51 Y131.916 I-34.257 J-43.956 E.0774
G1 X131.923 Y119.503 E.52461
G2 X133.024 Y117.866 I-47.21 J-32.966 E.05896
G1 X117.866 Y133.025 E.64064
M73 P39 R16
G1 X116.437 Y133.918 E.05034
G1 X133.92 Y116.436 E.73884
G2 X134.669 Y115.151 I-56.233 J-33.671 E.04444
G1 X115.164 Y134.657 E.82434
G3 X113.989 Y135.297 I-9.204 J-15.499 E.03999
G1 X135.307 Y113.978 E.90097
G2 X135.876 Y112.875 I-22.693 J-12.388 E.0371
G1 X112.883 Y135.868 E.97173
G1 X111.84 Y136.376 E.03468
G1 X136.378 Y111.837 E1.03706
G2 X136.83 Y110.85 I-20.352 J-9.914 E.03243
G1 X110.864 Y136.817 E1.09738
G1 X109.905 Y137.241 E.03135
G1 X137.243 Y109.903 E1.15536
G2 X137.613 Y108.998 I-18.783 J-8.207 E.02922
G1 X109.009 Y137.601 E1.20884
G3 X108.121 Y137.954 I-5.485 J-12.505 E.02856
G1 X137.951 Y108.125 E1.26066
G2 X138.26 Y107.281 I-17.433 J-6.862 E.02687
G1 X107.287 Y138.254 E1.30899
G3 X106.453 Y138.552 I-4.399 J-10.976 E.02646
G1 X138.552 Y106.454 E1.35653
G1 X138.81 Y105.661 E.02493
G1 X127.233 Y117.238 E.48928
G2 X128.459 Y115.477 I-35.305 J-25.888 E.06413
G1 X139.054 Y104.881 E.4478
G2 X139.282 Y104.119 I-17.44 J-5.61 E.02376
G1 X129.399 Y114.001 E.41764
G2 X130.153 Y112.713 I-26.439 J-16.324 E.0446
G1 X139.485 Y103.38 E.39441
G2 X139.673 Y102.658 I-13.94 J-4.002 E.0223
G1 X130.798 Y111.532 E.37505
G2 X131.361 Y110.435 I-22.576 J-12.266 E.03687
G1 X140.082 Y101.714 E.36857
M204 S10000
G1 X140.561 Y101.234 F42000
G1 F6344.003
M204 S6000
G1 X150.265 Y91.531 E.41009
G1 X150.265 Y92.066 E.01599
G1 X141.266 Y101.065 E.38031
G1 X141.801 Y101.065 E.01599
G1 X150.265 Y92.601 E.3577
G1 X150.265 Y93.136 E.01599
G1 X142.336 Y101.065 E.33509
G1 X142.871 Y101.065 E.01599
G1 X150.265 Y93.671 E.31248
G1 X150.265 Y94.206 E.01599
G1 X143.406 Y101.065 E.28987
G1 X143.941 Y101.065 E.01599
G1 X150.265 Y94.741 E.26726
G1 X150.265 Y95.276 E.01599
G1 X144.476 Y101.065 E.24465
G1 X145.011 Y101.065 E.01599
G1 X150.265 Y95.811 E.22204
G1 X150.265 Y96.346 E.01599
G1 X145.546 Y101.065 E.19943
G1 X146.081 Y101.065 E.01599
G1 X150.265 Y96.881 E.17681
G1 X150.265 Y97.416 E.01599
G1 X146.616 Y101.065 E.1542
G1 X147.151 Y101.065 E.01599
G1 X150.265 Y97.951 E.13159
G1 X150.265 Y98.486 E.01599
G1 X147.686 Y101.065 E.10898
G1 X148.221 Y101.065 E.01599
G1 X150.265 Y99.021 E.08637
G1 X150.265 Y99.556 E.01599
G1 X148.756 Y101.065 E.06376
G1 X149.291 Y101.065 E.01599
G1 X150.265 Y100.091 E.04115
G1 X150.265 Y100.626 E.01599
G1 X149.656 Y101.234 E.02571
; WIPE_START
G1 X150.265 Y100.626 E-.32694
G1 X150.265 Y100.091 E-.2033
G1 X149.837 Y100.519 E-.22976
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X143.022 Y103.954 Z.8 F42000
G1 X131.495 Y109.765 Z.8
G1 Z.4
G1 E.8 F1800
G1 F6344.003
M204 S6000
G1 X150.265 Y90.996 E.79324
G1 X150.265 Y90.461 E.01599
G1 X132.289 Y108.436 E.75967
G2 X132.679 Y107.512 I-19.065 J-8.573 E.02997
G1 X150.265 Y89.926 E.74322
G1 X150.265 Y89.391 E.01599
G1 X133.034 Y106.621 E.72819
G2 X133.354 Y105.767 I-17.625 J-7.077 E.02727
G1 X150.265 Y88.856 E.71468
G1 X150.265 Y88.321 E.01599
G1 X133.65 Y104.935 E.70217
G1 X133.916 Y104.134 E.02523
G1 X150.265 Y87.786 E.69092
G1 X150.265 Y87.251 E.01599
G1 X134.154 Y103.361 E.68086
G2 X134.377 Y102.603 I-14.36 J-4.637 E.02362
G1 X150.265 Y86.716 E.67143
G1 X150.265 Y86.181 E.01599
G1 X134.583 Y101.863 E.66275
G2 X134.767 Y101.144 I-14.877 J-4.188 E.02218
G1 X150.265 Y85.646 E.65498
G1 X150.265 Y85.111 E.01599
G1 X134.935 Y100.44 E.64785
G1 X135.092 Y99.749 E.02119
G1 X150.265 Y84.576 E.64124
G1 X150.265 Y84.041 E.01599
G1 X135.23 Y99.075 E.6354
G1 X135.363 Y98.407 E.02035
G1 X150.265 Y83.506 E.62978
G1 X150.265 Y82.971 E.01599
G1 X135.474 Y97.761 E.62509
G2 X135.582 Y97.118 I-13.347 J-2.573 E.01949
G1 X150.265 Y82.436 E.62052
G1 X150.265 Y81.901 E.01599
G1 X135.674 Y96.491 E.61662
G2 X135.757 Y95.874 I-12.822 J-2.025 E.01862
G1 X150.265 Y81.366 E.61314
G1 X150.265 Y80.831 E.01599
G1 X135.832 Y95.264 E.60997
G2 X135.896 Y94.664 I-12.445 J-1.651 E.01804
G1 X150.265 Y80.296 E.60723
G1 X150.265 Y79.761 E.01599
G1 X135.955 Y94.07 E.60476
G2 X135.999 Y93.491 I-11.989 J-1.207 E.01736
G1 X150.265 Y79.226 E.60289
G1 X150.265 Y78.935 E.00867
G1 X150.02 Y78.935 E.00731
G1 X136.042 Y92.913 E.59073
G2 X136.072 Y92.348 I-10.772 J-.849 E.0169
G1 X149.485 Y78.935 E.56687
G1 X148.95 Y78.935 E.01599
G1 X136.099 Y91.786 E.54311
G2 X136.116 Y91.234 I-11.477 J-.64 E.01652
G1 X148.415 Y78.935 E.51976
G1 X147.88 Y78.935 E.01599
G1 X136.129 Y90.686 E.4966
G2 X136.131 Y90.149 I-11.176 J-.309 E.01605
G1 X147.345 Y78.935 E.4739
G1 X146.81 Y78.935 E.01599
G1 X136.131 Y89.614 E.45129
G2 X136.123 Y89.087 I-10.068 J-.109 E.01575
G1 X146.275 Y78.935 E.42902
G1 X145.74 Y78.935 E.01599
G1 X136.11 Y88.565 E.40699
G2 X136.092 Y88.048 I-9.888 J.07 E.01548
G1 X145.205 Y78.935 E.38511
G1 X144.67 Y78.935 E.01599
G1 X136.066 Y87.539 E.36362
G1 X136.039 Y87.031 E.01521
G1 X144.135 Y78.935 E.34214
G1 X143.6 Y78.935 E.01599
G1 X136.001 Y86.534 E.32113
G1 X135.962 Y86.038 E.01487
G1 X143.065 Y78.935 E.30017
G1 X142.53 Y78.935 E.01599
G1 X135.918 Y85.547 E.27943
G1 X135.868 Y85.062 E.01457
G1 X141.995 Y78.935 E.25893
G1 X141.46 Y78.935 E.01599
G1 X135.812 Y84.583 E.23867
G1 X135.748 Y84.112 E.0142
G1 X140.925 Y78.935 E.21877
G1 X140.39 Y78.935 E.01599
G1 X135.684 Y83.641 E.19886
G1 X135.62 Y83.17 E.0142
G1 X140.026 Y78.764 E.1862
G1 X139.918 Y78.337 E.01317
M73 P40 R16
G1 X135.553 Y82.702 E.18446
G1 X135.475 Y82.245 E.01384
G1 X139.81 Y77.91 E.18322
G1 X139.703 Y77.482 E.01317
G1 X135.397 Y81.788 E.18198
G2 X135.312 Y81.338 I-8.657 J1.387 E.0137
G1 X139.595 Y77.055 E.18099
G1 X139.487 Y76.628 E.01317
G1 X135.223 Y80.892 E.18019
G1 X135.135 Y80.445 E.0136
G1 X139.372 Y76.208 E.17906
G1 X139.252 Y75.793 E.01292
G1 X135.038 Y80.007 E.17812
G1 X134.94 Y79.57 E.01339
G1 X139.133 Y75.377 E.17721
G2 X139.009 Y74.966 I-9.391 J2.599 E.01284
G1 X134.836 Y79.139 E.17637
G1 X134.729 Y78.711 E.01319
G1 X138.882 Y74.558 E.17551
G2 X138.752 Y74.153 I-9.367 J2.789 E.01271
G1 X134.622 Y78.283 E.17452
G2 X134.507 Y77.862 I-8.701 J2.152 E.01302
G1 X138.617 Y73.753 E.1737
G1 X138.483 Y73.352 E.01263
G1 X134.392 Y77.443 E.17289
G2 X134.271 Y77.028 I-8.706 J2.308 E.0129
G1 X138.346 Y72.954 E.17221
G1 X138.204 Y72.561 E.01248
G1 X134.148 Y76.617 E.17143
G1 X134.024 Y76.206 E.01283
G1 X138.062 Y72.168 E.17065
G2 X137.915 Y71.78 I-8.147 J2.866 E.0124
G1 X133.893 Y75.802 E.16997
G1 X133.76 Y75.4 E.01266
G1 X137.765 Y71.395 E.16924
G1 X137.615 Y71.01 E.01235
G1 X133.628 Y74.997 E.1685
G2 X133.487 Y74.603 I-7.557 J2.481 E.01251
G1 X137.462 Y70.628 E.16801
G1 X137.304 Y70.25 E.01222
G1 X133.345 Y74.21 E.16732
G2 X133.203 Y73.817 I-5.607 J1.805 E.01249
G1 X137.147 Y69.873 E.16667
G2 X136.985 Y69.5 I-7.829 J3.187 E.01215
G1 X133.051 Y73.434 E.16626
G1 X132.898 Y73.052 E.0123
G1 X136.82 Y69.13 E.16573
G1 X136.655 Y68.76 E.01211
G1 X132.745 Y72.669 E.16521
G1 X132.593 Y72.287 E.0123
G1 X136.487 Y68.393 E.16459
G1 X136.315 Y68.03 E.012
G1 X132.438 Y71.906 E.16382
G1 X132.275 Y71.535 E.01213
G1 X136.143 Y67.667 E.16345
G2 X135.966 Y67.308 I-7.569 J3.494 E.01195
G1 X132.111 Y71.163 E.16292
G2 X131.946 Y70.793 I-7.204 J2.995 E.01211
G1 X135.787 Y66.953 E.16231
G1 X135.607 Y66.597 E.0119
G1 X131.775 Y70.43 E.16198
G1 X131.603 Y70.066 E.01201
G1 X135.427 Y66.243 E.16159
G1 X135.24 Y65.894 E.01181
G1 X131.43 Y69.704 E.16102
G1 X131.251 Y69.349 E.0119
G1 X135.054 Y65.546 E.16071
G2 X134.865 Y65.2 I-7.974 J4.121 E.01179
G1 X131.072 Y68.993 E.16031
G2 X130.891 Y68.638 I-7.445 J3.568 E.01189
G1 X134.672 Y64.858 E.15979
G1 X134.479 Y64.515 E.01174
G1 X130.705 Y68.29 E.15951
G1 X130.518 Y67.941 E.01181
G1 X134.283 Y64.176 E.1591
G1 X134.083 Y63.841 E.01166
G1 X130.328 Y67.597 E.15872
G1 X130.134 Y67.255 E.01173
G1 X133.884 Y63.506 E.15845
G2 X133.683 Y63.171 I-7.043 J3.983 E.01166
G1 X129.941 Y66.913 E.15816
G2 X129.744 Y66.576 I-6.549 J3.603 E.01169
G1 X133.477 Y62.843 E.15777
G1 X133.27 Y62.514 E.0116
G1 X129.543 Y66.242 E.15753
G1 X129.342 Y65.907 E.01165
G1 X133.063 Y62.187 E.15724
G1 X132.85 Y61.865 E.01154
G1 X129.138 Y65.576 E.15684
G1 X128.931 Y65.249 E.01158
G1 X132.636 Y61.543 E.15661
G1 X132.423 Y61.221 E.01154
G1 X128.723 Y64.922 E.15637
G2 X128.51 Y64.6 I-6.818 J4.281 E.01154
G1 X132.205 Y60.904 E.15617
G1 X131.985 Y60.589 E.01148
G1 X128.296 Y64.279 E.15594
G1 X128.081 Y63.958 E.01153
G1 X131.765 Y60.274 E.1557
G2 X131.541 Y59.964 I-7.246 J5.008 E.01145
G1 X127.862 Y63.642 E.15547
G1 X127.641 Y63.328 E.01148
G1 X131.315 Y59.655 E.15526
G1 X131.089 Y59.345 E.01144
G1 X127.42 Y63.015 E.15508
G1 X127.192 Y62.707 E.01143
G1 X130.857 Y59.042 E.1549
G1 X130.625 Y58.739 E.0114
G1 X126.965 Y62.4 E.1547
G1 X126.737 Y62.092 E.01143
G1 X130.393 Y58.437 E.15449
G2 X130.158 Y58.137 I-6.397 J4.759 E.01139
G1 X126.503 Y61.791 E.15445
G1 X126.269 Y61.49 E.01139
G1 X129.919 Y57.84 E.15425
G1 X129.68 Y57.544 E.01137
G1 X126.033 Y61.191 E.15411
G1 X125.793 Y60.897 E.01136
G1 X129.438 Y57.251 E.15407
G1 X129.193 Y56.961 E.01134
G1 X125.552 Y60.602 E.15387
G2 X125.311 Y60.309 I-5.731 J4.468 E.01136
G1 X128.948 Y56.672 E.1537
G1 X128.702 Y56.382 E.01134
G1 X125.063 Y60.021 E.15379
G1 X124.815 Y59.734 E.01134
G1 X128.451 Y56.098 E.15365
G1 X128.199 Y55.815 E.01132
G1 X124.568 Y59.447 E.15347
G2 X124.314 Y59.166 I-5.452 J4.682 E.01132
G1 X127.947 Y55.532 E.15357
G2 X127.689 Y55.255 I-5.949 J5.278 E.01131
G1 X124.059 Y58.885 E.15343
G1 X123.804 Y58.605 E.01132
G1 X127.431 Y54.978 E.15328
G1 X127.173 Y54.701 E.01131
G1 X123.545 Y58.33 E.15333
G1 X123.284 Y58.056 E.01131
G1 X126.912 Y54.427 E.15334
G1 X126.647 Y54.157 E.01131
G1 X123.022 Y57.782 E.15322
G1 X122.754 Y57.515 E.01131
G1 X126.383 Y53.887 E.15333
G2 X126.115 Y53.619 I-6.279 J6 E.01131
G1 X122.487 Y57.247 E.15334
G1 X122.219 Y56.98 E.01131
G1 X125.845 Y53.354 E.15322
G1 X125.574 Y53.09 E.01131
G1 X121.946 Y56.718 E.15333
G1 X121.672 Y56.457 E.01131
G1 X125.301 Y52.829 E.15334
G1 X125.024 Y52.571 E.01131
G1 X121.397 Y56.197 E.15328
G1 X121.116 Y55.943 E.01132
G1 X124.747 Y52.312 E.15342
G1 X124.47 Y52.054 E.01131
G1 X120.836 Y55.688 E.15357
G2 X120.555 Y55.434 I-5.393 J5.671 E.01132
G1 X124.187 Y51.802 E.15347
G1 X123.903 Y51.551 E.01133
G1 X120.269 Y55.186 E.15362
G1 X119.982 Y54.937 E.01133
G1 X123.62 Y51.299 E.15376
G1 X123.331 Y51.053 E.01134
G1 X119.692 Y54.692 E.15377
G1 X119.399 Y54.45 E.01136
G1 X123.042 Y50.808 E.15394
G2 X122.752 Y50.562 I-5.28 J5.936 E.01134
G1 X119.106 Y54.208 E.15409
G2 X118.811 Y53.968 I-4.719 J5.492 E.01137
G1 X122.456 Y50.323 E.15405
G1 X122.161 Y50.084 E.01137
G1 X118.511 Y53.733 E.15425
G1 X118.21 Y53.499 E.01139
G1 X121.865 Y49.844 E.15445
G2 X121.566 Y49.608 I-5.063 J6.112 E.01139
G1 X117.91 Y53.264 E.15451
G1 X117.602 Y53.037 E.01143
G1 X121.263 Y49.376 E.15474
G1 X120.961 Y49.143 E.0114
G1 X117.295 Y52.809 E.15496
G1 X116.987 Y52.582 E.01143
G1 X120.655 Y48.914 E.15502
G1 X120.346 Y48.688 E.01144
G1 X116.673 Y52.361 E.15523
G1 X116.359 Y52.14 E.01148
G1 X120.038 Y48.461 E.15548
G2 X119.728 Y48.236 I-4.871 J6.351 E.01144
G1 X116.044 Y51.92 E.15571
G2 X115.724 Y51.705 I-4.67 J6.589 E.01152
G1 X119.413 Y48.016 E.15589
G1 X119.098 Y47.796 E.01148
G1 X115.403 Y51.491 E.15614
G2 X115.081 Y51.278 I-4.592 J6.606 E.01154
G1 X118.781 Y47.578 E.15638
G1 X118.458 Y47.366 E.01154
G1 X114.753 Y51.071 E.15661
G1 X114.425 Y50.864 E.01159
G1 X118.136 Y47.153 E.15684
G1 X117.813 Y46.941 E.01154
G1 X114.096 Y50.658 E.15707
G1 X113.762 Y50.457 E.01166
G1 X117.489 Y46.73 E.15754
G1 X117.157 Y46.527 E.01163
G1 X113.427 Y50.257 E.15767
G2 X113.089 Y50.06 I-4.297 J6.977 E.01169
M73 P40 R15
G1 X116.826 Y46.323 E.15792
G1 X116.494 Y46.12 E.01163
G1 X112.747 Y49.867 E.15834
G1 X112.405 Y49.673 E.01173
G1 X116.162 Y45.917 E.15876
G2 X115.825 Y45.719 I-2.828 J4.442 E.01169
G1 X112.061 Y49.483 E.15906
G1 X111.712 Y49.297 E.01182
G1 X115.482 Y45.527 E.15935
G1 X115.14 Y45.334 E.01174
G1 X111.362 Y49.111 E.15964
G2 X111.011 Y48.928 I-4.016 J7.267 E.01185
G1 X114.797 Y45.141 E.16003
G1 X114.455 Y44.949 E.01174
G1 X110.654 Y48.749 E.16062
G1 X110.298 Y48.571 E.01191
G1 X114.108 Y44.761 E.16102
G1 X113.755 Y44.579 E.01187
G1 X109.936 Y48.398 E.16139
G1 X109.572 Y48.226 E.01201
G1 X113.402 Y44.397 E.16183
G1 X113.048 Y44.215 E.01187
G1 X109.209 Y48.055 E.16227
G2 X108.839 Y47.89 I-3.331 J6.961 E.01211
G1 X112.695 Y44.033 E.16297
G2 X112.332 Y43.862 I-2.507 J4.831 E.01201
G1 X108.468 Y47.726 E.16332
G1 X108.096 Y47.563 E.01213
G1 X111.968 Y43.691 E.16363
G1 X111.604 Y43.52 E.01202
G1 X107.718 Y47.405 E.1642
G1 X107.339 Y47.249 E.01225
G1 X111.239 Y43.349 E.16482
G1 X110.875 Y43.179 E.01202
G1 X106.958 Y47.096 E.16556
G1 X106.571 Y46.948 E.01238
G1 X110.5 Y43.019 E.16605
G1 X110.124 Y42.859 E.01219
G1 X106.184 Y46.799 E.16651
G2 X105.794 Y46.654 I-3.192 J7.994 E.01244
G1 X109.749 Y42.7 E.16713
G1 X109.373 Y42.54 E.01219
G1 X105.4 Y46.514 E.16792
G1 X105.005 Y46.373 E.01251
G1 X108.992 Y42.387 E.16847
G1 X108.605 Y42.238 E.01238
G1 X104.603 Y46.24 E.16914
G1 X104.201 Y46.108 E.01266
G1 X108.219 Y42.09 E.1698
G1 X107.832 Y41.942 E.01238
G1 X103.797 Y45.977 E.17054
G1 X103.385 Y45.853 E.01283
G1 X107.443 Y41.796 E.17147
G1 X107.044 Y41.66 E.01259
G1 X102.974 Y45.729 E.172
G2 X102.56 Y45.609 I-2.716 J8.558 E.0129
G1 X106.645 Y41.523 E.17266
G1 X106.246 Y41.387 E.01259
G1 X102.14 Y45.493 E.17354
G2 X101.72 Y45.379 I-2.598 J8.68 E.01302
G1 X105.848 Y41.251 E.17445
G2 X105.444 Y41.12 I-1.967 J5.388 E.0127
G1 X101.292 Y45.272 E.17546
G1 X100.864 Y45.165 E.01319
G1 X105.032 Y40.996 E.17618
G1 X104.621 Y40.873 E.01284
G1 X100.432 Y45.061 E.17702
G1 X99.995 Y44.963 E.01339
G1 X104.21 Y40.749 E.17811
G2 X103.795 Y40.628 I-1.934 J5.882 E.0129
G1 X99.558 Y44.866 E.17908
G1 X99.111 Y44.777 E.0136
G1 X103.372 Y40.517 E.18004
G1 X102.948 Y40.405 E.01309
G1 X98.665 Y44.688 E.181
G2 X98.214 Y44.604 I-1.842 J8.593 E.0137
G1 X102.524 Y40.294 E.18215
G2 X102.098 Y40.185 I-1.682 J5.689 E.01314
G1 X97.758 Y44.526 E.18344
G1 X97.301 Y44.447 E.01384
G1 X101.661 Y40.087 E.18426
G1 X101.224 Y39.989 E.01339
G1 X96.837 Y44.377 E.18542
G1 X96.37 Y44.308 E.01409
G1 X100.787 Y39.891 E.18665
G1 X100.35 Y39.794 E.01339
G1 X95.897 Y44.246 E.18818
G1 X95.421 Y44.188 E.01435
G1 X99.903 Y39.706 E.18942
G1 X99.451 Y39.622 E.01372
G1 X94.942 Y44.131 E.19057
G1 X94.454 Y44.084 E.01465
G1 X99 Y39.538 E.19211
G1 X98.549 Y39.455 E.01372
G1 X93.966 Y44.037 E.19366
G2 X93.47 Y43.998 I-1.067 J10.322 E.01486
G1 X98.086 Y39.382 E.19506
G1 X97.62 Y39.313 E.01406
G1 X92.971 Y43.962 E.19648
G2 X92.465 Y43.934 I-.837 J10.512 E.01517
G1 X97.155 Y39.243 E.19823
G1 X96.69 Y39.174 E.01406
G1 X91.954 Y43.909 E.20013
G2 X91.439 Y43.889 I-.644 J9.813 E.0154
G1 X96.209 Y39.119 E.20158
G1 X95.729 Y39.065 E.01445
G1 X90.916 Y43.878 E.20341
G2 X90.392 Y43.866 I-.49 J10.724 E.01566
G1 X95.248 Y39.01 E.20525
G2 X94.764 Y38.96 I-.922 J6.526 E.01457
G1 X89.856 Y43.868 E.20742
G2 X89.318 Y43.871 I-.206 J11.224 E.01608
G1 X94.267 Y38.922 E.20915
G1 X93.769 Y38.884 E.0149
G1 X88.768 Y43.885 E.21136
G1 X88.219 Y43.899 E.01642
G1 X93.272 Y38.846 E.21358
G2 X92.771 Y38.812 I-.701 J6.76 E.01503
G1 X87.656 Y43.927 E.21615
G2 X87.091 Y43.958 I.356 J11.824 E.01693
G1 X92.256 Y38.792 E.2183
G1 X91.741 Y38.772 E.0154
G1 X86.513 Y44.001 E.22097
G2 X85.933 Y44.045 I.631 J12.096 E.01736
G1 X91.226 Y38.752 E.22369
G2 X90.696 Y38.747 I-.335 J7.158 E.01584
G1 X85.34 Y44.103 E.22638
G2 X84.74 Y44.168 I1.052 J12.545 E.01803
G1 X90.163 Y38.746 E.22916
G1 X89.629 Y38.744 E.01595
G1 X84.13 Y44.243 E.23238
G2 X83.512 Y44.326 I1.277 J11.852 E.01864
G1 X89.095 Y38.744 E.23592
G1 X88.54 Y38.763 E.01658
G1 X82.883 Y44.42 E.23907
G2 X82.244 Y44.524 I1.828 J13.255 E.01935
G1 X87.986 Y38.782 E.24265
G1 X87.431 Y38.802 E.01658
G1 X81.596 Y44.637 E.2466
G2 X80.929 Y44.769 I2.456 J14.128 E.02033
G1 X86.859 Y38.839 E.25063
G1 X86.283 Y38.88 E.01727
G1 X80.256 Y44.907 E.25469
G1 X79.567 Y45.061 E.02111
G1 X85.706 Y38.922 E.25946
G2 X85.122 Y38.971 I.371 J7.901 E.01753
G1 X78.859 Y45.234 E.26469
G2 X78.142 Y45.416 I3.432 J15.05 E.02209
G1 X84.521 Y39.037 E.26959
G1 X83.921 Y39.103 E.01806
G1 X77.404 Y45.619 E.27538
G2 X76.644 Y45.844 I4.309 J15.912 E.02372
G1 X83.313 Y39.175 E.28187
G1 X82.694 Y39.259 E.01868
G1 X75.868 Y46.085 E.28846
G2 X75.069 Y46.349 I5.104 J16.788 E.02515
G1 X82.056 Y39.362 E.29528
M73 P41 R15
G1 X81.417 Y39.466 E.01935
G1 X74.241 Y46.642 E.30329
G2 X73.383 Y46.965 I5.787 J16.665 E.02741
G1 X80.774 Y39.574 E.31236
G1 X80.106 Y39.707 E.02035
G1 X72.496 Y47.317 E.32162
G2 X71.567 Y47.711 I7.746 J19.57 E.03014
G1 X79.438 Y39.84 E.33263
G2 X78.752 Y39.99 I1.695 J9.369 E.02097
G1 X70.596 Y48.147 E.3447
G2 X69.571 Y48.637 I8.847 J19.82 E.03396
G1 X78.051 Y40.157 E.35837
G1 X77.349 Y40.324 E.02156
G1 X68.479 Y49.194 E.37487
G2 X67.295 Y49.843 I12.94 J25.014 E.04035
G1 X76.618 Y40.52 E.394
G1 X75.878 Y40.725 E.02294
G1 X66.002 Y50.601 E.41738
G2 X64.533 Y51.534 I22.483 J36.994 E.052
G1 X75.121 Y40.947 E.44743
G1 X74.339 Y41.193 E.02448
G1 X61.926 Y53.606 E.52459
M204 S10000
G1 X56.722 Y50.786 F42000
G1 F6344.003
M204 S6000
G1 X53.34 Y54.167 E.14291
G2 X49.611 Y58.431 I37.29 J36.374 E.16937
G1 X58.419 Y49.623 E.37225
G3 X60.503 Y48.075 I30.736 J39.182 E.07757
G1 X48.068 Y60.509 E.52549
G2 X46.966 Y62.147 I58.47 J40.56 E.05901
G1 X62.142 Y46.971 E.64137
G1 X63.579 Y46.069 E.05071
G1 X46.075 Y63.573 E.73975
G2 X45.327 Y64.856 I56.528 J33.819 E.04439
G1 X64.846 Y45.337 E.82493
G3 X66.018 Y44.699 I9.663 J16.379 E.03988
G1 X44.689 Y66.029 E.90143
G2 X44.121 Y67.131 I22.728 J12.396 E.03706
G1 X67.122 Y44.131 E.97206
G1 X68.161 Y43.627 E.0345
G1 X43.619 Y68.169 E1.0372
G2 X43.167 Y69.156 I20.37 J9.918 E.03242
G1 X69.146 Y43.177 E1.09791
G1 X70.101 Y42.757 E.03119
G1 X42.755 Y70.103 E1.15572
G2 X42.385 Y71.008 I18.973 J8.281 E.02921
G1 X70.996 Y42.396 E1.20918
G3 X71.884 Y42.043 I5.207 J11.805 E.02857
G1 X42.05 Y71.878 E1.26087
G2 X41.735 Y72.727 I17.561 J6.985 E.02708
G1 X72.716 Y41.747 E1.30928
G1 X73.547 Y41.451 E.02636
G1 X41.447 Y73.551 E1.3566
G1 X41.188 Y74.344 E.02493
G1 X52.749 Y62.783 E.48859
G2 X51.534 Y64.533 I44.383 J32.111 E.06367
G1 X40.944 Y75.124 E.44757
G2 X40.717 Y75.886 I15.84 J5.13 E.02375
G1 X50.601 Y66.002 E.41771
G2 X49.839 Y67.298 I26.602 J16.499 E.04495
G1 X40.516 Y76.622 E.39402
G2 X40.323 Y77.35 I14.287 J4.178 E.02251
G1 X49.195 Y68.477 E.37497
G2 X48.637 Y69.571 I20.633 J11.227 E.0367
G1 X39.916 Y78.292 E.36855
; CHANGE_LAYER
; Z_HEIGHT: 0.6
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F6344.003
G1 X41.33 Y76.877 E-.76
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 3/20
; update layer progress
M73 L3
M991 S0 P2 ;notify layer change
; OBJECT_ID: 15
M204 S10000
G17
G3 Z.8 I-.688 J1.004 P1  F42000
G1 X115.771 Y127.864 Z.8
G1 Z.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F5895.652
M204 S6000
G1 X114.098 Y128.943 E.06401
G3 X89.4 Y44.202 I-24.102 J-38.945 E5.42385
G1 X89.975 Y44.198 E.01847
G3 X115.816 Y127.826 I.021 J45.8 E3.74545
M204 S250
G1 X115.561 Y127.533 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6364.704
M204 S5000
G1 X115.554 Y127.531 E.00021
G3 X89.405 Y44.594 I-25.558 J-37.533 E5.04015
G1 X89.975 Y44.59 E.01697
G3 X116.527 Y126.849 I.021 J45.408 E3.40581
G1 X115.61 Y127.498 E.03348
; WIPE_START
M204 S6000
G1 X115.554 Y127.531 E-.02449
G1 X113.934 Y128.589 E-.73551
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X106.766 Y125.966 Z1 F42000
G1 X39.628 Y101.398 Z1
G1 Z.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F5895.652
M204 S6000
G1 X29.402 Y101.398 E.32883
G1 X29.402 Y78.602 E.73303
G1 X39.671 Y78.602 E.33022
G3 X91.125 Y38.414 I50.335 J11.413 E2.27294
G3 X140.328 Y78.602 I-1.139 J51.608 E2.20049
G1 X150.598 Y78.602 E.33025
G1 X150.598 Y101.398 E.73303
G1 X140.329 Y101.398 E.33022
G3 X39.675 Y101.414 I-50.329 J-11.407 E4.473
M204 S250
G1 X39.363 Y101.79 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6364.704
M204 S5000
G1 X29.01 Y101.79 E.30838
G1 X29.01 Y78.21 E.70237
G1 X39.363 Y78.21 E.30838
G3 X91.133 Y38.022 I50.64 J11.795 E2.11204
G3 X140.637 Y78.21 I-1.144 J51.992 E2.04444
G1 X150.99 Y78.21 E.30839
G1 X150.99 Y101.79 E.70237
G1 X140.637 Y101.79 E.30838
G3 X39.377 Y101.848 I-50.637 J-11.794 E4.15472
; WIPE_START
M204 S6000
G1 X37.377 Y101.837 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G17
G3 Z1 I1.217 J0 P1  F42000
;===================== date: 20250206 =====================

; don't support timelapse gcode in spiral_mode and by object sequence for I3 structure printer
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
G92 E0
G1 Z1
G1 X0 Y90 F18000 ; move to safe pos
G1 X-13.0 F3000 ; move to safe pos
M400
M1004 S5 P1  ; external shutter
M400 P300
M971 S11 C11 O0
G92 E0
G1 X0 F18000
M623

; SKIPTYPE: head_wrap_detect
M622.1 S1
M1002 judge_flag g39_3rd_layer_detect_flag
M622 J1
    ; enable nozzle clog detect at 3rd layer
    
      M400
      G90
      M83
      M204 S5000
      G0 Z2 F4000
      G0 X187 Y178 F20000
      G39 S1 X187 Y178
      G0 Z2 F4000
    


    M622.1 S1
    M1002 judge_flag g39_detection_flag
    M622 J1
      
        M622.1 S0
        M1002 judge_flag g39_mass_exceed_flag
        M622 J1
        
        M623
    
    M623
M623
; SKIPPABLE_END




G1 X39.917 Y101.71 F42000
G1 Z.6
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.42124
G1 F6343.835
M204 S6000
G1 X48.638 Y110.431 E.3686
G2 X49.197 Y111.525 I21.173 J-10.125 E.0367
G1 X40.323 Y102.652 E.37502
M73 P42 R15
G2 X40.515 Y103.378 I15.613 J-3.731 E.02246
G1 X49.841 Y112.704 E.39414
G2 X50.603 Y114.001 I27.417 J-15.235 E.04496
G1 X40.719 Y104.118 E.41771
G1 X40.945 Y104.879 E.02372
G1 X51.537 Y115.47 E.44763
G2 X52.76 Y117.229 I37.505 J-24.789 E.06402
G1 X41.188 Y105.656 E.48909
G2 X41.449 Y106.452 I18.107 J-5.492 E.02503
G1 X73.539 Y138.542 E1.35624
G2 X74.344 Y138.812 I4.066 J-10.797 E.02537
G1 X62.778 Y127.247 E.48878
G2 X64.536 Y128.469 I33.546 J-46.349 E.064
G1 X75.112 Y139.045 E.44695
G1 X75.88 Y139.278 E.02399
G1 X65.999 Y129.397 E.4176
G2 X67.292 Y130.156 I15.127 J-24.315 E.04482
G1 X76.616 Y139.479 E.39406
G1 X77.343 Y139.671 E.02245
G1 X68.476 Y130.805 E.37472
G2 X69.569 Y131.362 I12.152 J-22.469 E.03665
G1 X78.057 Y139.85 E.35875
G1 X78.749 Y140.007 E.02118
G1 X70.594 Y131.852 E.34463
G2 X71.552 Y132.275 I6.475 J-13.373 E.0313
G1 X79.44 Y140.163 E.33337
G2 X80.106 Y140.294 I2.209 J-9.472 E.02029
G1 X72.489 Y132.677 E.3219
G2 X73.381 Y133.034 I5.561 J-12.608 E.02871
G1 X80.766 Y140.419 E.31212
G2 X81.422 Y140.54 I1.954 J-8.781 E.01993
G1 X74.237 Y133.355 E.30365
G2 X75.068 Y133.651 I6.58 J-17.16 E.02637
G1 X82.052 Y140.636 E.29518
G1 X82.683 Y140.731 E.01906
G1 X75.869 Y133.917 E.28797
G2 X76.642 Y134.155 I5.349 J-15.993 E.02418
G1 X83.314 Y140.827 E.28195
G1 X83.917 Y140.895 E.01816
G1 X77.4 Y134.378 E.27543
G1 X78.141 Y134.584 E.02296
G1 X84.521 Y140.964 E.26966
G2 X85.124 Y141.032 I1.262 J-8.556 E.01812
G1 X78.86 Y134.767 E.26474
G2 X79.563 Y134.936 I3.864 J-14.572 E.02163
G1 X85.704 Y141.077 E.25955
G1 X86.285 Y141.123 E.01741
G1 X80.255 Y135.093 E.25486
G2 X80.928 Y135.231 I2.964 J-12.74 E.02054
G1 X86.866 Y141.169 E.25096
G2 X87.424 Y141.192 I.598 J-7.597 E.01671
G1 X81.596 Y135.363 E.24634
G1 X82.242 Y135.474 E.01959
G1 X87.982 Y141.215 E.24262
G1 X88.54 Y141.238 E.01669
G1 X82.885 Y135.582 E.23904
G1 X83.512 Y135.675 E.01895
G1 X89.091 Y141.253 E.23577
G1 X89.628 Y141.256 E.01606
G1 X84.129 Y135.757 E.23239
G1 X84.739 Y135.832 E.01836
G1 X90.165 Y141.258 E.22932
G2 X90.702 Y141.259 I.285 J-7.226 E.01603
G1 X85.339 Y135.897 E.22664
G1 X85.933 Y135.955 E.01782
G1 X91.22 Y141.242 E.22345
G1 X91.738 Y141.225 E.01549
G1 X86.512 Y135.999 E.22086
G1 X87.09 Y136.042 E.01732
G1 X92.256 Y141.208 E.21833
G2 X92.771 Y141.188 I-.014 J-6.952 E.0154
G1 X87.654 Y136.072 E.21623
G1 X88.216 Y136.099 E.01682
G1 X93.271 Y141.153 E.21361
G1 X93.771 Y141.118 E.01498
G1 X88.769 Y136.116 E.2114
G1 X89.317 Y136.13 E.01639
G1 X94.271 Y141.083 E.20936
G2 X94.764 Y141.041 I-.561 J-9.435 E.01478
G1 X89.854 Y136.131 E.2075
G1 X90.389 Y136.131 E.01599
G1 X95.252 Y140.994 E.20551
G2 X95.731 Y140.938 I-.831 J-9.176 E.01441
G1 X90.916 Y136.123 E.20349
G1 X91.437 Y136.11 E.01559
G1 X96.207 Y140.88 E.2016
G1 X96.684 Y140.821 E.01435
G1 X91.955 Y136.092 E.19986
G1 X92.463 Y136.066 E.01521
G1 X97.159 Y140.762 E.19847
G1 X97.621 Y140.688 E.01397
G1 X92.972 Y136.039 E.1965
G2 X93.47 Y136.002 I-.518 J-10.33 E.01493
G1 X98.083 Y140.615 E.19497
G1 X98.545 Y140.542 E.01397
G1 X93.967 Y135.964 E.19348
G2 X94.454 Y135.916 I-.747 J-10.137 E.01463
G1 X99.004 Y140.466 E.1923
G1 X99.451 Y140.378 E.01362
G1 X94.94 Y135.867 E.19065
G2 X95.42 Y135.812 I-.551 J-6.894 E.01444
G1 X99.898 Y140.29 E.18926
G1 X100.345 Y140.202 E.01362
G1 X95.891 Y135.748 E.18825
G1 X96.362 Y135.684 E.0142
G1 X100.792 Y140.114 E.18724
G2 X101.227 Y140.014 I-1.064 J-5.621 E.01334
G1 X96.833 Y135.62 E.18572
G2 X97.301 Y135.553 I-.725 J-6.765 E.01414
G1 X101.659 Y139.911 E.1842
G1 X102.092 Y139.809 E.01328
G1 X97.757 Y135.475 E.18317
G1 X98.214 Y135.396 E.01384
G1 X102.524 Y139.706 E.18215
G2 X102.952 Y139.599 I-1.225 J-5.832 E.0132
G1 X98.665 Y135.312 E.18121
G1 X99.111 Y135.223 E.0136
G1 X103.371 Y139.483 E.18005
G1 X103.79 Y139.367 E.01299
G1 X99.557 Y135.134 E.1789
G2 X99.994 Y135.036 I-1.664 J-8.45 E.01339
G1 X104.209 Y139.251 E.17813
G2 X104.626 Y139.133 I-1.488 J-6.034 E.01295
G1 X100.431 Y134.937 E.1773
G2 X100.865 Y134.837 I-1.887 J-9.124 E.01332
G1 X105.033 Y139.004 E.17614
G1 X105.439 Y138.876 E.01275
G1 X101.292 Y134.729 E.17527
G1 X101.72 Y134.622 E.01317
G1 X105.846 Y138.748 E.17439
G1 X106.253 Y138.62 E.01275
G1 X102.139 Y134.506 E.17386
G1 X102.558 Y134.39 E.01299
G1 X106.648 Y138.479 E.17284
G1 X107.042 Y138.339 E.01251
G1 X102.976 Y134.272 E.17186
G1 X103.386 Y134.148 E.01282
G1 X107.437 Y138.198 E.17118
G1 X107.831 Y138.058 E.01251
G1 X103.797 Y134.023 E.17051
G2 X104.2 Y133.892 I-2.526 J-8.467 E.01269
G1 X108.223 Y137.915 E.17002
G1 X108.606 Y137.762 E.01231
G1 X104.603 Y133.759 E.16918
G1 X105.005 Y133.627 E.01266
G1 X108.988 Y137.61 E.16834
G1 X109.371 Y137.457 E.01231
G1 X105.4 Y133.486 E.16783
M73 P43 R15
G1 X105.794 Y133.346 E.01251
G1 X109.753 Y137.305 E.16733
G2 X110.127 Y137.143 I-2.136 J-5.444 E.01216
G1 X106.184 Y133.201 E.16661
G1 X106.571 Y133.053 E.01237
G1 X110.498 Y136.98 E.16598
G1 X110.87 Y136.816 E.01213
G1 X106.958 Y132.904 E.16535
G2 X107.339 Y132.75 I-2.763 J-7.4 E.01229
G1 X111.241 Y136.653 E.16494
G2 X111.608 Y136.485 I-2.08 J-5.018 E.01206
G1 X107.717 Y132.594 E.16445
G1 X108.095 Y132.437 E.01224
G1 X111.969 Y136.31 E.16369
G1 X112.329 Y136.135 E.01197
G1 X108.469 Y132.275 E.16315
G1 X108.839 Y132.111 E.01212
G1 X112.689 Y135.961 E.1627
G1 X113.05 Y135.786 E.01197
G1 X109.209 Y131.945 E.16232
G1 X109.572 Y131.774 E.01201
G1 X113.405 Y135.607 E.162
G1 X113.755 Y135.421 E.01182
G1 X109.936 Y131.602 E.1614
G2 X110.298 Y131.429 I-3.124 J-6.999 E.01199
G1 X114.104 Y135.236 E.16087
G1 X114.454 Y135.05 E.01182
G1 X110.654 Y131.25 E.1606
G1 X111.009 Y131.071 E.0119
G1 X114.803 Y134.864 E.16033
G2 X115.143 Y134.67 I-2.616 J-4.968 E.01172
G1 X111.364 Y130.89 E.15974
G1 X111.712 Y130.704 E.01181
G1 X115.483 Y134.474 E.15934
G1 X115.822 Y134.278 E.01171
G1 X112.061 Y130.517 E.15894
G2 X112.405 Y130.327 I-3.802 J-7.269 E.01176
G1 X116.161 Y134.082 E.15873
G2 X116.497 Y133.883 I-2.507 J-4.611 E.01167
G1 X112.747 Y130.133 E.15848
G1 X113.089 Y129.94 E.01173
G1 X116.826 Y133.677 E.15793
G1 X117.155 Y133.471 E.0116
G1 X113.426 Y129.742 E.15756
G1 X113.761 Y129.542 E.01165
G1 X117.483 Y133.264 E.15733
G1 X117.812 Y133.058 E.0116
G1 X114.095 Y129.341 E.1571
G2 X114.425 Y129.136 I-2.766 J-4.812 E.01161
G1 X118.14 Y132.85 E.157
G1 X118.459 Y132.635 E.01152
G1 X114.749 Y128.925 E.1568
G1 X115.073 Y128.714 E.01156
G1 X118.779 Y132.42 E.1566
G1 X119.098 Y132.204 E.01152
G1 X115.398 Y128.504 E.1564
G1 X115.722 Y128.293 E.01156
G1 X119.414 Y131.984 E.15601
G1 X119.727 Y131.762 E.01147
G1 X116.044 Y128.08 E.15563
G1 X116.359 Y127.86 E.01148
G1 X120.039 Y131.54 E.15556
G2 X120.348 Y131.314 I-5.04 J-7.187 E.01144
G1 X116.673 Y127.639 E.1553
G2 X116.987 Y127.418 I-4.013 J-6.031 E.01148
G1 X120.655 Y131.086 E.15501
G1 X120.962 Y130.858 E.01143
G1 X117.295 Y127.191 E.15499
G1 X117.602 Y126.963 E.01143
G1 X121.264 Y130.624 E.15474
G1 X121.564 Y130.39 E.01139
G1 X117.91 Y126.735 E.15444
G2 X118.21 Y126.501 I-4.385 J-5.938 E.01139
G1 X121.864 Y130.155 E.15443
G2 X122.163 Y129.918 I-4.35 J-5.789 E.01138
G1 X118.511 Y126.266 E.15434
G1 X118.811 Y126.032 E.01139
G1 X122.456 Y129.677 E.15405
G1 X122.75 Y129.435 E.01136
G1 X119.106 Y125.792 E.15397
G1 X119.4 Y125.551 E.01136
G1 X123.043 Y129.193 E.15394
G2 X123.331 Y128.947 I-4.981 J-6.116 E.01134
G1 X119.693 Y125.309 E.15375
G1 X119.981 Y125.061 E.01134
G1 X123.618 Y128.699 E.15373
G1 X123.905 Y128.451 E.01134
G1 X120.268 Y124.814 E.15371
G1 X120.556 Y124.566 E.01134
G1 X124.187 Y128.198 E.15348
G1 X124.468 Y127.944 E.01132
G1 X120.836 Y124.312 E.1535
G1 X121.117 Y124.057 E.01132
G1 X124.749 Y127.69 E.15352
G2 X125.025 Y127.43 I-5.706 J-6.35 E.01131
G1 X121.397 Y123.802 E.15333
G2 X121.672 Y123.543 I-5.276 J-5.875 E.01131
G1 X125.3 Y127.171 E.15332
G1 X125.575 Y126.911 E.01131
G1 X121.946 Y123.282 E.15337
G2 X122.22 Y123.02 I-5.31 J-5.817 E.01131
G1 X125.845 Y126.645 E.15322
G1 X126.114 Y126.379 E.01131
G1 X122.487 Y122.752 E.15327
G1 X122.755 Y122.485 E.01131
G1 X126.382 Y126.113 E.15332
G2 X126.649 Y125.844 I-5.539 J-5.757 E.01131
G1 X123.022 Y122.217 E.15327
G2 X123.283 Y121.944 I-5.103 J-5.128 E.01131
G1 X126.911 Y125.571 E.15332
G1 X127.174 Y125.299 E.01131
G1 X123.544 Y121.669 E.1534
G1 X123.804 Y121.395 E.01131
G1 X127.433 Y125.023 E.15336
G1 X127.689 Y124.744 E.01132
G1 X124.06 Y121.115 E.15337
G1 X124.314 Y120.834 E.01132
G1 X127.945 Y124.465 E.15344
G1 X128.201 Y124.186 E.01132
G1 X124.568 Y120.553 E.15354
G1 X124.816 Y120.266 E.01134
G1 X128.451 Y123.901 E.15365
G1 X128.701 Y123.616 E.01133
G1 X125.063 Y119.978 E.15373
G1 X125.311 Y119.691 E.01134
G1 X128.95 Y123.33 E.15381
G2 X129.194 Y123.039 I-5.929 J-5.199 E.01135
G1 X125.553 Y119.398 E.15387
G1 X125.794 Y119.104 E.01136
G1 X129.437 Y122.747 E.15395
G1 X129.68 Y122.455 E.01135
G1 X126.034 Y118.809 E.1541
G1 X126.268 Y118.508 E.01139
G1 X129.92 Y122.16 E.15434
G1 X130.157 Y121.862 E.01138
G1 X126.503 Y118.208 E.15442
G2 X126.737 Y117.907 I-5.612 J-4.612 E.01139
G1 X130.394 Y121.563 E.15452
G2 X130.627 Y121.262 I-6.686 J-5.428 E.0114
G1 X126.965 Y117.6 E.15478
G1 X127.192 Y117.292 E.01143
G1 X130.858 Y120.958 E.15491
G1 X131.088 Y120.653 E.01141
G1 X127.42 Y116.985 E.15504
G2 X127.642 Y116.671 I-6.474 J-4.811 E.01147
G1 X131.316 Y120.346 E.15529
G1 X131.54 Y120.035 E.01145
G1 X127.862 Y116.357 E.15542
G2 X128.082 Y116.041 I-6.477 J-4.726 E.01149
G1 X131.764 Y119.724 E.15563
G2 X131.988 Y119.412 I-5.912 J-4.485 E.01146
G1 X128.296 Y115.721 E.15602
G1 X128.51 Y115.4 E.01153
G1 X132.204 Y119.094 E.15613
G1 X132.421 Y118.776 E.01151
G1 X128.723 Y115.078 E.15628
G1 X128.931 Y114.751 E.01159
G1 X132.638 Y118.458 E.15668
G2 X132.851 Y118.136 I-6.603 J-4.604 E.01154
G1 X129.138 Y114.423 E.15692
G2 X129.343 Y114.092 I-6.798 J-4.425 E.01162
G1 X133.062 Y117.811 E.15717
G1 X133.272 Y117.486 E.01156
G1 X129.543 Y113.758 E.15757
G1 X129.744 Y113.424 E.01165
G1 X133.478 Y117.157 E.15779
G1 X133.682 Y116.826 E.01162
G1 X129.942 Y113.086 E.15807
G1 X130.135 Y112.744 E.01173
G1 X133.886 Y116.495 E.15852
G2 X134.085 Y116.159 I-6.946 J-4.343 E.01167
G1 X130.328 Y112.403 E.15877
G2 X130.519 Y112.058 I-7.1 J-4.157 E.01176
G1 X134.282 Y115.821 E.15904
G1 X134.479 Y115.483 E.01169
G1 X130.705 Y111.71 E.1595
G1 X130.892 Y111.361 E.01181
G1 X134.674 Y115.143 E.15985
G1 X134.864 Y114.798 E.01177
G1 X131.072 Y111.006 E.16027
G1 X131.251 Y110.651 E.0119
G1 X135.054 Y114.454 E.16073
G2 X135.241 Y114.105 I-7.188 J-4.075 E.01181
G1 X131.431 Y110.295 E.16104
G2 X131.604 Y109.933 I-7.474 J-3.81 E.01198
G1 X135.424 Y113.754 E.16146
G1 X135.608 Y113.402 E.01185
G1 X131.776 Y109.571 E.16193
G2 X131.946 Y109.205 I-7.535 J-3.731 E.01204
G1 X135.79 Y113.049 E.16245
G1 X135.966 Y112.691 E.01195
G1 X132.111 Y108.835 E.16293
G1 X132.276 Y108.465 E.01211
G1 X136.143 Y112.332 E.16342
G2 X136.316 Y111.971 I-8.063 J-4.105 E.01198
G1 X132.438 Y108.092 E.16391
G1 X132.595 Y107.714 E.01224
G1 X136.486 Y111.605 E.16445
G1 X136.656 Y111.24 E.01204
G1 X132.752 Y107.336 E.165
G2 X132.904 Y106.953 I-5.409 J-2.382 E.01231
G1 X136.822 Y110.871 E.16555
G1 X136.984 Y110.498 E.01215
G1 X133.05 Y106.564 E.16626
G1 X133.196 Y106.174 E.01242
G1 X137.146 Y110.125 E.16696
G2 X137.306 Y109.75 I-7.819 J-3.565 E.01218
G1 X133.341 Y105.785 E.16758
G1 X133.487 Y105.396 E.01242
G1 X137.461 Y109.37 E.16797
G1 X137.616 Y108.99 E.01227
G1 X133.626 Y105 E.16862
G1 X133.76 Y104.599 E.01263
G1 X137.767 Y108.606 E.16933
G1 X137.915 Y108.219 E.01238
G1 X133.895 Y104.198 E.16991
G2 X134.023 Y103.792 I-7.727 J-2.659 E.01275
G1 X138.063 Y107.832 E.17075
G2 X138.204 Y107.438 I-8.121 J-3.136 E.0125
G1 X134.148 Y103.382 E.17142
G1 X134.273 Y102.972 E.0128
G1 X138.344 Y107.043 E.17205
G1 X138.484 Y106.648 E.01252
G1 X134.391 Y102.555 E.173
G1 X134.507 Y102.136 E.01299
G1 X138.619 Y106.248 E.17378
G1 X138.75 Y105.844 E.01268
G1 X134.623 Y101.716 E.17445
G1 X134.73 Y101.289 E.01317
G1 X138.882 Y105.44 E.17546
G2 X139.009 Y105.033 I-8.419 J-2.856 E.01276
G1 X134.838 Y100.861 E.1763
G2 X134.938 Y100.427 I-8.972 J-2.308 E.01333
G1 X139.132 Y104.621 E.17725
G1 X139.256 Y104.209 E.01285
G1 X135.037 Y99.991 E.17829
G2 X135.135 Y99.553 I-8.29 J-2.085 E.01339
G1 X139.372 Y103.791 E.17908
G1 X139.488 Y103.371 E.013
G1 X135.224 Y99.107 E.18021
G1 X135.312 Y98.661 E.0136
G1 X139.6 Y102.949 E.18122
G1 X139.707 Y102.52 E.0132
G1 X135.397 Y98.21 E.18216
G1 X135.475 Y97.754 E.01384
G1 X139.813 Y102.092 E.18334
G1 X139.92 Y101.663 E.0132
G1 X135.554 Y97.297 E.18452
G2 X135.624 Y96.832 I-9.594 J-1.691 E.01405
G1 X140.026 Y101.234 E.18604
G1 X140.068 Y101.065 E.00523
G1 X140.391 Y101.065 E.00966
G1 X135.693 Y96.366 E.19858
G2 X135.754 Y95.893 I-9.847 J-1.523 E.01427
G1 X140.926 Y101.065 E.21859
G1 X141.461 Y101.065 E.01599
G1 X135.813 Y95.416 E.23872
G2 X135.869 Y94.938 I-9.917 J-1.417 E.0144
G1 X141.996 Y101.065 E.25894
G1 X142.531 Y101.065 E.01599
G1 X135.917 Y94.451 E.27953
G2 X135.964 Y93.962 I-10.088 J-1.211 E.01466
G1 X143.066 Y101.065 E.30016
G1 X143.601 Y101.065 E.01599
G1 X136.001 Y93.464 E.32121
G1 X136.038 Y92.966 E.01492
G1 X144.136 Y101.065 E.34226
G1 X144.671 Y101.065 E.01599
G1 X136.066 Y92.46 E.36368
G1 X136.091 Y91.949 E.01527
G1 X145.207 Y101.065 E.38525
G1 X145.742 Y101.065 E.01599
G1 X136.111 Y91.435 E.407
G1 X136.124 Y90.912 E.01562
G1 X146.277 Y101.065 E.42908
G1 X146.812 Y101.065 E.01599
G1 X136.131 Y90.385 E.45138
G1 X136.131 Y89.849 E.01599
G1 X147.347 Y101.065 E.47399
G1 X147.882 Y101.065 E.01599
G1 X136.129 Y89.312 E.49669
G1 X136.115 Y88.763 E.01642
G1 X148.417 Y101.065 E.51991
G1 X148.952 Y101.065 E.01599
G1 X136.1 Y88.213 E.54313
G2 X136.072 Y87.65 I-10.8 J.271 E.01688
G1 X149.487 Y101.065 E.56697
G1 X150.022 Y101.065 E.01599
G1 X136.042 Y87.085 E.59083
G2 X135.999 Y86.507 I-11.049 J.527 E.01732
G1 X150.265 Y100.773 E.60291
G1 X150.265 Y100.238 E.01599
G1 X135.953 Y85.926 E.60484
G2 X135.896 Y85.334 I-12.373 J.9 E.01779
G1 X150.265 Y99.703 E.60726
G1 X150.265 Y99.168 E.01599
G1 X135.833 Y84.736 E.60992
G1 X135.749 Y84.117 E.01868
G1 X150.265 Y98.633 E.61348
G1 X150.265 Y98.097 E.01599
G1 X135.665 Y83.497 E.61704
G1 X135.58 Y82.878 E.01868
G1 X150.265 Y97.562 E.6206
G1 X150.265 Y97.027 E.01599
G1 X135.473 Y82.236 E.62512
G1 X135.362 Y81.59 E.01959
G1 X150.265 Y96.492 E.62982
G1 X150.265 Y95.957 E.01599
G1 X135.229 Y80.922 E.63543
G2 X135.091 Y80.249 I-12.927 J2.304 E.02054
G1 X150.265 Y95.422 E.64128
G1 X150.265 Y94.887 E.01599
G1 X134.935 Y79.557 E.64789
G2 X134.766 Y78.854 I-14.784 J3.174 E.02163
G1 X150.265 Y94.352 E.65503
G1 X150.265 Y93.817 E.01599
G1 X134.582 Y78.135 E.6628
G1 X134.377 Y77.394 E.02296
G1 X150.265 Y93.282 E.67148
G1 X150.265 Y92.747 E.01599
G1 X134.153 Y76.636 E.68091
G2 X133.914 Y75.861 I-11.134 J3.02 E.02424
G1 X150.265 Y92.212 E.69104
G1 X150.265 Y91.677 E.01599
G1 X133.632 Y75.045 E.70293
G1 X133.351 Y74.229 E.02581
G1 X150.265 Y91.142 E.71482
G1 X150.265 Y90.607 E.01599
G1 X133.031 Y73.374 E.72833
G2 X132.679 Y72.486 I-18.836 J6.966 E.02854
G1 X150.265 Y90.072 E.74323
G1 X150.265 Y89.537 E.01599
G1 X132.285 Y71.557 E.7599
G2 X131.848 Y70.586 I-18.768 J7.847 E.03183
G1 X150.265 Y89.002 E.77834
G1 X150.265 Y88.467 E.01599
G1 X140.733 Y78.935 E.40284
G1 X141.268 Y78.935 E.01599
G1 X150.265 Y87.932 E.38023
M73 P44 R15
G1 X150.265 Y87.397 E.01599
G1 X141.803 Y78.935 E.35762
G1 X142.338 Y78.935 E.01599
G1 X150.265 Y86.862 E.335
G1 X150.265 Y86.327 E.01599
G1 X142.873 Y78.935 E.31239
G1 X143.408 Y78.935 E.01599
G1 X150.265 Y85.792 E.28978
G1 X150.265 Y85.257 E.01599
G1 X143.943 Y78.935 E.26717
G1 X144.478 Y78.935 E.01599
G1 X150.265 Y84.722 E.24456
G1 X150.265 Y84.187 E.01599
G1 X145.013 Y78.935 E.22195
G1 X145.548 Y78.935 E.01599
G1 X150.265 Y83.652 E.19933
G1 X150.265 Y83.117 E.01599
G1 X146.083 Y78.935 E.17672
G1 X146.618 Y78.935 E.01599
G1 X150.265 Y82.582 E.15411
G1 X150.265 Y82.047 E.01599
G1 X147.153 Y78.935 E.1315
G1 X147.688 Y78.935 E.01599
G1 X150.265 Y81.512 E.10889
G1 X150.265 Y80.977 E.01599
G1 X148.223 Y78.935 E.08627
G1 X148.758 Y78.935 E.01599
G1 X150.265 Y80.442 E.06366
G1 X150.265 Y79.907 E.01599
G1 X149.293 Y78.935 E.04105
G1 X149.828 Y78.935 E.01599
G1 X150.434 Y79.541 E.02561
; WIPE_START
G1 X149.828 Y78.935 E-.32565
G1 X149.293 Y78.935 E-.20331
G1 X149.723 Y79.365 E-.23104
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X142.139 Y78.512 Z1 F42000
G1 X140.078 Y78.28 Z1
G1 Z.6
G1 E.8 F1800
M73 P44 R14
G1 F6343.835
M204 S6000
G1 X131.357 Y69.56 E.36856
G2 X130.8 Y68.467 I-23.016 J11.06 E.03667
G1 X139.664 Y77.331 E.37464
G1 X139.484 Y76.616 E.02204
G1 X130.15 Y67.282 E.39449
G2 X129.391 Y65.988 I-25.298 J13.967 E.04483
G1 X139.267 Y75.864 E.41738
G1 X139.041 Y75.103 E.02372
G1 X128.454 Y64.516 E.44742
G2 X127.227 Y62.754 I-37.259 J24.638 E.06418
G1 X139.066 Y74.594 E.50037
M204 S10000
G1 X129.169 Y56.671 F42000
G1 F6343.835
M204 S6000
G2 X125.436 Y52.955 I-166.452 J163.473 E.15743
G2 X121.601 Y49.638 I-36.018 J37.769 E.15158
G1 X130.368 Y58.405 E.37052
G3 X131.917 Y60.489 I-51.229 J39.696 E.07761
G1 X119.516 Y48.088 E.52412
G2 X117.874 Y46.981 I-21.967 J30.82 E.05916
G1 X133.023 Y62.13 E.64021
G3 X133.918 Y63.56 I-46.08 J29.843 E.05044
G1 X116.455 Y46.097 E.73806
G2 X115.179 Y45.356 I-10.638 J16.852 E.0441
G1 X134.658 Y64.835 E.82326
G3 X135.306 Y66.018 I-24.526 J14.199 E.0403
G1 X113.986 Y44.698 E.90106
G1 X112.883 Y44.13 E.03706
G1 X135.871 Y67.118 E.97156
G3 X136.376 Y68.158 I-23.244 J11.918 E.03452
G1 X111.857 Y43.639 E1.03624
G2 X110.85 Y43.167 I-6.796 J13.202 E.03321
G1 X136.825 Y69.142 E1.09775
G3 X137.237 Y70.089 I-19.535 J9.067 E.03088
G1 X109.921 Y42.773 E1.15448
G2 X109.004 Y42.391 I-5.872 J12.82 E.02966
G1 X137.609 Y70.997 E1.20894
G1 X137.951 Y71.873 E.02811
G1 X108.136 Y42.058 E1.26006
G2 X107.285 Y41.742 I-4.696 J11.327 E.02716
G1 X138.261 Y72.718 E1.30916
G3 X138.545 Y73.537 I-16.938 J6.333 E.02591
G1 X106.472 Y41.464 E1.35551
G1 X105.659 Y41.186 E.02567
G1 X117.247 Y52.774 E.48972
G2 X115.483 Y51.545 I-26.239 J35.788 E.06423
G1 X104.892 Y40.954 E.44763
G1 X104.127 Y40.724 E.02388
G1 X114.007 Y50.605 E.4176
G2 X112.715 Y49.847 I-16.44 J26.564 E.04479
G1 X103.389 Y40.522 E.39411
G1 X102.663 Y40.331 E.02244
G1 X111.537 Y49.204 E.37504
G2 X110.439 Y48.641 I-12.28 J22.598 E.03688
G1 X101.949 Y40.152 E.35881
G1 X101.26 Y39.997 E.02111
G1 X109.414 Y48.152 E.34463
G2 X108.443 Y47.715 I-8.822 J18.34 E.03183
G1 X100.571 Y39.843 E.33271
G2 X99.897 Y39.705 I-2.204 J9.011 E.02055
G1 X107.514 Y47.321 E.3219
G2 X106.625 Y46.967 I-8.563 J20.209 E.0286
G1 X99.24 Y39.583 E.31207
G1 X98.584 Y39.461 E.01996
G1 X105.77 Y46.647 E.3037
G2 X104.939 Y46.351 I-6.081 J15.761 E.02636
G1 X97.949 Y39.362 E.29539
G1 X97.32 Y39.268 E.01901
G1 X104.141 Y46.088 E.28824
G2 X103.362 Y45.845 I-5.462 J16.117 E.02436
G1 X96.691 Y39.174 E.28194
G1 X96.088 Y39.105 E.01816
G1 X102.606 Y45.623 E.27547
G1 X101.865 Y45.418 E.02296
G1 X95.484 Y39.037 E.26969
G1 X94.881 Y38.968 E.01815
G1 X101.148 Y45.236 E.26489
G2 X100.44 Y45.063 I-3.962 J14.668 E.02179
G1 X94.302 Y38.924 E.25943
G1 X93.722 Y38.88 E.01736
G1 X99.751 Y44.908 E.25477
G2 X99.078 Y44.771 I-3.198 J13.9 E.02053
G1 X93.143 Y38.836 E.25081
G2 X92.577 Y38.805 I-.704 J7.663 E.01695
G1 X98.41 Y44.638 E.24651
G1 X97.762 Y44.525 E.01965
G1 X92.02 Y38.783 E.24267
G1 X91.463 Y38.761 E.01666
G1 X97.123 Y44.421 E.23919
G1 X96.494 Y44.327 E.01901
G1 X90.914 Y38.747 E.23581
G1 X90.378 Y38.746 E.01602
G1 X95.876 Y44.244 E.23235
G1 X95.266 Y44.169 E.01836
G1 X89.842 Y38.745 E.22923
G1 X89.306 Y38.744 E.01602
G1 X94.667 Y44.105 E.22657
G1 X94.075 Y44.048 E.01777
G1 X88.782 Y38.755 E.2237
G1 X88.265 Y38.773 E.01546
G1 X93.491 Y43.999 E.2209
G1 X92.915 Y43.958 E.01728
G1 X87.748 Y38.791 E.21838
G2 X87.234 Y38.812 I.04 J7.307 E.01538
G1 X92.35 Y43.928 E.21625
G1 X91.788 Y43.901 E.01682
G1 X86.734 Y38.847 E.21363
G1 X86.234 Y38.882 E.01498
G1 X91.237 Y43.885 E.21144
G1 X90.69 Y43.873 E.01635
G1 X85.734 Y38.917 E.20945
G2 X85.243 Y38.961 I.353 J6.652 E.01473
G1 X90.149 Y43.867 E.20734
G1 X89.615 Y43.868 E.01595
G1 X84.76 Y39.013 E.20519
G1 X84.277 Y39.065 E.01452
G1 X89.089 Y43.877 E.20336
G1 X88.567 Y43.89 E.01559
G1 X83.794 Y39.117 E.20174
G2 X83.316 Y39.174 I.784 J8.52 E.01438
G1 X88.049 Y43.908 E.20004
G1 X87.541 Y43.934 E.01521
G1 X82.845 Y39.238 E.19845
G2 X82.381 Y39.309 I1.114 J8.927 E.01405
G1 X87.033 Y43.961 E.19661
G2 X86.534 Y43.998 I.519 J10.382 E.01493
G1 X81.92 Y39.384 E.195
G1 X81.46 Y39.459 E.01393
G1 X86.037 Y44.036 E.19344
G2 X85.55 Y44.083 I.748 J10.173 E.01464
G1 X81 Y39.534 E.19229
G2 X80.55 Y39.619 I.985 J6.426 E.01368
G1 X85.064 Y44.132 E.19076
G2 X84.582 Y44.186 I.87 J10.072 E.01449
G1 X80.104 Y39.708 E.18925
G1 X79.658 Y39.796 E.0136
G1 X84.107 Y44.245 E.18801
G2 X83.634 Y44.308 I1.068 J9.884 E.01424
G1 X79.212 Y39.885 E.1869
G2 X78.776 Y39.985 I1.132 J5.976 E.01336
G1 X83.169 Y44.377 E.18564
G1 X82.703 Y44.447 E.01406
G1 X78.344 Y40.087 E.18424
G1 X77.912 Y40.19 E.01328
G1 X82.248 Y44.527 E.18329
G1 X81.797 Y44.611 E.01372
G1 X77.479 Y40.293 E.18248
G2 X77.052 Y40.4 I1.247 J5.87 E.01318
G1 X81.346 Y44.694 E.18149
G1 X80.895 Y44.778 E.01372
G1 X76.633 Y40.516 E.18012
M73 P45 R14
G1 X76.214 Y40.632 E.01299
G1 X80.447 Y44.866 E.17894
G1 X80.01 Y44.963 E.0134
G1 X75.795 Y40.748 E.17814
G2 X75.378 Y40.866 I1.383 J5.671 E.01295
G1 X79.572 Y45.06 E.17725
G2 X79.14 Y45.164 I1.783 J8.377 E.01326
G1 X74.972 Y40.995 E.17618
G1 X74.565 Y41.124 E.01273
G1 X78.712 Y45.271 E.17525
G1 X78.284 Y45.378 E.01319
G1 X74.159 Y41.253 E.17432
G1 X73.753 Y41.382 E.01273
G1 X77.864 Y45.493 E.17375
G1 X77.445 Y45.609 E.01299
G1 X73.353 Y41.517 E.17295
G1 X72.959 Y41.658 E.0125
G1 X77.028 Y45.727 E.17194
G1 X76.617 Y45.851 E.01282
G1 X72.566 Y41.799 E.17124
G1 X72.172 Y41.941 E.0125
G1 X76.207 Y45.976 E.17053
G2 X75.803 Y46.107 I2.526 J8.472 E.01269
G1 X71.78 Y42.084 E.17002
G1 X71.397 Y42.236 E.01231
G1 X75.401 Y46.239 E.16918
G1 X74.998 Y46.372 E.01266
G1 X71.015 Y42.389 E.16835
G1 X70.632 Y42.541 E.01231
G1 X74.604 Y46.513 E.16786
G1 X74.21 Y46.654 E.0125
G1 X70.25 Y42.694 E.16738
G2 X69.877 Y42.856 I2.119 J5.405 E.01216
G1 X73.817 Y46.796 E.16656
G1 X73.435 Y46.949 E.01231
G1 X69.505 Y43.019 E.16609
G1 X69.133 Y43.183 E.01213
G1 X73.053 Y47.102 E.16563
G1 X72.67 Y47.254 E.01231
G1 X68.762 Y43.346 E.16517
G2 X68.394 Y43.514 I2.082 J5.056 E.01207
G1 X72.288 Y47.407 E.16454
G2 X71.907 Y47.561 I2.014 J5.505 E.01228
G1 X68.034 Y43.688 E.16369
G1 X67.674 Y43.863 E.01197
G1 X71.536 Y47.725 E.16321
G1 X71.164 Y47.888 E.01213
G1 X67.314 Y44.038 E.16273
G1 X66.953 Y44.213 E.01197
G1 X70.794 Y48.053 E.16233
G1 X70.431 Y48.225 E.01201
G1 X66.597 Y44.392 E.162
G1 X66.248 Y44.577 E.01182
G1 X70.067 Y48.396 E.1614
G2 X69.705 Y48.569 I3.107 J6.966 E.01199
G1 X65.899 Y44.763 E.16087
G1 X65.549 Y44.949 E.01182
G1 X69.349 Y48.749 E.1606
G1 X68.994 Y48.928 E.0119
G1 X65.2 Y45.134 E.16033
G2 X64.86 Y45.329 I2.597 J4.936 E.01172
G1 X68.639 Y49.108 E.15974
G1 X68.29 Y49.295 E.01181
G1 X64.52 Y45.525 E.15933
G1 X64.181 Y45.721 E.0117
G1 X67.942 Y49.481 E.15893
G2 X67.597 Y49.672 I3.786 J7.244 E.01176
G1 X63.842 Y45.916 E.15872
G2 X63.505 Y46.115 I2.509 J4.643 E.01168
G1 X67.256 Y49.865 E.1585
G1 X66.914 Y50.058 E.01173
G1 X63.177 Y46.321 E.15795
G1 X62.848 Y46.528 E.0116
G1 X66.576 Y50.256 E.15757
G1 X66.242 Y50.457 E.01165
G1 X62.519 Y46.734 E.15734
G1 X62.191 Y46.94 E.0116
G1 X65.908 Y50.658 E.1571
G2 X65.577 Y50.861 I4.099 J7.029 E.01162
G1 X61.863 Y47.148 E.15695
G1 X61.544 Y47.363 E.01152
G1 X65.249 Y51.069 E.15662
G1 X64.922 Y51.277 E.01159
G1 X61.224 Y47.579 E.15629
G1 X60.904 Y47.794 E.01152
G1 X64.6 Y51.49 E.1562
G1 X64.279 Y51.704 E.01153
G1 X60.589 Y48.014 E.15597
G1 X60.276 Y48.236 E.01147
G1 X63.959 Y51.918 E.15564
G2 X63.643 Y52.138 I4.356 J6.616 E.01149
G1 X59.963 Y48.458 E.15552
G2 X59.655 Y48.685 I4.593 J6.562 E.01144
G1 X63.329 Y52.359 E.15527
G2 X63.015 Y52.58 I4.438 J6.627 E.01148
G1 X59.349 Y48.913 E.15496
G1 X59.042 Y49.142 E.01143
G1 X62.708 Y52.807 E.15492
G1 X62.4 Y53.035 E.01143
G1 X58.738 Y49.372 E.15479
G1 X58.438 Y49.607 E.01139
G1 X62.093 Y53.263 E.15448
G2 X61.792 Y53.497 I4.347 J5.892 E.01139
G1 X58.138 Y49.843 E.15444
G2 X57.84 Y50.079 I5.15 J6.789 E.01138
G1 X61.492 Y53.732 E.15435
G1 X61.191 Y53.966 E.01139
G1 X57.546 Y50.321 E.15408
G1 X57.252 Y50.562 E.01136
G1 X60.896 Y54.206 E.15401
G1 X60.602 Y54.447 E.01136
G1 X56.96 Y50.805 E.15394
G1 X56.672 Y51.052 E.01134
G1 X60.309 Y54.689 E.1537
G1 X60.022 Y54.937 E.01134
G1 X56.385 Y51.3 E.1537
G1 X56.097 Y51.548 E.01134
G1 X59.734 Y55.184 E.1537
G1 X59.447 Y55.432 E.01134
G1 X55.815 Y51.8 E.15348
G1 X55.534 Y52.054 E.01132
G1 X59.166 Y55.686 E.15349
G1 X58.886 Y55.941 E.01132
G1 X55.253 Y52.308 E.15352
G2 X54.977 Y52.567 I5.689 J6.334 E.01131
G1 X58.605 Y56.195 E.15333
G2 X58.33 Y56.455 I5.281 J5.883 E.01131
G1 X54.702 Y52.827 E.15332
G1 X54.427 Y53.087 E.01131
G1 X58.056 Y56.716 E.15337
G2 X57.783 Y56.978 I5.318 J5.828 E.01131
G1 X54.157 Y53.352 E.15322
G1 X53.889 Y53.619 E.01131
G1 X57.515 Y57.245 E.15327
G1 X57.248 Y57.513 E.01131
G1 X53.62 Y53.885 E.15332
G2 X53.353 Y54.154 I5.542 J5.762 E.01131
G1 X56.98 Y57.78 E.15327
G2 X56.719 Y58.054 I5.099 J5.126 E.01131
G1 X53.091 Y54.426 E.15332
G1 X52.829 Y54.699 E.01131
G1 X56.458 Y58.329 E.1534
G1 X56.198 Y58.603 E.01131
G1 X52.569 Y54.974 E.15337
G1 X52.312 Y55.253 E.01132
G1 X55.942 Y58.882 E.1534
G1 X55.688 Y59.163 E.01132
G1 X52.056 Y55.531 E.1535
G2 X51.802 Y55.813 I5.747 J5.432 E.01132
G1 X55.434 Y59.444 E.1535
G1 X55.186 Y59.732 E.01134
G1 X51.552 Y56.098 E.1536
G1 X51.302 Y56.382 E.01133
G1 X54.939 Y60.019 E.1537
G1 X54.691 Y60.307 E.01134
G1 X51.052 Y56.667 E.15381
G2 X50.808 Y56.958 I5.911 J5.208 E.01135
G1 X54.449 Y60.6 E.1539
G1 X54.208 Y60.894 E.01136
G1 X50.564 Y57.25 E.15401
G1 X50.32 Y57.541 E.01135
G1 X53.968 Y61.189 E.15416
G1 X53.733 Y61.489 E.01139
G1 X50.083 Y57.839 E.15427
G1 X49.846 Y58.137 E.01138
G1 X53.499 Y61.789 E.15438
G2 X53.265 Y62.09 I6.123 J5.011 E.01139
G1 X49.609 Y58.434 E.1545
G2 X49.375 Y58.735 I6.067 J4.962 E.01139
G1 X53.036 Y62.397 E.15476
G1 X52.808 Y62.704 E.01143
G1 X49.144 Y59.04 E.15487
G1 X48.914 Y59.344 E.01141
G1 X52.583 Y63.013 E.15507
G1 X52.361 Y63.327 E.01147
G1 X48.686 Y59.652 E.15533
G1 X48.462 Y59.963 E.01145
G1 X52.14 Y63.641 E.15543
G2 X51.92 Y63.956 I5.959 J4.38 E.01149
G1 X48.238 Y60.274 E.15562
G1 X48.014 Y60.585 E.01146
G1 X51.706 Y64.277 E.15603
G1 X51.492 Y64.598 E.01153
G1 X47.797 Y60.903 E.15616
G1 X47.579 Y61.22 E.0115
G1 X51.278 Y64.919 E.15633
G1 X51.071 Y65.247 E.01159
G1 X47.363 Y61.539 E.15672
G1 X47.152 Y61.863 E.01156
G1 X50.863 Y65.574 E.15686
G2 X50.659 Y65.905 I6.819 J4.44 E.01162
G1 X46.941 Y62.187 E.15713
G1 X46.73 Y62.511 E.01156
G1 X50.458 Y66.239 E.15756
G1 X50.258 Y66.574 E.01165
G1 X46.524 Y62.84 E.15778
G1 X46.321 Y63.172 E.01163
G1 X50.06 Y66.911 E.15802
G1 X49.866 Y67.252 E.01173
G1 X46.117 Y63.504 E.15842
G2 X45.915 Y63.837 I6.828 J4.37 E.01164
G1 X49.672 Y67.593 E.15876
G2 X49.484 Y67.94 I7.052 J4.04 E.0118
G1 X45.719 Y64.175 E.15913
G1 X45.522 Y64.513 E.0117
G1 X49.297 Y68.288 E.15954
G1 X49.11 Y68.636 E.01181
G1 X45.328 Y64.854 E.15985
G1 X45.137 Y65.199 E.01177
G1 X48.929 Y68.991 E.16026
G1 X48.75 Y69.346 E.0119
G1 X44.947 Y65.543 E.16073
G2 X44.76 Y65.892 I7.165 J4.064 E.01181
G1 X48.571 Y69.702 E.16104
G2 X48.398 Y70.064 I6.836 J3.492 E.01199
G1 X44.577 Y66.243 E.16147
G1 X44.394 Y66.595 E.01185
G1 X48.226 Y70.428 E.16197
G1 X48.055 Y70.791 E.01201
G1 X44.211 Y66.948 E.16244
G1 X44.035 Y67.307 E.01195
G1 X47.89 Y71.161 E.1629
G1 X47.726 Y71.533 E.01213
G1 X43.859 Y67.665 E.16344
G2 X43.685 Y68.026 I8.081 J4.116 E.01198
G1 X47.563 Y71.904 E.16389
G2 X47.405 Y72.282 I7.842 J3.491 E.01223
G1 X43.515 Y68.392 E.1644
G1 X43.346 Y68.757 E.01204
G1 X47.249 Y72.661 E.16497
G2 X47.096 Y73.042 I8.684 J3.716 E.01229
G1 X43.18 Y69.126 E.1655
G1 X43.018 Y69.499 E.01215
G1 X46.947 Y73.428 E.16605
G1 X46.798 Y73.814 E.01236
G1 X42.855 Y69.872 E.16661
G2 X42.695 Y70.247 I7.81 J3.562 E.01218
G1 X46.656 Y74.207 E.16738
G1 X46.514 Y74.601 E.0125
G1 X42.54 Y70.627 E.16795
G1 X42.385 Y71.007 E.01227
G1 X46.373 Y74.995 E.16854
G1 X46.241 Y75.397 E.01266
G1 X42.234 Y71.391 E.16932
G1 X42.087 Y71.778 E.01239
G1 X46.108 Y75.8 E.16995
G2 X45.977 Y76.203 I8.333 J2.929 E.01269
G1 X41.939 Y72.165 E.17066
G2 X41.797 Y72.559 I8.131 J3.153 E.01249
G1 X45.852 Y76.614 E.17139
G1 X45.728 Y77.024 E.01282
G1 X41.657 Y72.954 E.17204
G1 X41.517 Y73.349 E.01252
G1 X45.61 Y77.442 E.173
G1 X45.494 Y77.861 E.01299
G1 X41.382 Y73.749 E.17377
G1 X41.251 Y74.153 E.01268
G1 X45.378 Y78.28 E.17444
G1 X45.272 Y78.708 E.01319
G1 X41.119 Y74.556 E.17548
G2 X40.992 Y74.964 I8.416 J2.857 E.01276
G1 X45.165 Y79.137 E.17636
G2 X45.061 Y79.568 I8.92 J2.377 E.01325
G1 X40.869 Y75.376 E.17718
G1 X40.745 Y75.787 E.01285
G1 X44.963 Y80.005 E.17825
G2 X44.866 Y80.443 I8.998 J2.227 E.0134
G1 X40.629 Y76.206 E.17907
G1 X40.513 Y76.625 E.013
G1 X44.777 Y80.889 E.1802
G1 X44.688 Y81.335 E.0136
G1 X40.401 Y77.048 E.18122
G1 X40.294 Y77.476 E.0132
G1 X44.604 Y81.786 E.18213
G1 X44.524 Y82.241 E.01382
G1 X40.188 Y77.905 E.18327
G1 X40.081 Y78.333 E.0132
G1 X44.447 Y82.699 E.18452
G1 X44.378 Y83.165 E.01406
G1 X39.975 Y78.762 E.18608
G1 X39.932 Y78.935 E.00534
G1 X39.613 Y78.935 E.00953
G1 X44.308 Y83.63 E.19843
G2 X44.246 Y84.103 I8.999 J1.421 E.01426
G1 X39.078 Y78.935 E.21842
G1 X38.543 Y78.935 E.01599
G1 X44.188 Y84.58 E.23856
G2 X44.131 Y85.058 I9.125 J1.322 E.0144
G1 X38.008 Y78.935 E.25878
G1 X37.473 Y78.935 E.01599
G1 X44.084 Y85.546 E.2794
G1 X44.037 Y86.034 E.01465
G1 X36.938 Y78.935 E.30003
G1 X36.403 Y78.935 E.01599
G1 X43.998 Y86.53 E.32098
G1 X43.962 Y87.029 E.01495
G1 X35.868 Y78.935 E.34207
G1 X35.333 Y78.935 E.01599
G1 X43.934 Y87.536 E.3635
G1 X43.909 Y88.047 E.01527
G1 X34.798 Y78.935 E.38507
G1 X34.263 Y78.935 E.01599
G1 X43.889 Y88.561 E.40681
G1 X43.876 Y89.084 E.01562
G1 X33.728 Y78.935 E.42889
G1 X33.193 Y78.935 E.01599
G1 X43.869 Y89.611 E.45119
G1 X43.869 Y90.146 E.01599
G1 X32.658 Y78.935 E.4738
G1 X32.123 Y78.935 E.01599
G1 X43.871 Y90.683 E.49649
G1 X43.884 Y91.231 E.01639
G1 X31.588 Y78.935 E.51966
G1 X31.053 Y78.935 E.01599
G1 X43.901 Y91.784 E.54301
G1 X43.928 Y92.346 E.01681
G1 X30.518 Y78.935 E.56676
G1 X29.983 Y78.935 E.01599
G1 X43.957 Y92.91 E.59062
G1 X43.999 Y93.487 E.01728
G1 X29.735 Y79.223 E.60283
G1 X29.735 Y79.758 E.01599
G1 X44.047 Y94.07 E.60486
G1 X44.104 Y94.662 E.01777
G1 X29.735 Y80.293 E.60727
G1 X29.735 Y80.828 E.01599
G1 X44.168 Y95.261 E.60998
G1 X44.243 Y95.871 E.01836
G1 X29.735 Y81.363 E.61314
G1 X29.735 Y81.898 E.01599
G1 X44.326 Y96.489 E.61665
G1 X44.42 Y97.118 E.01901
G1 X29.735 Y82.433 E.62062
G1 X29.735 Y82.968 E.01599
G1 X44.524 Y97.757 E.62501
G1 X44.637 Y98.404 E.01965
G1 X29.735 Y83.503 E.62978
G1 X29.735 Y84.038 E.01599
G1 X44.769 Y99.072 E.63538
G2 X44.907 Y99.745 I14.152 J-2.554 E.02054
G1 X29.735 Y84.573 E.64122
G1 X29.735 Y85.108 E.01599
G1 X45.062 Y100.434 E.64773
G2 X45.234 Y101.142 I14.619 J-3.196 E.02178
G1 X29.735 Y85.643 E.65504
G1 X29.735 Y86.178 E.01599
G1 X45.416 Y101.859 E.66273
G1 X45.622 Y102.6 E.02296
G1 X29.735 Y86.713 E.67141
G1 X29.735 Y87.248 E.01599
G1 X45.843 Y103.356 E.68076
G2 X46.086 Y104.134 I16.342 J-4.675 E.02436
G1 X29.735 Y87.783 E.69103
M73 P46 R14
G1 X29.735 Y88.318 E.01599
G1 X46.349 Y104.932 E.70215
G2 X46.645 Y105.763 I15.974 J-5.218 E.02635
G1 X29.735 Y88.853 E.71465
G1 X29.735 Y89.388 E.01599
G1 X46.974 Y106.627 E.72855
G1 X47.329 Y107.517 E.02864
G1 X29.735 Y89.923 E.74356
G1 X29.735 Y90.458 E.01599
G1 X47.712 Y108.435 E.75975
G2 X48.148 Y109.406 I18.751 J-7.835 E.03181
G1 X29.735 Y90.993 E.77817
G1 X29.735 Y91.529 E.01599
G1 X39.272 Y101.065 E.40303
G1 X38.736 Y101.065 E.01599
G1 X29.735 Y92.064 E.38042
G1 X29.735 Y92.599 E.01599
G1 X38.201 Y101.065 E.35781
G1 X37.666 Y101.065 E.01599
G1 X29.735 Y93.134 E.33519
G1 X29.735 Y93.669 E.01599
G1 X37.131 Y101.065 E.31258
G1 X36.596 Y101.065 E.01599
G1 X29.735 Y94.204 E.28997
G1 X29.735 Y94.739 E.01599
G1 X36.061 Y101.065 E.26736
G1 X35.526 Y101.065 E.01599
G1 X29.735 Y95.274 E.24475
G1 X29.735 Y95.809 E.01599
G1 X34.991 Y101.065 E.22213
G1 X34.456 Y101.065 E.01599
G1 X29.735 Y96.344 E.19952
G1 X29.735 Y96.879 E.01599
G1 X33.921 Y101.065 E.17691
G1 X33.386 Y101.065 E.01599
G1 X29.735 Y97.414 E.1543
G1 X29.735 Y97.949 E.01599
G1 X32.851 Y101.065 E.13169
G1 X32.316 Y101.065 E.01599
G1 X29.735 Y98.484 E.10908
G1 X29.735 Y99.019 E.01599
G1 X31.781 Y101.065 E.08646
G1 X31.246 Y101.065 E.01599
G1 X29.735 Y99.554 E.06385
G1 X29.735 Y100.089 E.01599
G1 X30.711 Y101.065 E.04124
G1 X30.176 Y101.065 E.01599
G1 X29.566 Y100.454 E.0258
; WIPE_START
G1 X30.176 Y101.065 E-.32805
G1 X30.711 Y101.065 E-.20331
G1 X30.286 Y100.639 E-.22865
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X35.469 Y106.242 Z1 F42000
G1 X56.715 Y129.209 Z1
G1 Z.6
G1 E.8 F1800
G1 F6343.835
M204 S6000
G1 X53.648 Y126.141 E.12966
G3 X49.606 Y121.564 I35.597 J-35.509 E.18259
G1 X58.428 Y130.387 E.37287
G2 X60.499 Y131.922 I36.323 J-46.816 E.07704
G1 X48.078 Y119.502 E.52493
G3 X46.962 Y117.851 I33.828 J-24.07 E.05957
G1 X62.13 Y133.018 E.64103
G2 X63.554 Y133.908 I13.451 J-19.955 E.0502
G1 X46.079 Y116.432 E.73858
G3 X45.336 Y115.154 I25.921 J-15.923 E.04418
G1 X64.837 Y134.655 E.82416
G2 X66.023 Y135.307 I9.93 J-16.674 E.04047
G1 X44.709 Y113.992 E.90082
G1 X44.126 Y112.875 E.03767
G1 X67.126 Y135.874 E.97204
G2 X68.155 Y136.369 I7.6 J-14.506 E.03413
G1 X43.622 Y111.836 E1.03685
G3 X43.169 Y110.848 I20.076 J-9.803 E.03249
G1 X69.151 Y136.829 E1.09807
G1 X70.084 Y137.228 E.03033
G1 X42.77 Y109.913 E1.15441
G1 X42.395 Y109.003 E.02942
G1 X71.003 Y137.611 E1.20908
G1 X71.871 Y137.944 E.02779
G1 X42.05 Y108.124 E1.26031
G3 X41.733 Y107.272 I17.534 J-7.007 E.02717
G1 X72.997 Y138.535 E1.32128
; CHANGE_LAYER
; Z_HEIGHT: 0.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F6343.835
G1 X71.583 Y137.121 E-.76
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 4/20
; update layer progress
M73 L4
M991 S0 P3 ;notify layer change
M106 S140.25
; OBJECT_ID: 15
M204 S10000
G17
G3 Z1 I.25 J1.191 P1  F42000
G1 X115.782 Y127.856 Z1
G1 Z.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F5895.652
M204 S6000
G1 X115.776 Y127.856 E.0002
G3 X89.4 Y44.202 I-25.782 J-37.856 E5.48846
G1 X89.965 Y44.198 E.01815
G3 X116.757 Y127.168 I.029 J45.802 E3.7088
G1 X115.831 Y127.822 E.03646
M204 S250
G1 X115.575 Y127.523 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6364.704
M204 S5000
G1 X115.554 Y127.53 E.00065
G3 X89.405 Y44.594 I-25.56 J-37.532 E5.04032
G1 X89.965 Y44.59 E.01667
G3 X116.527 Y126.849 I.029 J45.409 E3.40603
G1 X115.624 Y127.488 E.03298
; WIPE_START
M204 S6000
G1 X115.554 Y127.53 E-.03092
G1 X114.732 Y128.084 E-.3766
G1 X113.947 Y128.579 E-.35248
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X106.779 Y125.957 Z1.2 F42000
G1 X39.628 Y101.398 Z1.2
G1 Z.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F5895.652
M204 S6000
G1 X29.402 Y101.398 E.32882
G1 X29.402 Y78.602 E.73303
G1 X39.671 Y78.602 E.33021
G3 X91.125 Y38.414 I50.335 J11.413 E2.27294
G3 X140.329 Y78.602 I-1.14 J51.61 E2.2005
G1 X150.598 Y78.602 E.33022
G1 X150.598 Y101.398 E.73303
G1 X140.329 Y101.398 E.33022
G3 X39.675 Y101.414 I-50.329 J-11.407 E4.47301
M204 S250
G1 X39.363 Y101.79 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6364.704
M204 S5000
G1 X29.01 Y101.79 E.30838
G1 X29.01 Y78.21 E.70237
G1 X39.363 Y78.21 E.30838
G3 X91.133 Y38.022 I50.64 J11.795 E2.11204
G3 X140.637 Y78.21 I-1.144 J51.993 E2.04445
G1 X150.99 Y78.21 E.30838
G1 X150.99 Y101.79 E.70237
G1 X140.637 Y101.79 E.30838
G3 X39.377 Y101.848 I-50.637 J-11.794 E4.15472
; WIPE_START
M204 S6000
G1 X37.377 Y101.837 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G17
M73 P47 R14
G3 Z1.2 I1.217 J0 P1  F42000
;===================== date: 20250206 =====================

; don't support timelapse gcode in spiral_mode and by object sequence for I3 structure printer
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
G92 E0
G1 Z1.2
G1 X0 Y90 F18000 ; move to safe pos
G1 X-13.0 F3000 ; move to safe pos
M400
M1004 S5 P1  ; external shutter
M400 P300
M971 S11 C11 O0
G92 E0
G1 X0 F18000
M623

; SKIPTYPE: head_wrap_detect
M622.1 S1
M1002 judge_flag g39_3rd_layer_detect_flag
M622 J1
    ; enable nozzle clog detect at 3rd layer
    


    M622.1 S1
    M1002 judge_flag g39_detection_flag
    M622 J1
      
        M622.1 S0
        M1002 judge_flag g39_mass_exceed_flag
        M622 J1
        
            G392 S0
            M400
            G90
            M83
            M204 S5000
            G0 Z1.2 F4000
            G39.3 S1
            G0 Z1.2 F4000
            G392 S0
          
        M623
    
    M623
M623
; SKIPPABLE_END




G1 X46.353 Y104.992 F42000
G1 Z.8
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5895.652
M204 S6000
G3 X45.854 Y103.443 I32.039 J-11.182 E.05236
G1 X41.824 Y107.472 E.18326
G3 X41.293 Y105.933 I31.796 J-11.825 E.05236
M204 S10000
G1 X47.952 Y109.02 F42000
G1 F5895.652
M204 S6000
G1 X44.128 Y112.845 E.17394
G1 X44.501 Y113.585 E.02667
G1 X66.413 Y135.496 E.99644
G2 X67.158 Y135.87 I5.726 J-10.506 E.02682
G1 X70.98 Y132.048 E.17381
M204 S10000
G1 X75.008 Y133.647 F42000
G1 F5895.652
M204 S6000
G2 X76.558 Y134.145 I11.15 J-32.026 E.05236
G1 X72.531 Y138.172 E.18313
G2 X74.07 Y138.706 I9.515 J-24.923 E.05236
; WIPE_START
G1 X72.531 Y138.172 E-.61869
G1 X72.794 Y137.909 E-.14132
; WIPE_END
G1 E-.03999 F1800
M204 S10000
G1 X80.361 Y136.905 Z1.2 F42000
G1 X104.988 Y133.637 Z1.2
G1 Z.8
G1 E.8 F1800
G1 F5895.652
M204 S6000
G3 X103.442 Y134.145 I-7.97 J-21.627 E.05236
G1 X107.468 Y138.171 E.18308
G3 X105.93 Y138.706 I-7.975 J-20.457 E.05237
M204 S10000
G1 X109.02 Y132.048 F42000
G1 F5895.652
M204 S6000
G1 X112.843 Y135.871 E.17385
G2 X113.594 Y135.49 I-5.013 J-10.82 E.02709
G1 X135.492 Y113.592 E.99584
G2 X135.873 Y112.846 I-15.084 J-8.18 E.02694
G1 X132.048 Y109.02 E.17398
M204 S10000
G1 X133.647 Y104.992 F42000
G1 F5895.652
M204 S6000
G2 X134.145 Y103.442 I-32.044 J-11.156 E.05236
G1 X138.177 Y107.474 E.18336
G2 X138.705 Y105.933 I-31.242 J-11.569 E.05236
; WIPE_START
G1 X138.177 Y107.474 E-.61872
G1 X137.914 Y107.211 E-.14128
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X141.986 Y101.05 Z1.2 F42000
G1 Z.8
G1 E.8 F1800
G1 F5895.652
M204 S6000
G1 X140.358 Y101.05 E.05236
G1 X150.25 Y91.158 E.44984
G1 X150.25 Y88.842 E.07447
G1 X140.358 Y78.95 E.44984
G1 X141.986 Y78.95 E.05236
; WIPE_START
G1 X140.358 Y78.95 E-.61876
G1 X140.621 Y79.213 E-.14124
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X138.709 Y74.066 Z1.2 F42000
G1 Z.8
G1 E.8 F1800
G1 F5895.652
M204 S6000
G2 X138.176 Y72.527 I-32.322 J10.323 E.05236
G1 X134.145 Y76.558 E.18331
G2 X133.647 Y75.008 I-32.531 J9.602 E.05236
M204 S10000
G1 X132.046 Y70.982 F42000
G1 F5895.652
M204 S6000
G1 X135.872 Y67.155 E.17401
G1 X135.499 Y66.415 E.02667
G1 X113.599 Y44.516 E.9959
G1 X112.845 Y44.127 E.02728
G1 X109.019 Y47.953 E.17396
M204 S10000
G1 X105.933 Y41.296 F42000
G1 F5895.652
M204 S6000
G1 X107.474 Y41.822 E.05236
G1 X103.443 Y45.854 E.18333
G3 X104.992 Y46.353 I-9.641 J32.564 E.05236
; WIPE_START
G1 X103.443 Y45.854 E-.61873
G1 X103.705 Y45.591 E-.14127
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X109.874 Y50.085 Z1.2 F42000
G1 X127.228 Y62.73 Z1.2
G1 Z.8
G1 E.8 F1800
G1 F5895.652
M204 S6000
G2 X126.242 Y61.434 I-25.574 J18.422 E.05236
G1 X129.871 Y57.805 E.16503
G2 X126.238 Y53.762 I-50.992 J42.172 E.17483
G1 X122.63 Y57.37 E.16406
G2 X118.566 Y53.758 I-32.754 J32.76 E.17494
G1 X122.195 Y50.129 E.16501
G2 X117.738 Y46.91 I-32.636 J40.486 E.17687
G1 X114.041 Y50.607 E.16814
G2 X109.657 Y48.25 I-24.493 J40.294 E.16012
G1 X101.463 Y40.055 E.37265
G1 X101.546 Y40.074 E.00275
G1 X97.205 Y44.416 E.19745
G3 X98.343 Y44.611 I-3.524 J23.963 E.03713
G1 X92.551 Y38.819 E.2634
G3 X94.95 Y38.995 I-3.592 J65.532 E.07736
G1 X90.092 Y43.852 E.2209
G1 X89.908 Y43.852 E.00592
G1 X85.053 Y38.997 E.22081
G3 X87.452 Y38.816 I6.349 J68.147 E.07739
G1 X81.658 Y44.611 E.26352
G3 X82.797 Y44.417 I4.651 J23.985 E.03717
G1 X78.454 Y40.074 E.19753
G1 X78.537 Y40.055 E.00275
G1 X70.345 Y48.247 E.37252
G2 X65.96 Y50.609 I20.069 J42.517 E.16023
G1 X62.264 Y46.912 E.1681
G2 X60.906 Y47.81 I29.201 J45.622 E.05236
M204 S10000
G1 X62.73 Y52.772 F42000
G1 F5895.652
M204 S6000
G2 X61.434 Y53.758 I18.424 J25.576 E.05236
G1 X57.804 Y50.128 E.16507
G2 X53.764 Y53.764 I32.371 J40.038 E.17486
G1 X57.37 Y57.37 E.16398
G2 X53.758 Y61.434 I38.609 J37.941 E.17491
G1 X50.129 Y57.805 E.16503
G2 X46.91 Y62.261 I40.591 J32.716 E.17687
G1 X50.609 Y65.96 E.16821
G2 X48.25 Y70.343 I38.995 J23.815 E.16011
G1 X40.043 Y78.549 E.37321
G1 X40.068 Y78.448 E.00336
G1 X44.418 Y82.797 E.19779
G3 X44.611 Y81.658 I23.877 J3.459 E.03717
G1 X29.75 Y96.518 E.67579
G1 X29.75 Y98.834 E.07447
G1 X31.966 Y101.05 E.10076
G1 X32.895 Y101.05 E.02986
G1 X43.854 Y90.091 E.49837
G1 X43.854 Y89.909 E.00583
G1 X32.895 Y78.95 E.49837
G1 X31.966 Y78.95 E.02986
G1 X29.75 Y81.166 E.10076
G1 X29.75 Y83.482 E.07447
G1 X44.613 Y98.344 E.67588
G3 X44.418 Y97.203 I21.963 J-4.343 E.03725
G1 X40.069 Y101.551 E.19776
G1 X40.044 Y101.451 E.00331
G1 X48.25 Y109.657 E.37318
G2 X50.607 Y114.041 I41.926 J-19.72 E.16012
G1 X46.907 Y117.741 E.16824
G2 X50.13 Y122.194 I49.798 J-32.641 E.17683
G1 X53.758 Y118.566 E.16498
G2 X57.37 Y122.63 I40.939 J-32.746 E.17492
G1 X53.761 Y126.239 E.16409
G2 X57.805 Y129.871 I44.101 J-45.029 E.17484
G1 X61.434 Y126.242 E.16501
G2 X62.729 Y127.229 I21.109 J-26.386 E.05236
; WIPE_START
G1 X61.434 Y126.242 E-.61872
M73 P48 R13
G1 X61.171 Y126.505 E-.14128
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X57.829 Y119.643 Z1.2 F42000
G1 X38.014 Y78.95 Z1.2
G1 Z.8
G1 E.8 F1800
G1 F5895.652
M204 S6000
G1 X39.642 Y78.95 E.05236
G1 X29.75 Y88.842 E.44984
G1 X29.75 Y91.158 E.07447
G1 X39.642 Y101.05 E.44984
G1 X38.014 Y101.05 E.05236
M204 S10000
G1 X41.294 Y74.067 F42000
G1 F5895.652
M204 S6000
G3 X41.824 Y72.528 I30.064 J9.473 E.05236
G1 X45.854 Y76.557 E.18326
G3 X46.353 Y75.008 I32.55 J9.636 E.05236
; WIPE_START
G1 X45.854 Y76.557 E-.61873
G1 X45.591 Y76.295 E-.14127
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X50.684 Y70.61 Z1.2 F42000
G1 X70.982 Y47.954 Z1.2
G1 Z.8
G1 E.8 F1800
G1 F5895.652
M204 S6000
G1 X67.158 Y44.13 E.1739
G2 X66.406 Y44.51 I4.799 J10.419 E.0271
G1 X44.506 Y66.411 E.99594
G2 X44.127 Y67.154 I16.544 J8.902 E.02684
G1 X47.952 Y70.98 E.17399
; WIPE_START
G1 X46.538 Y69.566 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X51.863 Y64.098 Z1.2 F42000
G1 X74.07 Y41.294 Z1.2
G1 Z.8
G1 E.8 F1800
G1 F5895.652
M204 S6000
G2 X72.533 Y41.829 I6.433 J20.981 E.05237
G1 X76.557 Y45.854 E.18304
G2 X75.008 Y46.353 I9.644 J32.574 E.05236
; WIPE_START
G1 X76.557 Y45.854 E-.61873
G1 X76.295 Y45.591 E-.14127
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X79.718 Y52.412 Z1.2 F42000
G1 X117.27 Y127.227 Z1.2
G1 Z.8
G1 E.8 F1800
G1 F5895.652
M204 S6000
G2 X118.567 Y126.243 I-19.474 J-27.013 E.05236
G1 X122.196 Y129.872 E.16501
G2 X126.236 Y126.236 I-32.301 J-39.965 E.17486
G1 X122.63 Y122.63 E.16398
G2 X126.242 Y118.566 I-38.844 J-38.161 E.17491
G1 X129.871 Y122.195 E.16501
G2 X133.091 Y117.739 I-40.657 J-32.766 E.17687
G1 X129.393 Y114.041 E.16815
G2 X131.75 Y109.657 I-40.29 J-24.491 E.16012
G1 X139.957 Y101.451 E.3732
G1 X139.932 Y101.552 E.00335
G1 X135.584 Y97.205 E.1977
G3 X135.389 Y98.342 I-24.071 J-3.543 E.03713
G1 X150.25 Y83.482 E.67579
G1 X150.25 Y81.166 E.07447
G1 X148.034 Y78.95 E.10076
G1 X147.105 Y78.95 E.02986
G1 X136.146 Y89.909 E.49837
G1 X136.146 Y90.091 E.00583
G1 X147.105 Y101.05 E.49837
G1 X148.034 Y101.05 E.02986
G1 X150.25 Y98.834 E.10076
G1 X150.25 Y96.518 E.07447
G1 X135.389 Y81.658 E.67579
G3 X135.584 Y82.795 I-23.411 J4.601 E.03713
G1 X139.933 Y78.447 E.19774
G1 X139.958 Y78.55 E.00341
G1 X131.751 Y70.344 E.37319
G2 X129.392 Y65.96 I-41.547 J19.541 E.16016
G1 X133.091 Y62.261 E.16823
G2 X132.188 Y60.906 I-47.835 J30.891 E.05236
; WIPE_START
G1 X133.091 Y62.261 E-.61871
G1 X132.828 Y62.524 E-.14129
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X131.352 Y70.012 Z1.2 F42000
G1 X119.094 Y132.189 Z1.2
G1 Z.8
G1 E.8 F1800
G1 F5895.652
M204 S6000
G3 X117.737 Y133.089 I-15.421 J-21.793 E.05236
G1 X114.041 Y129.393 E.16806
G3 X109.657 Y131.75 I-24.49 J-40.287 E.16012
G1 X101.464 Y139.943 E.3726
G1 X101.545 Y139.924 E.00266
G1 X97.205 Y135.584 E.19737
G2 X98.342 Y135.389 I-3.509 J-23.871 E.03713
G1 X92.548 Y141.184 E.26351
G2 X94.952 Y141.008 I-5.054 J-85.605 E.07752
G1 X90.091 Y136.146 E.22108
G1 X89.909 Y136.146 E.00583
G1 X85.047 Y141.009 E.22113
G2 X87.449 Y141.181 I8.912 J-107.49 E.07746
G1 X81.657 Y135.389 E.26342
G1 X82.804 Y135.575 E.03738
G1 X78.455 Y139.925 E.1978
G1 X78.535 Y139.943 E.00266
G1 X70.343 Y131.75 E.37258
G3 X65.96 Y129.392 I19.437 J-41.361 E.16011
G1 X62.26 Y133.092 E.1683
G3 X60.907 Y132.186 I18.207 J-28.641 E.05236
; CHANGE_LAYER
; Z_HEIGHT: 1
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F5895.652
G1 X62.26 Y133.092 E-.61872
G1 X62.522 Y132.83 E-.14128
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 5/20
; update layer progress
M73 L5
M991 S0 P4 ;notify layer change
M106 S142.8
; OBJECT_ID: 15
M204 S10000
G17
G3 Z1.2 I.113 J1.212 P1  F42000
G1 X115.782 Y127.856 Z1.2
G1 Z1
G1 E.8 F1800
; FEATURE: Inner wall
G1 F5895.652
M204 S6000
G1 X115.776 Y127.855 E.00021
G3 X89.4 Y44.202 I-25.782 J-37.856 E5.48852
G1 X89.955 Y44.198 E.01783
G3 X116.757 Y127.168 I.038 J45.802 E3.70906
G1 X115.831 Y127.822 E.03646
M204 S250
G1 X115.589 Y127.513 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6364.704
M204 S5000
G1 X115.555 Y127.531 E.00117
G3 X89.405 Y44.594 I-25.561 J-37.532 E5.0405
G1 X89.955 Y44.59 E.01638
G3 X116.528 Y126.85 I.038 J45.409 E3.40632
G1 X115.638 Y127.478 E.03244
; WIPE_START
M204 S6000
G1 X115.555 Y127.531 E-.0377
G1 X114.732 Y128.084 E-.37661
G1 X113.963 Y128.57 E-.3457
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X106.794 Y125.949 Z1.4 F42000
G1 X39.628 Y101.398 Z1.4
G1 Z1
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F5895.652
M204 S6000
G1 X29.402 Y101.398 E.32883
G1 X29.402 Y78.602 E.73303
G1 X39.671 Y78.602 E.33022
G3 X91.125 Y38.414 I50.335 J11.413 E2.27293
G3 X140.328 Y78.602 I-1.143 J51.613 E2.20045
G1 X150.598 Y78.602 E.33025
G1 X150.598 Y101.398 E.73303
G1 X140.329 Y101.398 E.33022
G3 X39.675 Y101.414 I-50.329 J-11.407 E4.473
M204 S250
G1 X39.363 Y101.79 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6364.704
M204 S5000
G1 X29.01 Y101.79 E.30838
G1 X29.01 Y78.21 E.70237
G1 X39.363 Y78.21 E.30838
G3 X91.133 Y38.022 I50.64 J11.796 E2.11204
G3 X140.637 Y78.21 I-1.148 J51.997 E2.04441
G1 X150.99 Y78.21 E.30839
G1 X150.99 Y101.79 E.70237
G1 X140.637 Y101.79 E.30838
G3 X39.377 Y101.848 I-50.637 J-11.794 E4.15472
; WIPE_START
M204 S6000
G1 X37.377 Y101.837 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G17
G3 Z1.4 I1.217 J0 P1  F42000
;===================== date: 20250206 =====================

; don't support timelapse gcode in spiral_mode and by object sequence for I3 structure printer
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
G92 E0
G1 Z1.4
G1 X0 Y90 F18000 ; move to safe pos
G1 X-13.0 F3000 ; move to safe pos
M400
M1004 S5 P1  ; external shutter
M400 P300
M971 S11 C11 O0
G92 E0
G1 X0 F18000
M623

; SKIPTYPE: head_wrap_detect
M622.1 S1
M1002 judge_flag g39_3rd_layer_detect_flag
M622 J1
    ; enable nozzle clog detect at 3rd layer
    


    M622.1 S1
    M1002 judge_flag g39_detection_flag
    M622 J1
      
        M622.1 S0
        M1002 judge_flag g39_mass_exceed_flag
        M622 J1
        
            G392 S0
            M400
            G90
            M83
            M204 S5000
            G0 Z1.4 F4000
            G39.3 S1
            G0 Z1.4 F4000
            G392 S0
          
        M623
    
    M623
M623
; SKIPPABLE_END




G1 X38.014 Y101.05 F42000
G1 Z1
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5895.652
M204 S6000
G1 X39.642 Y101.05 E.05236
G1 X29.75 Y91.158 E.44984
G1 X29.75 Y88.842 E.07447
G1 X39.642 Y78.95 E.44984
G1 X38.014 Y78.95 E.05236
; WIPE_START
G1 X39.642 Y78.95 E-.61876
G1 X39.379 Y79.213 E-.14124
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X45.915 Y75.272 Z1.4 F42000
M73 P49 R13
G1 X46.353 Y75.008 Z1.4
G1 Z1
G1 E.8 F1800
G1 F5895.652
M204 S6000
G2 X45.854 Y76.557 I32.049 J11.186 E.05236
G1 X41.824 Y72.528 E.18325
G2 X41.294 Y74.067 I29.13 J10.88 E.05236
M204 S10000
G1 X47.952 Y70.98 F42000
G1 F5895.652
M204 S6000
G1 X44.127 Y67.154 E.17399
G3 X44.505 Y66.411 I17.232 J8.31 E.02682
G1 X66.406 Y44.51 E.99597
G3 X67.158 Y44.13 I5.574 J10.082 E.0271
G1 X70.982 Y47.954 E.1739
M204 S10000
G1 X75.008 Y46.353 F42000
G1 F5895.652
M204 S6000
G3 X76.557 Y45.854 I11.172 J32.006 E.05236
G1 X72.533 Y41.829 E.18304
G3 X74.07 Y41.294 I7.969 J20.441 E.05237
; WIPE_START
G1 X72.533 Y41.829 E-.61869
G1 X72.795 Y42.092 E-.14131
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X80.362 Y43.093 Z1.4 F42000
G1 X104.992 Y46.353 Z1.4
G1 Z1
G1 E.8 F1800
G1 F5895.652
M204 S6000
G2 X103.443 Y45.854 I-11.179 J32.028 E.05236
G1 X107.474 Y41.822 E.18333
G1 X105.933 Y41.296 E.05236
M204 S10000
G1 X109.02 Y47.952 F42000
G1 F5895.652
M204 S6000
G1 X112.845 Y44.127 E.17395
G1 X113.599 Y44.516 E.02728
G1 X135.499 Y66.415 E.9959
G1 X135.872 Y67.155 E.02667
G1 X132.048 Y70.98 E.17394
M204 S10000
G1 X133.647 Y75.008 F42000
G1 F5895.652
M204 S6000
G3 X134.146 Y76.557 I-32.019 J11.176 E.05236
G1 X138.176 Y72.528 E.18325
G3 X138.709 Y74.066 I-31.939 J11.923 E.05236
; WIPE_START
G1 X138.176 Y72.528 E-.61873
G1 X137.913 Y72.791 E-.14127
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X141.986 Y78.95 Z1.4 F42000
G1 Z1
G1 E.8 F1800
G1 F5895.652
M204 S6000
G1 X140.358 Y78.95 E.05236
G1 X150.25 Y88.842 E.44984
G1 X150.25 Y91.158 E.07447
G1 X140.358 Y101.05 E.44984
G1 X141.986 Y101.05 E.05236
; WIPE_START
G1 X140.358 Y101.05 E-.61876
G1 X140.621 Y100.787 E-.14124
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X138.706 Y105.933 Z1.4 F42000
G1 Z1
G1 E.8 F1800
G1 F5895.652
M204 S6000
G3 X138.176 Y107.472 I-29.653 J-9.339 E.05236
G1 X134.146 Y103.443 E.18325
G3 X133.647 Y104.992 I-32.532 J-9.631 E.05236
M204 S10000
G1 X132.048 Y109.02 F42000
G1 F5895.652
M204 S6000
G1 X135.873 Y112.846 E.17399
G3 X135.492 Y113.592 I-15.71 J-7.562 E.02694
G1 X113.594 Y135.49 E.99584
G3 X112.846 Y135.874 I-7.71 J-14.1 E.02704
G1 X109.02 Y132.048 E.174
M204 S10000
G1 X105.932 Y138.702 F42000
G1 F5895.652
M204 S6000
G2 X107.472 Y138.176 I-6.31 J-21.012 E.05237
G1 X103.442 Y134.146 E.18329
G2 X104.992 Y133.647 I-8.905 J-30.329 E.05236
M204 S10000
G1 X119.094 Y132.189 F42000
G1 F5895.652
M204 S6000
G3 X117.737 Y133.089 I-15.393 J-21.751 E.05236
G1 X114.041 Y129.393 E.16806
G3 X109.657 Y131.75 I-24.407 J-40.134 E.16012
G1 X101.464 Y139.943 E.37259
G1 X101.546 Y139.925 E.00268
G1 X97.203 Y135.583 E.1975
G2 X98.342 Y135.389 I-3.526 J-24.26 E.03717
G1 X92.548 Y141.184 E.2635
G2 X94.948 Y141.004 I-4.054 J-70.216 E.07741
G1 X90.091 Y136.146 E.2209
G1 X89.909 Y136.146 E.00583
G1 X85.047 Y141.009 E.22113
G2 X87.449 Y141.181 I8.911 J-107.461 E.07746
G1 X81.658 Y135.389 E.26339
G2 X82.795 Y135.584 I4.68 J-23.872 E.03713
G1 X78.456 Y139.924 E.19734
G1 X78.533 Y139.941 E.00255
G1 X70.343 Y131.75 E.37249
G3 X65.96 Y129.392 I19.431 J-41.351 E.16011
G1 X62.264 Y133.088 E.16811
G3 X57.806 Y129.87 I27.415 J-42.671 E.17688
G1 X61.433 Y126.242 E.16497
G3 X57.37 Y122.63 I32.855 J-41.058 E.17492
G1 X53.761 Y126.239 E.16409
G3 X50.13 Y122.194 I36.651 J-36.562 E.17487
G1 X53.758 Y118.566 E.16499
G3 X52.773 Y117.27 I24.245 J-19.451 E.05236
M204 S10000
G1 X47.814 Y119.093 F42000
G1 F5895.652
M204 S6000
G3 X46.907 Y117.741 I57.27 J-39.352 E.05236
G1 X50.608 Y114.04 E.16831
G3 X48.25 Y109.657 I39.743 J-24.217 E.1601
G1 X40.044 Y101.452 E.37317
G1 X40.069 Y101.551 E.0033
G1 X44.418 Y97.203 E.19775
G2 X44.613 Y98.344 I22.255 J-3.216 E.03725
G1 X29.75 Y83.482 E.67588
G1 X29.75 Y81.166 E.07447
G1 X31.966 Y78.95 E.10076
G1 X32.895 Y78.95 E.02986
G1 X43.854 Y89.909 E.49837
G1 X43.854 Y90.091 E.00583
G1 X32.895 Y101.05 E.49837
G1 X31.966 Y101.05 E.02986
G1 X29.75 Y98.834 E.10076
G1 X29.75 Y96.518 E.07447
G1 X44.613 Y81.656 E.67588
G2 X44.418 Y82.797 I22.065 J4.358 E.03725
G1 X40.068 Y78.448 E.1978
G1 X40.043 Y78.55 E.00337
G1 X48.25 Y70.343 E.37322
G3 X50.609 Y65.96 I41.346 J19.429 E.16011
G1 X46.909 Y62.261 E.16822
G3 X50.129 Y57.805 I43.698 J28.18 E.17687
G1 X53.758 Y61.433 E.16501
G3 X57.37 Y57.37 I41.057 J32.854 E.17492
G1 X53.764 Y53.764 E.16398
G3 X57.804 Y50.128 I36.444 J36.439 E.17486
G1 X61.434 Y53.758 E.16507
G3 X62.73 Y52.773 I19.455 J24.25 E.05236
; WIPE_START
G1 X61.434 Y53.758 E-.61871
G1 X61.171 Y53.495 E-.14129
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X68.803 Y53.396 Z1.4 F42000
G1 X117.271 Y52.771 Z1.4
G1 Z1
G1 E.8 F1800
G1 F5895.652
M204 S6000
G3 X118.566 Y53.758 I-19.408 J26.834 E.05236
G1 X122.195 Y50.129 E.16502
G3 X126.239 Y53.761 I-40.076 J48.684 E.17484
G1 X122.63 Y57.37 E.16409
G3 X126.242 Y61.434 I-38.747 J38.071 E.17491
G1 X129.871 Y57.805 E.16502
G3 X133.093 Y62.259 I-49.325 J39.066 E.17683
G1 X129.392 Y65.96 E.16831
G3 X131.75 Y70.343 I-39.733 J24.212 E.1601
G1 X139.955 Y78.547 E.37311
G1 X139.93 Y78.45 E.00323
G1 X135.583 Y82.797 E.19771
G2 X135.389 Y81.658 I-24.247 J3.524 E.03717
G1 X150.25 Y96.518 E.67579
G1 X150.25 Y98.834 E.07447
G1 X148.034 Y101.05 E.10076
G1 X147.105 Y101.05 E.02986
G1 X136.146 Y90.091 E.49837
G1 X136.146 Y89.909 E.00583
G1 X147.105 Y78.95 E.49837
G1 X148.034 Y78.95 E.02986
G1 X150.25 Y81.166 E.10076
G1 X150.25 Y83.482 E.07447
G1 X135.389 Y98.342 E.67579
G2 X135.584 Y97.205 I-23.758 J-4.66 E.03713
G1 X139.932 Y101.552 E.1977
G1 X139.957 Y101.451 E.00335
G1 X131.75 Y109.657 E.3732
G3 X129.393 Y114.041 I-41.928 J-19.72 E.16012
G1 X133.091 Y117.739 E.16815
G3 X129.871 Y122.195 I-43.703 J-28.184 E.17687
G1 X126.242 Y118.566 E.16502
G3 X122.63 Y122.63 I-42.369 J-34.016 E.17491
G1 X126.236 Y126.236 E.16398
G3 X122.196 Y129.872 I-36.351 J-36.339 E.17486
M73 P50 R13
G1 X118.566 Y126.242 E.16506
G3 X117.27 Y127.227 I-19.446 J-24.239 E.05236
; WIPE_START
G1 X118.566 Y126.242 E-.61871
G1 X118.829 Y126.505 E-.14129
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X111.465 Y128.512 Z1.4 F42000
G1 X74.067 Y138.704 Z1.4
G1 Z1
G1 E.8 F1800
G1 F5895.652
M204 S6000
G1 X72.526 Y138.178 E.05236
G1 X76.562 Y134.142 E.18354
G3 X75.011 Y133.647 I6.308 J-22.44 E.05237
M204 S10000
G1 X70.98 Y132.048 F42000
G1 F5895.652
M204 S6000
G1 X67.155 Y135.873 E.17395
G1 X66.401 Y135.484 E.02729
G1 X44.501 Y113.585 E.99591
G3 X44.127 Y112.845 I15.226 J-8.167 E.02665
G1 X47.952 Y109.02 E.17397
M204 S10000
G1 X41.291 Y105.933 F42000
G1 F5895.652
M204 S6000
G2 X41.825 Y107.471 I32.304 J-10.356 E.05236
G1 X45.854 Y103.443 E.18321
G2 X46.353 Y104.992 I32.506 J-9.622 E.05236
; WIPE_START
G1 X45.854 Y103.443 E-.61872
G1 X45.591 Y103.705 E-.14128
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X51.666 Y99.086 Z1.4 F42000
G1 X119.093 Y47.813 Z1.4
G1 Z1
G1 E.8 F1800
G1 F5895.652
M204 S6000
G2 X117.738 Y46.91 I-16.84 J23.808 E.05236
G1 X114.041 Y50.607 E.16814
G2 X109.657 Y48.25 I-24.1 J39.563 E.16012
G1 X101.467 Y40.059 E.37249
G1 X101.544 Y40.076 E.00255
G1 X97.205 Y44.416 E.19734
G3 X98.342 Y44.611 I-3.462 J23.601 E.03713
G1 X92.551 Y38.819 E.26339
G3 X94.95 Y38.995 I-3.585 J65.42 E.07736
G1 X90.092 Y43.852 E.2209
G1 X89.908 Y43.852 E.00592
G1 X85.052 Y38.996 E.22084
G3 X87.452 Y38.816 I6.707 J73.16 E.0774
G1 X81.644 Y44.624 E.26412
G3 X82.797 Y44.417 I3.527 J16.371 E.03767
G1 X78.456 Y40.076 E.19742
G1 X78.535 Y40.058 E.0026
G1 X70.345 Y48.247 E.37242
G2 X65.96 Y50.608 I20.09 J42.558 E.16023
G1 X62.264 Y46.912 E.1681
G2 X60.906 Y47.811 I13.255 J21.493 E.05236
; CHANGE_LAYER
; Z_HEIGHT: 1.2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F5895.652
G1 X62.264 Y46.912 E-.6187
G1 X62.527 Y47.175 E-.1413
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 6/20
; update layer progress
M73 L6
M991 S0 P5 ;notify layer change
; OBJECT_ID: 15
M204 S10000
G17
G3 Z1.4 I-1.014 J.672 P1  F42000
G1 X115.938 Y127.749 Z1.4
G1 Z1.2
G1 E.8 F1800
; FEATURE: Inner wall
G1 F5895.652
M204 S6000
G1 X114.943 Y128.409 E.03839
G3 X89.4 Y44.202 I-24.95 J-38.409 E5.45639
G1 X89.945 Y44.198 E.01751
G3 X115.984 Y127.713 I.048 J45.802 E3.7398
M204 S250
G1 X115.604 Y127.501 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6364.704
M204 S5000
G1 X114.729 Y128.08 E.03125
G3 X89.405 Y44.594 I-24.737 J-38.08 E5.01103
G1 X89.945 Y44.59 E.01608
G3 X115.718 Y127.419 I.047 J45.409 E3.43607
G1 X115.653 Y127.466 E.00238
; WIPE_START
M204 S6000
G1 X114.729 Y128.08 E-.42144
G1 X113.978 Y128.559 E-.33856
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X106.809 Y125.94 Z1.6 F42000
G1 X39.628 Y101.398 Z1.6
G1 Z1.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F5895.652
M204 S6000
G1 X29.402 Y101.398 E.32884
G1 X29.402 Y78.602 E.73303
G1 X39.671 Y78.602 E.33022
G3 X91.125 Y38.414 I50.337 J11.415 E2.27292
G3 X140.328 Y78.602 I-1.143 J51.613 E2.20045
G1 X150.598 Y78.602 E.33025
G1 X150.598 Y101.398 E.73303
G1 X140.329 Y101.398 E.33022
G3 X39.675 Y101.414 I-50.329 J-11.407 E4.47299
M204 S250
G1 X39.363 Y101.79 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6364.704
M204 S5000
G1 X29.01 Y101.79 E.30838
G1 X29.01 Y78.21 E.70237
G1 X39.363 Y78.21 E.30838
G3 X91.133 Y38.022 I50.641 J11.797 E2.11203
G3 X140.637 Y78.21 I-1.148 J51.997 E2.04441
G1 X150.99 Y78.21 E.30839
G1 X150.99 Y101.79 E.70237
G1 X140.637 Y101.79 E.30838
G3 X39.377 Y101.848 I-50.637 J-11.794 E4.15472
; WIPE_START
M204 S6000
G1 X37.377 Y101.837 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G17
G3 Z1.6 I1.217 J0 P1  F42000
;===================== date: 20250206 =====================

; don't support timelapse gcode in spiral_mode and by object sequence for I3 structure printer
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
G92 E0
G1 Z1.6
G1 X0 Y90 F18000 ; move to safe pos
G1 X-13.0 F3000 ; move to safe pos
M400
M1004 S5 P1  ; external shutter
M400 P300
M971 S11 C11 O0
G92 E0
G1 X0 F18000
M623

; SKIPTYPE: head_wrap_detect
M622.1 S1
M1002 judge_flag g39_3rd_layer_detect_flag
M622 J1
    ; enable nozzle clog detect at 3rd layer
    


    M622.1 S1
    M1002 judge_flag g39_detection_flag
    M622 J1
      
        M622.1 S0
        M1002 judge_flag g39_mass_exceed_flag
        M622 J1
        
            G392 S0
            M400
            G90
            M83
            M204 S5000
            G0 Z1.6 F4000
            G39.3 S1
            G0 Z1.6 F4000
            G392 S0
          
        M623
    
    M623
M623
; SKIPPABLE_END




G1 X46.353 Y104.992 F42000
G1 Z1.2
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5895.652
M204 S6000
G3 X45.854 Y103.443 I32.056 J-11.188 E.05236
G1 X41.823 Y107.473 E.18331
G3 X41.293 Y105.934 I57.004 J-20.472 E.05236
M204 S10000
G1 X47.952 Y109.02 F42000
G1 F5895.652
M204 S6000
G1 X44.128 Y112.845 E.17394
G1 X44.501 Y113.585 E.02667
G1 X66.401 Y135.484 E.9959
G1 X67.155 Y135.873 E.02729
G1 X70.98 Y132.048 E.17395
M204 S10000
G1 X75.008 Y133.647 F42000
G1 F5895.652
M204 S6000
G2 X76.558 Y134.145 I11.16 J-32.056 E.05236
G1 X72.526 Y138.178 E.18337
G1 X74.067 Y138.704 E.05236
M204 S10000
G1 X60.909 Y132.185 F42000
G1 F5895.652
M204 S6000
G2 X62.264 Y133.088 I12.169 J-16.795 E.05237
G1 X65.96 Y129.391 E.16811
G2 X70.343 Y131.75 I23.815 J-38.995 E.16011
M73 P51 R13
G1 X78.537 Y139.945 E.37265
G1 X78.454 Y139.926 E.00275
G1 X82.795 Y135.584 E.19745
G3 X81.658 Y135.389 I2.962 J-20.683 E.03713
G1 X87.449 Y141.181 E.26339
G3 X85.048 Y141.008 I5.313 J-90.387 E.07743
G1 X89.909 Y136.146 E.22108
G1 X90.091 Y136.146 E.00583
G1 X94.952 Y141.008 E.22108
G3 X92.548 Y141.184 I-7.452 J-85.348 E.07752
G1 X98.342 Y135.389 E.2635
G3 X97.203 Y135.583 I-4.682 J-24.162 E.03717
G1 X101.544 Y139.923 E.19741
G1 X101.466 Y139.942 E.00258
G1 X109.657 Y131.75 E.37253
G2 X114.041 Y129.393 I-19.629 J-41.746 E.16012
G1 X117.737 Y133.089 E.16808
G2 X122.196 Y129.872 I-33.067 J-50.534 E.17687
G1 X118.566 Y126.242 E.16506
G2 X122.63 Y122.63 I-34.015 J-42.368 E.17491
G1 X126.236 Y126.236 E.16399
G2 X129.872 Y122.197 I-44.185 J-43.424 E.17483
G1 X126.242 Y118.566 E.16509
G2 X127.227 Y117.27 I-24.265 J-19.466 E.05236
M204 S10000
G1 X132.187 Y119.093 F42000
G1 F5895.652
M204 S6000
G2 X133.091 Y117.739 I-27.791 J-19.518 E.05236
G1 X129.392 Y114.04 E.16822
G2 X131.75 Y109.657 I-38.995 J-23.815 E.16011
G1 X139.957 Y101.451 E.3732
G1 X139.932 Y101.552 E.00335
G1 X135.584 Y97.205 E.1977
G3 X135.389 Y98.342 I-23.402 J-3.428 E.03713
G1 X150.25 Y83.482 E.67579
G1 X150.25 Y81.166 E.07447
G1 X148.034 Y78.95 E.10076
G1 X147.105 Y78.95 E.02986
G1 X136.146 Y89.909 E.49837
G1 X136.146 Y90.091 E.00583
G1 X147.105 Y101.05 E.49837
G1 X148.034 Y101.05 E.02986
G1 X150.25 Y98.834 E.10076
G1 X150.25 Y96.518 E.07447
G1 X135.389 Y81.658 E.67579
G3 X135.583 Y82.797 I-24.199 J4.688 E.03717
G1 X139.93 Y78.45 E.19771
G1 X139.955 Y78.547 E.00323
G1 X131.75 Y70.343 E.37311
G2 X129.392 Y65.96 I-41.346 J19.429 E.16011
G1 X133.093 Y62.259 E.16831
G2 X129.87 Y57.806 I-51.726 J34.036 E.17682
G1 X126.242 Y61.434 E.16498
G2 X122.63 Y57.37 I-42.364 J34.011 E.17491
G1 X126.239 Y53.761 E.16409
G2 X122.195 Y50.129 I-46.008 J47.161 E.17484
G1 X118.566 Y53.758 E.16501
G2 X117.27 Y52.773 I-19.444 J24.235 E.05236
M204 S10000
G1 X105.933 Y41.296 F42000
G1 F5895.652
M204 S6000
G1 X107.474 Y41.822 E.05236
G1 X103.443 Y45.854 E.18333
G3 X104.992 Y46.353 I-9.633 J32.539 E.05236
; WIPE_START
G1 X103.443 Y45.854 E-.61872
G1 X103.705 Y45.591 E-.14128
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X96.152 Y44.497 Z1.6 F42000
G1 X74.068 Y41.298 Z1.6
G1 Z1.2
G1 E.8 F1800
G1 F5895.652
M204 S6000
G2 X72.526 Y41.823 I8.489 J27.481 E.05237
G1 X76.557 Y45.854 E.18332
G2 X75.008 Y46.353 I9.634 J32.542 E.05236
M204 S10000
G1 X70.98 Y47.952 F42000
G1 F5895.652
M204 S6000
G1 X67.158 Y44.13 E.17384
G2 X66.406 Y44.51 I4.833 J10.483 E.0271
G1 X44.506 Y66.41 E.99593
G2 X44.127 Y67.154 I16.35 J8.806 E.02686
G1 X47.953 Y70.98 E.17399
M204 S10000
G1 X41.294 Y74.067 F42000
G1 F5895.652
M204 S6000
G3 X41.824 Y72.527 I30.275 J9.542 E.05236
G1 X45.854 Y76.557 E.18327
G3 X46.353 Y75.008 I32.531 J9.63 E.05236
; WIPE_START
G1 X45.854 Y76.557 E-.61873
G1 X45.591 Y76.295 E-.14127
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X38.388 Y78.819 Z1.6 F42000
G1 X38.014 Y78.95 Z1.6
G1 Z1.2
G1 E.8 F1800
G1 F5895.652
M204 S6000
G1 X39.642 Y78.95 E.05236
G1 X29.75 Y88.842 E.44984
G1 X29.75 Y91.158 E.07447
G1 X39.642 Y101.05 E.44984
G1 X38.014 Y101.05 E.05236
; WIPE_START
G1 X39.642 Y101.05 E-.61876
G1 X39.379 Y100.787 E-.14124
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X42.717 Y93.923 Z1.6 F42000
G1 X62.73 Y52.773 Z1.6
G1 Z1.2
G1 E.8 F1800
G1 F5895.652
M204 S6000
G2 X61.434 Y53.758 I18.173 J25.254 E.05236
G1 X57.804 Y50.128 E.16507
G2 X53.764 Y53.764 I32.399 J40.069 E.17486
G1 X57.37 Y57.37 E.16399
G2 X53.758 Y61.434 I38.743 J38.067 E.17491
G1 X50.129 Y57.805 E.16502
G2 X46.91 Y62.262 I40.562 J32.694 E.17687
G1 X50.609 Y65.96 E.16821
G2 X48.25 Y70.343 I38.986 J23.81 E.16011
G1 X40.043 Y78.549 E.3732
G1 X40.068 Y78.448 E.00335
G1 X44.416 Y82.795 E.1977
G3 X44.611 Y81.658 I23.839 J3.503 E.03713
G1 X29.75 Y96.518 E.6758
G1 X29.75 Y98.834 E.07447
G1 X31.966 Y101.05 E.10076
G1 X32.895 Y101.05 E.02986
G1 X43.854 Y90.091 E.49837
G1 X43.854 Y89.909 E.00583
G1 X32.895 Y78.95 E.49837
G1 X31.966 Y78.95 E.02986
G1 X29.75 Y81.166 E.10076
G1 X29.75 Y83.482 E.07447
G1 X44.611 Y98.342 E.67579
G3 X44.416 Y97.205 I23.57 J-4.628 E.03713
G1 X40.068 Y101.552 E.19771
G1 X40.043 Y101.451 E.00337
G1 X48.25 Y109.657 E.37322
G2 X50.608 Y114.04 I41.353 J-19.432 E.16011
G1 X46.909 Y117.739 E.16823
G2 X50.13 Y122.194 I48.91 J-31.961 E.17685
G1 X53.758 Y118.566 E.16499
G2 X57.37 Y122.63 I42.347 J-33.997 E.17491
G1 X53.763 Y126.237 E.16402
G2 X57.805 Y129.871 I43.035 J-43.804 E.17484
G1 X61.434 Y126.242 E.16502
G2 X62.729 Y127.228 I20.603 J-25.72 E.05236
; WIPE_START
G1 X61.434 Y126.242 E-.61872
G1 X61.171 Y126.505 E-.14128
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X68.704 Y127.731 Z1.6 F42000
G1 X104.988 Y133.637 Z1.6
M73 P51 R12
G1 Z1.2
G1 E.8 F1800
G1 F5895.652
M204 S6000
G3 X103.442 Y134.145 I-7.922 J-21.472 E.05236
G1 X107.467 Y138.171 E.18308
G3 X105.93 Y138.706 I-7.968 J-20.438 E.05237
M204 S10000
G1 X109.02 Y132.048 F42000
G1 F5895.652
M204 S6000
G1 X112.843 Y135.87 E.17385
G2 X113.594 Y135.49 I-4.977 J-10.753 E.02709
G1 X135.492 Y113.592 E.99584
G2 X135.873 Y112.846 I-15.363 J-8.325 E.02694
G1 X132.048 Y109.02 E.17399
M204 S10000
G1 X133.647 Y104.992 F42000
G1 F5895.652
M204 S6000
G2 X134.145 Y103.442 I-32.046 J-11.157 E.05236
G1 X138.176 Y107.472 E.18329
G2 X138.706 Y105.933 I-29.108 J-10.873 E.05236
; WIPE_START
G1 X138.176 Y107.472 E-.61871
G1 X137.913 Y107.209 E-.14129
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X141.986 Y101.05 Z1.6 F42000
G1 Z1.2
G1 E.8 F1800
G1 F5895.652
M204 S6000
G1 X140.358 Y101.05 E.05236
G1 X150.25 Y91.158 E.44984
G1 X150.25 Y88.842 E.07447
G1 X140.358 Y78.95 E.44984
G1 X141.986 Y78.95 E.05236
; WIPE_START
G1 X140.358 Y78.95 E-.61876
G1 X140.621 Y79.213 E-.14124
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X138.707 Y74.067 Z1.6 F42000
G1 Z1.2
G1 E.8 F1800
G1 F5895.652
M204 S6000
G2 X138.176 Y72.528 I-32.314 J10.281 E.05236
G1 X134.145 Y76.558 E.1833
G2 X133.637 Y75.012 I-21.986 J6.377 E.05236
M204 S10000
G1 X132.048 Y70.98 F42000
G1 F5895.652
M204 S6000
G1 X135.872 Y67.155 E.17394
G1 X135.499 Y66.415 E.02667
G1 X113.599 Y44.516 E.9959
G1 X112.845 Y44.127 E.02728
G1 X109.02 Y47.952 E.17395
; WIPE_START
G1 X110.434 Y46.538 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X102.804 Y46.734 Z1.6 F42000
G1 X60.906 Y47.81 Z1.6
G1 Z1.2
G1 E.8 F1800
G1 F5895.652
M204 S6000
G3 X62.264 Y46.912 I32.609 J47.83 E.05236
G1 X65.96 Y50.608 E.16811
G3 X70.343 Y48.25 I23.815 J38.997 E.16011
G1 X78.536 Y40.057 E.37259
G1 X78.454 Y40.075 E.00268
G1 X82.797 Y44.418 E.1975
G2 X81.644 Y44.624 I2.327 J16.312 E.03768
G1 X87.452 Y38.816 E.26413
G2 X85.053 Y38.997 I3.943 J68.236 E.07739
G1 X89.908 Y43.852 E.22081
G1 X90.092 Y43.852 E.00592
G1 X94.952 Y38.992 E.22101
G2 X92.551 Y38.819 I-7.719 J90.267 E.07743
G1 X98.342 Y44.611 E.26339
G2 X97.205 Y44.416 I-4.641 J23.646 E.03713
G1 X101.544 Y40.076 E.19734
G1 X101.467 Y40.059 E.00255
G1 X109.657 Y48.25 E.37249
G3 X114.04 Y50.609 I-19.435 J41.357 E.16011
G1 X117.738 Y46.91 E.16821
G3 X119.093 Y47.812 I-16.643 J26.447 E.05236
; CHANGE_LAYER
; Z_HEIGHT: 1.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F5895.652
M73 P52 R12
G1 X117.738 Y46.91 E-.61872
G1 X117.476 Y47.173 E-.14128
; WIPE_END
G1 E-.03999 F1800
; layer num/total_layer_count: 7/20
; update layer progress
M73 L7
M991 S0 P6 ;notify layer change
; OBJECT_ID: 15
M204 S10000
G17
G3 Z1.6 I-1.217 J-.023 P1  F42000
G1 X115.938 Y127.749 Z1.6
G1 Z1.4
G1 E.8 F1800
; FEATURE: Inner wall
G1 F5895.652
M204 S6000
G1 X114.943 Y128.409 E.0384
G3 X89.4 Y44.202 I-24.951 J-38.409 E5.45645
G1 X89.935 Y44.198 E.0172
G3 X115.984 Y127.713 I.057 J45.802 E3.74008
M204 S250
G1 X115.62 Y127.49 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6364.704
M204 S5000
G1 X114.729 Y128.08 E.03183
G3 X89.405 Y44.594 I-24.738 J-38.08 E5.0111
G1 X89.936 Y44.59 E.01579
G3 X115.718 Y127.419 I.056 J45.41 E3.43634
G1 X115.669 Y127.455 E.0018
; WIPE_START
M204 S6000
G1 X114.729 Y128.08 E-.42881
G1 X113.994 Y128.548 E-.33119
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X106.825 Y125.931 Z1.8 F42000
G1 X39.628 Y101.398 Z1.8
G1 Z1.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F5895.652
M204 S6000
G1 X29.402 Y101.398 E.32883
G1 X29.402 Y78.602 E.73303
G1 X39.671 Y78.602 E.33022
G3 X91.125 Y38.414 I50.335 J11.413 E2.27294
G3 X140.328 Y78.602 I-1.141 J51.611 E2.20047
G1 X150.598 Y78.602 E.33025
G1 X150.598 Y101.398 E.73303
G1 X140.329 Y101.398 E.33022
G3 X39.675 Y101.414 I-50.329 J-11.407 E4.473
M204 S250
G1 X39.363 Y101.79 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6364.704
M204 S5000
G1 X29.01 Y101.79 E.30838
G1 X29.01 Y78.21 E.70237
G1 X39.363 Y78.21 E.30838
G3 X91.133 Y38.022 I50.639 J11.795 E2.11204
G3 X140.637 Y78.21 I-1.147 J51.995 E2.04442
G1 X150.99 Y78.21 E.30839
G1 X150.99 Y101.79 E.70237
G1 X140.637 Y101.79 E.30838
G3 X39.377 Y101.848 I-50.637 J-11.794 E4.15472
; WIPE_START
M204 S6000
G1 X37.377 Y101.837 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G17
G3 Z1.8 I1.217 J0 P1  F42000
;===================== date: 20250206 =====================

; don't support timelapse gcode in spiral_mode and by object sequence for I3 structure printer
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
G92 E0
G1 Z1.8
G1 X0 Y90 F18000 ; move to safe pos
G1 X-13.0 F3000 ; move to safe pos
M400
M1004 S5 P1  ; external shutter
M400 P300
M971 S11 C11 O0
G92 E0
G1 X0 F18000
M623

; SKIPTYPE: head_wrap_detect
M622.1 S1
M1002 judge_flag g39_3rd_layer_detect_flag
M622 J1
    ; enable nozzle clog detect at 3rd layer
    


    M622.1 S1
    M1002 judge_flag g39_detection_flag
    M622 J1
      
        M622.1 S0
        M1002 judge_flag g39_mass_exceed_flag
        M622 J1
        
            G392 S0
            M400
            G90
            M83
            M204 S5000
            G0 Z1.8 F4000
            G39.3 S1
            G0 Z1.8 F4000
            G392 S0
          
        M623
    
    M623
M623
; SKIPPABLE_END




G1 X38.014 Y101.05 F42000
G1 Z1.4
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5895.652
M204 S6000
G1 X39.642 Y101.05 E.05236
G1 X29.75 Y91.158 E.44984
G1 X29.75 Y88.842 E.07447
G1 X39.642 Y78.95 E.44984
G1 X38.014 Y78.95 E.05236
; WIPE_START
G1 X39.642 Y78.95 E-.61876
G1 X39.379 Y79.213 E-.14124
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X45.915 Y75.272 Z1.8 F42000
G1 X46.353 Y75.008 Z1.8
G1 Z1.4
G1 E.8 F1800
G1 F5895.652
M204 S6000
G2 X45.854 Y76.557 I32.105 J11.204 E.05236
G1 X41.824 Y72.528 E.18325
G2 X41.294 Y74.067 I29.153 J10.889 E.05236
M204 S10000
G1 X47.954 Y70.982 F42000
G1 F5895.652
M204 S6000
G1 X44.127 Y67.154 E.17405
G3 X44.506 Y66.41 I16.652 J8.025 E.02686
G1 X66.41 Y44.507 E.99608
G3 X67.159 Y44.131 I5.456 J9.937 E.02696
G1 X70.98 Y47.952 E.17379
M204 S10000
G1 X75.008 Y46.353 F42000
G1 F5895.652
M204 S6000
G3 X76.557 Y45.854 I11.19 J32.062 E.05236
G1 X72.532 Y41.828 E.18307
G3 X74.071 Y41.296 I7.957 J20.539 E.05237
; WIPE_START
G1 X72.532 Y41.828 E-.61867
M73 P53 R12
G1 X72.795 Y42.091 E-.14133
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X80.361 Y43.093 Z1.8 F42000
G1 X104.992 Y46.353 Z1.8
G1 Z1.4
G1 E.8 F1800
G1 F5895.652
M204 S6000
G2 X103.443 Y45.854 I-11.191 J32.065 E.05236
G1 X107.474 Y41.822 E.18333
G1 X105.933 Y41.296 E.05236
M204 S10000
G1 X109.02 Y47.952 F42000
G1 F5895.652
M204 S6000
G1 X112.845 Y44.127 E.17395
G1 X113.599 Y44.516 E.02728
G1 X135.499 Y66.415 E.9959
G1 X135.872 Y67.155 E.02667
G1 X132.048 Y70.98 E.17394
M204 S10000
G1 X133.647 Y75.008 F42000
G1 F5895.652
M204 S6000
G3 X134.145 Y76.558 I-32.036 J11.154 E.05236
G1 X138.176 Y72.528 E.1833
G3 X138.707 Y74.067 I-31.86 J11.847 E.05236
; WIPE_START
G1 X138.176 Y72.528 E-.61872
G1 X137.913 Y72.791 E-.14128
; WIPE_END
G1 E-.03999 F1800
M204 S10000
G1 X141.986 Y78.95 Z1.8 F42000
G1 Z1.4
G1 E.8 F1800
G1 F5895.652
M204 S6000
G1 X140.358 Y78.95 E.05236
G1 X150.25 Y88.842 E.44984
G1 X150.25 Y91.158 E.07447
G1 X140.358 Y101.05 E.44984
G1 X141.986 Y101.05 E.05236
; WIPE_START
G1 X140.358 Y101.05 E-.61876
G1 X140.621 Y100.787 E-.14124
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X138.706 Y105.933 Z1.8 F42000
G1 Z1.4
G1 E.8 F1800
G1 F5895.652
M204 S6000
G3 X138.176 Y107.472 I-29.632 J-9.332 E.05236
G1 X134.146 Y103.442 E.18328
G3 X133.647 Y104.992 I-32.74 J-9.678 E.05236
M204 S10000
G1 X132.047 Y109.019 F42000
G1 F5895.652
M204 S6000
G1 X135.873 Y112.845 E.17399
G3 X135.492 Y113.592 I-15.227 J-7.31 E.02695
G1 X113.594 Y135.49 E.99584
G3 X112.843 Y135.87 I-5.711 J-10.341 E.02709
G1 X109.02 Y132.048 E.17385
M204 S10000
G1 X105.929 Y138.703 F42000
G1 F5895.652
M204 S6000
G2 X107.469 Y138.173 I-6.374 J-21.005 E.05236
G1 X103.442 Y134.146 E.18313
G2 X104.992 Y133.647 I-8.737 J-29.822 E.05236
; WIPE_START
G1 X103.442 Y134.146 E-.61872
G1 X103.705 Y134.408 E-.14128
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X109.874 Y129.914 Z1.8 F42000
G1 X127.228 Y117.271 Z1.8
G1 Z1.4
G1 E.8 F1800
G1 F5895.652
M204 S6000
G3 X126.242 Y118.566 I-26.587 J-19.214 E.05236
G1 X129.872 Y122.197 E.16509
G3 X126.236 Y126.236 I-47.868 J-39.427 E.17483
G1 X122.63 Y122.63 E.16399
G3 X118.568 Y126.243 I-38.577 J-39.29 E.17491
G1 X122.196 Y129.872 E.165
G3 X117.736 Y133.088 I-37.285 J-47.002 E.17687
G1 X114.041 Y129.393 E.16803
G3 X109.657 Y131.75 I-24.101 J-39.563 E.16013
G1 X101.47 Y139.938 E.37234
G1 X101.541 Y139.921 E.00236
G1 X97.203 Y135.582 E.1973
G2 X98.342 Y135.389 I-3.451 J-23.828 E.03717
G1 X92.548 Y141.184 E.26351
G2 X94.947 Y141.003 I-3.861 J-67.247 E.07738
G1 X90.091 Y136.146 E.22086
G1 X89.909 Y136.146 E.00583
G1 X85.05 Y141.005 E.22097
G2 X87.449 Y141.181 I5.991 J-65.358 E.07736
G1 X81.657 Y135.389 E.26343
G1 X82.805 Y135.575 E.03741
G1 X78.454 Y139.926 E.19789
G1 X78.537 Y139.945 E.00275
G1 X70.343 Y131.75 E.37265
G3 X65.96 Y129.392 I19.433 J-41.354 E.16011
G1 X62.264 Y133.088 E.16811
G3 X60.907 Y132.188 I15.17 J-24.347 E.05236
M204 S10000
G1 X62.73 Y127.227 F42000
G1 F5895.652
M204 S6000
G3 X61.434 Y126.242 I18.154 J-25.229 E.05236
G1 X57.805 Y129.871 E.16502
G3 X53.761 Y126.239 I39.839 J-48.42 E.17484
G1 X57.37 Y122.63 E.16409
G3 X53.757 Y118.568 I39.27 J-38.559 E.17491
G1 X50.13 Y122.194 E.16494
G3 X46.909 Y117.74 I46.05 J-36.687 E.17684
G1 X50.608 Y114.04 E.16826
G3 X48.25 Y109.657 I38.999 J-23.817 E.16011
G1 X40.043 Y101.451 E.37322
G1 X40.068 Y101.552 E.00337
G1 X44.418 Y97.203 E.1978
G2 X44.612 Y98.344 I22.421 J-3.24 E.03724
G1 X29.75 Y83.482 E.67587
G1 X29.75 Y81.166 E.07447
G1 X31.966 Y78.95 E.10076
G1 X32.895 Y78.95 E.02986
G1 X43.854 Y89.909 E.49837
G1 X43.854 Y90.091 E.00583
G1 X32.895 Y101.05 E.49837
G1 X31.966 Y101.05 E.02986
G1 X29.75 Y98.834 E.10076
G1 X29.75 Y96.518 E.07447
G1 X44.612 Y81.656 E.67587
G2 X44.418 Y82.797 I22.214 J4.38 E.03724
G1 X40.068 Y78.448 E.19779
G1 X40.043 Y78.549 E.00335
G1 X48.247 Y70.345 E.37307
G3 X50.609 Y65.96 I41.785 J19.675 E.16023
G1 X46.909 Y62.261 E.16822
G3 X50.129 Y57.805 I43.863 J28.3 E.17687
G1 X53.758 Y61.434 E.16502
G3 X57.37 Y57.37 I42.367 J34.014 E.17491
G1 X53.764 Y53.764 E.16399
G3 X57.804 Y50.128 I36.465 J36.462 E.17486
G1 X61.434 Y53.758 E.16507
G3 X62.73 Y52.772 I19.945 J24.878 E.05236
; WIPE_START
G1 X61.434 Y53.758 E-.61871
G1 X61.171 Y53.495 E-.14129
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X68.803 Y53.396 Z1.8 F42000
G1 X117.271 Y52.772 Z1.8
G1 Z1.4
G1 E.8 F1800
G1 F5895.652
M204 S6000
G3 X118.566 Y53.758 I-19.203 J26.571 E.05236
G1 X122.195 Y50.129 E.16502
G3 X126.239 Y53.761 I-39.85 J48.432 E.17484
G1 X122.63 Y57.37 E.16409
G3 X126.242 Y61.434 I-38.756 J38.079 E.17491
G1 X129.87 Y57.806 E.16498
G3 X133.093 Y62.259 I-48.497 J38.485 E.17682
G1 X129.392 Y65.96 E.16831
G3 X131.75 Y70.343 I-38.988 J23.811 E.16011
G1 X139.955 Y78.547 E.37311
G1 X139.93 Y78.45 E.00323
G1 X135.582 Y82.797 E.19771
G2 X135.389 Y81.658 I-23.827 J3.45 E.03717
G1 X150.25 Y96.518 E.67579
G1 X150.25 Y98.834 E.07447
G1 X148.034 Y101.05 E.10076
G1 X147.105 Y101.05 E.02986
G1 X136.146 Y90.091 E.49837
G1 X136.146 Y89.909 E.00583
G1 X147.105 Y78.95 E.49837
G1 X148.034 Y78.95 E.02986
G1 X150.25 Y81.166 E.10076
G1 X150.25 Y83.482 E.07447
G1 X135.389 Y98.342 E.67579
G2 X135.584 Y97.205 I-23.902 J-4.685 E.03713
G1 X139.932 Y101.552 E.1977
G1 X139.957 Y101.451 E.00335
G1 X131.75 Y109.657 E.3732
G3 X129.393 Y114.041 I-41.931 J-19.723 E.16012
G1 X133.09 Y117.738 E.16813
G3 X132.188 Y119.093 I-28.863 J-18.244 E.05236
; WIPE_START
G1 X133.09 Y117.738 E-.61872
G1 X132.827 Y117.475 E-.14129
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X125.649 Y120.069 Z1.8 F42000
G1 X74.067 Y138.704 Z1.8
G1 Z1.4
G1 E.8 F1800
G1 F5895.652
M204 S6000
G1 X72.526 Y138.178 E.05236
G1 X76.558 Y134.146 E.18336
G3 X75.008 Y133.647 I9.692 J-32.786 E.05236
M204 S10000
G1 X70.981 Y132.047 F42000
G1 F5895.652
M204 S6000
G1 X67.155 Y135.873 E.17396
G1 X66.401 Y135.484 E.02729
G1 X44.501 Y113.585 E.9959
G1 X44.128 Y112.845 E.02667
G1 X47.952 Y109.02 E.17394
M204 S10000
G1 X41.293 Y105.934 F42000
G1 F5895.652
M204 S6000
G2 X41.823 Y107.473 I57.498 J-18.921 E.05236
G1 X45.854 Y103.443 E.18331
G2 X46.353 Y104.992 I32.512 J-9.625 E.05236
; WIPE_START
G1 X45.854 Y103.443 E-.61873
G1 X45.591 Y103.705 E-.14127
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X51.666 Y99.086 Z1.8 F42000
G1 X119.094 Y47.812 Z1.8
G1 Z1.4
G1 E.8 F1800
G1 F5895.652
M204 S6000
G2 X117.738 Y46.91 I-17.914 J25.44 E.05236
G1 X114.04 Y50.608 E.1682
G2 X109.657 Y48.25 I-23.82 J39.004 E.16011
G1 X101.467 Y40.059 E.37249
G1 X101.544 Y40.076 E.00255
G1 X97.205 Y44.416 E.19734
G3 X98.342 Y44.611 I-3.411 J23.304 E.03713
G1 X92.551 Y38.819 E.26339
G3 X94.952 Y38.992 I-5.145 J87.955 E.07743
G1 X90.092 Y43.852 E.221
G1 X89.908 Y43.852 E.00592
G1 X85.053 Y38.997 E.22081
G3 X87.452 Y38.816 I6.342 J68.045 E.07739
G1 X81.657 Y44.612 E.26356
G3 X82.797 Y44.418 I4.49 J22.946 E.03721
G1 X78.459 Y40.079 E.1973
G1 X78.53 Y40.062 E.00236
G1 X70.343 Y48.25 E.37234
G2 X65.96 Y50.608 I19.433 J41.355 E.16011
G1 X62.263 Y46.911 E.16813
G2 X60.906 Y47.811 I14.048 J22.667 E.05236
; CHANGE_LAYER
; Z_HEIGHT: 1.6
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F5895.652
G1 X62.263 Y46.911 E-.61871
G1 X62.526 Y47.174 E-.1413
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 8/20
; update layer progress
M73 L8
M991 S0 P7 ;notify layer change
M106 S140.25
; OBJECT_ID: 15
M204 S10000
G17
G3 Z1.8 I-1.015 J.671 P1  F42000
G1 X115.832 Y127.822 Z1.8
G1 Z1.6
G1 E.8 F1800
; FEATURE: Inner wall
G1 F5895.652
M204 S6000
G1 X114.098 Y128.944 E.06641
G3 X89.4 Y44.202 I-24.107 J-38.944 E5.42431
G1 X89.925 Y44.198 E.01688
G3 X115.878 Y127.784 I.066 J45.802 E3.74447
M204 S250
G1 X115.637 Y127.48 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6364.704
M204 S5000
G1 X115.615 Y127.489 E.00071
G3 X89.405 Y44.594 I-25.624 J-37.489 E5.04283
G1 X89.926 Y44.59 E.0155
G3 X116.527 Y126.849 I.065 J45.409 E3.40708
G1 X115.686 Y127.445 E.03071
; WIPE_START
M204 S6000
G1 X115.615 Y127.489 E-.03171
G1 X114.012 Y128.538 E-.72829
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X106.842 Y125.922 Z2 F42000
G1 X39.628 Y101.398 Z2
G1 Z1.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F5895.652
M204 S6000
G1 X29.402 Y101.398 E.32884
G1 X29.402 Y78.602 E.73303
G1 X39.671 Y78.602 E.33022
G3 X91.125 Y38.414 I50.336 J11.414 E2.27293
G3 X140.328 Y78.602 I-1.141 J51.611 E2.20047
G1 X150.598 Y78.602 E.33025
G1 X150.598 Y101.398 E.73303
G1 X140.329 Y101.398 E.33022
G3 X39.675 Y101.414 I-50.328 J-11.407 E4.473
M204 S250
G1 X39.363 Y101.79 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6364.704
M204 S5000
G1 X29.01 Y101.79 E.30839
G1 X29.01 Y78.21 E.70237
G1 X39.363 Y78.21 E.30838
G3 X91.133 Y38.022 I50.64 J11.796 E2.11204
G3 X140.637 Y78.21 I-1.146 J51.995 E2.04442
G1 X150.99 Y78.21 E.30839
G1 X150.99 Y101.79 E.70237
G1 X140.637 Y101.79 E.30838
G3 X39.377 Y101.848 I-50.637 J-11.794 E4.15472
; WIPE_START
M204 S6000
G1 X37.377 Y101.837 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G17
G3 Z2 I1.217 J0 P1  F42000
;===================== date: 20250206 =====================

; don't support timelapse gcode in spiral_mode and by object sequence for I3 structure printer
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
G92 E0
G1 Z2
G1 X0 Y90 F18000 ; move to safe pos
M73 P54 R12
G1 X-13.0 F3000 ; move to safe pos
M400
M1004 S5 P1  ; external shutter
M400 P300
M971 S11 C11 O0
G92 E0
G1 X0 F18000
M623

; SKIPTYPE: head_wrap_detect
M622.1 S1
M1002 judge_flag g39_3rd_layer_detect_flag
M622 J1
    ; enable nozzle clog detect at 3rd layer
    


    M622.1 S1
    M1002 judge_flag g39_detection_flag
    M622 J1
      
        M622.1 S0
        M1002 judge_flag g39_mass_exceed_flag
        M622 J1
        
            G392 S0
            M400
            G90
            M83
            M204 S5000
            G0 Z2 F4000
            G39.3 S1
            G0 Z2 F4000
            G392 S0
          
        M623
    
    M623
M623
; SKIPPABLE_END




G1 X46.353 Y104.992 F42000
G1 Z1.6
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5895.652
M204 S6000
G3 X45.854 Y103.443 I32.061 J-11.19 E.05236
G1 X41.824 Y107.472 E.18325
G3 X41.292 Y105.933 I32.839 J-12.202 E.05236
M204 S10000
G1 X47.953 Y109.02 F42000
G1 F5895.652
M204 S6000
G1 X44.128 Y112.845 E.17395
G1 X44.501 Y113.585 E.02667
G1 X66.412 Y135.496 E.99642
G2 X67.158 Y135.87 I5.52 J-10.084 E.02684
G1 X70.98 Y132.048 E.17381
M204 S10000
G1 X75.008 Y133.647 F42000
G1 F5895.652
M204 S6000
G2 X76.557 Y134.146 I11.178 J-32.027 E.05236
G1 X72.531 Y138.172 E.18309
G2 X74.07 Y138.706 I9.515 J-24.922 E.05236
; WIPE_START
G1 X72.531 Y138.172 E-.61869
G1 X72.794 Y137.909 E-.14131
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X67.48 Y132.431 Z2 F42000
G1 X52.773 Y117.27 Z2
G1 Z1.6
G1 E.8 F1800
G1 F5895.652
M204 S6000
G2 X53.758 Y118.566 I25.239 J-18.161 E.05236
G1 X50.129 Y122.195 E.16503
G2 X53.762 Y126.238 I40.781 J-33.003 E.17486
G1 X57.37 Y122.63 E.16404
G2 X61.434 Y126.242 I36.64 J-37.145 E.17492
G1 X57.806 Y129.87 E.165
G2 X62.268 Y133.084 I30.595 J-37.775 E.17692
G1 X65.96 Y129.392 E.16791
G2 X70.343 Y131.75 I23.813 J-38.992 E.16011
G1 X78.535 Y139.943 E.37258
G1 X78.455 Y139.925 E.00266
G1 X82.795 Y135.584 E.19739
G3 X81.658 Y135.389 I3.542 J-24.067 E.03713
G1 X87.449 Y141.181 E.26339
G3 X85.048 Y141.008 I4.972 J-85.462 E.07742
G1 X89.909 Y136.146 E.22106
G1 X90.091 Y136.146 E.00583
G1 X94.948 Y141.004 E.2209
G3 X92.548 Y141.184 I-6.454 J-70.036 E.07741
G1 X98.342 Y135.389 E.2635
G3 X97.203 Y135.583 I-4.722 J-24.394 E.03717
G1 X101.546 Y139.925 E.19749
G1 X101.464 Y139.943 E.00268
G1 X109.657 Y131.75 E.37259
G2 X114.04 Y129.392 I-19.431 J-41.35 E.16011
G1 X117.737 Y133.089 E.16813
G2 X119.094 Y132.19 I-14.398 J-23.224 E.05236
M204 S10000
G1 X117.27 Y127.227 F42000
G1 F5895.652
M204 S6000
G2 X118.568 Y126.243 I-19.863 J-27.537 E.05236
G1 X122.196 Y129.872 E.16501
G2 X126.236 Y126.236 I-32.425 J-40.099 E.17486
G1 X122.63 Y122.63 E.16399
G2 X126.242 Y118.566 I-37.146 J-36.64 E.17492
G1 X129.871 Y122.195 E.16504
G2 X133.091 Y117.739 I-39.876 J-32.202 E.17687
G1 X129.393 Y114.041 E.16815
G2 X131.75 Y109.657 I-39.579 J-24.109 E.16012
G1 X139.957 Y101.451 E.3732
G1 X139.932 Y101.552 E.00335
G1 X135.584 Y97.205 E.1977
G3 X135.389 Y98.342 I-23.88 J-3.51 E.03713
G1 X150.25 Y83.482 E.67579
G1 X150.25 Y81.166 E.07447
G1 X148.034 Y78.95 E.10076
G1 X147.105 Y78.95 E.02986
G1 X136.146 Y89.909 E.49837
G1 X136.146 Y90.091 E.00583
G1 X147.105 Y101.05 E.49837
G1 X148.034 Y101.05 E.02986
G1 X150.25 Y98.834 E.10076
G1 X150.25 Y96.518 E.07447
G1 X135.389 Y81.658 E.67579
G3 X135.583 Y82.797 I-24.373 J4.719 E.03717
G1 X139.93 Y78.45 E.19771
G1 X139.955 Y78.547 E.00323
G1 X131.75 Y70.343 E.37311
G2 X129.392 Y65.96 I-41.341 J19.426 E.16011
G1 X133.091 Y62.261 E.16823
G2 X132.188 Y60.906 I-47.68 J30.787 E.05236
M204 S10000
G1 X127.228 Y62.73 F42000
G1 F5895.652
M204 S6000
M73 P55 R12
G2 X126.242 Y61.434 I-25.233 J18.158 E.05236
G1 X129.87 Y57.806 E.16498
G2 X126.239 Y53.761 I-60.336 J50.518 E.17482
G1 X122.63 Y57.37 E.16409
G2 X118.566 Y53.758 I-36.637 J37.142 E.17492
G1 X122.194 Y50.13 E.165
G2 X117.739 Y46.91 I-32.442 J40.192 E.17686
G1 X114.041 Y50.607 E.16814
G2 X109.657 Y48.25 I-24.109 J39.58 E.16012
G1 X101.467 Y40.059 E.37249
G1 X101.544 Y40.076 E.00255
G1 X97.205 Y44.416 E.19734
G3 X98.342 Y44.611 I-3.49 J23.765 E.03713
G1 X92.551 Y38.819 E.26339
G3 X94.95 Y38.995 I-3.584 J65.412 E.07736
G1 X90.092 Y43.852 E.2209
G1 X89.908 Y43.852 E.00592
G1 X85.052 Y38.996 E.22086
G3 X87.452 Y38.816 I6.987 J77.075 E.07742
G1 X81.657 Y44.612 E.26357
G3 X82.797 Y44.417 I4.586 J23.477 E.03721
G1 X78.456 Y40.076 E.19744
G1 X78.536 Y40.057 E.00265
G1 X70.343 Y48.25 E.3726
G2 X65.96 Y50.608 I19.43 J41.35 E.16011
G1 X62.264 Y46.912 E.1681
G2 X60.906 Y47.81 I32.862 J51.202 E.05236
M204 S10000
G1 X62.73 Y52.773 F42000
G1 F5895.652
M204 S6000
G2 X61.434 Y53.758 I18.159 J25.236 E.05236
G1 X57.804 Y50.128 E.16506
G2 X53.764 Y53.764 I32.391 J40.063 E.17486
G1 X57.37 Y57.37 E.16399
G2 X53.758 Y61.434 I37.153 J36.647 E.17492
G1 X50.129 Y57.805 E.16504
G2 X46.909 Y62.261 I40.649 J32.761 E.17687
G1 X50.607 Y65.959 E.16815
G2 X48.25 Y70.343 I39.576 J24.107 E.16012
G1 X40.043 Y78.549 E.3732
G1 X40.068 Y78.448 E.00335
G1 X44.418 Y82.797 E.19779
G3 X44.611 Y81.658 I23.827 J3.45 E.03717
G1 X29.75 Y96.518 E.67579
G1 X29.75 Y98.834 E.07447
G1 X31.966 Y101.05 E.10076
G1 X32.895 Y101.05 E.02986
G1 X43.854 Y90.091 E.49837
G1 X43.854 Y89.909 E.00583
G1 X32.895 Y78.95 E.49837
G1 X31.966 Y78.95 E.02986
G1 X29.75 Y81.166 E.10076
G1 X29.75 Y83.482 E.07447
G1 X44.612 Y98.344 E.67586
G3 X44.418 Y97.203 I22.337 J-4.399 E.03724
G1 X40.069 Y101.551 E.19773
G1 X40.045 Y101.452 E.00326
G1 X48.25 Y109.658 E.37314
G2 X50.608 Y114.04 I41.352 J-19.432 E.16011
G1 X46.909 Y117.739 E.16823
G2 X47.812 Y119.094 I45.454 J-29.329 E.05236
M204 S10000
G1 X38.014 Y78.95 F42000
G1 F5895.652
M204 S6000
G1 X39.642 Y78.95 E.05236
G1 X29.75 Y88.842 E.44984
G1 X29.75 Y91.158 E.07447
G1 X39.642 Y101.05 E.44984
G1 X38.014 Y101.05 E.05236
M204 S10000
G1 X41.294 Y74.067 F42000
G1 F5895.652
M204 S6000
G3 X41.824 Y72.528 I29.649 J9.338 E.05236
G1 X45.854 Y76.557 E.18325
G3 X46.353 Y75.008 I32.558 J9.639 E.05236
; WIPE_START
G1 X45.854 Y76.557 E-.61872
G1 X45.591 Y76.295 E-.14128
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X50.683 Y70.61 Z2 F42000
G1 X70.98 Y47.953 Z2
G1 Z1.6
G1 E.8 F1800
G1 F5895.652
M204 S6000
G1 X67.158 Y44.13 E.17384
G2 X66.406 Y44.51 I4.865 J10.542 E.02709
G1 X44.506 Y66.41 E.99592
G2 X44.127 Y67.154 I16.206 J8.737 E.02687
G1 X47.952 Y70.98 E.17399
; WIPE_START
G1 X46.538 Y69.566 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X51.863 Y64.098 Z2 F42000
G1 X74.07 Y41.294 Z2
G1 Z1.6
G1 E.8 F1800
G1 F5895.652
M204 S6000
G2 X72.533 Y41.829 I6.433 J20.981 E.05237
G1 X76.557 Y45.854 E.18304
G2 X75.008 Y46.353 I9.635 J32.544 E.05236
; WIPE_START
G1 X76.557 Y45.854 E-.61872
G1 X76.295 Y45.591 E-.14128
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X83.848 Y44.496 Z2 F42000
G1 X105.933 Y41.296 Z2
G1 Z1.6
G1 E.8 F1800
G1 F5895.652
M204 S6000
G1 X107.474 Y41.822 E.05236
G1 X103.443 Y45.854 E.18333
G3 X104.992 Y46.353 I-9.635 J32.546 E.05236
; WIPE_START
G1 X103.443 Y45.854 E-.61873
M73 P55 R11
G1 X103.705 Y45.591 E-.14127
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X109.39 Y50.684 Z2 F42000
G1 X132.047 Y70.98 Z2
G1 Z1.6
G1 E.8 F1800
G1 F5895.652
M204 S6000
G1 X135.872 Y67.155 E.17395
G1 X135.499 Y66.415 E.02667
G1 X113.599 Y44.516 E.9959
G1 X112.845 Y44.127 E.02728
G1 X109.02 Y47.952 E.17395
; WIPE_START
G1 X110.434 Y46.538 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X115.902 Y51.863 Z2 F42000
G1 X138.708 Y74.067 Z2
G1 Z1.6
G1 E.8 F1800
G1 F5895.652
M204 S6000
G2 X138.176 Y72.528 I-33.34 J10.653 E.05236
G1 X134.145 Y76.558 E.1833
G2 X133.636 Y75.012 I-21.871 J6.343 E.05236
M204 S10000
G1 X141.986 Y101.05 F42000
G1 F5895.652
M204 S6000
G1 X140.358 Y101.05 E.05236
G1 X150.25 Y91.158 E.44984
G1 X150.25 Y88.842 E.07447
G1 X140.358 Y78.95 E.44984
G1 X141.986 Y78.95 E.05236
M204 S10000
G1 X133.647 Y104.992 F42000
G1 F5895.652
M204 S6000
G2 X134.146 Y103.443 I-32.043 J-11.184 E.05236
G1 X138.177 Y107.473 E.1833
G2 X138.705 Y105.933 I-30.653 J-11.377 E.05236
; WIPE_START
G1 X138.177 Y107.473 E-.61872
G1 X137.914 Y107.21 E-.14128
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X132.126 Y112.186 Z2 F42000
G1 X109.02 Y132.048 Z2
G1 Z1.6
G1 E.8 F1800
G1 F5895.652
M204 S6000
G1 X112.846 Y135.874 E.174
G2 X113.594 Y135.49 I-6.954 J-14.469 E.02704
G1 X135.492 Y113.592 E.99584
G2 X135.873 Y112.846 I-15.328 J-8.307 E.02694
G1 X132.048 Y109.02 E.17399
; WIPE_START
G1 X133.462 Y110.434 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X127.546 Y115.257 Z2 F42000
G1 X104.992 Y133.647 Z2
G1 Z1.6
G1 E.8 F1800
G1 F5895.652
M204 S6000
G3 X103.443 Y134.146 I-11.186 J-32.05 E.05236
G1 X107.471 Y138.175 E.18321
G3 X105.931 Y138.703 I-7.9 J-20.551 E.05237
; CHANGE_LAYER
; Z_HEIGHT: 1.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F5895.652
G1 X107.471 Y138.175 E-.6187
G1 X107.208 Y137.912 E-.1413
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 9/20
; update layer progress
M73 L9
M991 S0 P8 ;notify layer change
M106 S142.8
; OBJECT_ID: 15
M204 S10000
G17
G3 Z2 I.924 J.791 P1  F42000
G1 X115.874 Y127.79 Z2
G1 Z1.8
G1 E.8 F1800
; FEATURE: Inner wall
G1 F5895.652
M204 S6000
G1 X115.442 Y128.077 E.01669
G3 X89.4 Y44.202 I-25.45 J-38.078 E5.47559
G1 X89.915 Y44.198 E.01656
G3 X116.266 Y127.512 I.076 J45.8 E3.72944
G1 X115.923 Y127.755 E.01351
M204 S250
G1 X115.653 Y127.467 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6364.704
M204 S5000
G1 X115.225 Y127.752 E.01532
G3 X89.405 Y44.594 I-25.234 J-37.753 E5.02885
G1 X89.916 Y44.59 E.0152
G3 X116.043 Y127.193 I.075 J45.41 E3.42506
G1 X115.702 Y127.432 E.0124
; WIPE_START
M204 S6000
G1 X115.225 Y127.752 E-.21829
G1 X114.303 Y128.359 E-.41966
G1 X114.029 Y128.528 E-.12205
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X106.859 Y125.913 Z2.2 F42000
G1 X39.628 Y101.398 Z2.2
G1 Z1.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F5895.652
M204 S6000
G1 X29.402 Y101.398 E.32883
G1 X29.402 Y78.602 E.73303
G1 X39.671 Y78.602 E.33022
G3 X91.125 Y38.414 I50.336 J11.415 E2.27292
G3 X140.328 Y78.602 I-1.133 J51.601 E2.20055
G1 X150.598 Y78.602 E.33025
G1 X150.598 Y101.398 E.73303
G1 X140.329 Y101.398 E.33022
G3 X39.675 Y101.414 I-50.329 J-11.407 E4.473
M204 S250
G1 X39.363 Y101.79 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6364.704
M204 S5000
G1 X29.01 Y101.79 E.30838
G1 X29.01 Y78.21 E.70237
G1 X39.363 Y78.21 E.30838
G3 X91.133 Y38.022 I50.641 J11.797 E2.11203
G3 X140.637 Y78.21 I-1.138 J51.984 E2.04449
G1 X150.99 Y78.21 E.30839
G1 X150.99 Y101.79 E.70237
G1 X140.637 Y101.79 E.30838
G3 X39.377 Y101.848 I-50.637 J-11.794 E4.15472
; WIPE_START
M204 S6000
G1 X37.377 Y101.837 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G17
G3 Z2.2 I1.217 J0 P1  F42000
;===================== date: 20250206 =====================

; don't support timelapse gcode in spiral_mode and by object sequence for I3 structure printer
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
G92 E0
G1 Z2.2
G1 X0 Y90 F18000 ; move to safe pos
G1 X-13.0 F3000 ; move to safe pos
M400
M1004 S5 P1  ; external shutter
M400 P300
M971 S11 C11 O0
G92 E0
G1 X0 F18000
M623

; SKIPTYPE: head_wrap_detect
M622.1 S1
M1002 judge_flag g39_3rd_layer_detect_flag
M622 J1
    ; enable nozzle clog detect at 3rd layer
    


    M622.1 S1
    M1002 judge_flag g39_detection_flag
    M622 J1
      
        M622.1 S0
        M1002 judge_flag g39_mass_exceed_flag
        M622 J1
        
            G392 S0
            M400
            G90
            M83
            M204 S5000
            G0 Z2.2 F4000
            G39.3 S1
            G0 Z2.2 F4000
            G392 S0
          
        M623
    
    M623
M623
; SKIPPABLE_END




G1 X38.014 Y101.05 F42000
G1 Z1.8
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5895.652
M204 S6000
G1 X39.642 Y101.05 E.05236
M73 P56 R11
G1 X29.75 Y91.158 E.44984
G1 X29.75 Y88.842 E.07447
G1 X39.642 Y78.95 E.44984
G1 X38.014 Y78.95 E.05236
; WIPE_START
G1 X39.642 Y78.95 E-.61876
G1 X39.379 Y79.213 E-.14124
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X45.915 Y75.272 Z2.2 F42000
G1 X46.353 Y75.008 Z2.2
G1 Z1.8
G1 E.8 F1800
G1 F5895.652
M204 S6000
G2 X45.854 Y76.557 I32.053 J11.187 E.05236
G1 X41.823 Y72.527 E.18328
G2 X41.295 Y74.067 I30.116 J11.203 E.05236
M204 S10000
G1 X47.954 Y70.982 F42000
G1 F5895.652
M204 S6000
G1 X44.128 Y67.155 E.174
G3 X44.504 Y66.413 I16.22 J7.748 E.02678
G1 X66.406 Y44.51 E.99602
G3 X67.158 Y44.13 I5.634 J10.195 E.0271
G1 X70.98 Y47.953 E.17385
M204 S10000
G1 X75.008 Y46.353 F42000
G1 F5895.652
M204 S6000
G3 X76.557 Y45.854 I11.168 J31.994 E.05236
G1 X72.532 Y41.828 E.18307
G3 X74.071 Y41.296 I7.959 J20.525 E.05237
M204 S10000
G1 X60.906 Y47.81 F42000
G1 F5895.652
M204 S6000
G3 X62.264 Y46.912 I28.242 J41.217 E.05236
G1 X65.96 Y50.608 E.1681
G3 X70.343 Y48.25 I23.817 J38.999 E.16011
G1 X78.53 Y40.062 E.37234
G1 X78.459 Y40.079 E.00236
G1 X82.797 Y44.418 E.1973
G2 X81.657 Y44.612 I3.307 J22.865 E.03722
G1 X87.452 Y38.816 E.26357
G2 X85.053 Y38.997 I3.946 J68.28 E.07739
G1 X89.908 Y43.852 E.22081
G1 X90.092 Y43.852 E.00592
G1 X94.952 Y38.993 E.22099
G2 X92.551 Y38.819 I-7.231 J83.215 E.07742
G1 X98.342 Y44.611 E.26339
G2 X97.205 Y44.416 I-4.615 J23.496 E.03713
G1 X101.544 Y40.076 E.19734
G1 X101.467 Y40.059 E.00255
G1 X109.657 Y48.25 E.37249
G3 X114.041 Y50.607 I-20.112 J42.656 E.16012
G1 X117.737 Y46.911 E.16808
G3 X122.195 Y50.129 I-27.483 J42.764 E.17688
G1 X118.566 Y53.758 E.16501
G3 X122.63 Y57.37 I-32.717 J40.907 E.17492
G1 X126.237 Y53.763 E.16402
G3 X129.871 Y57.805 I-46.945 J45.862 E.17483
G1 X126.242 Y61.434 E.16503
G3 X127.227 Y62.73 I-24.262 J19.464 E.05236
M204 S10000
G1 X132.187 Y60.906 F42000
G1 F5895.652
M204 S6000
G3 X133.092 Y62.26 I-59.97 J41.033 E.05236
G1 X129.392 Y65.96 E.16827
G3 X131.75 Y70.343 I-38.999 J23.817 E.16011
G1 X139.955 Y78.547 E.37311
G1 X139.93 Y78.45 E.00323
G1 X135.583 Y82.797 E.1977
G2 X135.389 Y81.658 I-26.128 J3.852 E.03716
G1 X150.25 Y96.518 E.67579
G1 X150.25 Y98.834 E.07447
G1 X148.034 Y101.05 E.10076
G1 X147.105 Y101.05 E.02986
G1 X136.142 Y90.086 E.49858
G1 X136.143 Y89.913 E.00558
G1 X147.105 Y78.95 E.49852
G1 X148.034 Y78.95 E.02986
G1 X150.25 Y81.166 E.10076
G1 X150.25 Y83.482 E.07447
G1 X135.389 Y98.342 E.67579
G2 X135.584 Y97.205 I-20.238 J-4.057 E.03713
G1 X139.932 Y101.552 E.1977
G1 X139.957 Y101.451 E.00335
G1 X131.75 Y109.657 E.3732
G3 X129.393 Y114.041 I-42.647 J-20.107 E.16012
G1 X133.091 Y117.739 E.16815
G3 X129.871 Y122.195 I-43.557 J-28.079 E.17687
G1 X126.242 Y118.566 E.16502
G3 X122.63 Y122.63 I-42.369 J-34.016 E.17491
G1 X126.237 Y126.237 E.16401
G3 X122.196 Y129.872 I-37.056 J-37.13 E.17486
G1 X118.567 Y126.243 E.16504
G3 X117.27 Y127.227 I-20.332 J-25.434 E.05236
M204 S10000
G1 X105.93 Y138.706 F42000
G1 F5895.652
M204 S6000
G2 X107.468 Y138.171 I-6.432 J-20.979 E.05237
G1 X103.442 Y134.146 E.18307
G2 X104.992 Y133.647 I-8.74 J-29.832 E.05236
; WIPE_START
G1 X103.442 Y134.146 E-.61872
G1 X103.705 Y134.408 E-.14128
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X96.151 Y135.503 Z2.2 F42000
G1 X74.067 Y138.704 Z2.2
G1 Z1.8
G1 E.8 F1800
G1 F5895.652
M204 S6000
G1 X72.526 Y138.178 E.05236
G1 X76.557 Y134.146 E.18333
G3 X75.008 Y133.647 I19.387 J-62.771 E.05236
M204 S10000
G1 X70.98 Y132.048 F42000
G1 F5895.652
M204 S6000
G1 X67.155 Y135.873 E.17395
G1 X66.401 Y135.484 E.02728
G1 X44.501 Y113.585 E.99592
G3 X44.127 Y112.845 I15.218 J-8.162 E.02665
G1 X47.953 Y109.02 E.17398
M204 S10000
G1 X41.292 Y105.933 F42000
G1 F5895.652
M204 S6000
G2 X41.825 Y107.471 I33.419 J-10.72 E.05236
G1 X45.854 Y103.443 E.18321
G2 X46.353 Y104.992 I32.525 J-9.628 E.05236
; WIPE_START
G1 X45.854 Y103.443 E-.61873
G1 X45.591 Y103.705 E-.14127
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X50.085 Y109.874 Z2.2 F42000
G1 X62.729 Y127.228 Z2.2
G1 Z1.8
G1 E.8 F1800
G1 F5895.652
M204 S6000
G3 X61.434 Y126.242 I19.033 J-26.354 E.05236
G1 X57.805 Y129.871 E.165
G3 X53.762 Y126.238 I39.11 J-47.595 E.17484
G1 X57.37 Y122.63 E.16405
G3 X53.757 Y118.567 I39.032 J-38.337 E.17491
M73 P57 R11
G1 X50.13 Y122.194 E.16495
G3 X46.909 Y117.739 I45.708 J-36.437 E.17684
G1 X50.608 Y114.04 E.16824
G3 X48.25 Y109.657 I38.996 J-23.815 E.16011
G1 X40.044 Y101.452 E.37317
G1 X40.069 Y101.551 E.0033
G1 X44.416 Y97.205 E.19766
G2 X44.611 Y98.342 I23.448 J-3.435 E.03713
G1 X29.75 Y83.482 E.67579
G1 X29.75 Y81.166 E.07447
G1 X31.966 Y78.95 E.10076
G1 X32.895 Y78.95 E.02986
G1 X43.854 Y89.909 E.49837
G1 X43.854 Y90.091 E.00583
G1 X32.895 Y101.05 E.49837
G1 X31.966 Y101.05 E.02986
G1 X29.75 Y98.834 E.10076
G1 X29.75 Y96.518 E.07447
G1 X44.611 Y81.658 E.67579
G2 X44.416 Y82.795 I23.49 J4.615 E.03713
G1 X40.068 Y78.448 E.1977
G1 X40.043 Y78.549 E.00335
G1 X48.247 Y70.345 E.37307
G3 X50.609 Y65.96 I42.224 J19.912 E.16023
G1 X46.91 Y62.262 E.1682
G3 X50.129 Y57.805 I43.734 J28.201 E.17687
G1 X53.758 Y61.434 E.16502
G3 X57.37 Y57.37 I42.364 J34.012 E.17491
G1 X53.762 Y53.762 E.16404
G3 X57.805 Y50.129 I36.748 J36.827 E.17486
G1 X61.434 Y53.758 E.16501
G3 X62.73 Y52.773 I19.468 J24.267 E.05236
; WIPE_START
G1 X61.434 Y53.758 E-.61871
G1 X61.171 Y53.495 E-.14129
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X68.704 Y52.267 Z2.2 F42000
G1 X104.992 Y46.353 Z2.2
G1 Z1.8
G1 E.8 F1800
G1 F5895.652
M204 S6000
G2 X103.443 Y45.854 I-11.187 J32.054 E.05236
G1 X107.472 Y41.824 E.18325
G2 X105.932 Y41.295 I-7.905 J20.495 E.05237
M204 S10000
G1 X109.02 Y47.952 F42000
G1 F5895.652
M204 S6000
G1 X112.843 Y44.13 E.17385
G1 X113.6 Y44.517 E.02736
G1 X135.499 Y66.415 E.99585
G1 X135.872 Y67.155 E.02667
G1 X132.047 Y70.98 E.17395
M204 S10000
G1 X133.647 Y75.008 F42000
G1 F5895.652
M204 S6000
G3 X134.146 Y76.557 I-32.044 J11.184 E.05236
G1 X138.176 Y72.527 E.18327
G3 X138.709 Y74.066 I-31.765 J11.853 E.05236
; WIPE_START
G1 X138.176 Y72.527 E-.61873
G1 X137.914 Y72.79 E-.14127
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X141.986 Y78.95 Z2.2 F42000
G1 Z1.8
G1 E.8 F1800
G1 F5895.652
M204 S6000
G1 X140.358 Y78.95 E.05236
G1 X150.25 Y88.842 E.44984
G1 X150.25 Y91.158 E.07447
G1 X140.358 Y101.05 E.44984
G1 X141.986 Y101.05 E.05236
; WIPE_START
G1 X140.358 Y101.05 E-.61876
G1 X140.621 Y100.787 E-.14124
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X138.706 Y105.933 Z2.2 F42000
G1 Z1.8
G1 E.8 F1800
G1 F5895.652
M204 S6000
G3 X138.176 Y107.472 I-29.635 J-9.333 E.05236
G1 X134.145 Y103.442 E.18329
G3 X133.647 Y104.992 I-32.514 J-9.597 E.05236
M204 S10000
G1 X132.048 Y109.02 F42000
G1 F5895.652
M204 S6000
G1 X135.873 Y112.846 E.17399
G3 X135.492 Y113.592 I-15.709 J-7.561 E.02694
G1 X113.594 Y135.49 E.99584
G3 X112.842 Y135.87 I-5.675 J-10.271 E.02709
G1 X109.02 Y132.047 E.17385
; WIPE_START
G1 X110.434 Y133.462 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X102.804 Y133.265 Z2.2 F42000
G1 X60.908 Y132.187 Z2.2
G1 Z1.8
G1 E.8 F1800
G1 F5895.652
M204 S6000
G2 X62.263 Y133.089 I16.587 J-23.447 E.05236
G1 X65.96 Y129.392 E.16815
G2 X70.343 Y131.75 I23.812 J-38.99 E.16011
G1 X78.537 Y139.945 E.37266
G1 X78.454 Y139.926 E.00275
G1 X82.805 Y135.574 E.1979
G1 X81.657 Y135.388 E.03741
G1 X87.449 Y141.181 E.26343
G3 X85.047 Y141.009 I6.484 J-107.29 E.07746
G1 X89.915 Y136.141 E.22138
G1 X90.087 Y136.143 E.00554
G1 X94.952 Y141.008 E.22124
G3 X92.548 Y141.184 I-7.457 J-85.404 E.07752
G1 X98.342 Y135.389 E.26351
G3 X97.203 Y135.583 I-4.995 J-25.961 E.03716
G1 X101.544 Y139.923 E.19739
G1 X101.466 Y139.942 E.00258
G1 X109.657 Y131.75 E.37253
G2 X114.04 Y129.392 I-19.434 J-41.356 E.16011
G1 X117.737 Y133.089 E.16813
G2 X119.094 Y132.189 I-14.045 J-22.664 E.05236
; CHANGE_LAYER
; Z_HEIGHT: 2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F5895.652
G1 X117.737 Y133.089 E-.61871
G1 X117.474 Y132.826 E-.1413
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 10/20
; update layer progress
M73 L10
M991 S0 P9 ;notify layer change
; OBJECT_ID: 15
M204 S10000
G17
G3 Z2.2 I1.152 J-.392 P1  F42000
G1 X115.782 Y127.856 Z2.2
G1 Z2
G1 E.8 F1800
; FEATURE: Inner wall
G1 F5895.652
M204 S6000
G1 X115.775 Y127.854 E.00023
G3 X89.4 Y44.202 I-25.784 J-37.855 E5.48867
G1 X89.905 Y44.198 E.01625
G3 X116.757 Y127.167 I.086 J45.802 E3.71053
G1 X115.831 Y127.822 E.03646
M204 S250
G1 X115.671 Y127.456 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6364.704
M204 S5000
G1 X115.554 Y127.53 E.00412
G3 X89.405 Y44.594 I-25.563 J-37.531 E5.04068
G1 X89.906 Y44.59 E.01491
G3 X116.527 Y126.849 I.085 J45.41 E3.40764
G1 X115.72 Y127.421 E.02949
; WIPE_START
M204 S6000
G1 X115.554 Y127.53 E-.07537
G1 X114.732 Y128.084 E-.37653
G1 X114.046 Y128.517 E-.3081
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X106.875 Y125.903 Z2.4 F42000
G1 X39.628 Y101.398 Z2.4
G1 Z2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F5895.652
M204 S6000
G1 X29.402 Y101.398 E.32883
G1 X29.402 Y78.602 E.73303
G1 X39.671 Y78.602 E.33022
G3 X90.676 Y38.407 I50.346 J11.426 E2.2584
G3 X140.329 Y78.602 I-.685 J51.611 E2.21499
G1 X150.598 Y78.602 E.33022
G1 X150.598 Y101.398 E.73303
G1 X140.329 Y101.398 E.33022
G3 X39.675 Y101.414 I-50.329 J-11.415 E4.47267
M204 S250
G1 X39.363 Y101.79 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6364.704
M204 S5000
G1 X29.01 Y101.79 E.30838
G1 X29.01 Y78.21 E.70237
G1 X39.363 Y78.21 E.30838
G3 X90.681 Y38.014 I50.651 J11.809 E2.09845
G3 X140.637 Y78.21 I-.685 J51.993 E2.05798
G1 X150.99 Y78.21 E.30838
G1 X150.99 Y101.79 E.70237
G1 X140.637 Y101.79 E.30838
G3 X39.377 Y101.848 I-50.637 J-11.802 E4.15441
; WIPE_START
M204 S6000
G1 X37.377 Y101.837 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G17
G3 Z2.4 I1.217 J0 P1  F42000
;===================== date: 20250206 =====================

; don't support timelapse gcode in spiral_mode and by object sequence for I3 structure printer
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
G92 E0
G1 Z2.4
G1 X0 Y90 F18000 ; move to safe pos
G1 X-13.0 F3000 ; move to safe pos
M400
M1004 S5 P1  ; external shutter
M400 P300
M971 S11 C11 O0
G92 E0
G1 X0 F18000
M623

; SKIPTYPE: head_wrap_detect
M622.1 S1
M1002 judge_flag g39_3rd_layer_detect_flag
M622 J1
    ; enable nozzle clog detect at 3rd layer
    


    M622.1 S1
    M1002 judge_flag g39_detection_flag
    M622 J1
      
        M622.1 S0
        M1002 judge_flag g39_mass_exceed_flag
        M622 J1
        
            G392 S0
            M400
            G90
            M83
            M204 S5000
            G0 Z2.4 F4000
            G39.3 S1
            G0 Z2.4 F4000
            G392 S0
          
        M623
    
    M623
M623
; SKIPPABLE_END




G1 X46.353 Y104.992 F42000
G1 Z2
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5895.652
M204 S6000
G3 X45.854 Y103.443 I32.041 J-11.183 E.05236
G1 X41.825 Y107.471 E.18321
G3 X41.292 Y105.933 I31.761 J-11.854 E.05236
M204 S10000
G1 X47.953 Y109.02 F42000
G1 F5895.652
M204 S6000
G1 X44.127 Y112.845 E.17398
G2 X44.501 Y113.585 I15.591 J-7.422 E.02664
G1 X66.401 Y135.484 E.99591
G1 X67.155 Y135.873 E.02729
G1 X70.981 Y132.047 E.17396
M204 S10000
G1 X75.009 Y133.645 F42000
G1 F5895.652
M204 S6000
G2 X76.558 Y134.145 I10.33 J-29.342 E.05236
G1 X72.526 Y138.178 E.18338
G1 X74.066 Y138.708 E.05236
; WIPE_START
G1 X72.526 Y138.178 E-.61876
G1 X72.789 Y137.915 E-.14124
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X80.355 Y136.91 Z2.4 F42000
M73 P58 R11
G1 X104.988 Y133.637 Z2.4
G1 Z2
G1 E.8 F1800
G1 F5895.652
M204 S6000
G3 X103.442 Y134.145 I-8.051 J-21.89 E.05236
G1 X107.471 Y138.175 E.18324
G3 X105.931 Y138.703 I-7.911 J-20.566 E.05237
M204 S10000
G1 X109.02 Y132.048 F42000
G1 F5895.652
M204 S6000
G1 X112.844 Y135.872 E.17393
G2 X113.594 Y135.49 I-5.887 J-12.463 E.02706
G1 X135.492 Y113.592 E.99584
G2 X135.873 Y112.846 I-15.355 J-8.321 E.02694
G1 X132.047 Y109.019 E.174
M204 S10000
G1 X133.645 Y104.991 F42000
G1 F5895.652
M204 S6000
G2 X134.145 Y103.442 I-29.339 J-10.328 E.05236
G1 X138.177 Y107.473 E.18333
G2 X138.705 Y105.933 I-30.339 J-11.275 E.05236
; WIPE_START
G1 X138.177 Y107.473 E-.61872
G1 X137.914 Y107.21 E-.14128
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X141.986 Y101.05 Z2.4 F42000
G1 Z2
G1 E.8 F1800
G1 F5895.652
M204 S6000
G1 X140.358 Y101.05 E.05236
G1 X150.25 Y91.158 E.44984
G1 X150.25 Y88.842 E.07447
G1 X140.358 Y78.95 E.44984
G1 X141.986 Y78.95 E.05236
; WIPE_START
G1 X140.358 Y78.95 E-.61876
G1 X140.621 Y79.213 E-.14124
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X138.709 Y74.066 Z2.4 F42000
G1 Z2
G1 E.8 F1800
G1 F5895.652
M204 S6000
G2 X138.176 Y72.527 I-32.331 J10.326 E.05236
G1 X134.145 Y76.558 E.18331
G2 X133.637 Y75.012 I-22.372 J6.495 E.05236
M204 S10000
G1 X132.047 Y70.98 F42000
G1 F5895.652
M204 S6000
G1 X135.874 Y67.154 E.17401
G1 X135.497 Y66.413 E.02673
G1 X113.603 Y44.519 E.99565
G1 X112.842 Y44.13 E.02748
G1 X109.02 Y47.952 E.17384
M204 S10000
G1 X105.933 Y41.296 F42000
G1 F5895.652
M204 S6000
G1 X107.474 Y41.822 E.05236
G1 X103.443 Y45.854 E.18333
G3 X104.992 Y46.353 I-9.633 J32.54 E.05236
M204 S10000
G1 X119.093 Y47.812 F42000
G1 F5895.652
M204 S6000
G2 X117.737 Y46.911 I-17.874 J25.424 E.05236
G1 X114.041 Y50.607 E.16808
G2 X109.657 Y48.25 I-24.49 J40.288 E.16012
G1 X101.467 Y40.059 E.37249
G1 X101.544 Y40.076 E.00255
G1 X97.205 Y44.416 E.19734
G3 X98.342 Y44.611 I-3.491 J23.77 E.03713
G1 X92.552 Y38.82 E.26332
G3 X94.951 Y38.993 I-4.206 J75.336 E.07735
G1 X90.092 Y43.852 E.22098
G1 X89.908 Y43.852 E.00592
G1 X85.054 Y38.998 E.22075
G3 X87.447 Y38.822 I3.577 J32.191 E.07717
G1 X81.656 Y44.612 E.26331
G3 X82.797 Y44.418 I4.435 J22.59 E.03722
G1 X78.454 Y40.074 E.19752
G1 X78.538 Y40.054 E.00279
G1 X70.343 Y48.25 E.37272
G2 X65.96 Y50.608 I19.431 J41.351 E.16011
G1 X62.263 Y46.911 E.16813
G2 X57.805 Y50.129 I32.502 J49.721 E.17686
G1 X61.434 Y53.758 E.165
G2 X57.37 Y57.37 I34.001 J42.352 E.17491
G1 X53.762 Y53.762 E.16404
G2 X50.128 Y57.804 I44.436 J43.605 E.17484
G1 X53.758 Y61.434 E.16505
G2 X52.772 Y62.729 I25.285 J20.263 E.05236
M204 S10000
G1 X47.813 Y60.907 F42000
G1 F5895.652
M204 S6000
G2 X46.91 Y62.262 I27.983 J19.624 E.05236
G1 X50.609 Y65.96 E.1682
G2 X48.25 Y70.343 I38.987 J23.81 E.16011
G1 X40.043 Y78.549 E.3732
G1 X40.068 Y78.448 E.00335
G1 X44.418 Y82.797 E.19779
G3 X44.611 Y81.658 I23.899 J3.463 E.03717
G1 X29.75 Y96.518 E.67579
G1 X29.75 Y98.834 E.07447
G1 X31.966 Y101.05 E.10076
G1 X32.895 Y101.05 E.02986
G1 X43.854 Y90.091 E.49837
G1 X43.854 Y89.909 E.00583
G1 X32.895 Y78.95 E.49837
G1 X31.966 Y78.95 E.02986
G1 X29.75 Y81.166 E.10076
G1 X29.75 Y83.482 E.07447
G1 X44.611 Y98.342 E.67579
G3 X44.418 Y97.203 I23.743 J-4.609 E.03717
G1 X40.069 Y101.551 E.19775
G1 X40.044 Y101.452 E.0033
G1 X48.25 Y109.657 E.37317
G2 X50.607 Y114.041 I41.868 J-19.69 E.16012
G1 X46.908 Y117.74 E.16821
G2 X50.13 Y122.194 I50.343 J-33.017 E.17683
G1 X53.758 Y118.566 E.16498
G2 X57.37 Y122.63 I42.351 J-34 E.17491
G1 X53.762 Y126.238 E.16405
G2 X57.805 Y129.871 I42.625 J-43.365 E.17484
G1 X61.434 Y126.242 E.16502
G2 X62.729 Y127.228 I20.264 J-25.287 E.05236
; WIPE_START
G1 X61.434 Y126.242 E-.61872
G1 X61.171 Y126.505 E-.14128
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X57.829 Y119.643 Z2.4 F42000
G1 X38.014 Y78.95 Z2.4
G1 Z2
G1 E.8 F1800
G1 F5895.652
M204 S6000
G1 X39.642 Y78.95 E.05236
G1 X29.75 Y88.842 E.44984
G1 X29.75 Y91.158 E.07447
G1 X39.642 Y101.05 E.44984
G1 X38.014 Y101.05 E.05236
M204 S10000
G1 X41.295 Y74.067 F42000
G1 F5895.652
M204 S6000
G3 X41.823 Y72.527 I30.758 J9.699 E.05236
G1 X45.854 Y76.557 E.18329
G3 X46.353 Y75.008 I32.542 J9.634 E.05236
; WIPE_START
G1 X45.854 Y76.557 E-.61873
G1 X45.591 Y76.295 E-.14127
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X50.683 Y70.61 Z2.4 F42000
G1 X70.98 Y47.953 Z2.4
G1 Z2
G1 E.8 F1800
G1 F5895.652
M204 S6000
G1 X67.158 Y44.13 E.17385
G2 X66.406 Y44.51 I4.896 J10.601 E.0271
G1 X44.505 Y66.411 E.99597
G2 X44.127 Y67.154 I16.88 J9.067 E.02682
G1 X47.952 Y70.98 E.17399
; WIPE_START
G1 X46.538 Y69.566 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X51.863 Y64.098 Z2.4 F42000
G1 X74.071 Y41.296 Z2.4
G1 Z2
G1 E.8 F1800
G1 F5895.652
M204 S6000
G2 X72.532 Y41.828 I6.424 J21.058 E.05237
G1 X76.557 Y45.854 E.18307
G2 X75.008 Y46.353 I9.641 J32.564 E.05236
; WIPE_START
G1 X76.557 Y45.854 E-.61873
G1 X76.295 Y45.591 E-.14127
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X79.718 Y52.412 Z2.4 F42000
G1 X117.27 Y127.227 Z2.4
G1 Z2
G1 E.8 F1800
G1 F5895.652
M204 S6000
G2 X118.566 Y126.242 I-18.147 J-25.22 E.05236
G1 X122.196 Y129.872 E.16506
G2 X126.238 Y126.238 I-32.762 J-40.504 E.17486
G1 X122.63 Y122.63 E.16404
G2 X126.242 Y118.566 I-38.764 J-38.086 E.17491
G1 X129.872 Y122.196 E.16505
G2 X133.09 Y117.738 I-39.998 J-32.271 E.17688
G1 X129.393 Y114.041 E.16813
G2 X131.75 Y109.657 I-40.287 J-24.489 E.16012
G1 X139.957 Y101.451 E.3732
G1 X139.932 Y101.552 E.00335
G1 X135.584 Y97.205 E.1977
G3 X135.389 Y98.342 I-22.085 J-3.201 E.03713
G1 X150.25 Y83.482 E.67579
G1 X150.25 Y81.166 E.07447
G1 X148.034 Y78.95 E.10076
G1 X147.105 Y78.95 E.02986
G1 X136.146 Y89.909 E.49837
G1 X136.146 Y90.091 E.00583
G1 X147.105 Y101.05 E.49837
G1 X148.034 Y101.05 E.02986
G1 X150.25 Y98.834 E.10076
M73 P59 R11
G1 X150.25 Y96.518 E.07447
G1 X135.389 Y81.658 E.67579
G3 X135.582 Y82.797 I-23.665 J4.595 E.03717
G1 X139.931 Y78.449 E.19775
G1 X139.956 Y78.548 E.0033
G1 X131.75 Y70.343 E.37317
G2 X129.392 Y65.96 I-41.342 J19.426 E.16011
G1 X133.093 Y62.259 E.16831
G2 X129.87 Y57.806 I-49.857 J32.683 E.17683
G1 X126.243 Y61.433 E.16493
G2 X122.63 Y57.37 I-41.449 J33.221 E.17491
G1 X126.239 Y53.761 E.16409
G2 X122.194 Y50.13 I-45.719 J46.853 E.17484
G1 X118.566 Y53.758 E.16499
G2 X117.271 Y52.772 I-20.259 J25.28 E.05236
; WIPE_START
G1 X118.566 Y53.758 E-.61872
G1 X118.829 Y53.495 E-.14128
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X118.855 Y61.127 Z2.4 F42000
G1 X119.094 Y132.189 Z2.4
G1 Z2
G1 E.8 F1800
G1 F5895.652
M204 S6000
G3 X117.737 Y133.089 I-15.397 J-21.757 E.05236
G1 X114.041 Y129.393 E.16806
G3 X109.657 Y131.75 I-24.102 J-39.567 E.16012
G1 X101.458 Y139.949 E.37286
G1 X101.549 Y139.929 E.00298
G1 X97.203 Y135.582 E.19764
G2 X98.342 Y135.389 I-3.451 J-23.828 E.03717
G1 X92.547 Y141.185 E.26354
G2 X94.948 Y141.004 I-1.233 J-32.441 E.07745
G1 X90.091 Y136.146 E.2209
G1 X89.909 Y136.146 E.00583
G1 X85.051 Y141.005 E.22095
G2 X87.446 Y141.178 I4.787 J-49.634 E.07724
G1 X81.658 Y135.389 E.26325
G2 X82.795 Y135.584 I3.993 J-19.869 E.03713
G1 X78.455 Y139.924 E.19737
G1 X78.535 Y139.943 E.00263
M73 P59 R10
G1 X70.343 Y131.75 E.37257
G3 X65.96 Y129.391 I19.429 J-41.347 E.16011
G1 X62.264 Y133.088 E.16811
G3 X60.907 Y132.188 I15.178 J-24.36 E.05236
; CHANGE_LAYER
; Z_HEIGHT: 2.2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F5895.652
G1 X62.264 Y133.088 E-.61872
G1 X62.527 Y132.825 E-.14128
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 11/20
; update layer progress
M73 L11
M991 S0 P10 ;notify layer change
M106 S140.25
; OBJECT_ID: 15
M204 S10000
G17
G3 Z2.4 I.111 J1.212 P1  F42000
G1 X115.617 Y127.969 Z2.4
G1 Z2.2
G1 E.8 F1800
; FEATURE: Inner wall
G1 F5895.652
M204 S6000
G1 X115.609 Y127.966 E.00025
G3 X89.4 Y44.202 I-25.619 J-37.966 E5.48228
G1 X89.895 Y44.198 E.01593
G3 X116.593 Y127.283 I.094 J45.801 E3.71722
G1 X115.666 Y127.934 E.03645
M204 S250
G1 X115.687 Y127.443 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6364.704
M204 S5000
G1 X115.389 Y127.641 E.01064
G3 X89.405 Y44.594 I-25.4 J-37.641 E5.03481
G1 X89.896 Y44.59 E.01461
G3 X116.366 Y126.963 I.093 J45.409 E3.41378
G1 X115.736 Y127.408 E.02297
; WIPE_START
M204 S6000
G1 X115.389 Y127.641 E-.1585
G1 X114.566 Y128.192 E-.37652
G1 X114.064 Y128.505 E-.22498
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X106.892 Y125.894 Z2.6 F42000
G1 X39.628 Y101.398 Z2.6
G1 Z2.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F5895.652
M204 S6000
G1 X29.402 Y101.398 E.32883
G1 X29.402 Y78.602 E.73303
G1 X39.671 Y78.602 E.33022
G3 X90.676 Y38.406 I50.344 J11.424 E2.25842
G3 X140.329 Y78.602 I-.691 J51.618 E2.21494
G1 X150.598 Y78.602 E.33022
G1 X150.598 Y101.398 E.73303
G1 X140.329 Y101.398 E.33022
G3 X39.675 Y101.414 I-50.329 J-11.415 E4.47267
M204 S250
G1 X39.363 Y101.79 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6364.704
M204 S5000
G1 X29.01 Y101.79 E.30838
G1 X29.01 Y78.21 E.70237
G1 X39.363 Y78.21 E.30838
G3 X90.681 Y38.014 I50.649 J11.807 E2.09847
G3 X140.637 Y78.21 I-.691 J52 E2.05793
G1 X150.99 Y78.21 E.30838
G1 X150.99 Y101.79 E.70237
G1 X140.637 Y101.79 E.30838
G3 X39.377 Y101.848 I-50.637 J-11.802 E4.15441
; WIPE_START
M204 S6000
G1 X37.377 Y101.837 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G17
G3 Z2.6 I1.217 J0 P1  F42000
;===================== date: 20250206 =====================

; don't support timelapse gcode in spiral_mode and by object sequence for I3 structure printer
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
G92 E0
G1 Z2.6
G1 X0 Y90 F18000 ; move to safe pos
G1 X-13.0 F3000 ; move to safe pos
M400
M1004 S5 P1  ; external shutter
M400 P300
M971 S11 C11 O0
G92 E0
G1 X0 F18000
M623

; SKIPTYPE: head_wrap_detect
M622.1 S1
M1002 judge_flag g39_3rd_layer_detect_flag
M622 J1
    ; enable nozzle clog detect at 3rd layer
    


    M622.1 S1
    M1002 judge_flag g39_detection_flag
    M622 J1
      
        M622.1 S0
        M1002 judge_flag g39_mass_exceed_flag
        M622 J1
        
            G392 S0
            M400
            G90
            M83
            M204 S5000
            G0 Z2.6 F4000
            G39.3 S1
            G0 Z2.6 F4000
            G392 S0
          
        M623
    
    M623
M623
; SKIPPABLE_END




G1 X38.014 Y101.05 F42000
G1 Z2.2
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5895.652
M204 S6000
G1 X39.642 Y101.05 E.05236
G1 X29.75 Y91.158 E.44984
G1 X29.75 Y88.842 E.07447
G1 X39.642 Y78.95 E.44984
G1 X38.014 Y78.95 E.05236
; WIPE_START
G1 X39.642 Y78.95 E-.61876
G1 X39.379 Y79.213 E-.14124
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X45.916 Y75.273 Z2.6 F42000
G1 X46.355 Y75.008 Z2.6
G1 Z2.2
G1 E.8 F1800
G1 F5895.652
M204 S6000
G2 X45.853 Y76.557 I60.36 J20.399 E.05236
G1 X41.823 Y72.527 E.18326
G2 X41.295 Y74.067 I30.357 J11.281 E.05236
M204 S10000
G1 X47.952 Y70.98 F42000
G1 F5895.652
M204 S6000
G1 X44.127 Y67.154 E.17397
G3 X44.505 Y66.411 I17.239 J8.313 E.02682
G1 X66.406 Y44.51 E.99597
G3 X67.158 Y44.13 I5.666 J10.254 E.02709
G1 X70.982 Y47.954 E.17391
M204 S10000
G1 X75.008 Y46.355 F42000
G1 F5895.652
M204 S6000
G3 X76.557 Y45.853 I11.216 J31.99 E.05236
G1 X72.533 Y41.829 E.18303
G3 X74.07 Y41.294 I7.974 J20.455 E.05237
; WIPE_START
G1 X72.533 Y41.829 E-.61869
M73 P60 R10
G1 X72.795 Y42.092 E-.14131
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X67.481 Y47.57 Z2.6 F42000
G1 X52.773 Y62.73 Z2.6
G1 Z2.2
G1 E.8 F1800
G1 F5895.652
M204 S6000
G3 X53.757 Y61.433 I25.244 J18.121 E.05236
G1 X50.128 Y57.804 E.16505
G3 X53.762 Y53.762 I48.524 J39.988 E.17483
G1 X57.369 Y57.369 E.16403
G3 X61.434 Y53.758 I38.076 J38.766 E.17491
G1 X57.805 Y50.129 E.16503
G3 X62.264 Y46.912 I36.811 J46.322 E.17687
G1 X65.961 Y50.609 E.16813
G3 X70.346 Y48.247 I23.915 J39.135 E.16023
G1 X78.536 Y40.056 E.37249
G1 X78.455 Y40.075 E.00269
G1 X82.797 Y44.417 E.19745
G2 X81.655 Y44.613 I3.519 J23.92 E.03725
G1 X87.447 Y38.822 E.26337
G2 X85.053 Y38.997 I1.231 J33.253 E.0772
G1 X89.908 Y43.852 E.22081
G1 X90.092 Y43.852 E.00592
G1 X94.951 Y38.993 E.22097
G2 X92.552 Y38.82 I-6.495 J73.553 E.07735
G1 X98.343 Y44.612 E.26336
G2 X97.205 Y44.416 I-17.829 J100.179 E.03716
G1 X101.544 Y40.076 E.19734
G1 X101.467 Y40.059 E.00255
G1 X109.657 Y48.249 E.37246
G3 X114.034 Y50.614 I-18.785 J39.996 E.16006
G1 X117.737 Y46.911 E.16841
G3 X122.195 Y50.129 I-27.214 J42.388 E.17688
G1 X118.567 Y53.757 E.16496
G3 X122.631 Y57.369 I-34.604 J43.018 E.17491
G1 X126.238 Y53.763 E.16402
G3 X129.871 Y57.805 I-37.346 J37.228 E.17486
G1 X126.242 Y61.434 E.16505
G3 X127.229 Y62.729 I-24.247 J19.496 E.05236
M204 S10000
G1 X132.187 Y60.906 F42000
G1 F5895.652
M204 S6000
G3 X133.093 Y62.259 I-84.623 J57.589 E.05236
G1 X129.391 Y65.961 E.16834
G3 X131.751 Y70.344 I-38.89 J23.774 E.16015
G1 X139.956 Y78.548 E.37311
G1 X139.931 Y78.449 E.0033
G1 X135.583 Y82.797 E.19773
G2 X135.387 Y81.655 I-23.866 J3.509 E.03725
G1 X150.25 Y96.518 E.6759
G1 X150.25 Y98.834 E.07447
G1 X148.034 Y101.05 E.10076
G1 X147.105 Y101.05 E.02986
G1 X136.147 Y90.092 E.49833
G1 X136.146 Y89.909 E.00586
G1 X147.105 Y78.95 E.49837
G1 X148.034 Y78.95 E.02986
G1 X150.25 Y81.166 E.10076
G1 X150.25 Y83.482 E.07447
G1 X135.388 Y98.343 E.67583
G2 X135.583 Y97.203 I-21.642 J-4.276 E.0372
G1 X139.932 Y101.552 E.19777
G1 X139.957 Y101.451 E.00335
G1 X131.75 Y109.657 E.3732
G3 X129.386 Y114.034 I-39.904 J-18.733 E.16004
G1 X133.091 Y117.739 E.16848
G3 X129.871 Y122.195 I-43.096 J-27.747 E.17687
G1 X126.243 Y118.567 E.16497
G3 X122.631 Y122.631 I-43.025 J-34.611 E.17491
G1 X126.237 Y126.237 E.16399
G3 X122.196 Y129.872 I-36.518 J-36.536 E.17486
G1 X118.566 Y126.242 E.16507
G3 X117.271 Y127.23 I-20.287 J-25.25 E.05236
M204 S10000
G1 X119.094 Y132.189 F42000
G1 F5895.652
M204 S6000
G3 X117.737 Y133.089 I-15.412 J-21.779 E.05236
G1 X114.039 Y129.391 E.16816
G3 X109.656 Y131.751 I-23.778 J-38.898 E.16015
G1 X101.463 Y139.945 E.3726
G1 X101.546 Y139.926 E.00275
G1 X97.203 Y135.583 E.19752
G2 X98.345 Y135.387 I-3.512 J-23.88 E.03725
G1 X92.55 Y141.182 E.26354
G2 X94.95 Y141.006 I-4.459 J-77.267 E.07741
G1 X90.091 Y136.146 E.22099
G1 X89.908 Y136.147 E.00586
G1 X85.05 Y141.006 E.22096
G2 X87.449 Y141.18 I5.923 J-64.892 E.07735
G1 X81.658 Y135.389 E.26336
G2 X82.795 Y135.584 I4.339 J-21.887 E.03713
G1 X78.454 Y139.926 E.19745
G1 X78.537 Y139.945 E.00275
G1 X70.347 Y131.754 E.37247
G3 X65.959 Y129.393 I25.51 J-52.646 E.16027
G1 X62.263 Y133.089 E.1681
G3 X57.805 Y129.871 I27.234 J-42.417 E.17688
G1 X61.433 Y126.243 E.16496
G3 X57.369 Y122.631 I34.598 J-43.011 E.17491
G1 X53.763 Y126.237 E.16401
G3 X50.129 Y122.195 I37.263 J-37.156 E.17486
G1 X53.758 Y118.566 E.16505
G3 X52.771 Y117.271 I24.199 J-19.459 E.05236
M204 S10000
G1 X41.292 Y105.933 F42000
G1 F5895.652
M204 S6000
G2 X41.825 Y107.471 I32.304 J-10.319 E.05236
G1 X45.853 Y103.443 E.1832
G2 X46.355 Y104.992 I32.505 J-9.671 E.05236
; WIPE_START
G1 X45.853 Y103.443 E-.61872
G1 X45.591 Y103.706 E-.14128
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X50.683 Y109.391 Z2.6 F42000
G1 X70.98 Y132.048 Z2.6
G1 Z2.2
G1 E.8 F1800
G1 F5895.652
M204 S6000
G1 X67.156 Y135.871 E.17388
G1 X66.399 Y135.482 E.02739
G1 X44.499 Y113.582 E.99593
G1 X44.127 Y112.845 E.02655
G1 X47.954 Y109.018 E.17405
; WIPE_START
G1 X46.54 Y110.432 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X51.865 Y115.9 Z2.6 F42000
G1 X74.068 Y138.705 Z2.6
G1 Z2.2
G1 E.8 F1800
G1 F5895.652
M204 S6000
G3 X72.528 Y138.176 I6.359 J-21.008 E.05237
G1 X76.557 Y134.146 E.18325
G3 X75.009 Y133.644 I13.091 J-42.994 E.05236
; WIPE_START
G1 X76.557 Y134.146 E-.6187
G1 X76.294 Y134.409 E-.1413
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X83.848 Y135.504 Z2.6 F42000
G1 X105.93 Y138.704 Z2.6
G1 Z2.2
G1 E.8 F1800
G1 F5895.652
M204 S6000
G2 X107.469 Y138.173 I-6.835 J-22.287 E.05236
G1 X103.442 Y134.145 E.18314
G2 X104.991 Y133.645 I-8.783 J-29.851 E.05236
; WIPE_START
G1 X103.442 Y134.145 E-.61871
G1 X103.705 Y134.408 E-.14129
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X109.39 Y129.316 Z2.6 F42000
G1 X132.047 Y109.019 Z2.6
G1 Z2.2
G1 E.8 F1800
G1 F5895.652
M204 S6000
G1 X135.873 Y112.846 E.174
G3 X135.492 Y113.592 I-15.747 J-7.581 E.02694
G1 X113.594 Y135.49 E.99584
G3 X112.843 Y135.871 I-5.832 J-10.566 E.02709
G1 X109.019 Y132.047 E.1739
; WIPE_START
G1 X110.433 Y133.461 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X115.901 Y128.136 Z2.6 F42000
G1 X138.705 Y105.933 Z2.6
G1 Z2.2
G1 E.8 F1800
G1 F5895.652
M204 S6000
G3 X138.177 Y107.473 I-30.758 J-9.699 E.05236
G1 X134.146 Y103.443 E.18328
G3 X133.644 Y104.991 I-42.994 J-13.091 E.05236
M204 S10000
G1 X141.986 Y78.95 F42000
G1 F5895.652
M204 S6000
G1 X140.358 Y78.95 E.05236
G1 X150.25 Y88.842 E.44984
G1 X150.25 Y91.158 E.07447
G1 X140.358 Y101.05 E.44984
G1 X141.986 Y101.05 E.05236
M204 S10000
G1 X133.645 Y75.008 F42000
G1 F5895.652
M204 S6000
G3 X134.147 Y76.557 I-32.039 J11.233 E.05236
G1 X138.176 Y72.528 E.18323
G3 X138.709 Y74.067 I-29.104 J10.947 E.05236
; WIPE_START
G1 X138.176 Y72.528 E-.61873
G1 X137.913 Y72.791 E-.14127
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X132.125 Y67.815 Z2.6 F42000
G1 X109.02 Y47.952 Z2.6
G1 Z2.2
G1 E.8 F1800
G1 F5895.652
M204 S6000
G1 X112.843 Y44.129 E.17386
G1 X113.597 Y44.513 E.02719
G1 X135.499 Y66.415 E.99603
G1 X135.872 Y67.155 E.02667
G1 X132.047 Y70.981 E.17398
; WIPE_START
G1 X133.461 Y69.567 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X127.545 Y64.744 Z2.6 F42000
G1 X104.992 Y46.355 Z2.6
G1 Z2.2
G1 E.8 F1800
G1 F5895.652
M204 S6000
G2 X103.443 Y45.853 I-20.383 J60.314 E.05236
G1 X107.472 Y41.824 E.18323
G2 X105.932 Y41.295 I-7.914 J20.524 E.05237
; WIPE_START
G1 X107.472 Y41.824 E-.61872
G1 X107.209 Y42.087 E-.14128
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X99.933 Y44.392 Z2.6 F42000
G1 X47.813 Y60.907 Z2.6
G1 Z2.2
G1 E.8 F1800
G1 F5895.652
M204 S6000
G2 X46.909 Y62.261 I27.805 J19.527 E.05236
G1 X50.607 Y65.959 E.16817
G2 X48.249 Y70.343 I49.565 J29.489 E.16012
G1 X40.043 Y78.549 E.37319
G1 X40.068 Y78.448 E.00337
G1 X44.416 Y82.795 E.19771
G3 X44.612 Y81.657 I100.94 J16.791 E.03716
G1 X29.75 Y96.518 E.67583
G1 X29.75 Y98.834 E.07447
G1 X31.966 Y101.05 E.10076
G1 X32.895 Y101.05 E.02986
G1 X43.854 Y90.091 E.49837
G1 X43.853 Y89.908 E.00586
G1 X32.895 Y78.95 E.49833
G1 X31.966 Y78.95 E.02986
G1 X29.75 Y81.166 E.10076
G1 X29.75 Y83.482 E.07447
G1 X44.624 Y98.356 E.6764
M73 P61 R10
G3 X44.418 Y97.202 I16.476 J-3.54 E.03769
G1 X40.069 Y101.551 E.19777
G1 X40.044 Y101.452 E.0033
G1 X48.245 Y109.652 E.37294
G2 X50.609 Y114.039 I41.784 J-19.692 E.16032
G1 X46.909 Y117.739 E.16827
G2 X47.812 Y119.094 I46.404 J-29.973 E.05236
; CHANGE_LAYER
; Z_HEIGHT: 2.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F5895.652
G1 X46.909 Y117.739 E-.61871
G1 X47.172 Y117.476 E-.14129
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 12/20
; update layer progress
M73 L12
M991 S0 P11 ;notify layer change
; OBJECT_ID: 15
M204 S10000
G17
G3 Z2.6 I-.185 J1.203 P1  F42000
G1 X115.609 Y127.974 Z2.6
G1 Z2.4
G1 E.8 F1800
; FEATURE: Inner wall
G1 F5895.652
M204 S6000
G1 X114.774 Y128.516 E.03201
G3 X89.4 Y44.202 I-24.784 J-38.517 E5.45014
G1 X89.885 Y44.198 E.01561
G3 X115.653 Y127.937 I.104 J45.802 E3.75439
M204 S250
G1 X115.704 Y127.431 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6364.704
M204 S5000
G1 X115.39 Y127.641 E.01125
G3 X89.405 Y44.594 I-25.4 J-37.642 E5.03484
G1 X89.886 Y44.59 E.01432
G3 X116.366 Y126.964 I.103 J45.41 E3.41409
G1 X115.753 Y127.397 E.02236
; WIPE_START
M204 S6000
G1 X115.39 Y127.641 E-.16638
G1 X114.566 Y128.192 E-.37651
G1 X114.081 Y128.494 E-.21712
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X106.909 Y125.884 Z2.8 F42000
G1 X39.628 Y101.398 Z2.8
G1 Z2.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F5895.652
M204 S6000
G1 X29.402 Y101.398 E.32883
G1 X29.402 Y78.602 E.73303
G1 X39.671 Y78.602 E.33022
G3 X90.676 Y38.406 I50.342 J11.422 E2.25843
G3 X140.329 Y78.602 I-.693 J51.62 E2.21492
G1 X150.598 Y78.602 E.33022
G1 X150.598 Y101.398 E.73303
G1 X140.329 Y101.398 E.33022
G3 X39.675 Y101.414 I-50.329 J-11.415 E4.47267
M204 S250
G1 X39.363 Y101.79 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6364.704
M204 S5000
G1 X29.01 Y101.79 E.30839
G1 X29.01 Y78.21 E.70237
G1 X39.363 Y78.21 E.30838
G3 X90.681 Y38.014 I50.647 J11.805 E2.09849
G3 X140.637 Y78.21 I-.693 J52.003 E2.05792
G1 X150.99 Y78.21 E.30838
G1 X150.99 Y101.79 E.70237
G1 X140.637 Y101.79 E.30838
G3 X39.377 Y101.848 I-50.637 J-11.802 E4.15441
; WIPE_START
M204 S6000
G1 X37.377 Y101.837 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G17
G3 Z2.8 I1.217 J0 P1  F42000
;===================== date: 20250206 =====================

; don't support timelapse gcode in spiral_mode and by object sequence for I3 structure printer
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
G92 E0
G1 Z2.8
G1 X0 Y90 F18000 ; move to safe pos
G1 X-13.0 F3000 ; move to safe pos
M400
M1004 S5 P1  ; external shutter
M400 P300
M971 S11 C11 O0
G92 E0
G1 X0 F18000
M623

; SKIPTYPE: head_wrap_detect
M622.1 S1
M1002 judge_flag g39_3rd_layer_detect_flag
M622 J1
    ; enable nozzle clog detect at 3rd layer
    


    M622.1 S1
    M1002 judge_flag g39_detection_flag
    M622 J1
      
        M622.1 S0
        M1002 judge_flag g39_mass_exceed_flag
        M622 J1
        
            G392 S0
            M400
            G90
            M83
            M204 S5000
            G0 Z2.8 F4000
            G39.3 S1
            G0 Z2.8 F4000
            G392 S0
          
        M623
    
    M623
M623
; SKIPPABLE_END




G1 X46.355 Y104.992 F42000
G1 Z2.4
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5895.652
M204 S6000
G3 X45.853 Y103.443 I31.998 J-11.219 E.05236
G1 X41.825 Y107.471 E.1832
G3 X41.292 Y105.933 I31.757 J-11.852 E.05236
M204 S10000
G1 X47.954 Y109.018 F42000
G1 F5895.652
M204 S6000
G1 X44.127 Y112.845 E.17404
G1 X44.499 Y113.583 E.02656
G1 X66.397 Y135.481 E.99584
G1 X67.158 Y135.87 E.02748
G1 X70.98 Y132.048 E.17382
M204 S10000
G1 X75.009 Y133.644 F42000
G1 F5895.652
M204 S6000
G2 X76.557 Y134.146 I14.636 J-42.481 E.05236
G1 X72.528 Y138.176 E.18325
G2 X74.068 Y138.705 I7.891 J-20.457 E.05237
; WIPE_START
G1 X72.528 Y138.176 E-.61872
G1 X72.791 Y137.913 E-.14128
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X67.477 Y132.434 Z2.8 F42000
G1 X52.77 Y117.272 Z2.8
G1 Z2.4
G1 E.8 F1800
G1 F5895.652
M204 S6000
G2 X53.758 Y118.566 I46.84 J-34.741 E.05236
G1 X50.129 Y122.195 E.16505
G2 X53.763 Y126.237 I40.15 J-32.443 E.17486
G1 X57.369 Y122.631 E.16401
G2 X61.433 Y126.243 I37.396 J-37.975 E.17491
G1 X57.805 Y129.871 E.16496
G2 X62.263 Y133.089 I31.701 J-39.212 E.17688
G1 X65.959 Y129.393 E.1681
G2 X70.343 Y131.751 I29.483 J-49.554 E.16012
G1 X78.537 Y139.945 E.37263
G1 X78.454 Y139.926 E.00275
G1 X82.795 Y135.584 E.19745
G3 X81.658 Y135.389 I3.199 J-22.069 E.03713
G1 X87.449 Y141.18 E.26336
G3 X85.05 Y141.006 I3.524 J-65.085 E.07735
G1 X89.908 Y136.147 E.22096
M73 P62 R10
G1 X90.091 Y136.146 E.00586
G1 X94.95 Y141.006 E.22099
G3 X92.55 Y141.182 I-6.765 J-75.887 E.0774
G1 X98.345 Y135.387 E.26353
G3 X97.203 Y135.583 I-4.659 J-23.719 E.03725
G1 X101.546 Y139.926 E.19752
G1 X101.463 Y139.945 E.00275
G1 X109.656 Y131.751 E.3726
G2 X114.039 Y129.391 I-19.777 J-41.967 E.16015
G1 X117.737 Y133.089 E.16816
G2 X122.196 Y129.872 I-33.074 J-50.545 E.17687
G1 X118.566 Y126.242 E.16505
G2 X122.631 Y122.631 I-32.858 J-41.071 E.17492
G1 X126.237 Y126.237 E.16398
G2 X129.872 Y122.197 I-44.331 J-43.551 E.17483
G1 X126.243 Y118.567 E.16505
G2 X127.227 Y117.27 I-24.242 J-19.405 E.05236
; WIPE_START
G1 X126.243 Y118.567 E-.61871
G1 X126.506 Y118.83 E-.14129
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X130.005 Y112.047 Z2.8 F42000
G1 X133.644 Y104.991 Z2.8
G1 Z2.4
G1 E.8 F1800
G1 F5895.652
M204 S6000
G2 X134.146 Y103.443 I-42.446 J-14.625 E.05236
G1 X138.177 Y107.473 E.18328
G2 X138.705 Y105.933 I-30.094 J-11.195 E.05236
; WIPE_START
G1 X138.177 Y107.473 E-.61872
G1 X137.914 Y107.21 E-.14129
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X141.986 Y101.05 Z2.8 F42000
G1 Z2.4
G1 E.8 F1800
G1 F5895.652
M204 S6000
G1 X140.358 Y101.05 E.05236
G1 X150.25 Y91.158 E.44984
G1 X150.25 Y88.842 E.07447
G1 X140.358 Y78.95 E.44984
G1 X141.986 Y78.95 E.05236
; WIPE_START
G1 X140.358 Y78.95 E-.61876
G1 X140.621 Y79.213 E-.14124
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X138.709 Y74.067 Z2.8 F42000
G1 Z2.4
G1 E.8 F1800
G1 F5895.652
M204 S6000
G2 X138.176 Y72.528 I-29.643 J9.411 E.05236
G1 X134.147 Y76.557 E.18323
G2 X133.645 Y75.008 I-32.551 J9.687 E.05236
M204 S10000
G1 X132.047 Y70.981 F42000
G1 F5895.652
M204 S6000
G1 X135.872 Y67.155 E.17398
G1 X135.499 Y66.415 E.02667
G1 X113.596 Y44.513 E.99603
G1 X112.843 Y44.129 E.02719
G1 X109.02 Y47.952 E.17385
M204 S10000
G1 X105.932 Y41.295 F42000
G1 F5895.652
M204 S6000
G3 X107.472 Y41.824 I-6.365 J21.025 E.05237
G1 X103.443 Y45.853 E.18323
G3 X104.992 Y46.355 I-18.823 J60.777 E.05236
; WIPE_START
G1 X103.443 Y45.853 E-.61871
G1 X103.706 Y45.59 E-.14129
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X109.875 Y50.085 Z2.8 F42000
G1 X127.229 Y62.729 Z2.8
G1 Z2.4
G1 E.8 F1800
G1 F5895.652
M204 S6000
G2 X126.242 Y61.434 I-25.236 J18.204 E.05236
G1 X129.871 Y57.805 E.16505
G2 X126.238 Y53.763 I-40.24 J32.52 E.17486
G1 X122.631 Y57.369 E.16402
G2 X118.567 Y53.757 I-38.663 J39.4 E.17491
G1 X122.196 Y50.128 E.165
G2 X117.737 Y46.911 I-31.779 J39.339 E.17689
G1 X114.041 Y50.607 E.1681
G2 X109.656 Y48.248 I-28.362 J47.457 E.16018
G1 X101.467 Y40.059 E.3724
G1 X101.544 Y40.076 E.00255
G1 X97.205 Y44.416 E.19734
G3 X98.343 Y44.612 I-16.738 J100.654 E.03716
G1 X92.552 Y38.82 E.26336
G3 X94.951 Y38.993 I-4.014 J72.531 E.07735
G1 X90.092 Y43.852 E.22097
G1 X89.908 Y43.852 E.00592
G1 X85.053 Y38.997 E.2208
G3 X87.447 Y38.822 I3.619 J32.981 E.0772
G1 X81.655 Y44.613 E.26337
G3 X82.797 Y44.417 I4.657 J23.705 E.03725
G1 X78.455 Y40.075 E.19745
G1 X78.537 Y40.056 E.0027
G1 X70.344 Y48.249 E.37258
G2 X65.96 Y50.608 I19.636 J41.737 E.16016
G1 X62.264 Y46.912 E.16808
G2 X60.906 Y47.81 I13.431 J21.793 E.05236
M204 S10000
G1 X62.729 Y52.771 F42000
G1 F5895.652
M204 S6000
G2 X61.434 Y53.758 I18.196 J25.228 E.05236
G1 X57.804 Y50.128 E.16507
G2 X53.763 Y53.763 I32.42 J40.101 E.17486
G1 X57.369 Y57.369 E.16398
G2 X53.757 Y61.433 I39.41 J38.672 E.17491
G1 X50.129 Y57.805 E.16497
G2 X46.909 Y62.261 I40.652 J32.763 E.17687
G1 X50.607 Y65.959 E.16817
G2 X48.246 Y70.347 I50.285 J29.897 E.16027
G1 X40.043 Y78.549 E.37303
G1 X40.068 Y78.448 E.00337
G1 X44.416 Y82.795 E.19772
G3 X44.612 Y81.657 I100.815 J16.767 E.03716
G1 X29.75 Y96.518 E.67583
G1 X29.75 Y98.834 E.07447
G1 X31.966 Y101.05 E.10076
G1 X32.895 Y101.05 E.02986
G1 X43.854 Y90.091 E.49837
G1 X43.853 Y89.908 E.00586
G1 X32.895 Y78.95 E.49833
G1 X31.966 Y78.95 E.02986
G1 X29.75 Y81.166 E.10076
G1 X29.75 Y83.482 E.07447
G1 X44.613 Y98.344 E.67588
G3 X44.418 Y97.202 I23.886 J-4.659 E.03726
G1 X40.069 Y101.551 E.19776
G1 X40.044 Y101.452 E.00328
G1 X48.245 Y109.652 E.37292
G2 X50.609 Y114.039 I41.782 J-19.691 E.16032
G1 X46.909 Y117.739 E.16827
G2 X47.812 Y119.094 I46.471 J-30.018 E.05236
M204 S10000
G1 X38.014 Y78.95 F42000
G1 F5895.652
M204 S6000
G1 X39.642 Y78.95 E.05236
G1 X29.75 Y88.842 E.44984
G1 X29.75 Y91.158 E.07447
G1 X39.642 Y101.05 E.44984
G1 X38.014 Y101.05 E.05236
M204 S10000
G1 X41.294 Y74.067 F42000
G1 F5895.652
M204 S6000
G3 X41.824 Y72.528 I29.68 J9.349 E.05236
G1 X45.853 Y76.557 E.18323
G3 X46.355 Y75.008 I60.741 J18.811 E.05236
; WIPE_START
G1 X45.853 Y76.557 E-.61871
G1 X45.59 Y76.294 E-.14129
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X50.683 Y70.609 Z2.8 F42000
G1 X70.981 Y47.953 Z2.8
G1 Z2.4
G1 E.8 F1800
G1 F5895.652
M204 S6000
G1 X67.158 Y44.13 E.17389
G2 X66.406 Y44.51 I4.93 J10.666 E.02709
G1 X44.505 Y66.411 E.99597
G2 X44.127 Y67.154 I16.866 J9.059 E.02682
G1 X47.952 Y70.98 E.17397
; WIPE_START
G1 X46.538 Y69.566 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X51.863 Y64.098 Z2.8 F42000
G1 X74.07 Y41.295 Z2.8
G1 Z2.4
G1 E.8 F1800
G1 F5895.652
M204 S6000
G2 X72.532 Y41.828 I6.427 J21.05 E.05237
G1 X76.557 Y45.853 E.18305
G2 X75.008 Y46.355 I9.675 J32.514 E.05236
; WIPE_START
G1 X76.557 Y45.853 E-.61872
G1 X76.294 Y45.591 E-.14128
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X83.655 Y47.608 Z2.8 F42000
G1 X132.187 Y60.906 Z2.8
G1 Z2.4
G1 E.8 F1800
G1 F5895.652
M204 S6000
G3 X133.093 Y62.259 I-85.019 J57.853 E.05236
G1 X129.391 Y65.961 E.16834
G3 X131.751 Y70.344 I-38.889 J23.773 E.16015
G1 X139.956 Y78.548 E.37311
G1 X139.931 Y78.449 E.0033
G1 X135.583 Y82.797 E.19773
G2 X135.387 Y81.655 I-23.869 J3.509 E.03725
G1 X150.25 Y96.518 E.6759
G1 X150.25 Y98.834 E.07447
G1 X148.034 Y101.05 E.10076
G1 X147.105 Y101.05 E.02986
G1 X136.147 Y90.092 E.49833
G1 X136.146 Y89.909 E.00586
G1 X147.105 Y78.95 E.49837
G1 X148.034 Y78.95 E.02986
G1 X150.25 Y81.166 E.10076
G1 X150.25 Y83.482 E.07447
G1 X135.389 Y98.342 E.67579
G2 X135.584 Y97.205 I-21.89 J-4.339 E.03713
G1 X139.932 Y101.552 E.1977
G1 X139.957 Y101.451 E.00335
G1 X131.754 Y109.653 E.37302
G3 X129.393 Y114.041 I-50.253 J-24.222 E.16027
G1 X133.091 Y117.739 E.16817
G3 X132.187 Y119.093 I-28.648 J-18.133 E.05236
M204 S10000
G1 X109.019 Y132.047 F42000
G1 F5895.652
M204 S6000
G1 X112.843 Y135.871 E.1739
G2 X113.595 Y135.488 I-4.897 J-10.57 E.02714
G1 X135.492 Y113.592 E.99578
G2 X135.873 Y112.846 I-15.361 J-8.325 E.02694
G1 X132.048 Y109.02 E.17397
; WIPE_START
G1 X133.462 Y110.434 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X127.546 Y115.257 Z2.8 F42000
G1 X104.992 Y133.645 Z2.8
G1 Z2.4
G1 E.8 F1800
G1 F5895.652
M204 S6000
G3 X103.443 Y134.147 I-11.233 J-32.039 E.05236
G1 X107.469 Y138.173 E.18309
G3 X105.931 Y138.709 I-11.006 J-29.089 E.05236
; CHANGE_LAYER
; Z_HEIGHT: 2.6
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F5895.652
G1 X107.469 Y138.173 E-.61872
G1 X107.206 Y137.91 E-.14129
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 13/20
; update layer progress
M73 L13
M991 S0 P12 ;notify layer change
M106 S142.8
; OBJECT_ID: 15
M204 S10000
G17
G3 Z2.8 I.923 J.793 P1  F42000
G1 X115.941 Y127.742 Z2.8
G1 Z2.6
G1 E.8 F1800
; FEATURE: Inner wall
G1 F5895.652
M204 S6000
G1 X115.277 Y128.188 E.02571
G3 X89.4 Y44.202 I-25.287 J-38.188 E5.4694
G1 X89.876 Y44.198 E.01529
G3 X116.431 Y127.398 I.115 J45.801 E3.72428
M73 P62 R9
G1 X115.99 Y127.707 E.01731
M204 S250
G1 X115.719 Y127.418 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6364.704
M204 S5000
G1 X115.06 Y127.861 E.02366
G3 X89.405 Y44.594 I-25.07 J-37.861 E5.02297
G1 X89.876 Y44.59 E.01403
G3 X116.204 Y127.078 I.114 J45.409 E3.42028
G1 X115.769 Y127.384 E.01586
; WIPE_START
M204 S6000
G1 X115.06 Y127.861 E-.32457
G1 X114.095 Y128.478 E-.43543
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X106.922 Y125.87 Z3 F42000
G1 X39.628 Y101.398 Z3
G1 Z2.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F5895.652
M204 S6000
G1 X29.402 Y101.398 E.32883
G1 X29.402 Y78.602 E.73303
G1 X39.671 Y78.602 E.33022
G3 X90.676 Y38.406 I50.342 J11.422 E2.25843
G3 X140.329 Y78.602 I-.692 J51.62 E2.21492
G1 X150.598 Y78.602 E.33022
G1 X150.598 Y101.398 E.73303
G1 X140.329 Y101.398 E.33022
G3 X39.675 Y101.414 I-50.329 J-11.415 E4.47267
M204 S250
G1 X39.363 Y101.79 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6364.704
M204 S5000
M73 P63 R9
G1 X29.01 Y101.79 E.30838
G1 X29.01 Y78.21 E.70237
G1 X39.363 Y78.21 E.30838
G3 X90.681 Y38.014 I50.647 J11.805 E2.09849
G3 X140.637 Y78.21 I-.693 J52.003 E2.05792
G1 X150.99 Y78.21 E.30838
G1 X150.99 Y101.79 E.70237
G1 X140.637 Y101.79 E.30838
G3 X39.377 Y101.848 I-50.637 J-11.802 E4.15441
; WIPE_START
M204 S6000
G1 X37.377 Y101.837 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G17
G3 Z3 I1.217 J0 P1  F42000
;===================== date: 20250206 =====================

; don't support timelapse gcode in spiral_mode and by object sequence for I3 structure printer
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
G92 E0
G1 Z3
G1 X0 Y90 F18000 ; move to safe pos
G1 X-13.0 F3000 ; move to safe pos
M400
M1004 S5 P1  ; external shutter
M400 P300
M971 S11 C11 O0
G92 E0
G1 X0 F18000
M623

; SKIPTYPE: head_wrap_detect
M622.1 S1
M1002 judge_flag g39_3rd_layer_detect_flag
M622 J1
    ; enable nozzle clog detect at 3rd layer
    


    M622.1 S1
    M1002 judge_flag g39_detection_flag
    M622 J1
      
        M622.1 S0
        M1002 judge_flag g39_mass_exceed_flag
        M622 J1
        
            G392 S0
            M400
            G90
            M83
            M204 S5000
            G0 Z3 F4000
            G39.3 S1
            G0 Z3 F4000
            G392 S0
          
        M623
    
    M623
M623
; SKIPPABLE_END




G1 X38.014 Y101.05 F42000
G1 Z2.6
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5895.652
M204 S6000
G1 X39.642 Y101.05 E.05236
G1 X29.75 Y91.158 E.44984
G1 X29.75 Y88.842 E.07447
G1 X39.642 Y78.95 E.44984
G1 X38.014 Y78.95 E.05236
; WIPE_START
G1 X39.642 Y78.95 E-.61876
G1 X39.379 Y79.213 E-.14124
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X45.916 Y75.273 Z3 F42000
G1 X46.355 Y75.008 Z3
G1 Z2.6
G1 E.8 F1800
G1 F5895.652
M204 S6000
G2 X45.853 Y76.557 I60.417 J20.417 E.05236
G1 X41.823 Y72.527 E.18327
G2 X41.295 Y74.067 I30.686 J11.388 E.05236
M204 S10000
G1 X47.952 Y70.98 F42000
G1 F5895.652
M204 S6000
G1 X44.127 Y67.154 E.17397
G3 X44.505 Y66.411 I17.225 J8.306 E.02682
G1 X66.406 Y44.51 E.99597
G3 X67.158 Y44.13 I5.697 J10.313 E.02709
G1 X70.981 Y47.953 E.17389
M204 S10000
G1 X75.008 Y46.355 F42000
G1 F5895.652
M204 S6000
G3 X76.557 Y45.853 I11.218 J31.995 E.05236
G1 X72.533 Y41.829 E.18303
G3 X74.07 Y41.294 I7.965 J20.43 E.05237
M204 S10000
G1 X60.906 Y47.81 F42000
G1 F5895.652
M204 S6000
G3 X62.264 Y46.912 I14.715 J20.78 E.05236
G1 X65.96 Y50.608 E.16808
G3 X70.344 Y48.249 I24.404 J40.09 E.16016
G1 X78.538 Y40.054 E.37266
G1 X78.454 Y40.074 E.00279
G1 X82.797 Y44.417 E.1975
G2 X81.655 Y44.613 I3.517 J23.913 E.03725
G1 X87.447 Y38.822 E.26337
G2 X85.054 Y38.998 I1.182 J32.338 E.07717
G1 X89.908 Y43.852 E.22075
G1 X90.092 Y43.852 E.00592
G1 X94.949 Y38.995 E.22087
G2 X92.552 Y38.82 I-4.682 J47.695 E.07729
G1 X98.343 Y44.612 E.26336
G2 X97.205 Y44.416 I-17.813 J100.097 E.03716
G1 X101.544 Y40.076 E.19734
G1 X101.467 Y40.059 E.00255
G1 X109.657 Y48.249 E.37246
G3 X114.041 Y50.607 I-20.14 J42.701 E.16015
G1 X117.737 Y46.911 E.16808
G3 X122.194 Y50.13 I-27.114 J42.242 E.17688
G1 X118.569 Y53.755 E.16487
G3 X122.631 Y57.369 I-34.021 J42.328 E.17491
G1 X126.238 Y53.763 E.16402
G3 X129.871 Y57.805 I-36.469 J36.432 E.17486
G1 X126.242 Y61.434 E.16503
G3 X127.229 Y62.729 I-24.244 J19.494 E.05236
; WIPE_START
G1 X126.242 Y61.434 E-.61871
G1 X126.505 Y61.171 E-.14129
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X130.006 Y67.953 Z3 F42000
G1 X133.647 Y75.008 Z3
G1 Z2.6
G1 E.8 F1800
G1 F5895.652
M204 S6000
G3 X134.145 Y76.558 I-32.077 J11.167 E.05236
G1 X138.176 Y72.527 E.18331
G3 X138.709 Y74.066 I-31.781 J11.858 E.05236
; WIPE_START
G1 X138.176 Y72.527 E-.61873
G1 X137.914 Y72.79 E-.14127
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X141.986 Y78.95 Z3 F42000
G1 Z2.6
G1 E.8 F1800
G1 F5895.652
M204 S6000
M73 P64 R9
G1 X140.358 Y78.95 E.05236
G1 X150.25 Y88.842 E.44984
G1 X150.25 Y91.158 E.07447
G1 X140.358 Y101.05 E.44984
G1 X141.986 Y101.05 E.05236
; WIPE_START
G1 X140.358 Y101.05 E-.61876
G1 X140.621 Y100.787 E-.14124
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X138.706 Y105.933 Z3 F42000
G1 Z2.6
G1 E.8 F1800
G1 F5895.652
M204 S6000
G3 X138.176 Y107.472 I-29.645 J-9.336 E.05236
G1 X134.146 Y103.443 E.18325
G3 X133.644 Y104.991 I-43.023 J-13.1 E.05236
M204 S10000
G1 X132.047 Y109.019 F42000
G1 F5895.652
M204 S6000
G1 X135.873 Y112.846 E.174
G3 X135.492 Y113.592 I-15.717 J-7.565 E.02694
G1 X113.596 Y135.488 E.99574
G3 X112.843 Y135.871 I-5.54 J-9.96 E.02718
G1 X109.019 Y132.047 E.1739
M204 S10000
G1 X105.931 Y138.709 F42000
G1 F5895.652
M204 S6000
G2 X107.469 Y138.173 I-9.479 J-29.658 E.05236
G1 X103.442 Y134.145 E.18314
G2 X104.992 Y133.647 I-9.597 J-32.513 E.05236
; WIPE_START
G1 X103.442 Y134.145 E-.61872
G1 X103.704 Y134.408 E-.14128
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X109.873 Y129.914 Z3 F42000
G1 X127.227 Y117.27 Z3
G1 Z2.6
G1 E.8 F1800
G1 F5895.652
M204 S6000
G3 X126.245 Y118.569 I-27.528 J-19.796 E.05236
G1 X129.872 Y122.197 E.16498
G3 X126.237 Y126.237 I-47.96 J-39.504 E.17483
G1 X122.631 Y122.631 E.16398
G3 X118.561 Y126.237 I-31.688 J-31.655 E.17496
G1 X122.196 Y129.872 E.16528
G3 X117.737 Y133.089 I-37.572 J-47.385 E.17687
G1 X114.039 Y129.391 E.16816
G3 X109.656 Y131.751 I-23.779 J-38.9 E.16015
G1 X101.464 Y139.944 E.37257
G1 X101.546 Y139.926 E.00272
G1 X97.203 Y135.583 E.1975
G2 X98.345 Y135.387 I-3.521 J-23.935 E.03725
G1 X92.55 Y141.182 E.26352
G2 X94.95 Y141.006 I-4.24 J-74.429 E.07739
G1 X90.091 Y136.146 E.22099
G1 X89.908 Y136.147 E.00586
G1 X85.05 Y141.006 E.22096
G2 X87.449 Y141.18 I5.921 J-64.879 E.07735
G1 X81.658 Y135.389 E.26336
G2 X82.795 Y135.584 I4.337 J-21.874 E.03713
G1 X78.454 Y139.926 E.19745
G1 X78.537 Y139.945 E.00275
G1 X70.347 Y131.754 E.37247
G3 X65.959 Y129.393 I25.505 J-52.637 E.16027
G1 X62.263 Y133.089 E.1681
G3 X60.907 Y132.188 I16.507 J-26.309 E.05236
M204 S10000
G1 X62.73 Y127.227 F42000
G1 F5895.652
M204 S6000
G3 X61.431 Y126.245 I19.806 J-27.54 E.05236
G1 X57.805 Y129.871 E.16489
G3 X53.763 Y126.237 I38.91 J-47.356 E.17484
G1 X57.369 Y122.631 E.16401
G3 X53.757 Y118.567 I37.66 J-37.111 E.17492
G1 X50.13 Y122.194 E.16495
G3 X46.908 Y117.74 I48.108 J-38.191 E.17683
G1 X50.609 Y114.039 E.16831
G3 X48.245 Y109.652 I39.415 J-24.076 E.16032
G1 X40.044 Y101.452 E.37294
G1 X40.069 Y101.551 E.0033
G1 X44.418 Y97.202 E.19778
G2 X44.624 Y98.356 I16.676 J-2.379 E.03768
G1 X29.75 Y83.482 E.67639
G1 X29.75 Y81.166 E.07447
G1 X31.966 Y78.95 E.10076
G1 X32.895 Y78.95 E.02986
G1 X43.853 Y89.908 E.49833
G1 X43.854 Y90.091 E.00586
G1 X32.895 Y101.05 E.49837
G1 X31.966 Y101.05 E.02986
G1 X29.75 Y98.834 E.10076
G1 X29.75 Y96.518 E.07447
G1 X44.612 Y81.657 E.67583
G2 X44.416 Y82.795 I100.482 J17.88 E.03716
G1 X40.068 Y78.448 E.1977
G1 X40.043 Y78.549 E.00335
G1 X48.247 Y70.345 E.37308
G3 X50.607 Y65.959 I52.348 J25.343 E.16021
G1 X46.909 Y62.261 E.16817
G3 X50.129 Y57.805 I43.871 J28.306 E.17687
G1 X53.756 Y61.432 E.16493
G3 X57.369 Y57.369 I42.012 J33.727 E.17491
G1 X53.763 Y53.763 E.16398
G3 X57.804 Y50.128 I36.478 J36.484 E.17486
G1 X61.434 Y53.758 E.16507
G3 X62.729 Y52.771 I19.471 J24.214 E.05236
; WIPE_START
G1 X61.434 Y53.758 E-.61872
G1 X61.171 Y53.495 E-.14128
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X68.704 Y52.268 Z3 F42000
G1 X104.992 Y46.355 Z3
G1 Z2.6
G1 E.8 F1800
G1 F5895.652
M204 S6000
G2 X103.443 Y45.853 I-20.4 J60.364 E.05236
G1 X107.474 Y41.822 E.18331
G1 X105.933 Y41.296 E.05236
M204 S10000
G1 X109.02 Y47.952 F42000
G1 F5895.652
M204 S6000
G1 X112.842 Y44.13 E.17382
G1 X113.603 Y44.519 E.02748
G1 X135.499 Y66.416 E.99575
G1 X135.873 Y67.155 E.02664
G1 X132.047 Y70.981 E.17402
; WIPE_START
G1 X133.461 Y69.567 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X133.265 Y77.197 Z3 F42000
G1 X132.187 Y119.093 Z3
G1 Z2.6
G1 E.8 F1800
G1 F5895.652
M204 S6000
G2 X133.091 Y117.739 I-27.736 J-19.481 E.05236
G1 X129.386 Y114.034 E.16848
G2 X131.75 Y109.657 I-37.549 J-23.114 E.16004
G1 X139.957 Y101.451 E.3732
G1 X139.932 Y101.552 E.00335
G1 X135.584 Y97.205 E.1977
G3 X135.389 Y98.342 I-21.994 J-3.186 E.03713
G1 X150.25 Y83.482 E.67579
G1 X150.25 Y81.166 E.07447
G1 X148.034 Y78.95 E.10076
G1 X147.105 Y78.95 E.02986
G1 X136.146 Y89.909 E.49837
G1 X136.147 Y90.092 E.00586
G1 X147.105 Y101.05 E.49833
G1 X148.034 Y101.05 E.02986
G1 X150.25 Y98.834 E.10076
G1 X150.25 Y96.518 E.07447
G1 X135.387 Y81.655 E.6759
G3 X135.583 Y82.797 I-23.711 J4.658 E.03725
G1 X139.933 Y78.447 E.19781
G1 X139.958 Y78.55 E.00341
G1 X131.751 Y70.344 E.37319
G2 X129.392 Y65.96 I-42.323 J19.957 E.16016
G1 X133.091 Y62.261 E.16824
G2 X132.188 Y60.906 I-46.559 J30.078 E.05236
; WIPE_START
G1 X133.091 Y62.261 E-.61871
G1 X132.828 Y62.524 E-.14129
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X127.755 Y68.226 Z3 F42000
G1 X70.98 Y132.048 Z3
G1 Z2.6
G1 E.8 F1800
G1 F5895.652
M204 S6000
G1 X67.157 Y135.871 E.17385
G1 X66.404 Y135.487 E.02719
G1 X44.499 Y113.583 E.99612
G1 X44.127 Y112.845 E.02658
G1 X47.954 Y109.018 E.17404
M204 S10000
G1 X41.291 Y105.934 F42000
G1 F5895.652
M204 S6000
G2 X41.824 Y107.473 I32.305 J-10.316 E.05236
G1 X45.853 Y103.443 E.18326
G2 X46.355 Y104.992 I32.55 J-9.686 E.05236
; WIPE_START
G1 X45.853 Y103.443 E-.61872
G1 X45.591 Y103.706 E-.14128
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X50.408 Y109.626 Z3 F42000
G1 X74.067 Y138.705 Z3
G1 Z2.6
G1 E.8 F1800
G1 F5895.652
M204 S6000
G3 X72.528 Y138.176 I6.81 J-22.336 E.05237
G1 X76.557 Y134.146 E.18326
G3 X75.009 Y133.644 I13.089 J-42.989 E.05236
; CHANGE_LAYER
; Z_HEIGHT: 2.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F5895.652
G1 X76.557 Y134.146 E-.6187
G1 X76.294 Y134.409 E-.1413
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 14/20
; update layer progress
M73 L14
M991 S0 P13 ;notify layer change
M106 S140.25
; OBJECT_ID: 15
M204 S10000
G17
G3 Z3 I.202 J1.2 P1  F42000
G1 X115.96 Y127.731 Z3
G1 Z2.8
G1 E.8 F1800
; FEATURE: Inner wall
G1 F5895.652
M204 S6000
G1 X115.61 Y127.966 E.01358
G3 X89.4 Y44.202 I-25.619 J-37.967 E5.48224
G1 X89.866 Y44.198 E.01498
G3 X116.54 Y127.321 I.125 J45.801 E3.72034
G1 X116.009 Y127.696 E.0209
M204 S250
G1 X115.737 Y127.408 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6364.704
M204 S5000
G1 X115.39 Y127.642 E.01246
G3 X89.405 Y44.594 I-25.399 J-37.642 E5.03476
G1 X89.866 Y44.59 E.01373
G3 X116.314 Y127.001 I.124 J45.409 E3.41664
G1 X115.786 Y127.374 E.01924
; WIPE_START
M204 S6000
G1 X115.39 Y127.642 E-.18176
G1 X114.399 Y128.298 E-.45163
G1 X114.116 Y128.474 E-.12661
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X106.943 Y125.867 Z3.2 F42000
G1 X39.628 Y101.398 Z3.2
G1 Z2.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F5895.652
M204 S6000
G1 X29.402 Y101.398 E.32883
G1 X29.402 Y78.602 E.73303
G1 X39.671 Y78.602 E.33022
G3 X90.676 Y38.406 I50.342 J11.422 E2.25843
G3 X140.328 Y78.602 I-.691 J51.617 E2.21491
G1 X150.598 Y78.602 E.33025
G1 X150.598 Y101.398 E.73303
G1 X140.329 Y101.398 E.33022
G3 X39.675 Y101.414 I-50.329 J-11.407 E4.473
M204 S250
G1 X39.363 Y101.79 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6364.704
M204 S5000
G1 X29.01 Y101.79 E.30838
G1 X29.01 Y78.21 E.70237
G1 X39.363 Y78.21 E.30838
G3 X90.681 Y38.014 I50.647 J11.804 E2.09849
G3 X140.637 Y78.21 I-.692 J52.001 E2.05792
G1 X150.99 Y78.21 E.30839
G1 X150.99 Y101.79 E.70237
G1 X140.637 Y101.79 E.30838
G3 X39.377 Y101.848 I-50.637 J-11.794 E4.15472
; WIPE_START
M204 S6000
G1 X37.377 Y101.837 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G17
G3 Z3.2 I1.217 J0 P1  F42000
;===================== date: 20250206 =====================

; don't support timelapse gcode in spiral_mode and by object sequence for I3 structure printer
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
G92 E0
G1 Z3.2
G1 X0 Y90 F18000 ; move to safe pos
G1 X-13.0 F3000 ; move to safe pos
M400
M1004 S5 P1  ; external shutter
M400 P300
M971 S11 C11 O0
G92 E0
G1 X0 F18000
M623

; SKIPTYPE: head_wrap_detect
M622.1 S1
M1002 judge_flag g39_3rd_layer_detect_flag
M622 J1
    ; enable nozzle clog detect at 3rd layer
    


    M622.1 S1
    M1002 judge_flag g39_detection_flag
    M622 J1
      
        M622.1 S0
        M1002 judge_flag g39_mass_exceed_flag
        M622 J1
        
            G392 S0
            M400
            G90
            M83
            M204 S5000
            G0 Z3.2 F4000
            G39.3 S1
            G0 Z3.2 F4000
            G392 S0
          
        M623
    
    M623
M623
; SKIPPABLE_END




G1 X46.355 Y104.992 F42000
G1 Z2.8
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5895.652
M204 S6000
G3 X45.854 Y103.442 I32.05 J-11.209 E.05236
G1 X41.824 Y107.472 E.18327
G3 X41.293 Y105.933 I31.796 J-11.824 E.05236
M204 S10000
G1 X47.953 Y109.019 F42000
G1 F5895.652
M204 S6000
G1 X44.128 Y112.845 E.17398
M73 P65 R9
G1 X44.501 Y113.585 E.02667
G1 X66.397 Y135.481 E.99573
G1 X67.158 Y135.87 E.02748
G1 X70.98 Y132.048 E.17382
M204 S10000
G1 X75.009 Y133.644 F42000
G1 F5895.652
M204 S6000
G2 X76.557 Y134.146 I14.629 J-42.458 E.05236
G1 X72.526 Y138.178 E.18333
G1 X74.067 Y138.704 E.05236
; WIPE_START
G1 X72.526 Y138.178 E-.61876
G1 X72.789 Y137.915 E-.14124
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X80.355 Y136.912 Z3.2 F42000
G1 X104.992 Y133.645 Z3.2
G1 Z2.8
G1 E.8 F1800
G1 F5895.652
M204 S6000
G3 X103.443 Y134.147 I-11.229 J-32.029 E.05236
G1 X107.469 Y138.173 E.18309
G3 X105.931 Y138.709 I-11.019 J-29.127 E.05236
M204 S10000
G1 X109.018 Y132.046 F42000
G1 F5895.652
M204 S6000
G1 X112.843 Y135.871 E.17395
G2 X113.596 Y135.488 I-4.789 J-10.349 E.02718
G1 X135.492 Y113.592 E.99574
G2 X135.873 Y112.846 I-15.364 J-8.326 E.02694
G1 X132.048 Y109.02 E.17397
M204 S10000
G1 X133.644 Y104.991 F42000
G1 F5895.652
M204 S6000
G2 X134.146 Y103.443 I-42.437 J-14.622 E.05236
G1 X138.176 Y107.472 E.18325
G2 X138.706 Y105.933 I-29.107 J-10.873 E.05236
; WIPE_START
G1 X138.176 Y107.472 E-.61871
G1 X137.913 Y107.209 E-.14129
; WIPE_END
G1 E-.03999 F1800
M204 S10000
G1 X141.986 Y101.05 Z3.2 F42000
G1 Z2.8
G1 E.8 F1800
G1 F5895.652
M204 S6000
G1 X140.358 Y101.05 E.05236
G1 X150.25 Y91.158 E.44984
G1 X150.25 Y88.842 E.07447
G1 X140.358 Y78.95 E.44984
G1 X141.986 Y78.95 E.05236
; WIPE_START
G1 X140.358 Y78.95 E-.61876
G1 X140.621 Y79.213 E-.14124
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X138.709 Y74.066 Z3.2 F42000
G1 Z2.8
G1 E.8 F1800
G1 F5895.652
M204 S6000
G2 X138.176 Y72.528 I-30.369 J9.658 E.05236
G1 X134.147 Y76.557 E.18324
G2 X133.645 Y75.008 I-32.531 J9.68 E.05236
M204 S10000
G1 X132.047 Y70.981 F42000
G1 F5895.652
M204 S6000
G1 X135.872 Y67.155 E.17398
G1 X135.499 Y66.415 E.02667
G1 X113.596 Y44.513 E.99603
G1 X112.843 Y44.129 E.02719
G1 X109.02 Y47.952 E.17386
M204 S10000
G1 X105.933 Y41.296 F42000
G1 F5895.652
M204 S6000
G1 X107.474 Y41.822 E.05236
G1 X103.443 Y45.853 E.1833
G3 X104.992 Y46.355 I-18.852 J60.868 E.05236
; WIPE_START
G1 X103.443 Y45.853 E-.61871
G1 X103.706 Y45.59 E-.14129
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X96.152 Y44.495 Z3.2 F42000
G1 X74.07 Y41.295 Z3.2
G1 Z2.8
G1 E.8 F1800
G1 F5895.652
M204 S6000
G2 X72.532 Y41.828 I6.437 J21.058 E.05237
G1 X76.558 Y45.854 E.18307
G2 X75.008 Y46.355 I9.655 J32.538 E.05236
M204 S10000
G1 X70.981 Y47.953 F42000
G1 F5895.652
M204 S6000
G1 X67.157 Y44.13 E.17389
G2 X66.406 Y44.51 I4.958 J10.717 E.02709
G1 X44.504 Y66.413 E.99602
G2 X44.127 Y67.155 I16.232 J8.694 E.02678
G1 X47.952 Y70.98 E.17394
M204 S10000
G1 X41.294 Y74.067 F42000
G1 F5895.652
M204 S6000
G3 X41.824 Y72.528 I29.672 J9.346 E.05236
G1 X45.853 Y76.557 E.18323
G3 X46.355 Y75.008 I60.907 J18.864 E.05236
; WIPE_START
G1 X45.853 Y76.557 E-.61871
G1 X45.59 Y76.294 E-.14129
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X38.388 Y78.819 Z3.2 F42000
G1 X38.014 Y78.95 Z3.2
G1 Z2.8
G1 E.8 F1800
G1 F5895.652
M204 S6000
G1 X39.642 Y78.95 E.05236
G1 X29.75 Y88.842 E.44984
G1 X29.75 Y91.158 E.07447
G1 X39.642 Y101.05 E.44984
G1 X38.014 Y101.05 E.05236
; WIPE_START
G1 X39.642 Y101.05 E-.61876
G1 X39.379 Y100.787 E-.14124
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X42.717 Y93.923 Z3.2 F42000
G1 X62.729 Y52.771 Z3.2
G1 Z2.8
G1 E.8 F1800
G1 F5895.652
M204 S6000
G2 X61.434 Y53.758 I18.189 J25.218 E.05236
G1 X57.805 Y50.129 E.16503
G2 X53.762 Y53.762 I32.458 J40.182 E.17486
G1 X57.369 Y57.369 E.16403
G2 X53.756 Y61.432 I38.431 J37.82 E.17491
G1 X50.129 Y57.805 E.16493
G2 X46.909 Y62.261 I40.139 J32.392 E.17687
G1 X50.607 Y65.959 E.16817
G2 X48.249 Y70.343 I49.555 J29.484 E.16012
G1 X40.043 Y78.549 E.37317
G1 X40.068 Y78.448 E.00335
G1 X44.425 Y82.805 E.19813
G3 X44.612 Y81.657 I16.554 J2.102 E.03741
G1 X29.75 Y96.518 E.67583
G1 X29.75 Y98.834 E.07447
G1 X31.966 Y101.05 E.10076
G1 X32.895 Y101.05 E.02986
G1 X43.854 Y90.091 E.49837
G1 X43.853 Y89.908 E.00586
G1 X32.895 Y78.95 E.49833
G1 X31.966 Y78.95 E.02986
G1 X29.75 Y81.166 E.10076
G1 X29.75 Y83.482 E.07447
G1 X44.613 Y98.344 E.67588
G3 X44.418 Y97.202 I23.878 J-4.653 E.03726
G1 X40.069 Y101.551 E.19778
M73 P66 R9
G1 X40.044 Y101.452 E.0033
G1 X48.249 Y109.656 E.37311
G2 X50.608 Y114.04 I41.731 J-19.634 E.16016
G1 X46.908 Y117.74 E.16826
G2 X50.129 Y122.195 I52.004 J-34.201 E.17684
G1 X53.757 Y118.567 E.16501
G2 X57.369 Y122.631 I41.276 J-33.05 E.17492
G1 X53.763 Y126.237 E.16398
G2 X57.803 Y129.873 I45.682 J-46.689 E.17483
G1 X61.431 Y126.245 E.16499
G2 X62.729 Y127.227 I21.205 J-26.663 E.05236
; WIPE_START
G1 X61.431 Y126.245 E-.61873
G1 X61.168 Y126.508 E-.14127
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X68.8 Y126.606 Z3.2 F42000
G1 X117.271 Y127.229 Z3.2
G1 Z2.8
G1 E.8 F1800
G1 F5895.652
M204 S6000
G2 X118.567 Y126.243 I-19.868 J-27.465 E.05236
G1 X122.196 Y129.872 E.16504
G2 X126.237 Y126.237 I-32.491 J-40.177 E.17486
G1 X122.631 Y122.631 E.16398
G2 X126.245 Y118.569 I-38.708 J-38.077 E.17491
G1 X129.871 Y122.195 E.1649
G2 X133.091 Y117.739 I-40.138 J-32.391 E.17687
G1 X129.393 Y114.041 E.16817
G2 X131.751 Y109.657 I-47.204 J-28.219 E.16012
G1 X139.957 Y101.451 E.37317
G1 X139.932 Y101.552 E.00335
G1 X135.583 Y97.203 E.19777
G3 X135.389 Y98.343 I-23.905 J-3.482 E.03719
G1 X150.25 Y83.482 E.67582
G1 X150.25 Y81.166 E.07447
G1 X148.034 Y78.95 E.10076
G1 X147.105 Y78.95 E.02986
G1 X136.146 Y89.909 E.49837
G1 X136.147 Y90.092 E.00586
G1 X147.105 Y101.05 E.49833
G1 X148.034 Y101.05 E.02986
G1 X150.25 Y98.834 E.10076
G1 X150.25 Y96.518 E.07447
G1 X135.387 Y81.655 E.6759
G3 X135.583 Y82.797 I-22.907 J4.517 E.03726
G1 X139.93 Y78.45 E.1977
G1 X139.955 Y78.547 E.00323
G1 X131.751 Y70.344 E.37306
G2 X129.391 Y65.961 I-41.246 J19.389 E.16015
G1 X133.084 Y62.268 E.16796
G2 X129.871 Y57.805 I-41.292 J26.338 E.17693
G1 X126.242 Y61.434 E.16505
G2 X122.631 Y57.369 I-42.372 J34.007 E.17491
G1 X126.237 Y53.763 E.16398
G2 X122.197 Y50.127 I-44.34 J45.197 E.17483
G1 X118.569 Y53.755 E.16499
G2 X117.27 Y52.773 I-21.081 J26.527 E.05236
; WIPE_START
G1 X118.569 Y53.755 E-.61872
G1 X118.832 Y53.492 E-.14128
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X111.236 Y52.747 Z3.2 F42000
G1 X60.906 Y47.81 Z3.2
G1 Z2.8
G1 E.8 F1800
G1 F5895.652
M204 S6000
G3 X62.264 Y46.912 I27.771 J40.496 E.05236
G1 X65.961 Y50.609 E.16813
G3 X70.344 Y48.249 I23.769 J38.88 E.16015
G1 X78.537 Y40.055 E.3726
G1 X78.455 Y40.075 E.00272
G1 X82.797 Y44.417 E.19747
G2 X81.655 Y44.613 I3.377 J23.115 E.03726
G1 X87.447 Y38.822 E.26337
G2 X85.053 Y38.997 I1.215 J32.951 E.07719
G1 X89.908 Y43.852 E.22079
G1 X90.092 Y43.852 E.00592
G1 X94.951 Y38.993 E.22095
G2 X92.552 Y38.82 I-6.2 J69.264 E.07734
G1 X98.343 Y44.612 E.26336
G2 X97.203 Y44.417 I-4.287 J21.707 E.0372
G1 X101.544 Y40.076 E.19741
G1 X101.467 Y40.059 E.00255
G1 X109.657 Y48.249 E.37246
G3 X114.041 Y50.607 I-25.099 J51.912 E.16012
G1 X117.732 Y46.916 E.16788
G3 X119.091 Y47.812 I-12.178 J19.932 E.05236
; WIPE_START
G1 X117.732 Y46.916 E-.61867
G1 X117.469 Y47.179 E-.14134
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X117.615 Y54.81 Z3.2 F42000
G1 X119.094 Y132.189 Z3.2
G1 Z2.8
G1 E.8 F1800
G1 F5895.652
M204 S6000
G3 X117.737 Y133.089 I-15.415 J-21.784 E.05236
G1 X114.039 Y129.391 E.16816
G3 X109.653 Y131.755 I-24.417 J-40.053 E.16029
G1 X101.463 Y139.945 E.37245
G1 X101.546 Y139.926 E.00275
G1 X97.203 Y135.583 E.19752
G2 X98.345 Y135.387 I-3.375 J-23.105 E.03726
G1 X92.551 Y141.18 E.26346
G2 X94.95 Y141.006 I-3.529 J-65.149 E.07735
G1 X90.091 Y136.146 E.22099
G1 X89.908 Y136.147 E.00586
G1 X85.05 Y141.006 E.22096
G2 X87.449 Y141.18 I5.929 J-64.978 E.07735
G1 X81.658 Y135.389 E.26336
G2 X82.795 Y135.584 I4.255 J-21.4 E.03713
G1 X78.454 Y139.926 E.19745
G1 X78.537 Y139.945 E.00275
G1 X70.343 Y131.751 E.37263
G3 X65.959 Y129.393 I25.094 J-51.903 E.16012
G1 X62.263 Y133.089 E.1681
G3 X60.907 Y132.188 I16.933 J-26.962 E.05236
; CHANGE_LAYER
; Z_HEIGHT: 3
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F5895.652
G1 X62.263 Y133.089 E-.61871
G1 X62.526 Y132.826 E-.14129
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 15/20
; update layer progress
M73 L15
M991 S0 P14 ;notify layer change
M106 S102
; OBJECT_ID: 15
M204 S10000
G17
G3 Z3.2 I.116 J1.211 P1  F42000
G1 X115.976 Y127.719 Z3.2
G1 Z3
G1 E.8 F1800
; FEATURE: Inner wall
G1 F5895.652
M204 S6000
G1 X115.609 Y127.967 E.01424
G3 X89.4 Y44.202 I-25.617 J-37.967 E5.48214
G1 X89.856 Y44.198 E.01466
G3 X116.549 Y127.316 I.136 J45.801 E3.72038
G1 X116.025 Y127.685 E.02059
M204 S250
G1 X115.753 Y127.397 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6364.704
M204 S5000
G1 X115.39 Y127.642 E.01305
G3 X89.405 Y44.594 I-25.398 J-37.642 E5.03469
G1 X89.856 Y44.59 E.01344
G3 X116.322 Y126.996 I.135 J45.409 E3.41668
G1 X115.802 Y127.363 E.01895
; WIPE_START
M204 S6000
G1 X115.39 Y127.642 E-.18923
G1 X114.52 Y128.221 E-.39715
G1 X114.132 Y128.463 E-.17363
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X106.958 Y125.857 Z3.4 F42000
G1 X39.628 Y101.398 Z3.4
G1 Z3
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F5895.652
M204 S6000
G1 X29.402 Y101.398 E.32883
G1 X29.402 Y78.602 E.73303
G1 X39.671 Y78.602 E.33022
G3 X90.676 Y38.406 I50.345 J11.425 E2.2584
G3 X140.328 Y78.602 I-.691 J51.617 E2.21491
G1 X150.598 Y78.602 E.33025
M73 P66 R8
G1 X150.598 Y101.398 E.73303
G1 X140.329 Y101.398 E.33022
G3 X39.675 Y101.414 I-50.329 J-11.415 E4.47267
M204 S250
G1 X39.363 Y101.79 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6364.704
M204 S5000
G1 X29.01 Y101.79 E.30838
G1 X29.01 Y78.21 E.70237
G1 X39.363 Y78.21 E.30838
G3 X90.681 Y38.014 I50.65 J11.808 E2.09846
G3 X140.637 Y78.21 I-.692 J52.001 E2.05792
G1 X150.99 Y78.21 E.30839
G1 X150.99 Y101.79 E.70237
G1 X140.637 Y101.79 E.30838
G3 X39.377 Y101.848 I-50.637 J-11.802 E4.15441
; WIPE_START
M204 S6000
G1 X37.377 Y101.837 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G17
G3 Z3.4 I1.217 J0 P1  F42000
;===================== date: 20250206 =====================

; don't support timelapse gcode in spiral_mode and by object sequence for I3 structure printer
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
G92 E0
G1 Z3.4
G1 X0 Y90 F18000 ; move to safe pos
G1 X-13.0 F3000 ; move to safe pos
M400
M1004 S5 P1  ; external shutter
M400 P300
M971 S11 C11 O0
G92 E0
G1 X0 F18000
M623

; SKIPTYPE: head_wrap_detect
M622.1 S1
M1002 judge_flag g39_3rd_layer_detect_flag
M622 J1
    ; enable nozzle clog detect at 3rd layer
    


    M622.1 S1
    M1002 judge_flag g39_detection_flag
    M622 J1
      
        M622.1 S0
        M1002 judge_flag g39_mass_exceed_flag
        M622 J1
        
            G392 S0
            M400
            G90
            M83
            M204 S5000
            G0 Z3.4 F4000
            G39.3 S1
            G0 Z3.4 F4000
            G392 S0
          
        M623
    
    M623
M623
; SKIPPABLE_END




G1 X37.637 Y100.673 F42000
G1 Z3
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5895.652
M204 S6000
G1 X39.265 Y100.673 E.05236
G1 X30.127 Y91.535 E.41553
G1 X30.127 Y88.465 E.09873
G1 X39.265 Y79.327 E.41553
G1 X37.637 Y79.327 E.05236
M204 S10000
G1 X45.099 Y77.818 F42000
G1 F5895.652
M204 S6000
G3 X45.55 Y76.254 I32.812 J8.6 E.05236
G1 X42.118 Y72.822 E.15605
G3 X42.69 Y71.298 I37.02 J13.021 E.05236
; WIPE_START
G1 X42.118 Y72.822 E-.61872
G1 X42.381 Y73.085 E-.14128
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X36.309 Y77.709 Z3.4 F42000
G1 X30.127 Y82.417 Z3.4
M73 P67 R8
G1 Z3
G1 E.8 F1800
G1 F5895.652
M204 S6000
G1 X30.127 Y80.789 E.05236
G1 X31.589 Y79.327 E.06646
G1 X33.272 Y79.327 E.05411
G1 X43.476 Y89.531 E.46403
G2 X43.478 Y90.466 I17.884 J.421 E.03007
G1 X33.272 Y100.673 E.46414
G1 X31.589 Y100.673 E.05411
G1 X30.127 Y99.211 E.06646
G1 X30.127 Y96.141 E.09873
G1 X44.152 Y82.116 E.63779
G1 X44.095 Y82.475 E.01169
G1 X40.38 Y78.759 E.16898
G1 X40.56 Y78.032 E.0241
G1 X47.482 Y71.11 E.31479
G1 X47.557 Y70.938 E.00605
G3 X47.668 Y70.696 I5.088 J2.197 E.00855
G1 X44.408 Y67.436 E.14825
G3 X45.424 Y65.493 I35.944 J17.54 E.07052
G1 X65.495 Y45.422 E.91275
G3 X67.44 Y44.412 I15.165 J26.824 E.07049
G1 X70.697 Y47.669 E.14813
G1 X71.109 Y47.484 E.01453
G1 X78.028 Y40.564 E.31467
G1 X78.767 Y40.387 E.02442
G1 X82.467 Y44.087 E.16826
G1 X82.12 Y44.148 E.01132
G1 X87.048 Y39.22 E.2241
G2 X85.401 Y39.345 I.887 J22.623 E.05313
G1 X89.532 Y43.476 E.18786
G3 X90.469 Y43.476 I.48 J19.55 E.03013
G1 X94.604 Y39.34 E.18805
G2 X92.946 Y39.214 I-3.067 J29.255 E.05349
G1 X97.88 Y44.148 E.22439
G1 X97.531 Y44.09 E.01139
G1 X101.23 Y40.39 E.16824
G3 X101.964 Y40.556 I-1.874 J9.972 E.0242
G1 X108.89 Y47.482 E.31495
G3 X109.304 Y47.668 I-3.842 J9.095 E.0146
G1 X112.563 Y44.41 E.14819
G3 X114.514 Y45.43 I-14.73 J30.536 E.07083
G1 X134.585 Y65.501 E.91275
G3 X135.593 Y67.435 I-26.604 J15.098 E.07014
G1 X132.332 Y70.696 E.14829
G1 X132.517 Y71.11 E.01459
G1 X139.436 Y78.028 E.31461
G1 X139.62 Y78.76 E.02426
G1 X135.913 Y82.467 E.16859
G1 X135.852 Y82.12 E.01132
G1 X149.873 Y96.141 E.6376
G1 X149.873 Y99.211 E.09873
G1 X148.411 Y100.673 E.06646
G1 X146.728 Y100.673 E.05411
G1 X136.525 Y90.469 E.46402
G2 X136.522 Y89.534 I-19.449 J-.415 E.03007
G1 X146.728 Y79.327 E.46414
G1 X148.411 Y79.327 E.05411
G1 X149.873 Y80.789 E.06646
G1 X149.873 Y83.859 E.09873
G1 X135.851 Y97.88 E.63763
G1 X135.911 Y97.531 E.01138
G1 X139.62 Y101.241 E.16867
G1 X139.44 Y101.968 E.02409
G1 X132.516 Y108.892 E.31489
G3 X132.332 Y109.304 I-10.219 J-4.311 E.0145
G1 X135.592 Y112.564 E.14824
G3 X134.578 Y114.506 I-52.241 J-26.038 E.07045
G1 X114.505 Y134.578 E.91281
G3 X112.561 Y135.589 I-15.439 J-27.341 E.07048
G1 X109.304 Y132.332 E.14809
G1 X108.89 Y132.518 E.01459
G1 X101.964 Y139.444 E.31498
G3 X101.23 Y139.61 I-2.609 J-9.812 E.0242
G1 X97.533 Y135.913 E.16812
G1 X97.88 Y135.852 E.01132
G1 X92.946 Y140.786 E.22438
G1 X94.607 Y140.663 E.05356
G1 X90.466 Y136.522 E.1883
G3 X89.531 Y136.525 I-.52 J-19.447 E.03007
G1 X85.393 Y140.663 E.18818
G1 X87.054 Y140.786 E.05356
G1 X82.12 Y135.851 E.22441
G1 X82.469 Y135.911 E.01138
G1 X78.77 Y139.61 E.1682
G3 X78.036 Y139.444 I1.872 J-9.965 E.0242
G1 X71.11 Y132.518 E.31496
G3 X70.696 Y132.332 I4.019 J-9.501 E.01461
G1 X67.438 Y135.59 E.14818
G3 X65.485 Y134.569 I13.909 J-28.96 E.07087
G1 X45.412 Y114.493 E.9129
G3 X44.937 Y113.606 I118.528 J-64.011 E.03234
G3 X44.407 Y112.565 I126.191 J-64.977 E.03757
G1 X47.669 Y109.303 E.14835
G1 X47.484 Y108.891 E.01453
G1 X40.564 Y101.972 E.31466
G1 X40.38 Y101.24 E.02425
G1 X44.088 Y97.533 E.16862
G2 X44.146 Y97.878 I7.914 J-1.167 E.01127
G1 X30.127 Y83.859 E.63752
G1 X30.127 Y85.488 E.05236
; WIPE_START
G1 X30.127 Y83.859 E-.61876
G1 X30.39 Y84.122 E-.14124
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X33.806 Y90.947 Z3.4 F42000
G1 X42.693 Y108.702 Z3.4
G1 Z3
G1 E.8 F1800
G1 F5895.652
M204 S6000
G3 X42.118 Y107.179 I37.91 J-15.193 E.05236
G1 X45.553 Y103.743 E.15622
G3 X45.097 Y102.18 I29.625 J-9.489 E.05236
M204 S10000
G1 X48.083 Y118.822 F42000
G1 F5895.652
M204 S6000
G3 X47.182 Y117.466 I50.074 J-34.223 E.05236
G1 X50.335 Y114.313 E.14336
G2 X53.489 Y118.835 I38.286 J-23.354 E.17739
G1 X50.397 Y121.927 E.14062
G1 X50.516 Y122.073 E.00608
G2 X54.029 Y125.971 I40.077 J-32.592 E.16879
G1 X57.102 Y122.898 E.13976
G1 X57.651 Y123.441 E.02483
G2 X61.164 Y126.512 I31.971 J-33.03 E.15011
G1 X58.092 Y129.618 E.14046
G2 X62.535 Y132.816 I31.399 J-38.929 E.17614
G1 X65.686 Y129.666 E.14326
G2 X67.089 Y130.492 I28.8 J-47.367 E.05236
M204 S10000
G1 X71.299 Y137.304 F42000
G1 F5895.652
M204 S6000
G2 X72.82 Y137.884 I8.575 J-20.216 E.05237
G1 X76.254 Y134.45 E.15615
G2 X77.818 Y134.902 I10.181 J-32.321 E.05236
; WIPE_START
G1 X76.254 Y134.45 E-.61873
G1 X75.991 Y134.713 E-.14127
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X83.6 Y135.315 Z3.4 F42000
G1 X108.697 Y137.302 Z3.4
G1 Z3
G1 E.8 F1800
G1 F5895.652
M204 S6000
G3 X107.174 Y137.878 I-8.523 J-20.255 E.05236
G1 X103.744 Y134.447 E.15599
G3 X102.18 Y134.902 I-9.455 J-29.631 E.05236
M204 S10000
G1 X118.823 Y131.919 F42000
G1 F5895.652
M204 S6000
G3 X117.463 Y132.815 I-31.743 J-46.691 E.05236
G1 X114.314 Y129.665 E.14324
G1 X114.586 Y129.5 E.01025
G2 X118.835 Y126.511 I-25.587 J-40.885 E.16714
G1 X121.927 Y129.603 E.14061
G2 X125.97 Y125.97 I-32.471 J-40.2 E.17487
G1 X122.894 Y122.894 E.1399
G2 X126.512 Y118.836 I-32.345 J-32.488 E.17492
G1 X129.602 Y121.927 E.14054
G2 X132.818 Y117.466 I-40.352 J-32.476 E.1769
G1 X129.666 Y114.314 E.14332
M73 P68 R8
G2 X130.492 Y112.911 I-47.519 J-28.89 E.05236
M204 S10000
G1 X137.31 Y108.702 F42000
G1 F5895.652
M204 S6000
G1 X137.356 Y108.584 E.00407
G2 X137.881 Y107.177 I-29.944 J-11.987 E.04829
G1 X134.45 Y103.746 E.15603
G2 X134.897 Y102.181 I-22.165 J-7.175 E.05237
M204 S10000
G1 X136.158 Y89.194 F42000
; Slow Down Start
; FEATURE: Floating vertical shell
; LINE_WIDTH: 0.38292
G1 F3000;_EXTRUDE_SET_SPEED
M204 S6000
G3 X122.302 Y57.022 I-46.153 J.808 E6.82465
G3 X136.156 Y89.134 I-32.321 J32.989 E.96332
; Slow Down End
M204 S10000
G1 X134.902 Y77.82 F42000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5895.652
M204 S6000
G2 X134.447 Y76.256 I-30.049 J7.881 E.05236
G1 X137.882 Y72.821 E.15621
G2 X137.307 Y71.298 I-34.563 J12.189 E.05236
M204 S10000
G1 X130.493 Y67.089 F42000
G1 F5895.652
M204 S6000
G2 X129.666 Y65.686 I-29.611 J16.51 E.05236
G1 X132.819 Y62.533 E.14339
G2 X129.603 Y58.073 I-42.033 J26.918 E.1769
G1 X126.51 Y61.165 E.14064
G2 X122.894 Y57.106 I-41.088 J32.972 E.1749
G1 X125.971 Y54.029 E.13994
G2 X121.928 Y50.396 I-36.338 J36.371 E.17487
G1 X118.836 Y53.488 E.1406
G2 X114.314 Y50.334 I-33.325 J42.954 E.17736
G1 X117.465 Y47.184 E.14326
G3 X118.822 Y48.083 I-16.871 J26.923 E.05236
M204 S10000
G1 X102.182 Y45.1 F42000
G1 F5895.652
M204 S6000
G3 X103.746 Y45.55 I-8.595 J32.796 E.05236
G1 X107.183 Y42.117 E.15619
G3 X108.702 Y42.695 I-23.525 J64.083 E.05226
; WIPE_START
G1 X107.183 Y42.117 E-.61752
G1 X106.918 Y42.382 E-.14248
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X99.318 Y43.091 Z3.4 F42000
G1 X77.82 Y45.097 Z3.4
G1 Z3
G1 E.8 F1800
G1 F5895.652
M204 S6000
G2 X76.257 Y45.553 I7.908 J30.021 E.05236
G1 X72.828 Y42.124 E.15593
G2 X71.303 Y42.696 I6.953 J20.842 E.05236
M204 S10000
G1 X61.177 Y48.081 F42000
G1 F5895.652
M204 S6000
G3 X62.537 Y47.185 I30.857 J45.363 E.05236
G1 X65.685 Y50.333 E.14317
G2 X61.165 Y53.49 I26.007 J42.057 E.17736
G1 X58.072 Y50.396 E.14068
G1 X57.337 Y50.999 E.03057
G2 X54.029 Y54.029 I33.163 J39.524 E.1443
G1 X57.106 Y57.106 E.13995
G2 X53.488 Y61.164 I32.367 J32.508 E.17492
G1 X50.398 Y58.074 E.14054
G2 X47.182 Y62.534 I39.79 J32.07 E.1769
G1 X50.334 Y65.686 E.14331
G2 X49.508 Y67.089 I47.519 J28.889 E.05236
M204 S10000
G1 X53.627 Y53.916 F42000
; Slow Down Start
; FEATURE: Floating vertical shell
; LINE_WIDTH: 0.386407
G1 F3000;_EXTRUDE_SET_SPEED
M204 S6000
G3 X139.421 Y76.486 I36.368 J36.103 E2.90959
G1 X140.015 Y78.844 E.06599
G1 X140.06 Y78.946 E.00303
G1 X140.169 Y78.965 E.00299
G1 X150.076 Y78.965 E.2688
G1 X150.208 Y78.992 E.00366
G1 X150.235 Y79.124 E.00366
G1 X150.235 Y100.876 E.59019
G1 X150.208 Y101.008 E.00366
G1 X150.076 Y101.035 E.00366
G1 X140.17 Y101.035 E.26879
G1 X140.06 Y101.054 E.00302
G1 X140.015 Y101.156 E.00302
G3 X125.577 Y126.869 I-50.341 J-11.357 E.81142
G3 X40.58 Y103.515 I-35.571 J-36.891 E2.87921
G1 X39.984 Y101.155 E.06602
G1 X39.939 Y101.054 E.00301
G1 X39.83 Y101.035 E.00301
G1 X29.924 Y101.035 E.26877
G1 X29.792 Y101.008 E.00366
G1 X29.765 Y100.876 E.00366
G1 X29.765 Y79.124 E.59019
G1 X29.792 Y78.992 E.00366
G1 X29.924 Y78.965 E.00366
G1 X39.83 Y78.965 E.26879
G1 X39.94 Y78.946 E.00302
G1 X39.985 Y78.844 E.00302
G3 X53.586 Y53.959 I50.35 J11.359 E.77949
; Slow Down End
; WIPE_START
G1 X52.695 Y54.881 E-.48704
G1 X52.209 Y55.41 E-.27296
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X59.587 Y57.367 Z3.4 F42000
G1 X142.363 Y79.327 Z3.4
G1 Z3
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5895.652
M204 S6000
G1 X140.735 Y79.327 E.05236
G1 X149.873 Y88.465 E.41553
G1 X149.873 Y91.535 E.09873
G1 X140.735 Y100.673 E.41553
G1 X142.363 Y100.673 E.05236
; CHANGE_LAYER
; Z_HEIGHT: 3.2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F5895.652
G1 X140.735 Y100.673 E-.61876
G1 X140.998 Y100.41 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 16/20
; update layer progress
M73 L16
M991 S0 P15 ;notify layer change
; OBJECT_ID: 15
M204 S10000
G17
G3 Z3.4 I-.897 J-.822 P1  F42000
G1 X115.992 Y127.71 Z3.4
G1 Z3.2
G1 E.8 F1800
; FEATURE: Inner wall
G1 F5895.652
M204 S6000
G1 X115.61 Y127.967 E.01481
G3 X89.4 Y44.202 I-25.617 J-37.968 E5.48211
G1 X89.846 Y44.198 E.01434
G3 X116.432 Y127.4 I.147 J45.801 E3.72538
G1 X116.041 Y127.675 E.01539
M204 S250
G1 X115.769 Y127.387 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6364.704
M204 S5000
G1 X115.39 Y127.642 E.0136
G3 X89.405 Y44.594 I-25.398 J-37.643 E5.03465
G1 X89.847 Y44.59 E.01314
G3 X116.205 Y127.079 I.146 J45.409 E3.4213
G1 X115.818 Y127.353 E.01413
; WIPE_START
M204 S6000
G1 X115.39 Y127.642 E-.19623
G1 X114.566 Y128.192 E-.3765
G1 X114.148 Y128.453 E-.18727
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X106.974 Y125.848 Z3.6 F42000
G1 X39.628 Y101.398 Z3.6
G1 Z3.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F5895.652
M204 S6000
G1 X29.402 Y101.398 E.32883
G1 X29.402 Y78.602 E.73303
M73 P69 R8
G1 X39.671 Y78.602 E.33022
G3 X90.676 Y38.406 I50.343 J11.423 E2.25842
G3 X140.329 Y78.602 I-.691 J51.618 E2.21494
G1 X150.598 Y78.602 E.33022
G1 X150.598 Y101.398 E.73303
G1 X140.329 Y101.398 E.33022
G3 X39.675 Y101.414 I-50.329 J-11.415 E4.47267
M204 S250
G1 X39.363 Y101.79 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6364.704
M204 S5000
G1 X29.01 Y101.79 E.30838
G1 X29.01 Y78.21 E.70237
G1 X39.363 Y78.21 E.30838
G3 X90.681 Y38.014 I50.648 J11.806 E2.09848
G3 X140.637 Y78.21 I-.691 J52.001 E2.05793
G1 X150.99 Y78.21 E.30838
G1 X150.99 Y101.79 E.70237
G1 X140.637 Y101.79 E.30838
G3 X39.377 Y101.848 I-50.637 J-11.802 E4.15441
; WIPE_START
M204 S6000
G1 X37.377 Y101.837 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G17
G3 Z3.6 I1.217 J0 P1  F42000
;===================== date: 20250206 =====================

; don't support timelapse gcode in spiral_mode and by object sequence for I3 structure printer
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
G92 E0
G1 Z3.6
G1 X0 Y90 F18000 ; move to safe pos
G1 X-13.0 F3000 ; move to safe pos
M400
M1004 S5 P1  ; external shutter
M400 P300
M971 S11 C11 O0
G92 E0
G1 X0 F18000
M623

; SKIPTYPE: head_wrap_detect
M622.1 S1
M1002 judge_flag g39_3rd_layer_detect_flag
M622 J1
    ; enable nozzle clog detect at 3rd layer
    


    M622.1 S1
    M1002 judge_flag g39_detection_flag
    M622 J1
      
        M622.1 S0
        M1002 judge_flag g39_mass_exceed_flag
        M622 J1
        
            G392 S0
            M400
            G90
            M83
            M204 S5000
            G0 Z3.6 F4000
            G39.3 S1
            G0 Z3.6 F4000
            G392 S0
          
        M623
    
    M623
M623
; SKIPPABLE_END




G1 X29.569 Y79.262 F42000
G1 Z3.2
G1 E.8 F1800
; FEATURE: Bridge
; LINE_WIDTH: 0.40133
; LAYER_HEIGHT: 0.4
M106 S229.5
G1 F3000
M204 S6000
G1 X29.86 Y78.972 E.02054
G1 X30.498 Y78.972 E.03189
G1 X29.772 Y79.698 E.05133
G1 X29.772 Y80.337 E.03189
G1 X31.137 Y78.972 E.09643
G1 X31.775 Y78.972 E.03189
G1 X29.772 Y80.975 E.14153
G1 X29.772 Y81.613 E.03189
G1 X32.413 Y78.972 E.18663
G1 X33.051 Y78.972 E.03189
G1 X29.772 Y82.251 E.23173
G1 X29.772 Y82.89 E.03189
G1 X33.69 Y78.972 E.27683
G1 X34.328 Y78.972 E.03189
G1 X29.772 Y83.528 E.32193
G1 X29.772 Y84.166 E.03189
G1 X34.966 Y78.972 E.36703
G1 X35.604 Y78.972 E.03189
G1 X29.772 Y84.804 E.41213
G1 X29.772 Y85.443 E.03189
G1 X36.243 Y78.972 E.45723
G1 X36.881 Y78.972 E.03189
G1 X29.772 Y86.081 E.50233
G1 X29.772 Y86.719 E.03189
G1 X37.519 Y78.972 E.54743
G1 X38.158 Y78.972 E.03189
G1 X29.772 Y87.358 E.59253
G1 X29.772 Y87.996 E.03189
G1 X38.796 Y78.972 E.63763
G1 X39.434 Y78.972 E.03189
G1 X29.772 Y88.634 E.68273
G1 X29.772 Y89.272 E.03189
G1 X47.821 Y71.223 E1.27534
G2 X47.34 Y72.343 I23.081 J10.584 E.06088
G1 X29.772 Y89.911 E1.24134
G1 X29.772 Y90.549 E.03189
G1 X46.917 Y73.404 E1.21142
G2 X46.541 Y74.418 I20.884 J8.318 E.05405
G1 X29.772 Y91.187 E1.18486
G1 X29.772 Y91.825 E.03189
G1 X46.201 Y75.396 E1.16089
G2 X45.895 Y76.34 I202.259 J66.056 E.04959
G1 X29.772 Y92.464 E1.13927
G1 X29.772 Y93.102 E.03189
G1 X45.624 Y77.25 E1.12008
G2 X45.384 Y78.128 I18.034 J5.401 E.0455
G1 X29.772 Y93.74 E1.10311
M73 P70 R8
G1 X29.772 Y94.379 E.03189
G1 X45.164 Y78.987 E1.08757
G2 X44.968 Y79.821 I17.251 J4.491 E.04281
G1 X29.772 Y95.017 E1.07373
G1 X29.772 Y95.655 E.03189
G1 X44.787 Y80.639 E1.06099
G1 X44.634 Y81.432 E.04032
G1 X29.772 Y96.293 E1.05011
G1 X29.772 Y96.932 E.03189
G1 X44.493 Y82.211 E1.04016
G2 X44.368 Y82.974 I15.818 J2.974 E.03862
G1 X29.772 Y97.57 E1.03136
G1 X29.772 Y98.208 E.03189
G1 X44.26 Y83.72 E1.02371
G2 X44.167 Y84.452 I13.938 J2.15 E.03685
G1 X29.772 Y98.847 E1.01712
G1 X29.772 Y99.485 E.03189
G1 X44.081 Y85.176 E1.01106
G1 X44.015 Y85.88 E.03536
G1 X29.772 Y100.123 E1.00638
G1 X29.772 Y100.761 E.03189
G1 X43.959 Y86.574 E1.00244
G1 X43.911 Y87.26 E.03437
G1 X30.143 Y101.028 E.97281
G1 X30.782 Y101.028 E.03189
G1 X43.878 Y87.931 E.92541
G2 X43.85 Y88.598 I14.625 J.969 E.03337
G1 X31.42 Y101.028 E.87827
G1 X32.058 Y101.028 E.03189
G1 X43.837 Y89.25 E.83227
G2 X43.831 Y89.893 I13.43 J.437 E.03217
G1 X32.696 Y101.028 E.78678
G1 X33.335 Y101.028 E.03189
G1 X43.834 Y90.529 E.74187
G2 X43.846 Y91.155 I11.962 J.086 E.03131
G1 X33.973 Y101.028 E.69761
G1 X34.611 Y101.028 E.03189
G1 X43.865 Y91.775 E.65385
G2 X43.892 Y92.385 I12.741 J-.27 E.03055
G1 X35.249 Y101.028 E.6107
G1 X35.888 Y101.028 E.03189
G1 X43.925 Y92.991 E.56793
G2 X43.971 Y93.583 I12.465 J-.668 E.02969
G1 X36.526 Y101.028 E.52608
G1 X37.164 Y101.028 E.03189
G1 X44.018 Y94.175 E.48427
M73 P70 R7
G2 X44.077 Y94.753 I11.143 J-.853 E.02907
G1 X37.803 Y101.028 E.44337
G1 X38.441 Y101.028 E.03189
G1 X44.138 Y95.331 E.40256
G2 X44.21 Y95.897 I10.991 J-1.106 E.02853
G1 X39.079 Y101.028 E.36254
G1 X39.717 Y101.028 E.03189
G1 X44.284 Y96.462 E.32267
G2 X44.367 Y97.017 I11.892 J-1.501 E.02804
G1 X40.039 Y101.345 E.30582
G1 X40.168 Y101.854 E.02626
G1 X44.453 Y97.569 E.30279
G1 X44.549 Y98.111 E.0275
G1 X40.296 Y102.364 E.30051
G1 X40.425 Y102.874 E.02626
G1 X44.647 Y98.652 E.2983
G1 X44.754 Y99.183 E.02705
G1 X40.553 Y103.384 E.29682
G2 X40.692 Y103.883 I8.232 J-2.01 E.02592
G1 X44.862 Y99.713 E.29466
G2 X44.98 Y100.234 I10.83 J-2.175 E.02667
G1 X40.833 Y104.38 E.29297
G2 X40.981 Y104.871 I11.466 J-3.178 E.02561
G1 X45.098 Y100.754 E.29092
G2 X45.227 Y101.263 I10.481 J-2.378 E.02626
G1 X41.132 Y105.358 E.28931
G1 X41.284 Y105.844 E.02547
G1 X45.356 Y101.772 E.28774
G2 X45.493 Y102.274 I9.667 J-2.361 E.02598
G1 X41.446 Y106.321 E.28597
G1 X41.608 Y106.797 E.02514
G1 X45.633 Y102.772 E.28444
G2 X45.777 Y103.267 I10.371 J-2.741 E.02574
G1 X41.772 Y107.271 E.28294
G1 X41.944 Y107.738 E.02485
G1 X45.927 Y103.754 E.28145
G2 X46.081 Y104.239 I10.171 J-2.958 E.0254
G1 X42.116 Y108.204 E.28016
G1 X42.295 Y108.663 E.02461
G1 X46.241 Y104.717 E.27876
G1 X46.401 Y105.196 E.0252
G1 X42.475 Y109.121 E.27737
G2 X42.662 Y109.572 I9.44 J-3.645 E.02441
G1 X46.57 Y105.664 E.27616
G1 X46.741 Y106.132 E.02488
G1 X42.851 Y110.022 E.27485
G2 X43.04 Y110.471 I8.62 J-3.366 E.02435
G1 X46.916 Y106.595 E.27386
G1 X47.095 Y107.054 E.02461
G1 X43.239 Y110.911 E.27252
G1 X43.437 Y111.351 E.02411
G1 X47.279 Y107.508 E.27149
G1 X47.468 Y107.958 E.02436
G1 X43.638 Y111.788 E.27063
M73 P71 R7
G1 X43.845 Y112.22 E.0239
G1 X47.656 Y108.408 E.26932
G1 X47.854 Y108.848 E.02412
G1 X44.052 Y112.651 E.26868
G2 X44.267 Y113.074 I9.136 J-4.37 E.02373
G1 X48.052 Y109.288 E.26749
G2 X48.256 Y109.724 I9.209 J-4.033 E.024
G1 X44.482 Y113.497 E.26662
G2 X44.699 Y113.918 I8.904 J-4.326 E.02368
G1 X48.462 Y110.155 E.26588
G2 X48.672 Y110.583 I8.824 J-4.063 E.02383
G1 X44.923 Y114.332 E.2649
G1 X45.147 Y114.747 E.02353
G1 X48.888 Y111.006 E.26431
G1 X49.103 Y111.429 E.02371
G1 X45.377 Y115.156 E.26332
G1 X45.608 Y115.562 E.02338
G1 X49.326 Y111.845 E.26268
G1 X49.55 Y112.259 E.02353
G1 X45.842 Y115.966 E.26194
G1 X46.082 Y116.365 E.02324
G1 X49.779 Y112.668 E.26123
G1 X50.011 Y113.074 E.02337
G1 X46.322 Y116.764 E.26071
G2 X46.566 Y117.158 I8.364 J-4.908 E.02317
G1 X50.244 Y113.479 E.25993
G1 X50.485 Y113.876 E.02322
G1 X46.813 Y117.548 E.25946
G2 X47.061 Y117.939 I9.027 J-5.46 E.02311
G1 X50.727 Y114.274 E.25898
G2 X50.972 Y114.666 I7.737 J-4.562 E.02315
G1 X47.316 Y118.322 E.2583
G1 X47.572 Y118.705 E.023
G1 X51.222 Y115.055 E.25791
G1 X51.471 Y115.444 E.02308
G1 X47.832 Y119.083 E.25719
G1 X48.095 Y119.459 E.0229
G1 X51.729 Y115.824 E.25679
G1 X51.986 Y116.205 E.02297
G1 X48.358 Y119.834 E.2564
G2 X48.626 Y120.204 I7.853 J-5.417 E.02284
G1 X52.25 Y116.58 E.25605
G1 X52.515 Y116.954 E.02287
G1 X48.897 Y120.571 E.25562
G2 X49.17 Y120.937 I7.891 J-5.603 E.02279
G1 X52.783 Y117.323 E.25534
G1 X53.056 Y117.688 E.02279
G1 X49.448 Y121.296 E.25494
G1 X49.727 Y121.656 E.02273
G1 X53.329 Y118.054 E.25454
G2 X53.609 Y118.412 I6.971 J-5.163 E.02272
G1 X50.008 Y122.013 E.25443
G1 X50.295 Y122.365 E.02267
G1 X53.891 Y118.769 E.25408
G1 X54.174 Y119.124 E.0227
G1 X50.581 Y122.717 E.25384
G2 X50.874 Y123.062 I7.191 J-5.8 E.02263
G1 X54.463 Y119.473 E.25358
G1 X54.752 Y119.823 E.02265
G1 X51.168 Y123.406 E.25322
G1 X51.462 Y123.75 E.02262
G1 X55.048 Y120.165 E.25334
G1 X55.344 Y120.507 E.02261
G1 X51.763 Y124.088 E.25301
G1 X52.065 Y124.424 E.02258
G1 X55.646 Y120.844 E.25301
G1 X55.949 Y121.178 E.02258
G1 X52.37 Y124.758 E.25293
G1 X52.679 Y125.086 E.02256
G1 X56.254 Y121.512 E.25256
G1 X56.566 Y121.838 E.02256
G1 X52.989 Y125.415 E.25275
G2 X53.302 Y125.74 I6.955 J-6.372 E.02256
G1 X56.878 Y122.164 E.25271
G2 X57.194 Y122.487 I6.327 J-5.867 E.02255
G1 X53.619 Y126.062 E.25258
G1 X53.936 Y126.383 E.02255
G1 X57.514 Y122.805 E.25282
G1 X57.835 Y123.122 E.02255
G1 X54.261 Y126.696 E.25254
G1 X54.585 Y127.01 E.02255
G1 X58.161 Y123.435 E.25262
G1 X58.489 Y123.745 E.02256
G1 X54.915 Y127.328 E.25285
G1 X55.243 Y127.629 E.02225
G1 X58.821 Y124.051 E.25282
G1 X59.157 Y124.354 E.02258
G1 X55.575 Y127.935 E.25306
G2 X55.912 Y128.237 I6.571 J-6.984 E.02259
G1 X59.492 Y124.656 E.25302
G2 X59.835 Y124.952 I5.791 J-6.366 E.02261
G1 X56.252 Y128.535 E.25321
G1 X56.592 Y128.833 E.0226
G1 X60.179 Y125.246 E.25351
G2 X60.525 Y125.539 I6.31 J-7.088 E.02263
G1 X56.937 Y129.126 E.25352
G1 X57.284 Y129.417 E.02264
G1 X60.877 Y125.825 E.25382
G1 X61.229 Y126.111 E.02267
G1 X57.633 Y129.707 E.25408
G1 X57.988 Y129.99 E.0227
G1 X61.588 Y126.39 E.25432
G1 X61.948 Y126.669 E.02273
G1 X58.344 Y130.272 E.25461
G2 X58.701 Y130.554 I6.035 J-7.277 E.02271
G1 X62.309 Y126.945 E.25499
G1 X62.678 Y127.215 E.02282
G1 X59.064 Y130.829 E.25533
G1 X59.428 Y131.104 E.02277
G1 X63.046 Y127.485 E.25568
G2 X63.419 Y127.75 I5.723 J-7.658 E.02287
G1 X59.796 Y131.374 E.25601
G1 X60.167 Y131.641 E.02284
G1 X63.795 Y128.013 E.25639
G2 X64.175 Y128.271 I5.575 J-7.764 E.02295
G1 X60.538 Y131.908 E.25694
G1 X60.916 Y132.168 E.02293
G1 X64.559 Y128.526 E.25739
G1 X64.943 Y128.78 E.02301
G1 X61.294 Y132.429 E.25783
G2 X61.679 Y132.682 I5.09 J-7.306 E.02302
G1 X65.333 Y129.028 E.25823
G1 X65.725 Y129.274 E.02313
G1 X62.065 Y132.934 E.25864
G1 X62.451 Y133.186 E.02304
G1 X66.122 Y129.515 E.2594
G1 X66.523 Y129.753 E.02327
G1 X62.842 Y133.433 E.26005
G1 X63.24 Y133.674 E.02322
G1 X66.923 Y129.991 E.26027
G1 X67.332 Y130.22 E.02343
G1 X63.637 Y133.915 E.2611
G1 X64.034 Y134.156 E.02322
G1 X67.741 Y130.449 E.26194
G2 X68.154 Y130.675 I4.894 J-8.473 E.0235
G1 X64.439 Y134.39 E.26253
G1 X64.849 Y134.618 E.02345
G1 X68.572 Y130.895 E.26305
G2 X68.992 Y131.114 I4.751 J-8.634 E.02365
G1 X65.259 Y134.847 E.26377
G1 X65.669 Y135.075 E.02345
G1 X69.418 Y131.326 E.26489
G1 X69.844 Y131.538 E.02378
G1 X66.082 Y135.3 E.26576
G1 X66.505 Y135.515 E.02371
G1 X70.277 Y131.744 E.26647
G1 X70.712 Y131.947 E.02399
G1 X66.928 Y135.73 E.26733
G1 X67.351 Y135.946 E.02371
G1 X71.15 Y132.147 E.26841
G1 X71.594 Y132.341 E.02421
G1 X67.781 Y136.154 E.26943
G1 X68.216 Y136.357 E.024
G1 X72.039 Y132.534 E.27014
G1 X72.492 Y132.719 E.02445
G1 X68.651 Y136.56 E.27139
G1 X69.087 Y136.763 E.024
G1 X72.945 Y132.905 E.27263
G2 X73.405 Y133.083 I3.638 J-8.702 E.02465
G1 X69.532 Y136.956 E.27365
G1 X69.98 Y137.146 E.02432
G1 X73.868 Y133.258 E.27469
G2 X74.334 Y133.431 I3.529 J-8.8 E.02481
G1 X70.429 Y137.336 E.27592
G2 X70.879 Y137.524 I2.757 J-5.955 E.02438
G1 X74.807 Y133.596 E.27756
G1 X75.28 Y133.762 E.02504
G1 X71.341 Y137.701 E.27833
G1 X71.803 Y137.877 E.02471
G1 X75.761 Y133.919 E.27968
G1 X76.244 Y134.074 E.02534
G1 X72.265 Y138.053 E.28112
G2 X72.728 Y138.228 I2.595 J-6.158 E.02474
G1 X76.735 Y134.221 E.2831
G1 X77.227 Y134.367 E.02566
G1 X73.205 Y138.39 E.28422
G1 X73.681 Y138.551 E.02514
G1 X77.725 Y134.508 E.28571
G1 X78.227 Y134.644 E.02601
G1 X74.158 Y138.713 E.28754
G2 X74.642 Y138.868 I2.455 J-6.854 E.02538
G1 X78.736 Y134.774 E.28927
G1 X79.248 Y134.899 E.02638
G1 X75.132 Y139.015 E.29084
G1 X75.623 Y139.163 E.0256
G1 X79.766 Y135.02 E.29271
G1 X80.294 Y135.13 E.02696
G1 X76.114 Y139.31 E.29535
G1 X76.62 Y139.442 E.02614
G1 X80.822 Y135.24 E.29691
G1 X81.351 Y135.35 E.02696
G1 X77.126 Y139.574 E.29848
G1 X77.633 Y139.706 E.02614
G1 X81.888 Y135.451 E.30069
G1 X82.433 Y135.544 E.02761
G1 X78.142 Y139.835 E.30319
G1 X78.664 Y139.951 E.02674
G1 X82.982 Y135.633 E.30509
G1 X83.54 Y135.714 E.02814
G1 X79.187 Y140.067 E.30756
G1 X79.709 Y140.182 E.02674
G1 X84.1 Y135.792 E.31024
G1 X84.671 Y135.859 E.02871
G1 X80.245 Y140.285 E.31269
G1 X80.784 Y140.385 E.02736
G1 X85.243 Y135.925 E.31507
G1 X85.826 Y135.98 E.02928
G1 X81.323 Y140.484 E.31825
G2 X81.871 Y140.574 I1.819 J-9.438 E.02779
G1 X86.415 Y136.03 E.32106
G1 X87.012 Y136.072 E.02988
G1 X82.428 Y140.656 E.32389
G1 X82.984 Y140.737 E.0281
G1 X87.614 Y136.108 E.32713
G1 X88.225 Y136.134 E.03059
G1 X83.541 Y140.819 E.33103
G1 X84.116 Y140.882 E.02892
G1 X88.843 Y136.155 E.334
G1 X89.469 Y136.168 E.03128
G1 X84.691 Y140.945 E.33758
G1 X85.267 Y141.008 E.02892
G1 X90.107 Y136.168 E.34201
G1 X90.748 Y136.165 E.03203
G1 X85.859 Y141.054 E.34544
G1 X86.453 Y141.098 E.02977
G1 X91.405 Y136.147 E.34985
G2 X92.065 Y136.125 I-.145 J-14.164 E.03302
G1 X87.047 Y141.142 E.35453
G2 X87.661 Y141.167 I.64 J-8.3 E.03069
G1 X92.739 Y136.088 E.35883
G2 X93.424 Y136.042 I-.708 J-15.398 E.03431
G1 X88.277 Y141.19 E.36374
G1 X88.892 Y141.212 E.03077
G1 X94.118 Y135.987 E.36924
G1 X94.827 Y135.915 E.03564
G1 X89.522 Y141.22 E.37485
G1 X90.161 Y141.22 E.03189
G1 X95.547 Y135.834 E.38057
G1 X96.278 Y135.741 E.03683
G1 X90.799 Y141.22 E.38714
G2 X91.458 Y141.2 I.047 J-9.002 E.03295
G1 X97.026 Y135.631 E.39344
G2 X97.789 Y135.507 I-2.216 J-15.949 E.03863
G1 X92.12 Y141.175 E.40054
G1 X92.783 Y141.151 E.03313
M73 P72 R7
G1 X98.564 Y135.37 E.40848
G2 X99.364 Y135.209 I-2.683 J-15.354 E.04077
G1 X93.469 Y141.103 E.41649
G1 X94.158 Y141.052 E.03452
G1 X100.183 Y135.028 E.42567
G1 X101.023 Y134.826 E.04316
G1 X94.854 Y140.995 E.43587
G1 X95.571 Y140.917 E.03602
G1 X101.868 Y134.619 E.44497
G1 X102.751 Y134.374 E.04579
G1 X96.287 Y140.838 E.45673
G2 X97.027 Y140.737 I-1.077 J-10.643 E.03728
G1 X103.664 Y134.1 E.46897
G2 X104.357 Y133.88 I-3.856 J-13.35 E.03633
G1 X104.605 Y133.797 E.01309
G1 X97.773 Y140.629 E.48274
G2 X98.533 Y140.507 I-1.28 J-10.438 E.03845
G1 X105.58 Y133.46 E.49795
G2 X106.595 Y133.084 I-6.674 J-19.549 E.05408
G1 X99.314 Y140.365 E.51448
G1 X100.094 Y140.222 E.03965
G1 X107.656 Y132.661 E.53429
G2 X108.776 Y132.179 I-16.995 J-41.031 E.06095
G1 X100.911 Y140.044 E.55579
G1 X101.73 Y139.863 E.04193
G1 X109.966 Y131.628 E.58194
G2 X111.237 Y130.995 I-11.42 J-24.531 E.07096
G1 X102.583 Y139.648 E.61145
G1 X103.45 Y139.42 E.04475
G1 X112.624 Y130.246 E.64824
G2 X114.175 Y129.334 I-18.724 J-33.596 E.0899
G1 X104.327 Y139.181 E.69579
G1 X105.243 Y138.903 E.04782
G1 X115.982 Y128.165 E.75876
G2 X118.028 Y126.69 I-60.911 J-86.674 E.12604
G1 X118.333 Y126.452 E.01933
G1 X106.181 Y138.604 E.85866
G2 X107.164 Y138.259 I-6.087 J-18.933 E.05205
G1 X138.265 Y107.159 E2.19753
G3 X137.896 Y108.165 I-21.157 J-7.168 E.05354
G1 X108.161 Y137.901 E2.10109
G1 X109.227 Y137.473 E.05739
G1 X137.485 Y109.215 E1.9967
G3 X137.217 Y109.872 I-14.774 J-5.653 E.03547
G1 X137.025 Y110.312 E.02401
G1 X110.315 Y137.023 E1.8873
G1 X111.465 Y136.511 E.06289
G1 X136.509 Y111.468 E1.76952
G3 X136.178 Y112.177 I-61.851 J-28.396 E.03911
G1 X135.927 Y112.687 E.02839
G1 X112.696 Y135.918 E1.64149
G2 X114.01 Y135.242 I-8.569 J-18.277 E.07384
G1 X135.257 Y113.995 E1.50129
G3 X134.479 Y115.412 I-50.922 J-27.055 E.08076
G1 X115.426 Y134.465 E1.34629
G2 X117.004 Y133.525 I-15.351 J-27.57 E.0918
G1 X133.533 Y116.996 E1.16795
G3 X132.346 Y118.821 I-39.914 J-24.658 E.1088
G1 X118.812 Y132.356 E.95633
G2 X121.099 Y130.707 I-28.387 J-41.789 E.14086
G1 X130.696 Y121.11 E.67813
G3 X127.403 Y125.003 I-40.721 J-31.109 E.25488
G3 X126.599 Y125.843 I-18.27 J-16.667 E.05808
G1 X122.993 Y129.451 E.25488
M106 S102
M204 S10000
G1 X125.068 Y119.717 F42000
M106 S229.5
G1 F3000
M204 S6000
G1 X138.601 Y106.183 E.95626
G1 X138.91 Y105.237 E.04974
G1 X128.174 Y115.973 E.75857
G2 X129.342 Y114.166 I-37.037 J-25.23 E.10747
G1 X139.183 Y104.326 E.69535
G2 X139.431 Y103.439 I-20.219 J-6.145 E.04602
G1 X130.243 Y112.627 E.64923
G2 X130.999 Y111.233 I-41.48 J-23.392 E.07924
G1 X139.933 Y102.299 E.63125
M106 S102
; WIPE_START
G1 X138.519 Y103.713 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X145.977 Y102.092 Z3.6 F42000
G1 X149.937 Y101.231 Z3.6
G1 Z3.2
G1 E.8 F1800
M106 S229.5
G1 F3000
M204 S6000
G1 X150.228 Y100.939 E.02059
G1 X150.228 Y100.301 E.03189
G1 X149.501 Y101.028 E.05138
G1 X148.863 Y101.028 E.03189
G1 X150.228 Y99.663 E.09648
G1 X150.228 Y99.025 E.03189
G1 X148.224 Y101.028 E.14158
G1 X147.586 Y101.028 E.03189
G1 X150.228 Y98.386 E.18668
G1 X150.228 Y97.748 E.03189
G1 X146.948 Y101.028 E.23178
G1 X146.31 Y101.028 E.03189
G1 X150.228 Y97.11 E.27688
G1 X150.228 Y96.471 E.03189
G1 X145.671 Y101.028 E.32198
G1 X145.033 Y101.028 E.03189
G1 X150.228 Y95.833 E.36708
G1 X150.228 Y95.195 E.03189
G1 X144.395 Y101.028 E.41218
G1 X143.757 Y101.028 E.03189
G1 X150.228 Y94.557 E.45728
G1 X150.228 Y93.918 E.03189
G1 X143.118 Y101.028 E.50238
G1 X142.48 Y101.028 E.03189
G1 X150.228 Y93.28 E.54748
G1 X150.228 Y92.642 E.03189
G1 X141.842 Y101.028 E.59258
G1 X141.203 Y101.028 E.03189
G1 X150.228 Y92.003 E.63768
G1 X150.228 Y91.365 E.03189
G1 X140.565 Y101.028 E.68278
G1 X140.04 Y101.028 E.02626
G1 X139.866 Y101.727 E.03599
G1 X131.633 Y109.96 E.58171
G2 X132.177 Y108.778 I-24.311 J-11.898 E.065
G1 X150.228 Y90.727 E1.27548
G1 X150.228 Y90.089 E.03189
G1 X132.657 Y107.659 E1.24153
M73 P73 R7
G2 X133.083 Y106.596 I-20.097 J-8.652 E.05723
G1 X150.228 Y89.45 E1.21148
G1 X150.228 Y88.812 E.03189
G1 X133.462 Y105.578 E1.18469
G2 X133.802 Y104.6 I-20.26 J-7.596 E.05178
G1 X150.228 Y88.174 E1.16064
G1 X150.228 Y87.536 E.03189
G1 X134.105 Y103.659 E1.13926
G1 X134.373 Y102.752 E.04726
G1 X150.228 Y86.897 E1.12028
G1 X150.228 Y86.259 E.03189
G1 X134.616 Y101.872 E1.10317
G2 X134.837 Y101.012 I-17.772 J-5.033 E.04435
G1 X150.228 Y85.621 E1.08754
G1 X150.228 Y84.982 E.03189
G1 X135.032 Y100.179 E1.07377
G1 X135.199 Y99.373 E.04113
G1 X150.228 Y84.344 E1.06192
G1 X150.228 Y83.706 E.03189
G1 X135.367 Y98.567 E1.05008
G2 X135.506 Y97.79 I-11.061 J-2.38 E.03946
G1 X150.228 Y83.068 E1.04025
G1 X150.228 Y82.429 E.03189
G1 X135.632 Y97.025 E1.03135
G1 X135.74 Y96.279 E.03769
G1 X150.228 Y81.791 E1.0237
G1 X150.228 Y81.153 E.03189
G1 X135.834 Y95.547 E1.01711
G1 X135.919 Y94.824 E.03642
G1 X150.228 Y80.514 E1.01106
G1 X150.228 Y79.876 E.03189
G1 X135.984 Y94.121 E1.0065
G2 X136.043 Y93.423 I-14.514 J-1.585 E.03498
G1 X150.228 Y79.238 E1.00231
G1 X150.228 Y78.972 E.0133
G1 X149.856 Y78.972 E.01859
G1 X136.089 Y92.738 E.97273
G2 X136.122 Y92.068 I-13.972 J-1.007 E.03354
G1 X149.218 Y78.972 E.92536
G1 X148.579 Y78.972 E.03189
G1 X136.15 Y91.401 E.87822
G1 X136.163 Y90.75 E.03253
G1 X147.941 Y78.972 E.83222
G1 X147.303 Y78.972 E.03189
G1 X136.169 Y90.106 E.78673
G1 X136.166 Y89.47 E.03175
G1 X146.665 Y78.972 E.74182
G1 X146.026 Y78.972 E.03189
G1 X136.154 Y88.844 E.69755
G1 X136.136 Y88.224 E.03097
G1 X145.388 Y78.972 E.65377
G1 X144.75 Y78.972 E.03189
G1 X136.107 Y87.614 E.61066
G2 X136.075 Y87.009 I-13.594 J.434 E.0303
G1 X144.112 Y78.972 E.56788
G1 X143.473 Y78.972 E.03189
G1 X136.03 Y86.416 E.52597
G2 X135.981 Y85.826 I-12.035 J.693 E.02957
G1 X142.835 Y78.972 E.48429
G1 X142.197 Y78.972 E.03189
G1 X135.923 Y85.246 E.44332
G2 X135.862 Y84.669 I-11.061 J.875 E.02901
G1 X141.558 Y78.972 E.40252
G1 X140.92 Y78.972 E.03189
G1 X135.79 Y84.102 E.36251
G2 X135.717 Y83.537 I-11.855 J1.24 E.02849
G1 X140.282 Y78.972 E.32256
G1 X140.041 Y78.972 E.01205
G1 X139.961 Y78.655 E.01634
G1 X135.633 Y82.983 E.30581
G2 X135.546 Y82.432 I-11.527 J1.541 E.02788
G1 X139.832 Y78.145 E.30288
G1 X139.704 Y77.635 E.02626
G1 X135.45 Y81.889 E.30056
G2 X135.353 Y81.347 I-10.397 J1.575 E.02749
G1 X139.575 Y77.126 E.2983
G1 X139.446 Y76.616 E.02626
G1 X135.245 Y80.817 E.29684
G1 X135.137 Y80.287 E.02704
G1 X139.307 Y76.117 E.29463
G1 X139.165 Y75.621 E.02577
G1 X135.02 Y79.766 E.29289
G1 X134.9 Y79.248 E.02659
G1 X139.021 Y75.127 E.29117
G1 X138.868 Y74.641 E.02544
G1 X134.774 Y78.735 E.28929
G1 X134.644 Y78.227 E.02621
G1 X138.716 Y74.155 E.28772
G2 X138.554 Y73.678 I-9.86 J3.079 E.02515
G1 X134.508 Y77.725 E.28592
G1 X134.368 Y77.226 E.02588
G1 X138.392 Y73.202 E.28433
G2 X138.227 Y72.729 I-9.921 J3.188 E.02505
G1 X134.222 Y76.734 E.28304
G1 X134.072 Y76.246 E.02554
G1 X138.056 Y72.262 E.28149
G1 X138.005 Y72.124 E.00734
G2 X137.884 Y71.795 I-7.033 J2.411 E.01749
G1 X133.919 Y75.76 E.28015
G1 X133.759 Y75.282 E.0252
G1 X137.704 Y71.338 E.27871
G1 X137.523 Y70.88 E.02459
G1 X133.599 Y74.804 E.27727
G2 X133.429 Y74.335 I-35.66 J12.659 E.0249
G1 X137.339 Y70.426 E.27624
G1 X137.149 Y69.977 E.02434
G1 X133.259 Y73.867 E.27489
M73 P74 R7
G2 X133.084 Y73.405 I-8.911 J3.116 E.02473
G1 X136.96 Y69.528 E.27389
M73 P74 R6
G1 X136.762 Y69.088 E.02413
G1 X132.903 Y72.947 E.27267
G2 X132.722 Y72.489 I-9.777 J3.603 E.02458
G1 X136.564 Y68.647 E.27149
G2 X136.361 Y68.213 I-9.173 J4.042 E.02398
G1 X132.533 Y72.041 E.27046
G1 X132.343 Y71.592 E.02434
G1 X136.154 Y67.781 E.26926
G1 X135.948 Y67.349 E.02392
G1 X132.146 Y71.151 E.26863
G1 X131.949 Y70.71 E.02413
G1 X135.73 Y66.928 E.26719
G1 X135.511 Y66.509 E.02364
G1 X131.743 Y70.277 E.26624
G1 X131.537 Y69.845 E.02392
G1 X135.293 Y66.089 E.26536
G1 X135.074 Y65.67 E.02364
G1 X131.327 Y69.416 E.26472
G1 X131.112 Y68.993 E.02371
G1 X134.853 Y65.253 E.26432
G1 X134.622 Y64.845 E.0234
G1 X130.897 Y68.571 E.26323
G2 X130.673 Y68.155 I-18.329 J9.583 E.02355
G1 X134.391 Y64.438 E.26269
G2 X134.158 Y64.033 I-8.582 J4.684 E.02335
G1 X130.449 Y67.742 E.26205
G2 X130.222 Y67.33 I-7.974 J4.134 E.02347
G1 X133.919 Y63.634 E.26121
G1 X133.68 Y63.234 E.02325
G1 X129.988 Y66.926 E.26083
G1 X129.755 Y66.521 E.02335
G1 X133.434 Y62.842 E.25996
G1 X133.187 Y62.45 E.02313
G1 X129.515 Y66.122 E.25945
G1 X129.274 Y65.726 E.0232
G1 X132.937 Y62.063 E.25883
G1 X132.682 Y61.679 E.02301
G1 X129.028 Y65.333 E.2582
G1 X128.779 Y64.944 E.02309
G1 X132.428 Y61.295 E.25783
G2 X132.168 Y60.916 I-7.491 J4.857 E.02294
G1 X128.527 Y64.557 E.25728
G1 X128.27 Y64.176 E.02297
G1 X131.905 Y60.541 E.25687
G1 X131.642 Y60.165 E.0229
G1 X128.013 Y63.795 E.25646
G2 X127.75 Y63.42 I-7.424 J4.926 E.0229
G1 X131.373 Y59.796 E.25603
G1 X131.103 Y59.429 E.02281
G1 X127.484 Y63.047 E.25567
G1 X127.424 Y62.963 E.00515
G2 X127.217 Y62.676 I-6.119 J4.189 E.0177
G1 X130.83 Y59.063 E.25526
G1 X130.551 Y58.703 E.02273
G1 X126.944 Y62.311 E.25489
G1 X126.671 Y61.946 E.02278
G1 X130.273 Y58.344 E.25451
G2 X129.992 Y57.987 I-7.581 J5.673 E.02271
G1 X126.39 Y61.588 E.25446
G1 X126.109 Y61.231 E.02271
G1 X129.705 Y57.635 E.2541
G1 X129.419 Y57.283 E.02267
G1 X125.826 Y60.875 E.25384
G1 X125.537 Y60.526 E.02265
G1 X129.126 Y56.937 E.25358
G1 X128.832 Y56.593 E.02262
G1 X125.248 Y60.177 E.25322
G2 X124.951 Y59.835 I-7.373 J6.101 E.02261
G1 X128.537 Y56.249 E.25339
G2 X128.236 Y55.912 I-6.575 J5.583 E.02259
G1 X124.655 Y59.494 E.25306
G2 X124.355 Y59.155 I-6.611 J5.537 E.0226
G1 X127.933 Y55.577 E.25283
G1 X127.631 Y55.241 E.02258
G1 X124.05 Y58.822 E.25302
G1 X123.745 Y58.489 E.02257
G1 X127.321 Y54.912 E.25272
G1 X127.011 Y54.584 E.02256
G1 X123.433 Y58.163 E.25285
G1 X123.116 Y57.841 E.02255
G1 X126.698 Y54.259 E.25307
G1 X126.381 Y53.938 E.02255
G1 X122.8 Y57.519 E.25301
G1 X122.484 Y57.197 E.02255
G1 X126.064 Y53.617 E.25296
G2 X125.739 Y53.303 I-6.821 J6.73 E.02256
G1 X122.165 Y56.877 E.25251
G1 X121.838 Y56.566 E.02256
G1 X125.414 Y52.99 E.2527
G1 X125.089 Y52.676 E.02255
G1 X121.51 Y56.255 E.25288
G2 X121.179 Y55.949 I-6.042 J6.198 E.02257
G1 X124.757 Y52.37 E.25282
G1 X124.424 Y52.065 E.02257
G1 X120.843 Y55.646 E.25306
G1 X120.507 Y55.344 E.02258
G1 X124.088 Y51.763 E.25302
G1 X123.748 Y51.465 E.0226
G1 X120.164 Y55.048 E.25319
G1 X119.82 Y54.754 E.02262
G1 X123.408 Y51.167 E.25348
G2 X123.063 Y50.873 I-5.882 J6.559 E.02262
G1 X119.475 Y54.461 E.25352
G1 X119.123 Y54.175 E.02267
G1 X122.714 Y50.583 E.25377
G1 X122.366 Y50.293 E.02265
G1 X118.771 Y53.889 E.25402
G2 X118.412 Y53.609 I-5.986 J7.329 E.02273
G1 X122.012 Y50.009 E.2544
G1 X121.656 Y49.727 E.0227
G1 X118.052 Y53.331 E.25466
G2 X117.69 Y53.055 I-5.445 J6.758 E.02275
G1 X121.298 Y49.446 E.25496
G1 X120.935 Y49.171 E.02276
G1 X117.322 Y52.785 E.25532
G1 X116.954 Y52.515 E.02282
G1 X120.572 Y48.896 E.25567
G2 X120.204 Y48.626 I-6.256 J8.144 E.02282
G1 X116.58 Y52.249 E.25602
G1 X116.204 Y51.987 E.02291
G1 X119.833 Y48.358 E.25642
G2 X119.461 Y48.092 I-6.108 J8.156 E.02286
G1 X115.825 Y51.728 E.25692
G1 X115.441 Y51.474 E.02301
G1 X119.083 Y47.832 E.25735
G1 X118.705 Y47.571 E.02293
G1 X115.057 Y51.22 E.25778
G2 X114.666 Y50.972 I-5.344 J8.02 E.02312
G1 X118.321 Y47.317 E.25828
G1 X117.935 Y47.065 E.02305
G1 X114.274 Y50.726 E.25866
G2 X113.877 Y50.485 I-5.101 J7.947 E.02321
G1 X117.548 Y46.813 E.25941
G2 X117.157 Y46.567 I-3.563 J5.224 E.02313
G1 X113.477 Y50.247 E.26001
G2 X113.077 Y50.009 I-4.791 J7.608 E.02327
G1 X116.758 Y46.327 E.26012
G1 X116.359 Y46.088 E.02324
G1 X112.667 Y49.78 E.26085
G1 X112.258 Y49.551 E.02343
G1 X115.96 Y45.848 E.26158
G1 X115.562 Y45.609 E.02324
G1 X111.845 Y49.325 E.26258
G1 X111.428 Y49.104 E.0236
G1 X115.155 Y45.377 E.26334
G1 X114.743 Y45.151 E.02348
G1 X111.008 Y48.886 E.26395
G1 X110.582 Y48.674 E.02378
G1 X114.332 Y44.924 E.26497
G2 X113.917 Y44.7 I-3.638 J6.254 E.02354
G1 X110.156 Y48.461 E.26576
G2 X109.723 Y48.256 I-6.411 J12.968 E.02394
G1 X113.494 Y44.485 E.26647
G1 X113.071 Y44.27 E.02371
G1 X109.288 Y48.053 E.26734
G2 X108.85 Y47.853 I-4.401 J9.059 E.02407
G1 X112.648 Y44.054 E.26842
G2 X112.219 Y43.845 I-3.203 J6.041 E.02386
G1 X108.406 Y47.659 E.26943
G2 X107.96 Y47.466 I-4.141 J8.954 E.02425
G1 X111.784 Y43.642 E.27015
G1 X111.348 Y43.44 E.024
G1 X107.507 Y47.28 E.27139
G1 X107.054 Y47.095 E.02445
G1 X110.913 Y43.237 E.27263
G2 X110.467 Y43.044 I-2.99 J6.303 E.02426
G1 X106.595 Y46.916 E.27361
G1 X106.133 Y46.74 E.02471
G1 X110.019 Y42.854 E.27459
G1 X109.571 Y42.664 E.02432
G1 X105.665 Y46.57 E.27601
G1 X105.193 Y46.403 E.02498
G1 X109.121 Y42.475 E.27753
G1 X108.66 Y42.298 E.02469
G1 X104.719 Y46.239 E.27843
G1 X104.238 Y46.082 E.02531
G1 X108.198 Y42.121 E.27987
G1 X107.737 Y41.944 E.02469
G1 X103.756 Y45.926 E.28132
G2 X103.266 Y45.778 I-3.332 J10.148 E.02559
G1 X107.269 Y41.775 E.28284
G1 X106.793 Y41.612 E.02511
G1 X102.774 Y45.631 E.28397
G2 X102.273 Y45.493 I-3.117 J10.353 E.02594
G1 X106.317 Y41.449 E.28574
G1 X105.842 Y41.287 E.02511
G1 X101.772 Y45.356 E.28758
G2 X101.264 Y45.226 I-2.73 J9.595 E.02621
G1 X105.357 Y41.133 E.28923
G1 X104.867 Y40.985 E.02559
G1 X100.751 Y45.101 E.29081
G2 X100.235 Y44.978 I-2.795 J10.632 E.02649
G1 X104.376 Y40.837 E.29261
G2 X103.885 Y40.69 I-2.33 J6.867 E.02561
G1 X99.712 Y44.864 E.29491
G2 X99.184 Y44.753 I-2.565 J10.949 E.02695
G1 X103.38 Y40.557 E.2965
G1 X102.875 Y40.424 E.02611
G1 X98.649 Y44.649 E.29856
G2 X98.113 Y44.548 I-2.204 J10.18 E.0273
G1 X102.37 Y40.291 E.30078
G2 X101.854 Y40.168 I-1.918 J6.887 E.02647
G1 X97.566 Y44.456 E.30301
G1 X97.019 Y44.365 E.0277
G1 X101.333 Y40.051 E.30481
G1 X100.811 Y39.934 E.0267
G1 X96.461 Y44.285 E.30742
G2 X95.899 Y44.208 I-2.047 J12.791 E.0283
G1 X100.29 Y39.818 E.31022
G2 X99.754 Y39.715 I-1.648 J7.173 E.02726
G1 X95.33 Y44.139 E.3126
G2 X94.754 Y44.076 I-1.598 J11.977 E.02893
G1 X99.215 Y39.615 E.31521
G1 X98.677 Y39.516 E.02736
G1 X94.172 Y44.02 E.3183
G2 X93.585 Y43.97 I-1.347 J12.157 E.02947
G1 X98.129 Y39.426 E.32107
G1 X97.573 Y39.343 E.02805
G1 X92.989 Y43.927 E.3239
G2 X92.384 Y43.893 I-.994 J12.586 E.03028
G1 X97.018 Y39.26 E.32741
G2 X96.457 Y39.182 I-1.895 J11.599 E.02828
G1 X91.775 Y43.864 E.33084
G2 X91.155 Y43.846 I-.914 J20.994 E.03101
G1 X95.889 Y39.112 E.33451
G2 X95.31 Y39.053 I-1.554 J12.298 E.02908
G1 X90.53 Y43.833 E.33774
G2 X89.894 Y43.831 I-.353 J13.223 E.03181
G1 X94.729 Y38.995 E.34169
G2 X94.145 Y38.942 I-1.242 J10.31 E.02933
G1 X89.25 Y43.836 E.34582
G1 X88.595 Y43.853 E.03276
G1 X93.548 Y38.9 E.35001
M73 P75 R6
G1 X92.952 Y38.858 E.02987
G1 X87.933 Y43.877 E.35466
G1 X87.259 Y43.912 E.03368
G1 X92.337 Y38.834 E.35877
G1 X91.72 Y38.813 E.03083
G1 X86.575 Y43.958 E.36357
G2 X85.882 Y44.013 I.766 J14.055 E.03475
G1 X91.104 Y38.791 E.36898
G2 X90.48 Y38.777 I-.51 J8.401 E.03117
G1 X85.172 Y44.085 E.37507
G2 X84.453 Y44.166 I1.187 J13.788 E.03616
G1 X89.84 Y38.778 E.38069
G1 X89.201 Y38.779 E.03196
G1 X83.721 Y44.259 E.38716
G2 X82.973 Y44.369 I5.025 J36.813 E.03778
G1 X88.548 Y38.794 E.39388
G2 X87.883 Y38.82 I.167 J12.723 E.03322
G1 X82.21 Y44.493 E.40085
G1 X81.435 Y44.63 E.03931
G1 X87.21 Y38.856 E.40802
G1 X86.536 Y38.891 E.0337
G1 X80.636 Y44.791 E.4169
G2 X79.822 Y44.967 I3.277 J17.137 E.04162
G1 X85.839 Y38.949 E.4252
G1 X85.138 Y39.012 E.03517
G1 X78.987 Y45.163 E.43464
G1 X78.131 Y45.381 E.04411
G1 X84.437 Y39.075 E.44555
G2 X83.706 Y39.168 I.888 J9.949 E.03681
G1 X77.246 Y45.628 E.45651
G2 X76.337 Y45.899 I5.186 J19.075 E.04739
G1 X82.975 Y39.261 E.46906
G2 X82.226 Y39.371 I1.208 J10.788 E.03782
G1 X75.394 Y46.203 E.48278
G2 X74.42 Y46.539 I6.493 J20.428 E.05146
G1 X81.464 Y39.495 E.49772
G1 X81.046 Y39.563 E.02116
G2 X80.693 Y39.628 I.709 J4.853 E.01795
G1 X73.402 Y46.919 E.51515
G2 X72.34 Y47.343 I7.559 J20.472 E.05717
G1 X79.894 Y39.788 E.53382
G1 X79.096 Y39.948 E.04069
G1 X71.221 Y47.823 E.55644
G2 X70.035 Y48.371 I11.067 J25.522 E.06527
G1 X78.263 Y40.143 E.5814
G1 X77.424 Y40.344 E.04311
G1 X68.766 Y49.002 E.61178
G2 X67.374 Y49.755 I31.691 J60.205 E.07906
G1 X76.554 Y40.575 E.64861
G1 X75.671 Y40.82 E.04578
G1 X65.829 Y50.662 E.6954
G2 X64.013 Y51.84 I28.985 J46.676 E.10818
G1 X74.751 Y41.102 E.75874
G1 X73.819 Y41.396 E.04882
G1 X61.669 Y53.545 E.85847
G2 X53.551 Y61.663 I28.295 J36.413 E.57509
G1 X41.399 Y73.815 E.85866
G1 X41.091 Y74.762 E.04974
G1 X51.828 Y64.025 E.75864
G2 X50.659 Y65.832 I37.131 J25.292 E.10749
G1 X40.818 Y75.673 E.69541
G2 X40.569 Y76.56 I20.268 J6.159 E.04602
G1 X49.758 Y67.372 E.64927
G2 X49.002 Y68.766 I28.66 J16.442 E.07925
G1 X40.345 Y77.423 E.61168
G1 X40.134 Y78.272 E.04371
G1 X48.813 Y69.593 E.61321
M106 S102
M204 S10000
G1 X41.402 Y73.174 F42000
M106 S229.5
G1 F3000
M204 S6000
G1 X72.831 Y41.745 E2.22074
G2 X71.838 Y42.1 I4.267 J13.511 E.0527
G1 X42.106 Y71.832 E2.10083
G3 X42.515 Y70.784 I22.406 J8.151 E.0562
G1 X70.777 Y42.523 E1.99689
G2 X69.678 Y42.984 I5.737 J15.226 E.05955
G1 X42.975 Y69.686 E1.88676
G3 X43.492 Y68.531 I24.529 J10.282 E.06324
G1 X68.534 Y43.489 E1.76945
G2 X67.302 Y44.083 I7.409 J16.943 E.06838
G1 X44.073 Y67.312 E1.64129
G3 X44.742 Y66.004 I49.749 J24.638 E.07339
G1 X65.992 Y44.755 E1.50145
G2 X64.571 Y45.537 I10.509 J20.761 E.08107
G1 X45.522 Y64.586 E1.34595
G3 X46.467 Y63.003 I33.626 J18.995 E.09212
G1 X62.985 Y46.485 E1.16715
G2 X61.179 Y47.653 I16.96 J28.207 E.10752
G1 X47.655 Y61.177 E.95555
G1 X47.76 Y61.022 E.00934
G3 X49.306 Y58.888 I41.305 J28.278 E.13166
G1 X58.896 Y49.297 E.67767
G1 X58.736 Y49.422 E.01015
G2 X53.792 Y53.763 I31.55 J40.92 E.32895
G1 X50.562 Y56.993 E.22821
M106 S102
; CHANGE_LAYER
; Z_HEIGHT: 3.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F3000
G1 X51.976 Y55.579 E-.76
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 17/20
; update layer progress
M73 L17
M991 S0 P16 ;notify layer change
; OBJECT_ID: 15
M204 S10000
G17
G3 Z3.6 I-.91 J.808 P1  F42000
G1 X116.006 Y127.7 Z3.6
G1 Z3.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F5895.652
M204 S6000
G1 X115.611 Y127.967 E.01536
G3 X89.4 Y44.202 I-25.617 J-37.968 E5.48206
G1 X89.836 Y44.198 E.01402
G3 X116.432 Y127.4 I.158 J45.801 E3.72578
G1 X116.055 Y127.665 E.0148
M204 S250
G1 X115.783 Y127.377 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6364.704
M204 S5000
G1 X115.391 Y127.643 E.01413
G3 X89.405 Y44.594 I-25.397 J-37.643 E5.03458
G1 X89.837 Y44.59 E.01285
G3 X116.206 Y127.08 I.157 J45.409 E3.42166
G1 X115.833 Y127.342 E.01359
; WIPE_START
M204 S6000
G1 X115.391 Y127.643 E-.20304
G1 X114.566 Y128.192 E-.37651
G1 X114.163 Y128.443 E-.18046
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X106.988 Y125.84 Z3.8 F42000
G1 X39.628 Y101.398 Z3.8
G1 Z3.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F5895.652
M204 S6000
G1 X29.402 Y101.398 E.32883
G1 X29.402 Y78.602 E.73303
G1 X39.671 Y78.602 E.33022
G3 X90.676 Y38.406 I50.342 J11.422 E2.25843
G3 X140.329 Y78.602 I-.695 J51.624 E2.2149
G1 X150.598 Y78.602 E.33021
G1 X150.598 Y101.398 E.73303
G1 X140.329 Y101.398 E.33021
G3 X39.675 Y101.414 I-50.329 J-11.415 E4.47268
M204 S250
G1 X39.363 Y101.79 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6364.704
M204 S5000
G1 X29.01 Y101.79 E.30838
G1 X29.01 Y78.21 E.70237
G1 X39.363 Y78.21 E.30838
G3 X90.681 Y38.014 I50.647 J11.805 E2.09849
M73 P76 R6
G3 X140.637 Y78.21 I-.696 J52.006 E2.0579
G1 X150.99 Y78.21 E.30838
G1 X150.99 Y101.79 E.70237
G1 X140.637 Y101.79 E.30838
G3 X39.377 Y101.848 I-50.637 J-11.802 E4.15442
; WIPE_START
M204 S6000
G1 X37.377 Y101.837 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G17
G3 Z3.8 I1.217 J0 P1  F42000
;===================== date: 20250206 =====================

; don't support timelapse gcode in spiral_mode and by object sequence for I3 structure printer
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
G92 E0
G1 Z3.8
G1 X0 Y90 F18000 ; move to safe pos
G1 X-13.0 F3000 ; move to safe pos
M400
M1004 S5 P1  ; external shutter
M400 P300
M971 S11 C11 O0
G92 E0
G1 X0 F18000
M623

; SKIPTYPE: head_wrap_detect
M622.1 S1
M1002 judge_flag g39_3rd_layer_detect_flag
M622 J1
    ; enable nozzle clog detect at 3rd layer
    


    M622.1 S1
    M1002 judge_flag g39_detection_flag
    M622 J1
      
        M622.1 S0
        M1002 judge_flag g39_mass_exceed_flag
        M622 J1
        
            G392 S0
            M400
            G90
            M83
            M204 S5000
            G0 Z3.8 F4000
            G39.3 S1
            G0 Z3.8 F4000
            G392 S0
          
        M623
    
    M623
M623
; SKIPPABLE_END




G1 X39.92 Y101.714 F42000
G1 Z3.4
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.42124
G1 F6343.835
M204 S6000
G1 X48.634 Y110.428 E.3683
G2 X49.193 Y111.522 I21.195 J-10.136 E.0367
G1 X40.334 Y102.663 E.37439
G1 X40.515 Y103.379 E.02205
G1 X49.839 Y112.703 E.39409
G2 X50.606 Y114.006 I27.53 J-15.341 E.04517
G1 X40.722 Y104.121 E.41777
G2 X40.944 Y104.878 I17.474 J-4.727 E.02361
G1 X51.533 Y115.467 E.44753
G2 X52.756 Y117.225 I43.513 J-28.961 E.06397
G1 X41.183 Y105.653 E.48907
G2 X41.45 Y106.454 I19.238 J-5.955 E.02525
G1 X73.531 Y138.535 E1.35582
G1 X74.334 Y138.804 E.02533
G1 X62.764 Y127.233 E.48899
G2 X64.526 Y128.46 I24.961 J-33.967 E.06417
G1 X75.119 Y139.053 E.44769
G1 X75.877 Y139.276 E.02359
G1 X66.002 Y129.401 E.41735
G2 X67.292 Y130.156 I15.066 J-24.265 E.04467
G1 X76.619 Y139.483 E.39419
G1 X77.34 Y139.669 E.02227
G1 X68.473 Y130.802 E.37474
G2 X69.565 Y131.359 I12.135 J-22.456 E.03661
G1 X78.06 Y139.854 E.35906
G1 X78.746 Y140.005 E.02098
G1 X70.591 Y131.85 E.34465
G2 X71.565 Y132.289 I9.692 J-20.209 E.03192
G1 X79.432 Y140.156 E.33247
G2 X80.11 Y140.299 I2.276 J-9.089 E.02073
G1 X72.49 Y132.679 E.32203
G2 X73.381 Y133.035 I7.236 J-16.831 E.02866
G1 X80.764 Y140.417 E.31201
G1 X81.417 Y140.536 E.01984
G1 X74.241 Y133.36 E.30326
G1 X75.064 Y133.647 E.02602
G1 X82.057 Y140.641 E.29558
G1 X82.683 Y140.732 E.01889
G1 X75.865 Y133.914 E.28816
G2 X76.642 Y134.156 I5.439 J-16.086 E.02433
G1 X83.309 Y140.823 E.28175
G2 X83.919 Y140.897 I1.374 J-8.691 E.01836
G1 X77.402 Y134.381 E.27539
G2 X78.138 Y134.582 I4.555 J-15.242 E.0228
G1 X84.519 Y140.963 E.26969
G1 X85.12 Y141.029 E.01806
G1 X78.857 Y134.766 E.26469
M73 P77 R6
G1 X79.565 Y134.939 E.02179
G1 X85.705 Y141.079 E.25949
G1 X86.283 Y141.122 E.01732
G1 X80.244 Y135.082 E.25525
G1 X80.919 Y135.223 E.02062
G1 X86.861 Y141.165 E.25113
G2 X87.426 Y141.195 I.681 J-7.586 E.0169
G1 X81.595 Y135.363 E.24645
G1 X82.241 Y135.474 E.01959
G1 X87.982 Y141.215 E.24263
G1 X88.537 Y141.236 E.01662
G1 X82.883 Y135.582 E.23895
G1 X83.509 Y135.673 E.0189
G1 X89.093 Y141.256 E.23598
G2 X89.628 Y141.257 I.274 J-7.303 E.01601
G1 X84.13 Y135.759 E.23237
G1 X84.737 Y135.83 E.01826
G1 X90.163 Y141.257 E.22933
G1 X90.698 Y141.257 E.01599
G1 X85.339 Y135.897 E.2265
G1 X85.928 Y135.952 E.01768
G1 X91.221 Y141.245 E.22371
G1 X91.737 Y141.226 E.01543
G1 X86.514 Y136.002 E.22077
G1 X87.088 Y136.041 E.01719
G1 X92.254 Y141.207 E.21832
G1 X92.77 Y141.188 E.01543
G1 X87.655 Y136.073 E.21617
G1 X88.214 Y136.097 E.01673
G1 X93.271 Y141.154 E.21373
G1 X93.769 Y141.118 E.01493
G1 X88.769 Y136.117 E.21133
G1 X89.315 Y136.128 E.01631
G1 X94.268 Y141.081 E.20932
G2 X94.763 Y141.042 I-.306 J-7.012 E.01486
G1 X89.854 Y136.132 E.20747
G1 X90.387 Y136.13 E.01592
G1 X95.246 Y140.989 E.20534
G1 X95.728 Y140.936 E.0145
G1 X90.917 Y136.125 E.20332
G1 X91.437 Y136.11 E.01555
G1 X96.21 Y140.883 E.20171
G2 X96.685 Y140.823 I-.575 J-6.438 E.01431
G1 X91.954 Y136.092 E.19993
G1 X92.463 Y136.066 E.01521
G1 X97.151 Y140.754 E.19816
G1 X97.618 Y140.686 E.01409
G1 X92.971 Y136.039 E.19639
G2 X93.469 Y136.002 I-.523 J-10.404 E.01493
G1 X98.084 Y140.617 E.19505
G2 X98.547 Y140.545 I-.734 J-6.278 E.01402
G1 X93.966 Y135.964 E.19363
G2 X94.453 Y135.916 I-.75 J-10.174 E.01463
G1 X98.999 Y140.462 E.19211
G1 X99.45 Y140.378 E.01372
G1 X94.939 Y135.867 E.19065
G2 X95.421 Y135.814 I-.783 J-9.198 E.01447
G1 X99.902 Y140.295 E.18938
G2 X100.349 Y140.207 I-1.029 J-6.433 E.01362
G1 X95.895 Y135.753 E.18823
G1 X96.37 Y135.693 E.0143
G1 X100.787 Y140.11 E.18668
G1 X101.225 Y140.013 E.01341
G1 X96.836 Y135.623 E.18551
G1 X97.3 Y135.553 E.01404
G1 X101.663 Y139.916 E.18438
G2 X102.097 Y139.814 I-1.148 J-5.894 E.01331
G1 X97.757 Y135.475 E.18339
G1 X98.212 Y135.395 E.0138
G1 X102.521 Y139.704 E.1821
G1 X102.945 Y139.593 E.01311
G1 X98.666 Y135.313 E.18087
G1 X99.11 Y135.223 E.01356
G1 X103.37 Y139.482 E.18001
G1 X103.794 Y139.372 E.01311
G1 X99.555 Y135.133 E.17916
G2 X99.995 Y135.038 I-1.754 J-9.219 E.01346
G1 X104.209 Y139.251 E.17808
G1 X104.62 Y139.128 E.01284
G1 X100.431 Y134.938 E.17706
G2 X100.864 Y134.837 I-1.891 J-9.057 E.01331
G1 X105.031 Y139.004 E.17612
G1 X105.443 Y138.88 E.01284
G1 X101.291 Y134.728 E.17547
G1 X101.717 Y134.62 E.01316
G1 X105.849 Y138.752 E.17461
G1 X106.251 Y138.619 E.01266
G1 X102.14 Y134.507 E.17377
G1 X102.557 Y134.39 E.01296
G1 X106.65 Y138.482 E.17297
G1 X107.044 Y138.341 E.0125
G1 X102.975 Y134.272 E.17197
G2 X103.386 Y134.148 I-2.385 J-8.65 E.01283
G1 X107.437 Y138.2 E.17124
G1 X107.831 Y138.059 E.0125
G1 X103.795 Y134.022 E.17058
G2 X104.201 Y133.894 I-2.431 J-8.384 E.01274
G1 X108.223 Y137.915 E.16996
G1 X108.604 Y137.762 E.0123
G1 X104.602 Y133.759 E.16915
G1 X105.003 Y133.625 E.01263
G1 X108.986 Y137.609 E.16835
G1 X109.368 Y137.455 E.0123
G1 X105.4 Y133.487 E.16772
G1 X105.792 Y133.344 E.01247
G1 X109.75 Y137.302 E.16728
G2 X110.128 Y137.146 I-1.924 J-5.184 E.01224
G1 X106.184 Y133.201 E.16669
G2 X106.572 Y133.054 I-2.662 J-7.565 E.01239
G1 X110.499 Y136.981 E.16597
G1 X110.869 Y136.816 E.01211
G1 X106.955 Y132.903 E.16539
G1 X107.339 Y132.752 E.01233
G1 X111.239 Y136.651 E.16482
G1 X111.609 Y136.487 E.01211
G1 X107.718 Y132.595 E.16448
G1 X108.094 Y132.436 E.01221
G1 X111.97 Y136.313 E.16383
G1 X112.33 Y136.137 E.01196
G1 X108.469 Y132.276 E.16318
G1 X108.839 Y132.111 E.0121
G1 X112.69 Y135.962 E.16276
G1 X113.05 Y135.787 E.01196
G1 X109.208 Y131.945 E.16234
G2 X109.573 Y131.775 I-3.358 J-7.643 E.01203
G1 X113.405 Y135.607 E.16197
G1 X113.754 Y135.421 E.01182
G1 X109.935 Y131.602 E.16143
G1 X110.297 Y131.429 E.01199
G1 X114.104 Y135.236 E.16088
G1 X114.453 Y135.05 E.01182
G1 X110.654 Y131.251 E.16057
G1 X111.008 Y131.07 E.01189
G1 X114.802 Y134.864 E.16036
G2 X115.142 Y134.669 I-2.457 J-4.672 E.01171
G1 X111.363 Y130.89 E.15974
G2 X111.712 Y130.704 I-3.684 J-7.378 E.01183
G1 X115.481 Y134.473 E.15927
G1 X115.82 Y134.277 E.0117
G1 X112.06 Y130.517 E.1589
G2 X112.406 Y130.328 I-3.769 J-7.346 E.01179
G1 X116.158 Y134.08 E.15857
G1 X116.497 Y133.884 E.0117
G1 X112.747 Y130.134 E.15849
G1 X113.087 Y129.939 E.01172
G1 X116.828 Y133.68 E.15808
G1 X117.156 Y133.473 E.01159
G1 X113.427 Y129.744 E.15757
G1 X113.76 Y129.542 E.01164
G1 X117.484 Y133.266 E.15737
G1 X117.812 Y133.059 E.01159
G1 X114.093 Y129.34 E.15716
G1 X114.426 Y129.138 E.01164
G1 X118.139 Y132.851 E.15691
G1 X118.459 Y132.635 E.01152
G1 X114.753 Y128.929 E.15663
G1 X115.078 Y128.72 E.01157
G1 X118.778 Y132.42 E.15637
G1 X119.098 Y132.205 E.01152
G1 X115.404 Y128.511 E.15612
G2 X115.724 Y128.295 I-4.412 J-6.896 E.01152
G1 X119.413 Y131.985 E.15593
G1 X119.726 Y131.763 E.01147
G1 X116.043 Y128.079 E.15567
G2 X116.359 Y127.861 I-3.143 J-4.89 E.0115
G1 X120.039 Y131.541 E.15552
G2 X120.347 Y131.314 I-4.938 J-7.043 E.01144
G1 X116.669 Y127.636 E.15545
G1 X116.979 Y127.411 E.01145
G1 X120.654 Y131.086 E.15532
G1 X120.961 Y130.858 E.01143
G1 X117.289 Y127.186 E.15519
G1 X117.599 Y126.961 E.01145
G1 X121.263 Y130.625 E.15486
G1 X121.564 Y130.39 E.01139
G1 X117.909 Y126.736 E.15445
G2 X118.21 Y126.502 I-3.184 J-4.4 E.0114
G1 X121.864 Y130.156 E.15443
G2 X122.162 Y129.919 I-4.421 J-5.875 E.01138
G1 X118.51 Y126.267 E.15434
G1 X118.811 Y126.032 E.01139
G1 X122.456 Y129.677 E.15405
M73 P77 R5
G1 X122.749 Y129.435 E.01136
G1 X119.106 Y125.792 E.15398
G1 X119.399 Y125.55 E.01136
G1 X123.042 Y129.194 E.15399
G2 X123.331 Y128.947 I-5.01 J-6.149 E.01134
G1 X119.692 Y125.308 E.15378
G2 X119.981 Y125.062 I-4.56 J-5.651 E.01134
G1 X123.618 Y128.699 E.15369
G1 X123.905 Y128.451 E.01134
G1 X120.267 Y124.814 E.15372
G1 X120.554 Y124.565 E.01133
G1 X124.187 Y128.198 E.15354
G1 X124.468 Y127.944 E.01132
G1 X120.837 Y124.313 E.15345
G1 X121.116 Y124.057 E.01132
G1 X124.749 Y127.69 E.15353
G2 X125.024 Y127.43 I-5.334 J-5.938 E.01131
G1 X121.395 Y123.801 E.15337
G2 X121.673 Y123.544 I-5.22 J-5.913 E.01132
G1 X125.299 Y127.17 E.15324
G1 X125.574 Y126.91 E.01131
G1 X121.946 Y123.282 E.15333
G1 X122.219 Y123.02 E.01131
G1 X125.846 Y126.647 E.15329
G1 X126.114 Y126.38 E.01131
G1 X122.488 Y122.754 E.15326
G1 X122.754 Y122.485 E.01131
G1 X126.382 Y126.113 E.15334
G2 X126.648 Y125.844 I-5.915 J-6.118 E.01131
G1 X123.02 Y122.216 E.15333
G2 X123.284 Y121.945 I-5.044 J-5.167 E.01131
G1 X126.911 Y125.572 E.15327
G1 X127.173 Y125.299 E.01131
G1 X123.543 Y121.669 E.1534
G1 X123.803 Y121.394 E.01131
G1 X127.433 Y125.024 E.15342
G1 X127.689 Y124.745 E.01132
G1 X124.061 Y121.117 E.15332
G1 X124.314 Y120.835 E.01132
G1 X127.945 Y124.466 E.15345
G1 X128.201 Y124.187 E.01132
G1 X124.567 Y120.553 E.15358
G2 X124.816 Y120.267 I-5.836 J-5.352 E.01133
G1 X128.451 Y123.902 E.15361
G1 X128.7 Y123.616 E.01133
G1 X125.063 Y119.979 E.15374
G1 X125.309 Y119.69 E.01134
G1 X128.95 Y123.331 E.15387
G2 X129.194 Y123.04 I-6.511 J-5.708 E.01135
G1 X125.553 Y119.399 E.15386
G1 X125.793 Y119.104 E.01137
G1 X129.438 Y122.748 E.15402
G1 X129.681 Y122.457 E.01135
G1 X126.033 Y118.809 E.15417
G2 X126.269 Y118.51 I-6.123 J-5.055 E.01139
G1 X129.919 Y122.159 E.15425
G1 X130.156 Y121.861 E.01138
G1 X126.502 Y118.208 E.1544
G1 X126.736 Y117.906 E.0114
G1 X130.393 Y121.563 E.15456
G2 X130.627 Y121.262 I-5.618 J-4.603 E.0114
G1 X126.966 Y117.601 E.15473
G1 X127.192 Y117.293 E.01144
G1 X130.857 Y120.957 E.15488
G1 X131.087 Y120.652 E.01142
G1 X127.418 Y116.984 E.15504
G2 X127.642 Y116.672 I-6.4 J-4.823 E.01146
G1 X131.317 Y120.347 E.15532
G2 X131.541 Y120.036 I-6.339 J-4.794 E.01146
G1 X127.862 Y116.357 E.15548
G1 X128.081 Y116.042 E.01148
G1 X131.764 Y119.725 E.15564
G2 X131.987 Y119.413 I-6.478 J-4.873 E.01146
G1 X128.296 Y115.722 E.156
G1 X128.509 Y115.4 E.01154
G1 X132.204 Y119.095 E.15616
G1 X132.421 Y118.776 E.01151
G1 X128.722 Y115.078 E.15632
G2 X128.931 Y114.752 I-6.703 J-4.522 E.01158
G1 X132.638 Y118.458 E.15665
G2 X132.851 Y118.136 I-6.603 J-4.605 E.01154
G1 X129.138 Y114.423 E.15694
G2 X129.344 Y114.094 I-6.719 J-4.44 E.0116
G1 X133.061 Y117.812 E.15711
G1 X133.271 Y117.487 E.01156
G1 X129.543 Y113.759 E.15756
G1 X129.743 Y113.423 E.01166
G1 X133.478 Y117.158 E.15784
G1 X133.682 Y116.827 E.01162
G1 X129.942 Y113.088 E.15803
G2 X130.135 Y112.745 I-6.367 J-3.804 E.01174
G1 X133.886 Y116.496 E.15851
G2 X134.085 Y116.16 I-7.592 J-4.729 E.01167
G1 X130.327 Y112.402 E.15881
G1 X130.519 Y112.059 E.01175
G1 X134.283 Y115.823 E.15906
G1 X134.481 Y115.486 E.01168
G1 X130.705 Y111.71 E.15956
G1 X130.89 Y111.36 E.01183
G1 X134.672 Y115.142 E.15983
G1 X134.863 Y114.798 E.01176
G1 X131.073 Y111.008 E.16017
G1 X131.251 Y110.651 E.01192
G1 X135.054 Y114.454 E.16072
G2 X135.241 Y114.106 I-7.149 J-4.076 E.0118
G1 X131.429 Y110.294 E.16111
G2 X131.605 Y109.935 I-6.776 J-3.535 E.01195
G1 X135.425 Y113.755 E.16147
G1 X135.609 Y113.404 E.01184
G1 X131.775 Y109.57 E.16205
M73 P78 R5
G1 X131.945 Y109.205 E.01203
G1 X135.789 Y113.049 E.16244
G1 X135.966 Y112.691 E.01193
G1 X132.113 Y108.838 E.16285
G1 X132.276 Y108.466 E.01214
G1 X136.144 Y112.334 E.16347
G2 X136.315 Y111.97 I-7.552 J-3.77 E.01202
G1 X132.439 Y108.093 E.16382
G2 X132.595 Y107.715 I-7.757 J-3.434 E.01224
G1 X136.485 Y111.605 E.16439
G1 X136.655 Y111.24 E.01203
G1 X132.751 Y107.335 E.16503
G1 X132.906 Y106.956 E.01226
G1 X136.821 Y110.871 E.16547
G1 X136.983 Y110.498 E.01215
G1 X133.054 Y106.569 E.16607
G1 X133.201 Y106.181 E.0124
G1 X137.146 Y110.125 E.16672
G2 X137.306 Y109.751 I-7.744 J-3.535 E.01218
G1 X133.348 Y105.793 E.16728
G2 X133.487 Y105.396 I-7.413 J-2.819 E.01255
G1 X137.461 Y109.371 E.16796
G1 X137.616 Y108.99 E.01227
G1 X133.625 Y105 E.16865
G2 X133.763 Y104.603 I-8.251 J-3.083 E.01257
G1 X137.767 Y108.606 E.16921
G1 X137.914 Y108.219 E.01239
G1 X133.893 Y104.198 E.16994
G1 X134.024 Y103.794 E.0127
G1 X138.062 Y107.832 E.17067
G2 X138.204 Y107.439 I-8.142 J-3.161 E.01249
G1 X134.148 Y103.383 E.1714
G1 X134.271 Y102.97 E.01286
G1 X138.344 Y107.044 E.17215
G1 X138.484 Y106.649 E.01252
G1 X134.393 Y102.558 E.17291
G2 X134.508 Y102.137 I-8.674 J-2.589 E.01303
G1 X138.619 Y106.248 E.17375
G1 X138.75 Y105.845 E.01268
G1 X134.621 Y101.716 E.17449
G2 X134.73 Y101.289 I-8.852 J-2.48 E.01315
G1 X138.881 Y105.441 E.17546
G2 X139.009 Y105.033 I-8.415 J-2.855 E.01276
G1 X134.835 Y100.86 E.1764
G1 X134.94 Y100.43 E.01322
G1 X139.132 Y104.622 E.17716
G1 X139.255 Y104.21 E.01285
G1 X135.034 Y99.988 E.17841
G1 X135.126 Y99.546 E.01352
G1 X139.372 Y103.791 E.17944
G1 X139.488 Y103.372 E.013
G1 X135.218 Y99.103 E.18043
G1 X135.31 Y98.66 E.01352
G1 X139.6 Y102.95 E.1813
G1 X139.707 Y102.521 E.0132
G1 X135.397 Y98.211 E.18216
G1 X135.475 Y97.754 E.01384
G1 X139.813 Y102.092 E.18334
G1 X139.92 Y101.664 E.0132
G1 X135.554 Y97.298 E.18452
G2 X135.623 Y96.832 I-8.865 J-1.564 E.01406
G1 X140.026 Y101.235 E.18608
G1 X140.068 Y101.065 E.00525
G1 X140.39 Y101.065 E.00963
G1 X135.691 Y96.365 E.19862
G2 X135.756 Y95.895 I-8.95 J-1.473 E.01419
G1 X140.926 Y101.065 E.21849
G1 X141.461 Y101.065 E.01599
G1 X135.812 Y95.416 E.23871
G1 X135.869 Y94.938 E.0144
G1 X141.996 Y101.065 E.25893
G1 X142.531 Y101.065 E.01599
G1 X135.917 Y94.451 E.27952
G1 X135.962 Y93.961 E.0147
G1 X143.066 Y101.065 E.30023
G1 X143.601 Y101.065 E.01599
G1 X136.003 Y93.468 E.32108
G1 X136.037 Y92.966 E.01501
G1 X144.136 Y101.065 E.34226
G1 X144.671 Y101.065 E.01599
G1 X136.068 Y92.462 E.36358
G1 X136.09 Y91.949 E.01533
G1 X145.206 Y101.065 E.38525
G1 X145.741 Y101.065 E.01599
G1 X136.113 Y91.437 E.40691
G2 X136.124 Y90.912 I-11.065 J-.493 E.01567
G1 X146.276 Y101.065 E.42906
G1 X146.811 Y101.065 E.01599
G1 X136.134 Y90.387 E.45126
G1 X136.131 Y89.85 E.01606
G1 X147.346 Y101.065 E.47397
G1 X147.881 Y101.065 E.01599
G1 X136.129 Y89.313 E.49668
G2 X136.116 Y88.765 I-11.387 J-.01 E.01637
G1 X148.416 Y101.065 E.51983
G1 X148.951 Y101.065 E.01599
G1 X136.101 Y88.214 E.5431
G2 X136.072 Y87.65 I-11.796 J.322 E.01688
G1 X149.486 Y101.065 E.56693
G1 X150.021 Y101.065 E.01599
G1 X136.042 Y87.086 E.5908
G2 X136 Y86.509 I-12.031 J.579 E.01728
G1 X150.265 Y100.773 E.60286
G1 X150.265 Y100.238 E.01599
G1 X135.955 Y85.928 E.60479
G1 X135.895 Y85.333 E.01787
G1 X150.265 Y99.703 E.60732
G1 X150.265 Y99.168 E.01599
G1 X135.834 Y84.737 E.6099
G1 X135.756 Y84.124 E.01847
G1 X150.265 Y98.633 E.61319
G1 X150.265 Y98.098 E.01599
G1 X135.676 Y83.509 E.61657
G1 X135.58 Y82.879 E.01906
G1 X150.265 Y97.563 E.62062
G1 X150.265 Y97.028 E.01599
G1 X135.474 Y82.238 E.62508
G1 X135.36 Y81.588 E.01971
G1 X150.265 Y96.493 E.62992
G1 X150.265 Y95.958 E.01599
G1 X135.23 Y80.923 E.63542
G1 X135.093 Y80.252 E.02048
G1 X150.265 Y95.423 E.6412
G1 X150.265 Y94.888 E.01599
G1 X134.936 Y79.559 E.64784
G2 X134.765 Y78.853 I-14.8 J3.21 E.02171
G1 X150.265 Y94.353 E.65506
G1 X150.265 Y93.818 E.01599
G1 X134.583 Y78.136 E.66276
G2 X134.376 Y77.394 I-14.449 J3.628 E.02302
G1 X150.265 Y93.283 E.6715
G1 X150.265 Y92.748 E.01599
G1 X134.156 Y76.639 E.68082
G2 X133.915 Y75.864 I-15.941 J4.518 E.02427
G1 X150.265 Y92.213 E.69098
G1 X150.265 Y91.678 E.01599
G1 X133.646 Y75.059 E.70235
G2 X133.352 Y74.231 I-15.991 J5.202 E.02628
G1 X150.265 Y91.143 E.71476
G1 X150.265 Y90.608 E.01599
G1 X133.033 Y73.377 E.72825
G2 X132.683 Y72.491 I-18.744 J6.907 E.02847
G1 X150.265 Y90.073 E.74306
G1 X150.265 Y89.538 E.01599
G1 X132.291 Y71.565 E.75961
G2 X131.853 Y70.591 I-20.492 J8.649 E.03193
G1 X150.265 Y89.003 E.77815
G1 X150.265 Y88.468 E.01599
G1 X140.732 Y78.935 E.40287
G1 X141.267 Y78.935 E.01599
G1 X150.265 Y87.933 E.38026
G1 X150.265 Y87.398 E.01599
G1 X141.802 Y78.935 E.35765
G1 X142.337 Y78.935 E.01599
G1 X150.265 Y86.863 E.33504
G1 X150.265 Y86.328 E.01599
G1 X142.872 Y78.935 E.31243
G1 X143.407 Y78.935 E.01599
G1 X150.265 Y85.793 E.28981
G1 X150.265 Y85.258 E.01599
G1 X143.942 Y78.935 E.2672
G1 X144.477 Y78.935 E.01599
G1 X150.265 Y84.723 E.24459
G1 X150.265 Y84.188 E.01599
G1 X145.012 Y78.935 E.22198
G1 X145.547 Y78.935 E.01599
G1 X150.265 Y83.653 E.19937
G1 X150.265 Y83.118 E.01599
G1 X146.082 Y78.935 E.17675
G1 X146.617 Y78.935 E.01599
G1 X150.265 Y82.583 E.15414
G1 X150.265 Y82.048 E.01599
G1 X147.152 Y78.935 E.13153
G1 X147.688 Y78.935 E.01599
G1 X150.265 Y81.512 E.10892
G1 X150.265 Y80.977 E.01599
G1 X148.223 Y78.935 E.08631
G1 X148.758 Y78.935 E.01599
G1 X150.265 Y80.442 E.0637
G1 X150.265 Y79.907 E.01599
G1 X149.293 Y78.935 E.04108
G1 X149.828 Y78.935 E.01599
G1 X150.434 Y79.542 E.02564
; WIPE_START
G1 X149.828 Y78.935 E-.32606
G1 X149.293 Y78.935 E-.20331
G1 X149.722 Y79.364 E-.23063
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X142.137 Y78.514 Z3.8 F42000
G1 X140.08 Y78.283 Z3.8
G1 Z3.4
G1 E.8 F1800
G1 F6343.835
M204 S6000
G1 X131.363 Y69.566 E.3684
G2 X130.804 Y68.472 I-23.003 J11.061 E.03671
G1 X139.665 Y77.333 E.37449
G1 X139.484 Y76.618 E.02206
G1 X130.152 Y67.285 E.39442
G2 X129.389 Y65.987 I-25.182 J13.928 E.045
G1 X139.275 Y75.873 E.41782
G2 X139.057 Y75.12 I-15.814 J4.177 E.02345
G1 X128.467 Y64.53 E.44757
G2 X127.236 Y62.764 I-44.18 J29.483 E.06433
G1 X139.071 Y74.599 E.50021
M204 S10000
G1 X129.185 Y56.688 F42000
G1 F6343.835
M204 S6000
G1 X126.045 Y53.548 E.13271
G2 X121.581 Y49.619 I-37.071 J37.62 E.17779
G1 X130.367 Y58.405 E.37132
G3 X131.906 Y60.479 I-42.48 J33.128 E.07718
G1 X119.507 Y48.079 E.52404
G2 X117.876 Y46.984 I-21.752 J30.613 E.05872
G1 X133.032 Y62.14 E.64055
G3 X133.912 Y63.555 I-28.962 J18.989 E.04978
G1 X116.455 Y46.098 E.73779
G2 X115.172 Y45.35 I-11.36 J18.01 E.0444
G1 X134.659 Y64.837 E.8236
G3 X135.308 Y66.021 I-24.341 J14.107 E.04033
G1 X113.986 Y44.698 E.90114
G1 X112.889 Y44.137 E.0368
G1 X135.87 Y67.118 E.97125
G3 X136.376 Y68.159 I-21.435 J11.06 E.03459
G1 X111.851 Y43.633 E1.03653
G1 X110.849 Y43.166 E.03304
G1 X136.828 Y69.146 E1.09798
G3 X137.237 Y70.09 I-21.027 J9.662 E.03072
G1 X109.919 Y42.772 E1.15454
G2 X109.004 Y42.392 I-5.581 J12.149 E.02961
G1 X137.608 Y70.996 E1.2089
G3 X137.953 Y71.876 I-18.379 J7.715 E.02826
G1 X108.139 Y42.062 E1.26003
G2 X107.277 Y41.735 I-4.867 J11.532 E.02756
G1 X138.264 Y72.722 E1.30958
G3 X138.545 Y73.538 I-16.843 J6.261 E.02581
G1 X106.468 Y41.461 E1.35569
G1 X105.658 Y41.186 E.02555
G1 X117.24 Y52.768 E.4895
G2 X115.478 Y51.541 I-30.502 J41.923 E.06417
G1 X104.891 Y40.954 E.44745
G1 X104.125 Y40.723 E.02388
G1 X114.005 Y50.603 E.41756
G2 X112.713 Y49.847 I-16.472 J26.634 E.04475
G1 X103.388 Y40.521 E.39411
G1 X102.662 Y40.33 E.02244
G1 X111.535 Y49.204 E.37501
G2 X110.441 Y48.644 I-11.243 J20.649 E.03673
G1 X101.948 Y40.151 E.35894
G1 X101.259 Y39.997 E.02111
G1 X109.415 Y48.153 E.34469
G2 X108.44 Y47.713 I-9.666 J20.122 E.03197
G1 X100.57 Y39.843 E.33262
G2 X99.896 Y39.704 I-2.2 J8.996 E.02055
G1 X107.514 Y47.322 E.32196
G2 X106.623 Y46.966 I-7.908 J18.497 E.02868
G1 X99.24 Y39.583 E.31205
G1 X98.583 Y39.461 E.01996
G1 X105.767 Y46.645 E.3036
G1 X104.938 Y46.351 E.02626
G1 X97.949 Y39.362 E.2954
G1 X97.32 Y39.268 E.01901
G1 X104.141 Y46.089 E.28829
G2 X103.361 Y45.844 I-5.497 J16.137 E.02444
M73 P79 R5
G1 X96.691 Y39.174 E.28191
G1 X96.088 Y39.107 E.01811
G1 X102.602 Y45.621 E.27531
G1 X101.867 Y45.42 E.02278
G1 X95.486 Y39.039 E.26967
G1 X94.884 Y38.972 E.01811
G1 X101.147 Y45.235 E.2647
G1 X100.438 Y45.062 E.02179
G1 X94.298 Y38.921 E.25952
G1 X93.72 Y38.878 E.01732
G1 X99.751 Y44.91 E.2549
G2 X99.076 Y44.769 I-3.262 J14.018 E.02061
G1 X93.142 Y38.835 E.25079
G2 X92.578 Y38.806 I-.652 J7.183 E.01688
G1 X98.412 Y44.64 E.24656
G2 X97.761 Y44.525 I-2.725 J13.481 E.01974
G1 X92.023 Y38.787 E.2425
G1 X91.469 Y38.768 E.01658
G1 X97.12 Y44.419 E.23882
G1 X96.494 Y44.328 E.0189
G1 X90.915 Y38.748 E.2358
G2 X90.372 Y38.74 I-.377 J7.3 E.01623
G1 X95.873 Y44.242 E.23251
G1 X95.265 Y44.168 E.01832
G1 X89.838 Y38.742 E.22934
G1 X89.304 Y38.743 E.01595
G1 X94.666 Y44.105 E.2266
G1 X94.074 Y44.047 E.01777
G1 X88.778 Y38.752 E.22382
G1 X88.257 Y38.765 E.01559
G1 X93.491 Y43.999 E.2212
G1 X92.914 Y43.958 E.01728
G1 X87.747 Y38.791 E.21836
G1 X87.239 Y38.818 E.01521
G1 X92.349 Y43.928 E.21599
G1 X91.787 Y43.901 E.01682
G1 X86.73 Y38.844 E.21373
G2 X86.229 Y38.878 I.206 J6.837 E.01502
G1 X91.236 Y43.885 E.2116
G1 X90.689 Y43.873 E.01635
G1 X85.738 Y38.922 E.20925
G1 X85.247 Y38.965 E.01474
G1 X90.148 Y43.867 E.20715
G1 X89.614 Y43.868 E.01595
G1 X84.755 Y39.009 E.20535
G2 X84.271 Y39.06 I.437 J6.555 E.01456
G1 X89.088 Y43.877 E.20358
G1 X88.566 Y43.89 E.01559
G1 X83.796 Y39.12 E.20161
G1 X83.321 Y39.18 E.0143
G1 X88.049 Y43.908 E.1998
G1 X87.54 Y43.934 E.01521
G1 X82.846 Y39.24 E.19838
G2 X82.38 Y39.309 I.741 J6.642 E.01409
G1 X87.032 Y43.961 E.1966
G2 X86.534 Y43.998 I.517 J10.349 E.01493
G1 X81.92 Y39.384 E.195
G1 X81.46 Y39.459 E.01393
G1 X86.037 Y44.036 E.19344
G2 X85.549 Y44.083 I.748 J10.165 E.01464
G1 X81 Y39.534 E.19229
G2 X80.55 Y39.619 I.931 J6.091 E.01367
G1 X85.063 Y44.132 E.19073
G2 X84.582 Y44.186 I.786 J9.238 E.01448
G1 X80.105 Y39.709 E.18921
G1 X79.659 Y39.799 E.01358
G1 X84.107 Y44.246 E.18798
G1 X83.633 Y44.307 E.0143
G1 X79.214 Y39.888 E.18675
G2 X78.773 Y39.982 I1.046 J5.99 E.01348
G1 X83.167 Y44.376 E.1857
G1 X82.702 Y44.447 E.01404
G1 X78.341 Y40.086 E.18431
G1 X77.91 Y40.189 E.01326
G1 X82.245 Y44.524 E.18321
G1 X81.79 Y44.605 E.0138
G1 X77.479 Y40.293 E.18223
G2 X77.051 Y40.4 I1.319 J6.173 E.01318
G1 X81.337 Y44.686 E.18115
G1 X80.892 Y44.777 E.01356
G1 X76.632 Y40.516 E.18006
G1 X76.213 Y40.632 E.01299
G1 X80.448 Y44.867 E.17898
G2 X80.007 Y44.962 I1.755 J9.229 E.01346
G1 X75.794 Y40.748 E.17807
G2 X75.377 Y40.866 I1.489 J6.043 E.01295
G1 X79.572 Y45.061 E.17728
G2 X79.138 Y45.163 I1.905 J9.12 E.01331
G1 X74.97 Y40.995 E.17615
G1 X74.563 Y41.123 E.01275
G1 X78.712 Y45.271 E.17531
G1 X78.285 Y45.379 E.01316
G1 X74.157 Y41.251 E.17447
G1 X73.75 Y41.379 E.01275
G1 X77.863 Y45.492 E.17382
G1 X77.445 Y45.61 E.01296
G1 X73.355 Y41.52 E.17287
G1 X72.961 Y41.66 E.01251
G1 X77.028 Y45.728 E.1719
G2 X76.616 Y45.851 I2.357 J8.609 E.01284
G1 X72.566 Y41.801 E.17117
G1 X72.172 Y41.941 E.01251
G1 X76.207 Y45.977 E.17056
G2 X75.801 Y46.106 I2.476 J8.523 E.01274
G1 X71.779 Y42.084 E.16997
G1 X71.397 Y42.237 E.01231
G1 X75.4 Y46.24 E.16919
G1 X74.999 Y46.374 E.01263
G1 X71.014 Y42.389 E.16841
G1 X70.632 Y42.542 E.01231
G1 X74.603 Y46.512 E.16781
G1 X74.21 Y46.655 E.01247
G1 X70.249 Y42.694 E.1674
G2 X69.876 Y42.856 I2.015 J5.148 E.01216
G1 X73.818 Y46.798 E.16659
G2 X73.43 Y46.945 I2.865 J8.127 E.0124
G1 X69.505 Y43.02 E.16588
G1 X69.134 Y43.184 E.01212
G1 X73.046 Y47.096 E.16531
G2 X72.662 Y47.247 I2.946 J8.011 E.01232
G1 X68.763 Y43.348 E.16479
G1 X68.392 Y43.512 E.01212
G1 X72.285 Y47.405 E.16454
G1 X71.908 Y47.563 E.01222
G1 X68.032 Y43.687 E.16383
G1 X67.672 Y43.862 E.01196
G1 X71.533 Y47.723 E.16317
G1 X71.164 Y47.889 E.01209
G1 X67.312 Y44.037 E.16278
G1 X66.953 Y44.213 E.01196
G1 X70.795 Y48.055 E.1624
G2 X70.428 Y48.223 I3.328 J7.742 E.01206
G1 X66.597 Y44.392 E.16192
G1 X66.248 Y44.578 E.01182
G1 X70.066 Y48.397 E.1614
G1 X69.705 Y48.57 E.01199
G1 X65.898 Y44.763 E.16088
G1 X65.549 Y44.949 E.01182
G1 X69.348 Y48.748 E.16057
G1 X68.994 Y48.929 E.01189
G1 X65.199 Y45.135 E.16036
G2 X64.859 Y45.329 I2.624 J4.985 E.01172
G1 X68.639 Y49.109 E.15977
G2 X68.289 Y49.295 I3.674 J7.361 E.01183
G1 X64.52 Y45.525 E.15932
G1 X64.18 Y45.721 E.01171
G1 X67.942 Y49.482 E.15898
G2 X67.595 Y49.671 I3.743 J7.3 E.01179
G1 X63.841 Y45.916 E.15867
G2 X63.505 Y46.115 I2.512 J4.622 E.01167
G1 X67.255 Y49.865 E.15848
G1 X66.915 Y50.06 E.01172
G1 X63.176 Y46.322 E.15798
G1 X62.848 Y46.528 E.0116
G1 X66.574 Y50.255 E.1575
G1 X66.241 Y50.457 E.01164
G1 X62.519 Y46.734 E.15732
G1 X62.19 Y46.941 E.0116
G1 X65.908 Y50.659 E.15714
G1 X65.575 Y50.861 E.01164
G1 X61.863 Y47.148 E.15691
G1 X61.543 Y47.363 E.01152
G1 X65.249 Y51.069 E.15662
G1 X64.923 Y51.278 E.01157
G1 X61.223 Y47.579 E.15634
G1 X60.904 Y47.794 E.01152
G1 X64.599 Y51.489 E.15616
G1 X64.279 Y51.704 E.01152
G1 X60.589 Y48.014 E.15596
G1 X60.276 Y48.236 E.01147
G1 X63.96 Y51.92 E.15569
G2 X63.641 Y52.137 I3.979 J6.175 E.01151
G1 X59.963 Y48.458 E.15547
G2 X59.654 Y48.685 I4.851 J6.928 E.01144
G1 X63.329 Y52.36 E.15531
G1 X63.017 Y52.582 E.01146
G1 X59.347 Y48.913 E.15509
G1 X59.041 Y49.141 E.01143
G1 X62.705 Y52.805 E.15487
G1 X62.399 Y53.035 E.01142
G1 X58.738 Y49.374 E.15472
G1 X58.438 Y49.609 E.01139
G1 X62.094 Y53.264 E.1545
G2 X61.791 Y53.496 I4.719 J6.477 E.01141
G1 X58.138 Y49.843 E.15439
G2 X57.839 Y50.08 I4.826 J6.396 E.01138
G1 X61.491 Y53.732 E.15436
G1 X61.192 Y53.968 E.01139
G1 X57.545 Y50.321 E.15413
G1 X57.251 Y50.562 E.01136
G1 X60.895 Y54.205 E.15399
G1 X60.603 Y54.448 E.01135
G1 X56.96 Y50.805 E.15397
G1 X56.672 Y51.053 E.01134
G1 X60.311 Y54.691 E.15377
G2 X60.019 Y54.935 I4.591 J5.797 E.01135
G1 X56.385 Y51.3 E.1536
G1 X56.097 Y51.548 E.01134
G1 X59.734 Y55.185 E.1537
G1 X59.449 Y55.434 E.01133
G1 X55.815 Y51.801 E.15358
G1 X55.534 Y52.055 E.01132
G1 X59.163 Y55.684 E.1534
G1 X58.885 Y55.941 E.01132
G1 X55.253 Y52.309 E.15349
G2 X54.977 Y52.568 I5.366 J5.973 E.01131
G1 X58.606 Y56.197 E.15336
G2 X58.328 Y56.454 I5.612 J6.322 E.01131
G1 X54.703 Y52.828 E.15324
G1 X54.428 Y53.089 E.01131
G1 X58.056 Y56.717 E.15333
G1 X57.783 Y56.979 E.01131
G1 X54.156 Y53.352 E.15329
G1 X53.887 Y53.619 E.01131
G1 X57.514 Y57.245 E.15326
G1 X57.247 Y57.513 E.01131
G1 X53.619 Y53.885 E.15334
G2 X53.353 Y54.154 I5.926 J6.131 E.01131
G1 X56.981 Y57.782 E.15333
G2 X56.717 Y58.053 I5.526 J5.646 E.01131
G1 X53.091 Y54.427 E.15326
G1 X52.828 Y54.699 E.01131
G1 X56.457 Y58.328 E.15337
G1 X56.197 Y58.603 E.01131
G1 X52.569 Y54.975 E.15336
G1 X52.313 Y55.254 E.01132
G1 X55.942 Y58.883 E.15338
G1 X55.688 Y59.165 E.01132
G1 X52.057 Y55.533 E.15349
G1 X51.801 Y55.812 E.01132
G1 X55.435 Y59.446 E.15359
G2 X55.185 Y59.731 I5.318 J4.91 E.01133
G1 X51.55 Y56.097 E.15361
G1 X51.301 Y56.382 E.01133
G1 X54.939 Y60.02 E.15374
G1 X54.692 Y60.308 E.01134
G1 X51.051 Y56.668 E.15387
G2 X50.807 Y56.959 I6.687 J5.858 E.01135
G1 X54.448 Y60.599 E.15386
G1 X54.208 Y60.894 E.01137
G1 X50.564 Y57.25 E.15402
G1 X50.32 Y57.541 E.01135
G1 X53.968 Y61.189 E.15417
G2 X53.732 Y61.489 I6.119 J5.053 E.01139
G1 X50.083 Y57.839 E.15424
G1 X49.846 Y58.137 E.01138
G1 X53.499 Y61.79 E.1544
G1 X53.265 Y62.092 E.0114
G1 X49.608 Y58.435 E.15456
G2 X49.374 Y58.736 I6.163 J5.039 E.01139
G1 X53.036 Y62.397 E.15474
G1 X52.809 Y62.706 E.01144
G1 X49.144 Y59.04 E.15493
G1 X48.913 Y59.345 E.01141
G1 X52.583 Y63.015 E.15511
G2 X52.359 Y63.326 I6.371 J4.821 E.01146
G1 X48.686 Y59.652 E.15524
G1 X48.462 Y59.963 E.01145
G1 X52.139 Y63.641 E.15543
G1 X51.92 Y63.956 E.01149
G1 X48.238 Y60.274 E.15561
G2 X48.014 Y60.586 I5.81 J4.416 E.01146
G1 X51.705 Y64.277 E.156
M73 P80 R5
G1 X51.492 Y64.599 E.01154
G1 X47.797 Y60.904 E.15616
G1 X47.58 Y61.222 E.01151
G1 X51.279 Y64.92 E.15632
G2 X51.07 Y65.247 I6.685 J4.512 E.01158
G1 X47.363 Y61.54 E.15665
G2 X47.15 Y61.862 I6.605 J4.607 E.01154
G1 X50.864 Y65.575 E.15694
G1 X50.657 Y65.904 E.0116
G1 X46.94 Y62.187 E.15711
G1 X46.73 Y62.512 E.01156
G1 X50.458 Y66.24 E.15756
G1 X50.258 Y66.575 E.01166
G1 X46.524 Y62.84 E.15784
G1 X46.32 Y63.171 E.01162
G1 X50.059 Y66.91 E.15803
G2 X49.866 Y67.253 I6.491 J3.875 E.01174
G1 X46.115 Y63.502 E.15851
G2 X45.917 Y63.839 I6.922 J4.316 E.01167
G1 X49.674 Y67.596 E.15879
G1 X49.482 Y67.939 E.01175
G1 X45.72 Y64.176 E.15901
G1 X45.522 Y64.514 E.01169
G1 X49.296 Y68.288 E.15948
G1 X49.111 Y68.638 E.01183
G1 X45.328 Y64.854 E.15989
G1 X45.137 Y65.199 E.01177
G1 X48.928 Y68.99 E.16021
G1 X48.75 Y69.347 E.01192
G1 X44.947 Y65.544 E.16073
G2 X44.76 Y65.892 I7.893 J4.466 E.01181
G1 X48.572 Y69.704 E.16111
G2 X48.396 Y70.063 I6.752 J3.524 E.01195
G1 X44.576 Y66.243 E.16146
G1 X44.392 Y66.594 E.01184
G1 X48.226 Y70.428 E.16205
G1 X48.056 Y70.793 E.01203
G1 X44.213 Y66.95 E.16242
G1 X44.036 Y67.308 E.01194
G1 X47.888 Y71.16 E.1628
G1 X47.725 Y71.532 E.01214
G1 X43.859 Y67.666 E.16339
G2 X43.685 Y68.027 I7.402 J3.803 E.01197
G1 X47.562 Y71.905 E.16388
G2 X47.406 Y72.283 I7.913 J3.503 E.01224
G1 X43.515 Y68.392 E.16443
G1 X43.345 Y68.758 E.01204
G1 X47.25 Y72.662 E.16503
G1 X47.095 Y73.042 E.01226
G1 X43.18 Y69.127 E.16545
G1 X43.017 Y69.5 E.01215
G1 X46.946 Y73.429 E.16605
G1 X46.799 Y73.816 E.01239
G1 X42.855 Y69.872 E.16666
G2 X42.695 Y70.247 I7.723 J3.526 E.01218
G1 X46.654 Y74.207 E.16734
G1 X46.514 Y74.602 E.01253
G1 X42.54 Y70.627 E.16797
G1 X42.385 Y71.008 E.01227
G1 X46.374 Y74.997 E.1686
G2 X46.239 Y75.397 I7.559 J2.775 E.01262
G1 X42.234 Y71.392 E.16926
G1 X42.087 Y71.78 E.01239
G1 X46.108 Y75.801 E.16995
G1 X45.977 Y76.204 E.01269
G1 X41.94 Y72.167 E.17063
G2 X41.796 Y72.558 I8.093 J3.208 E.01245
G1 X45.852 Y76.614 E.17142
G1 X45.729 Y77.026 E.01285
G1 X41.656 Y72.954 E.17212
G1 X41.516 Y73.349 E.01253
G1 X45.609 Y77.441 E.17296
G1 X45.494 Y77.862 E.01302
G1 X41.382 Y73.75 E.17379
G1 X41.251 Y74.153 E.01268
G1 X45.38 Y78.282 E.1745
G2 X45.271 Y78.708 I8.075 J2.291 E.01315
G1 X41.119 Y74.557 E.17545
G2 X40.992 Y74.964 I8.434 J2.862 E.01276
G1 X45.165 Y79.138 E.17639
G1 X45.06 Y79.568 E.01322
G1 X40.869 Y75.376 E.17716
G1 X40.745 Y75.788 E.01284
G1 X44.963 Y80.006 E.17825
G1 X44.867 Y80.444 E.01342
G1 X40.629 Y76.206 E.17911
G1 X40.513 Y76.626 E.013
G1 X44.776 Y80.889 E.18017
G1 X44.689 Y81.337 E.01364
G1 X40.4 Y77.048 E.18125
G1 X40.294 Y77.477 E.0132
G1 X44.602 Y81.785 E.18207
G1 X44.524 Y82.242 E.01386
G1 X40.188 Y77.905 E.18329
G1 X40.081 Y78.334 E.0132
G1 X44.447 Y82.7 E.1845
G2 X44.377 Y83.165 I9.797 J1.705 E.01406
G1 X39.975 Y78.763 E.18606
G1 X39.932 Y78.935 E.00532
G1 X39.612 Y78.935 E.00955
G1 X44.309 Y83.632 E.1985
G2 X44.245 Y84.103 I9.833 J1.587 E.01419
G1 X39.077 Y78.935 E.21839
G1 X38.542 Y78.935 E.01599
G1 X44.187 Y84.58 E.23856
G2 X44.131 Y85.059 I9.748 J1.381 E.01442
G1 X38.007 Y78.935 E.25881
G1 X37.472 Y78.935 E.01599
G1 X44.084 Y85.547 E.27943
G1 X44.037 Y86.035 E.01465
G1 X36.937 Y78.935 E.30006
G1 X36.402 Y78.935 E.01599
G1 X43.998 Y86.532 E.32104
G1 X43.964 Y87.032 E.01498
G1 X35.867 Y78.935 E.34217
G1 X35.332 Y78.935 E.01599
G1 X43.932 Y87.535 E.36345
G1 X43.908 Y88.047 E.0153
G1 X34.797 Y78.935 E.38507
G1 X34.262 Y78.935 E.01599
G1 X43.889 Y88.562 E.40686
G1 X43.878 Y89.086 E.01565
G1 X33.727 Y78.935 E.42899
G1 X33.192 Y78.935 E.01599
G1 X43.866 Y89.61 E.45113
G1 X43.869 Y90.147 E.01606
G1 X32.657 Y78.935 E.47384
G1 X32.122 Y78.935 E.01599
G1 X43.871 Y90.684 E.49655
G2 X43.885 Y91.233 I10.495 J.014 E.0164
G1 X31.587 Y78.935 E.51974
G1 X31.052 Y78.935 E.01599
G1 X43.902 Y91.785 E.54306
G2 X43.927 Y92.345 I11.696 J-.244 E.01676
G1 X30.517 Y78.935 E.56674
G1 X29.982 Y78.935 E.01599
G1 X43.958 Y92.911 E.59066
G2 X44.001 Y93.489 I12.056 J-.604 E.01732
G1 X29.735 Y79.224 E.60289
G1 X29.735 Y79.759 E.01599
G1 X44.046 Y94.07 E.60482
G2 X44.105 Y94.663 I11.381 J-.82 E.01782
G1 X29.735 Y80.294 E.60729
G1 X29.735 Y80.829 E.01599
G1 X44.167 Y95.261 E.60995
G2 X44.242 Y95.871 I12.767 J-1.261 E.01837
G1 X29.735 Y81.364 E.61312
G1 X29.735 Y81.899 E.01599
G1 X44.324 Y96.487 E.61656
G1 X44.421 Y97.119 E.01911
G1 X29.735 Y82.434 E.62066
G1 X29.735 Y82.969 E.01599
G1 X44.523 Y97.757 E.62498
G1 X44.639 Y98.408 E.01976
G1 X29.735 Y83.504 E.62988
G1 X29.735 Y84.039 E.01599
G1 X44.769 Y99.073 E.63539
G1 X44.906 Y99.745 E.02048
G1 X29.735 Y84.574 E.64117
G1 X29.735 Y85.109 E.01599
G1 X45.063 Y100.437 E.6478
G2 X45.234 Y101.143 I14.809 J-3.21 E.0217
G1 X29.735 Y85.644 E.65502
G1 X29.735 Y86.179 E.01599
G1 X45.416 Y101.86 E.66272
G2 X45.623 Y102.602 I14.289 J-3.586 E.02302
G1 X29.735 Y86.714 E.67147
G1 X29.735 Y87.249 E.01599
G1 X45.842 Y103.356 E.68074
G2 X46.083 Y104.132 I16.292 J-4.632 E.02428
G1 X29.735 Y87.784 E.69092
G1 X29.735 Y88.319 E.01599
G1 X46.352 Y104.936 E.70229
G2 X46.646 Y105.765 I16 J-5.202 E.02627
G1 X29.735 Y88.854 E.71469
G1 X29.735 Y89.389 E.01599
G1 X46.965 Y106.619 E.72817
G2 X47.315 Y107.504 I18.787 J-6.922 E.02846
G1 X29.735 Y89.924 E.74297
G1 X29.735 Y90.459 E.01599
G1 X47.706 Y108.43 E.75951
G1 X48.145 Y109.404 E.03191
G1 X29.735 Y90.994 E.77805
G1 X29.735 Y91.529 E.01599
G1 X39.271 Y101.065 E.403
G1 X38.736 Y101.065 E.01599
G1 X29.735 Y92.064 E.38038
G1 X29.735 Y92.599 E.01599
G1 X38.201 Y101.065 E.35777
G1 X37.666 Y101.065 E.01599
G1 X29.735 Y93.134 E.33516
G1 X29.735 Y93.669 E.01599
G1 X37.131 Y101.065 E.31255
G1 X36.596 Y101.065 E.01599
G1 X29.735 Y94.204 E.28994
G1 X29.735 Y94.739 E.01599
G1 X36.061 Y101.065 E.26733
G1 X35.526 Y101.065 E.01599
G1 X29.735 Y95.274 E.24471
G1 X29.735 Y95.809 E.01599
G1 X34.991 Y101.065 E.2221
G1 X34.456 Y101.065 E.01599
G1 X29.735 Y96.345 E.19949
G1 X29.735 Y96.88 E.01599
G1 X33.92 Y101.065 E.17688
G1 X33.385 Y101.065 E.01599
G1 X29.735 Y97.415 E.15427
G1 X29.735 Y97.95 E.01599
G1 X32.85 Y101.065 E.13165
G1 X32.315 Y101.065 E.01599
G1 X29.735 Y98.485 E.10904
G1 X29.735 Y99.02 E.01599
G1 X31.78 Y101.065 E.08643
G1 X31.245 Y101.065 E.01599
G1 X29.735 Y99.555 E.06382
G1 X29.735 Y100.09 E.01599
G1 X30.71 Y101.065 E.04121
G1 X30.175 Y101.065 E.01599
G1 X29.566 Y100.455 E.02577
; WIPE_START
G1 X30.175 Y101.065 E-.32763
G1 X30.71 Y101.065 E-.20331
G1 X30.284 Y100.638 E-.22906
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X35.467 Y106.241 Z3.8 F42000
G1 X56.71 Y129.205 Z3.8
G1 Z3.4
G1 E.8 F1800
G1 F6343.835
M204 S6000
G1 X53.694 Y126.188 E.12749
G3 X49.622 Y121.582 I34.917 J-34.964 E.18385
G1 X58.433 Y130.393 E.37238
G2 X60.501 Y131.925 I22.817 J-28.623 E.07692
G1 X48.087 Y119.511 E.52464
G3 X46.963 Y117.852 I46.657 J-32.824 E.05991
G1 X62.132 Y133.022 E.64111
G2 X63.552 Y133.907 I14.239 J-21.263 E.05002
G1 X46.083 Y116.437 E.73831
G3 X45.337 Y115.156 I24.408 J-15.072 E.04431
G1 X64.835 Y134.654 E.82405
G2 X66.02 Y135.305 I9.368 J-15.669 E.04042
G1 X44.693 Y113.977 E.90135
G3 X44.124 Y112.874 I22.683 J-12.386 E.03711
G1 X67.117 Y135.866 E.97172
G2 X68.155 Y136.369 I7.304 J-13.748 E.03449
G1 X43.621 Y111.835 E1.03687
G3 X43.172 Y110.852 I20.287 J-9.848 E.03232
G1 X69.157 Y136.836 E1.09818
G1 X70.082 Y137.226 E.03001
G1 X42.76 Y109.904 E1.15471
G3 X42.388 Y108.997 I18.696 J-8.199 E.0293
G1 X71.007 Y137.616 E1.20953
G2 X71.869 Y137.943 I4.916 J-11.674 E.02753
G1 X42.047 Y108.121 E1.26037
G3 X41.74 Y107.279 I15.947 J-6.291 E.02679
G1 X72.996 Y138.535 E1.32097
; CHANGE_LAYER
; Z_HEIGHT: 3.6
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F6343.835
G1 X71.581 Y137.12 E-.76
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 18/20
; update layer progress
M73 L18
M991 S0 P17 ;notify layer change
; OBJECT_ID: 15
M204 S10000
G17
M73 P81 R5
G3 Z3.8 I.253 J1.19 P1  F42000
G1 X116.02 Y127.689 Z3.8
G1 Z3.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F5895.652
M204 S6000
G1 X115.611 Y127.968 E.01594
G3 X89.4 Y44.202 I-25.616 J-37.968 E5.48201
G1 X89.826 Y44.198 E.01371
G3 X116.595 Y127.285 I.168 J45.801 E3.71971
G1 X116.069 Y127.654 E.02065
M204 S250
G1 X115.797 Y127.366 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6364.704
M204 S5000
G1 X115.391 Y127.643 E.01463
G3 X89.405 Y44.594 I-25.397 J-37.643 E5.03454
G1 X89.827 Y44.59 E.01256
G3 X116.367 Y126.965 I.167 J45.409 E3.41609
G1 X115.846 Y127.332 E.01898
; WIPE_START
M204 S6000
G1 X115.391 Y127.643 E-.20945
G1 X114.566 Y128.192 E-.37652
G1 X114.177 Y128.434 E-.17402
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X107.002 Y125.832 Z4 F42000
G1 X39.627 Y101.398 Z4
G1 Z3.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F5895.652
M204 S6000
G1 X29.402 Y101.398 E.3288
G1 X29.402 Y78.602 E.73303
G1 X39.671 Y78.602 E.33022
G3 X90.676 Y38.406 I50.342 J11.422 E2.25843
G3 X140.329 Y78.602 I-.691 J51.619 E2.21493
G1 X150.598 Y78.602 E.33022
G1 X150.598 Y101.398 E.73303
G1 X140.329 Y101.398 E.33022
G3 X39.675 Y101.413 I-50.329 J-11.407 E4.47303
M204 S250
G1 X39.363 Y101.79 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6364.704
M204 S5000
G1 X29.01 Y101.79 E.30838
G1 X29.01 Y78.21 E.70237
G1 X39.363 Y78.21 E.30838
G3 X90.681 Y38.014 I50.647 J11.805 E2.09849
G3 X140.637 Y78.21 I-.692 J52.001 E2.05793
G1 X150.99 Y78.21 E.30838
G1 X150.99 Y101.79 E.70237
G1 X140.637 Y101.79 E.30838
G3 X39.377 Y101.848 I-50.637 J-11.794 E4.15472
; WIPE_START
M204 S6000
G1 X37.377 Y101.837 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G17
G3 Z4 I1.217 J0 P1  F42000
;===================== date: 20250206 =====================

; don't support timelapse gcode in spiral_mode and by object sequence for I3 structure printer
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
G92 E0
G1 Z4
G1 X0 Y90 F18000 ; move to safe pos
G1 X-13.0 F3000 ; move to safe pos
M400
M1004 S5 P1  ; external shutter
M400 P300
M971 S11 C11 O0
G92 E0
G1 X0 F18000
M623

; SKIPTYPE: head_wrap_detect
M622.1 S1
M1002 judge_flag g39_3rd_layer_detect_flag
M622 J1
    ; enable nozzle clog detect at 3rd layer
    


    M622.1 S1
    M1002 judge_flag g39_detection_flag
    M622 J1
      
        M622.1 S0
        M1002 judge_flag g39_mass_exceed_flag
        M622 J1
        
            G392 S0
            M400
            G90
            M83
            M204 S5000
            G0 Z4 F4000
            G39.3 S1
            G0 Z4 F4000
            G392 S0
          
        M623
    
    M623
M623
; SKIPPABLE_END




G1 X29.566 Y79.543 F42000
G1 Z3.6
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.42124
G1 F6343.835
M204 S6000
G1 X30.174 Y78.935 E.02569
G1 X30.709 Y78.935 E.01599
G1 X29.735 Y79.909 E.04114
G1 X29.735 Y80.444 E.01599
G1 X31.244 Y78.935 E.06375
G1 X31.779 Y78.935 E.01599
G1 X29.735 Y80.979 E.08636
G1 X29.735 Y81.514 E.01599
G1 X32.314 Y78.935 E.10897
G1 X32.849 Y78.935 E.01599
G1 X29.735 Y82.049 E.13158
G1 X29.735 Y82.584 E.01599
M73 P81 R4
G1 X33.384 Y78.935 E.15419
G1 X33.919 Y78.935 E.01599
G1 X29.735 Y83.119 E.17681
G1 X29.735 Y83.654 E.01599
G1 X34.454 Y78.935 E.19942
G1 X34.989 Y78.935 E.01599
G1 X29.735 Y84.189 E.22203
G1 X29.735 Y84.724 E.01599
G1 X35.524 Y78.935 E.24464
G1 X36.059 Y78.935 E.01599
G1 X29.735 Y85.259 E.26725
G1 X29.735 Y85.794 E.01599
G1 X36.594 Y78.935 E.28987
G1 X37.129 Y78.935 E.01599
G1 X29.735 Y86.329 E.31248
G1 X29.735 Y86.864 E.01599
G1 X37.664 Y78.935 E.33509
G1 X38.199 Y78.935 E.01599
G1 X29.735 Y87.399 E.3577
G1 X29.735 Y87.934 E.01599
G1 X38.734 Y78.935 E.38031
G1 X39.269 Y78.935 E.01599
G1 X29.735 Y88.469 E.40293
G1 X29.735 Y89.004 E.01599
G1 X48.152 Y70.588 E.77834
G2 X47.712 Y71.562 I20.061 J9.637 E.03196
G1 X29.735 Y89.539 E.75975
G1 X29.735 Y90.074 E.01599
G1 X47.322 Y72.488 E.74326
G2 X46.965 Y73.38 I18.439 J7.895 E.02871
G1 X29.735 Y90.609 E.72818
G1 X29.735 Y91.144 E.01599
G1 X46.644 Y74.235 E.71462
M73 P82 R4
G1 X46.351 Y75.064 E.02626
G1 X29.735 Y91.679 E.70222
G1 X29.735 Y92.214 E.01599
G1 X46.089 Y75.861 E.69114
G2 X45.844 Y76.641 I16.141 J5.497 E.02443
G1 X29.735 Y92.749 E.68079
G1 X29.735 Y93.284 E.01599
G1 X45.62 Y77.399 E.67134
G1 X45.42 Y78.135 E.02278
G1 X29.735 Y93.819 E.66287
G1 X29.735 Y94.354 E.01599
G1 X45.234 Y78.856 E.655
G2 X45.063 Y79.562 I14.587 J3.906 E.02171
G1 X29.735 Y94.889 E.64778
G1 X29.735 Y95.424 E.01599
G1 X44.91 Y80.25 E.64134
G2 X44.769 Y80.926 I12.852 J3.036 E.02065
G1 X29.735 Y95.959 E.63537
G1 X29.735 Y96.494 E.01599
G1 X44.64 Y81.59 E.62992
G2 X44.525 Y82.24 I13.482 J2.725 E.01974
G1 X29.735 Y97.029 E.62505
G1 X29.735 Y97.564 E.01599
G1 X44.418 Y82.881 E.62055
G1 X44.328 Y83.507 E.0189
G1 X29.735 Y98.099 E.61672
G1 X29.735 Y98.635 E.01599
G1 X44.242 Y84.128 E.61308
G1 X44.17 Y84.735 E.01826
G1 X29.735 Y99.17 E.61004
G1 X29.735 Y99.705 E.01599
G1 X44.102 Y85.338 E.60719
G1 X44.047 Y85.928 E.01773
G1 X29.735 Y100.24 E.60485
G1 X29.735 Y100.775 E.01599
G1 X44 Y86.51 E.60287
G1 X43.96 Y87.085 E.01723
G1 X29.98 Y101.065 E.59082
G1 X30.515 Y101.065 E.01599
G1 X43.927 Y87.653 E.56683
G1 X43.903 Y88.212 E.01673
G1 X31.05 Y101.065 E.54318
G1 X31.585 Y101.065 E.01599
G1 X43.883 Y88.767 E.51972
G1 X43.872 Y89.313 E.01631
G1 X32.12 Y101.065 E.49666
G1 X32.655 Y101.065 E.01599
G1 X43.868 Y89.853 E.47386
G1 X43.87 Y90.385 E.01592
G1 X33.19 Y101.065 E.45134
G1 X33.725 Y101.065 E.01599
G1 X43.875 Y90.915 E.42895
G1 X43.891 Y91.434 E.01552
G1 X34.26 Y101.065 E.40701
G1 X34.796 Y101.065 E.01599
G1 X43.907 Y91.953 E.38507
G2 X43.933 Y92.462 I10.584 J-.293 E.01522
G1 X35.331 Y101.065 E.36357
G1 X35.866 Y101.065 E.01599
G1 X43.961 Y92.969 E.34213
G2 X43.999 Y93.467 I10.324 J-.538 E.0149
G1 X36.401 Y101.065 E.32112
G1 X36.936 Y101.065 E.01599
G1 X44.038 Y93.963 E.30016
G2 X44.082 Y94.453 I9.403 J-.61 E.01472
G1 X37.471 Y101.065 E.27944
G1 X38.006 Y101.065 E.01599
G1 X44.133 Y94.937 E.25898
G1 X44.184 Y95.421 E.01455
G1 X38.541 Y101.065 E.23851
G1 X39.076 Y101.065 E.01599
G1 X44.246 Y95.895 E.21849
G1 X44.307 Y96.369 E.01427
G1 X39.611 Y101.065 E.19847
G1 X39.93 Y101.065 E.00955
G1 X39.974 Y101.236 E.00529
G1 X44.377 Y96.833 E.18608
G1 X44.448 Y97.297 E.01402
G1 X40.082 Y101.663 E.18451
G1 X40.191 Y102.09 E.01315
G1 X44.523 Y97.757 E.18309
G1 X44.604 Y98.211 E.01378
G1 X40.299 Y102.516 E.18193
G1 X40.408 Y102.943 E.01315
G1 X44.686 Y98.664 E.18083
G1 X44.777 Y99.109 E.01356
G1 X40.516 Y103.369 E.18007
G2 X40.628 Y103.793 I4.904 J-1.067 E.01309
G1 X44.867 Y99.553 E.17917
G2 X44.962 Y99.993 I8.456 J-1.598 E.01345
G1 X40.752 Y104.204 E.17796
G1 X40.875 Y104.615 E.01283
G1 X45.063 Y100.428 E.17696
G1 X45.163 Y100.863 E.01333
G1 X40.999 Y105.026 E.17597
G1 X41.123 Y105.438 E.01283
G1 X45.27 Y101.291 E.17527
G1 X45.379 Y101.717 E.01314
G1 X41.247 Y105.849 E.17465
G1 X41.382 Y106.249 E.01262
G1 X45.492 Y102.138 E.17373
G1 X45.61 Y102.556 E.01296
G1 X41.517 Y106.649 E.173
G2 X41.654 Y107.047 I9.078 J-2.905 E.01258
G1 X45.728 Y102.973 E.17218
G2 X45.851 Y103.385 I8.644 J-2.368 E.01284
G1 X41.796 Y107.44 E.17138
G1 X41.938 Y107.832 E.01248
G1 X45.977 Y103.794 E.17069
G2 X46.106 Y104.2 I8.561 J-2.489 E.01274
G1 X42.085 Y108.22 E.16992
G1 X42.235 Y108.605 E.01235
G1 X46.24 Y104.601 E.16925
G1 X46.374 Y105.002 E.01263
G1 X42.385 Y108.99 E.16858
G2 X42.538 Y109.373 I7.933 J-2.951 E.0123
G1 X46.513 Y105.398 E.16796
G1 X46.655 Y105.791 E.01247
G1 X42.696 Y109.75 E.16733
G1 X42.854 Y110.127 E.01222
G1 X46.798 Y106.183 E.1667
G2 X46.945 Y106.571 I8.181 J-2.886 E.0124
G1 X43.016 Y110.5 E.16609
G1 X43.181 Y110.87 E.01211
G1 X47.096 Y106.955 E.16547
G2 X47.248 Y107.339 I8.062 J-2.967 E.01232
G1 X43.346 Y111.24 E.1649
G2 X43.513 Y111.608 I7.826 J-3.343 E.01207
G1 X47.406 Y107.716 E.16451
G1 X47.564 Y108.092 E.01222
G1 X43.685 Y111.971 E.16391
G1 X43.858 Y112.333 E.012
G1 X47.723 Y108.468 E.16337
G1 X47.889 Y108.838 E.0121
G1 X44.034 Y112.692 E.16291
G1 X44.213 Y113.048 E.0119
G1 X48.054 Y109.207 E.16232
G2 X48.225 Y109.571 I7.689 J-3.379 E.01203
G1 X44.393 Y113.403 E.16195
G2 X44.574 Y113.758 I6.962 J-3.329 E.01189
G1 X48.398 Y109.934 E.16161
G1 X48.57 Y110.296 E.01199
G1 X44.761 Y114.106 E.16101
G1 X44.948 Y114.453 E.01181
G1 X48.749 Y110.653 E.16063
G1 X48.929 Y111.007 E.01189
G1 X45.135 Y114.801 E.16036
G2 X45.328 Y115.143 I7.23 J-3.853 E.01174
G1 X49.11 Y111.362 E.15983
G2 X49.295 Y111.711 I7.368 J-3.68 E.01183
G1 X45.522 Y115.484 E.15946
G1 X45.716 Y115.825 E.01172
G1 X49.483 Y112.059 E.15919
G2 X49.671 Y112.405 I7.326 J-3.758 E.01179
G1 X45.916 Y116.161 E.15871
G1 X46.116 Y116.495 E.01166
G1 X49.866 Y112.746 E.15847
G1 X50.06 Y113.086 E.01172
G1 X46.317 Y116.83 E.1582
G1 X46.524 Y117.157 E.01159
G1 X50.255 Y113.426 E.15768
G1 X50.457 Y113.759 E.01164
G1 X46.731 Y117.485 E.15747
G1 X46.938 Y117.813 E.01159
G1 X50.659 Y114.092 E.15725
G1 X50.861 Y114.425 E.01164
G1 X47.15 Y118.137 E.15687
G1 X47.363 Y118.458 E.01153
G1 X51.07 Y114.752 E.15663
G1 X51.278 Y115.078 E.01157
G1 X47.577 Y118.779 E.15642
G2 X47.796 Y119.096 I6.739 J-4.406 E.0115
G1 X51.489 Y115.402 E.15612
G1 X51.705 Y115.722 E.01152
G1 X48.016 Y119.411 E.1559
G1 X48.237 Y119.725 E.01148
G1 X51.92 Y116.041 E.15569
G2 X52.137 Y116.359 I6.26 J-4.036 E.01151
G1 X48.459 Y120.038 E.15548
G1 X48.686 Y120.346 E.01143
G1 X52.36 Y116.672 E.15529
G1 X52.583 Y116.984 E.01146
G1 X48.913 Y120.654 E.15511
M73 P83 R4
G2 X49.142 Y120.96 I6.57 J-4.676 E.01142
G1 X52.806 Y117.296 E.15488
G1 X53.035 Y117.601 E.01142
G1 X49.375 Y121.262 E.15469
G1 X49.609 Y121.563 E.0114
G1 X53.265 Y117.907 E.15451
G2 X53.497 Y118.21 I6.326 J-4.603 E.01141
G1 X49.842 Y121.865 E.15444
G2 X50.081 Y122.161 I6.315 J-4.855 E.01137
G1 X53.733 Y118.509 E.15431
G1 X53.968 Y118.809 E.01138
G1 X50.321 Y122.456 E.15413
G1 X50.561 Y122.751 E.01137
G1 X54.206 Y119.106 E.15402
G1 X54.448 Y119.399 E.01136
G1 X50.807 Y123.04 E.15389
G1 X51.054 Y123.328 E.01134
G1 X54.691 Y119.691 E.15371
G2 X54.936 Y119.981 I6.752 J-5.492 E.01134
G1 X51.3 Y123.617 E.15368
G2 X51.549 Y123.903 I5.65 J-4.656 E.01134
G1 X55.185 Y120.267 E.15366
G1 X55.433 Y120.554 E.01134
G1 X51.802 Y124.185 E.15344
G1 X52.056 Y124.466 E.01132
G1 X55.687 Y120.835 E.15347
G1 X55.942 Y121.115 E.01132
G1 X52.309 Y124.748 E.15352
G2 X52.568 Y125.024 I6.461 J-5.777 E.01131
G1 X56.196 Y121.396 E.15336
G2 X56.456 Y121.671 I5.406 J-4.849 E.01131
G1 X52.827 Y125.3 E.15338
G2 X53.089 Y125.573 I6.305 J-5.776 E.01131
G1 X56.718 Y121.944 E.15338
G1 X56.98 Y122.217 E.01131
G1 X53.354 Y125.843 E.15323
G1 X53.62 Y126.113 E.01131
G1 X57.245 Y122.487 E.15324
G1 X57.514 Y122.753 E.01131
G1 X53.885 Y126.382 E.15338
G2 X54.156 Y126.647 I5.611 J-5.477 E.01131
G1 X57.783 Y123.02 E.1533
G2 X58.054 Y123.284 I5.625 J-5.505 E.01131
G1 X54.427 Y126.91 E.15327
G1 X54.699 Y127.173 E.01131
G1 X58.329 Y123.543 E.15341
G1 X58.604 Y123.803 E.01131
G1 X54.976 Y127.431 E.15332
G1 X55.254 Y127.688 E.01131
G1 X58.884 Y124.059 E.15338
G1 X59.165 Y124.312 E.01132
G1 X55.533 Y127.945 E.15353
G2 X55.813 Y128.199 I5.454 J-5.742 E.01132
G1 X59.447 Y124.566 E.15356
G2 X59.732 Y124.816 I5.358 J-5.816 E.01133
G1 X56.098 Y128.45 E.15358
G1 X56.382 Y128.7 E.01133
G1 X60.02 Y125.063 E.15373
G1 X60.308 Y125.31 E.01134
G1 X56.669 Y128.948 E.15377
G1 X56.96 Y129.193 E.01135
G1 X60.601 Y125.551 E.15391
G1 X60.896 Y125.792 E.01136
G1 X57.25 Y129.438 E.15408
G2 X57.544 Y129.679 I5.18 J-5.993 E.01136
G1 X61.19 Y126.032 E.15412
G2 X61.489 Y126.269 I5.061 J-6.104 E.01139
G1 X57.84 Y129.917 E.15421
G1 X58.137 Y130.155 E.01137
G1 X61.79 Y126.503 E.15438
G2 X62.091 Y126.736 I5.049 J-6.197 E.0114
G1 X58.434 Y130.393 E.15456
G2 X58.737 Y130.625 I4.984 J-6.195 E.01141
G1 X62.399 Y126.964 E.15475
G1 X62.706 Y127.191 E.01143
G1 X59.041 Y130.857 E.15492
G1 X59.344 Y131.089 E.01141
G1 X63.014 Y127.419 E.15509
G2 X63.328 Y127.64 I4.35 J-5.844 E.01148
G1 X59.654 Y131.314 E.15526
G1 X59.964 Y131.539 E.01145
G1 X63.642 Y127.86 E.15546
G1 X63.957 Y128.081 E.01148
G1 X60.274 Y131.764 E.15566
G2 X60.587 Y131.986 I4.775 J-6.416 E.01147
G1 X64.277 Y128.296 E.15595
G1 X64.599 Y128.509 E.01154
G1 X60.904 Y132.204 E.15618
G1 X61.221 Y132.422 E.01149
G1 X64.921 Y128.722 E.1564
G2 X65.247 Y128.931 I4.514 J-6.69 E.01158
G1 X61.542 Y132.636 E.15662
G1 X61.865 Y132.848 E.01155
G1 X65.576 Y129.137 E.15682
G2 X65.905 Y129.343 I4.428 J-6.699 E.0116
G1 X62.189 Y133.059 E.15703
G1 X62.513 Y133.27 E.01155
G1 X66.24 Y129.543 E.15753
G1 X66.576 Y129.742 E.01166
G1 X62.842 Y133.476 E.1578
G1 X63.175 Y133.678 E.01164
G1 X66.911 Y129.942 E.1579
G2 X67.254 Y130.134 I3.849 J-6.445 E.01174
G1 X63.508 Y133.88 E.1583
G1 X63.841 Y134.082 E.01164
G1 X67.597 Y130.326 E.15872
G1 X67.94 Y130.519 E.01175
G1 X64.174 Y134.284 E.15914
G2 X64.517 Y134.476 I2.932 J-4.822 E.01175
G1 X68.289 Y130.705 E.1594
G1 X68.639 Y130.89 E.01183
G1 X64.86 Y134.668 E.1597
G1 X65.203 Y134.86 E.01175
G1 X68.991 Y131.072 E.16008
G1 X69.348 Y131.25 E.01192
G1 X65.546 Y135.052 E.16068
G2 X65.894 Y135.24 I2.706 J-4.6 E.0118
G1 X69.705 Y131.428 E.16108
G2 X70.064 Y131.604 I3.524 J-6.752 E.01195
G1 X66.247 Y135.421 E.16131
G1 X66.601 Y135.602 E.01188
G1 X70.429 Y131.774 E.16177
G1 X70.794 Y131.944 E.01203
G1 X66.955 Y135.783 E.16224
G1 X67.309 Y135.964 E.01188
G1 X71.161 Y132.112 E.1628
G1 X71.533 Y132.275 E.01214
G1 X67.667 Y136.142 E.16341
G1 X68.032 Y136.312 E.01203
G1 X71.905 Y132.438 E.16371
G2 X72.284 Y132.595 I3.437 J-7.762 E.01224
G1 X68.397 Y136.482 E.16428
G1 X68.762 Y136.652 E.01203
G1 X72.663 Y132.75 E.1649
G1 X73.043 Y132.905 E.01226
G1 X69.127 Y136.822 E.16552
G2 X69.501 Y136.982 I2.477 J-5.271 E.01218
G1 X73.43 Y133.053 E.16604
G1 X73.818 Y133.201 E.0124
G1 X69.877 Y137.142 E.16657
G1 X70.253 Y137.301 E.01219
G1 X74.206 Y133.348 E.16709
G2 X74.602 Y133.486 I2.877 J-7.579 E.01255
G1 X70.628 Y137.46 E.16796
G2 X71.01 Y137.614 I2.391 J-5.39 E.01229
G1 X74.999 Y133.625 E.16859
G2 X75.396 Y133.763 I2.804 J-7.449 E.01257
G1 X71.396 Y137.762 E.16904
G1 X71.783 Y137.911 E.01238
G1 X75.801 Y133.892 E.16983
G1 X76.207 Y134.022 E.01272
G1 X72.17 Y138.059 E.17062
G2 X72.559 Y138.205 I2.162 J-5.177 E.01242
G1 X76.614 Y134.15 E.17138
G1 X77.028 Y134.271 E.01288
G1 X72.958 Y138.341 E.17201
G1 X73.356 Y138.477 E.01259
G1 X77.441 Y134.393 E.17263
G2 X77.862 Y134.507 I2.823 J-9.536 E.01303
G1 X73.755 Y138.614 E.17355
G1 X74.154 Y138.75 E.01259
G1 X78.283 Y134.621 E.1745
G2 X78.709 Y134.73 I2.497 J-8.906 E.01315
G1 X74.558 Y138.881 E.17543
G1 X74.97 Y139.004 E.01284
G1 X79.139 Y134.835 E.17621
G1 X79.569 Y134.94 E.01322
G1 X75.381 Y139.128 E.17699
G1 X75.792 Y139.252 E.01284
G1 X80.011 Y135.033 E.17828
G1 X80.453 Y135.126 E.01352
G1 X76.207 Y139.372 E.17946
G1 X76.631 Y139.483 E.01311
G1 X80.896 Y135.218 E.18024
G1 X81.339 Y135.31 E.01352
G1 X77.056 Y139.593 E.18102
G1 X77.48 Y139.704 E.01311
G1 X81.788 Y135.396 E.18205
G1 X82.244 Y135.475 E.01384
G1 X77.904 Y139.815 E.18342
G2 X78.338 Y139.916 I1.584 J-5.803 E.01331
G1 X82.701 Y135.553 E.18438
G2 X83.166 Y135.623 I1.564 J-8.859 E.01406
G1 X78.776 Y140.013 E.18554
G1 X79.214 Y140.11 E.01341
G1 X83.633 Y135.691 E.18678
G2 X84.104 Y135.756 I1.472 J-8.942 E.01419
G1 X79.652 Y140.207 E.18814
G2 X80.099 Y140.295 I1.479 J-6.361 E.01363
G1 X84.582 Y135.812 E.18945
G1 X85.06 Y135.869 E.0144
G1 X80.551 Y140.378 E.19059
G1 X81.002 Y140.462 E.01372
G1 X85.547 Y135.917 E.19207
G1 X86.036 Y135.963 E.01468
G1 X81.454 Y140.546 E.19366
G2 X81.917 Y140.617 I1.198 J-6.215 E.01402
G1 X86.533 Y136.002 E.19507
G1 X87.033 Y136.037 E.01498
G1 X82.383 Y140.686 E.1965
G1 X82.85 Y140.755 E.01409
G1 X87.537 Y136.068 E.19808
G1 X88.049 Y136.09 E.01533
G1 X83.316 Y140.823 E.20003
G2 X83.791 Y140.883 I1.048 J-6.362 E.01431
G1 X88.562 Y136.113 E.20163
G2 X89.086 Y136.124 I.491 J-10.912 E.01567
G1 X84.273 Y140.936 E.20339
G1 X84.756 Y140.989 E.0145
G1 X89.611 Y136.134 E.2052
G1 X90.148 Y136.131 E.01606
G1 X85.238 Y141.042 E.20753
G2 X85.733 Y141.081 I.813 J-7.082 E.01486
G1 X90.686 Y136.129 E.2093
G2 X91.234 Y136.115 I.014 J-10.47 E.0164
G1 X86.231 Y141.118 E.21144
G1 X86.729 Y141.155 E.01492
G1 X91.786 Y136.098 E.21371
G2 X92.346 Y136.073 I-.244 J-11.68 E.01676
G1 X87.232 Y141.187 E.21614
G1 X87.748 Y141.206 E.01543
G1 X92.912 Y136.042 E.21825
G2 X93.49 Y135.999 I-.606 J-12.069 E.01732
G1 X88.264 Y141.226 E.22088
G1 X88.78 Y141.245 E.01543
G1 X94.071 Y135.954 E.22362
G2 X94.664 Y135.895 I-.821 J-11.385 E.01782
G1 X89.303 Y141.257 E.2266
G1 X89.838 Y141.257 E.01599
G1 X95.262 Y135.832 E.22925
G2 X95.872 Y135.757 I-1.255 J-12.713 E.01837
G1 X90.373 Y141.257 E.23242
G2 X90.908 Y141.256 I.261 J-7.333 E.01601
G1 X96.489 Y135.676 E.23584
G1 X97.121 Y135.579 E.01911
G1 X91.464 Y141.236 E.23908
G1 X92.019 Y141.215 E.01661
G1 X97.758 Y135.477 E.24253
G1 X98.409 Y135.361 E.01976
G1 X92.575 Y141.195 E.24657
G2 X93.141 Y141.164 I-.132 J-7.661 E.01693
G1 X99.075 Y135.23 E.25079
G1 X99.746 Y135.094 E.02048
G1 X93.718 Y141.122 E.25476
G1 X94.296 Y141.079 E.01731
G1 X100.438 Y134.936 E.2596
G2 X101.144 Y134.766 I-3.208 J-14.801 E.0217
G1 X94.881 Y141.029 E.2647
G1 X95.482 Y140.963 E.01806
G1 X101.861 Y134.583 E.26961
G2 X102.601 Y134.379 I-3.894 J-15.5 E.02295
G1 X96.083 Y140.897 E.2755
G2 X96.693 Y140.822 I-.711 J-8.27 E.01838
G1 X103.36 Y134.155 E.28178
G2 X104.134 Y133.916 I-4.593 J-16.283 E.02418
G1 X97.321 Y140.729 E.28795
G1 X97.948 Y140.637 E.01895
G1 X104.935 Y133.65 E.29529
G2 X105.766 Y133.354 I-5.772 J-17.515 E.02637
G1 X98.581 Y140.539 E.30367
G1 X99.237 Y140.418 E.01996
G1 X106.622 Y133.033 E.31211
G2 X107.509 Y132.681 I-6.286 J-17.14 E.02851
G1 X99.894 Y140.296 E.32184
G2 X100.566 Y140.159 I-1.632 J-9.703 E.02051
G1 X108.432 Y132.293 E.33244
G2 X109.406 Y131.854 I-8.638 J-20.472 E.03192
G1 X101.254 Y140.006 E.34454
G1 X101.941 Y139.854 E.02104
G1 X110.431 Y131.365 E.3588
G2 X111.524 Y130.806 I-10.176 J-21.269 E.03671
G1 X102.664 Y139.666 E.37448
G1 X103.388 Y139.478 E.02236
G1 X112.707 Y130.158 E.39388
G2 X114.006 Y129.394 I-15.338 J-27.573 E.04502
G1 X104.123 Y139.277 E.41768
G1 X104.888 Y139.047 E.02388
G1 X115.465 Y128.471 E.44699
G2 X117.271 Y127.2 I-18.329 J-27.963 E.06601
G1 X105.4 Y139.07 E.50169
M204 S10000
G1 X123.297 Y129.199 F42000
G1 F6343.835
M204 S6000
G1 X126.574 Y125.922 E.1385
G2 X130.376 Y121.585 I-38.046 J-37.188 E.17244
G1 X121.595 Y130.366 E.3711
G3 X119.509 Y131.917 I-30.901 J-39.383 E.07769
G1 X131.905 Y119.521 E.52389
G2 X133.035 Y117.856 I-49.871 J-35.059 E.06013
G1 X117.866 Y133.025 E.64109
G1 X116.437 Y133.918 E.05035
G1 X133.919 Y116.437 E.73883
G2 X134.661 Y115.159 I-26.22 J-16.095 E.04417
G1 X115.164 Y134.657 E.82404
G3 X113.989 Y135.297 I-9.223 J-15.533 E.04
G1 X135.31 Y113.976 E.9011
G2 X135.873 Y112.878 I-22.84 J-12.404 E.03688
G1 X112.883 Y135.868 E.97163
G1 X111.839 Y136.377 E.0347
G1 X136.378 Y111.838 E1.03709
G2 X136.829 Y110.851 I-21.774 J-10.564 E.03243
G1 X110.861 Y136.82 E1.09751
G3 X109.903 Y137.242 I-8.541 J-18.062 E.03128
G1 X137.236 Y109.909 E1.15517
G2 X137.612 Y108.998 I-18.983 J-8.366 E.02945
G1 X109 Y137.611 E1.20925
G1 X108.128 Y137.948 E.02794
G1 X137.954 Y108.121 E1.26057
G1 X138.265 Y107.276 E.02692
G1 X107.281 Y138.26 E1.30948
G3 X106.453 Y138.553 I-6.961 J-18.36 E.02625
G1 X138.546 Y106.46 E1.35636
G2 X138.813 Y105.657 I-16.615 J-5.979 E.02527
G1 X127.237 Y117.234 E.48925
G2 X128.458 Y115.477 I-39.958 J-29.087 E.06393
G1 X139.058 Y104.878 E.44798
G2 X139.278 Y104.122 I-17.216 J-5.438 E.02353
G1 X129.371 Y114.03 E.41873
G2 X130.153 Y112.712 I-18.477 J-11.864 E.0458
G1 X139.484 Y103.382 E.39435
G1 X139.676 Y102.655 E.02247
G1 X130.798 Y111.532 E.37519
G2 X131.357 Y110.438 I-20.594 J-11.212 E.03672
G1 X140.084 Y101.711 E.36883
M204 S10000
G1 X140.561 Y101.234 F42000
G1 F6343.835
M204 S6000
G1 X150.265 Y91.531 E.41011
G1 X150.265 Y92.066 E.01599
G1 X141.266 Y101.065 E.38033
G1 X141.801 Y101.065 E.01599
G1 X150.265 Y92.601 E.35772
G1 X150.265 Y93.136 E.01599
G1 X142.336 Y101.065 E.33511
G1 X142.871 Y101.065 E.01599
G1 X150.265 Y93.671 E.3125
G1 X150.265 Y94.206 E.01599
G1 X143.406 Y101.065 E.28988
G1 X143.941 Y101.065 E.01599
G1 X150.265 Y94.741 E.26727
G1 X150.265 Y95.276 E.01599
G1 X144.476 Y101.065 E.24466
G1 X145.011 Y101.065 E.01599
G1 X150.265 Y95.811 E.22205
G1 X150.265 Y96.346 E.01599
G1 X145.546 Y101.065 E.19944
G1 X146.081 Y101.065 E.01599
G1 X150.265 Y96.881 E.17682
G1 X150.265 Y97.416 E.01599
G1 X146.616 Y101.065 E.15421
G1 X147.151 Y101.065 E.01599
G1 X150.265 Y97.951 E.1316
G1 X150.265 Y98.486 E.01599
G1 X147.686 Y101.065 E.10899
G1 X148.221 Y101.065 E.01599
M73 P84 R4
G1 X150.265 Y99.021 E.08638
G1 X150.265 Y99.556 E.01599
G1 X148.756 Y101.065 E.06377
G1 X149.291 Y101.065 E.01599
G1 X150.265 Y100.091 E.04115
G1 X150.265 Y100.626 E.01599
G1 X149.656 Y101.234 E.02571
; WIPE_START
G1 X150.265 Y100.626 E-.32695
G1 X150.265 Y100.091 E-.20331
G1 X149.837 Y100.518 E-.22974
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X143.022 Y103.954 Z4 F42000
G1 X131.498 Y109.762 Z4
G1 Z3.6
G1 E.8 F1800
G1 F6343.835
M204 S6000
G1 X150.265 Y90.996 E.79315
G1 X150.265 Y90.46 E.01599
G1 X132.288 Y108.437 E.75974
G2 X132.678 Y107.512 I-19.038 J-8.572 E.03001
G1 X150.265 Y89.925 E.74325
G1 X150.265 Y89.39 E.01599
G1 X133.034 Y106.621 E.72821
G2 X133.36 Y105.76 I-16.397 J-6.693 E.0275
G1 X150.265 Y88.855 E.71446
G1 X150.265 Y88.32 E.01599
G1 X133.647 Y104.938 E.70233
G2 X133.911 Y104.139 I-15.154 J-5.46 E.02518
G1 X150.265 Y87.785 E.69114
G1 X150.265 Y87.25 E.01599
G1 X134.158 Y103.357 E.68071
G1 X134.381 Y102.599 E.0236
G1 X150.265 Y86.715 E.6713
G1 X150.265 Y86.18 E.01599
G1 X134.581 Y101.863 E.66282
G2 X134.765 Y101.145 I-14.849 J-4.182 E.02218
G1 X150.265 Y85.645 E.65505
G1 X150.265 Y85.11 E.01599
G1 X134.939 Y100.436 E.64772
G2 X135.082 Y99.758 I-9.655 J-2.394 E.02072
G1 X150.265 Y84.575 E.64167
G1 X150.265 Y84.04 E.01599
G1 X135.223 Y99.082 E.63573
G1 X135.363 Y98.407 E.02062
G1 X150.265 Y83.505 E.6298
G1 X150.265 Y82.97 E.01599
G1 X135.474 Y97.761 E.6251
G2 X135.582 Y97.118 I-12.245 J-2.384 E.01948
G1 X150.265 Y82.435 E.62055
G1 X150.265 Y81.9 E.01599
G1 X135.672 Y96.492 E.61671
G2 X135.758 Y95.871 I-11.805 J-1.952 E.01874
G1 X150.265 Y81.365 E.61308
G1 X150.265 Y80.83 E.01599
G1 X135.83 Y95.264 E.61004
G2 X135.898 Y94.662 I-12.496 J-1.703 E.01812
G1 X150.265 Y80.295 E.60719
G1 X150.265 Y79.76 E.01599
G1 X135.953 Y94.071 E.60484
G2 X136 Y93.49 I-12.108 J-1.266 E.01744
G1 X150.265 Y79.225 E.60287
G1 X150.265 Y78.935 E.00866
G1 X150.019 Y78.935 E.00733
G1 X136.04 Y92.914 E.5908
G2 X136.073 Y92.347 I-10.837 J-.908 E.01699
G1 X149.484 Y78.935 E.56681
G1 X148.949 Y78.935 E.01599
G1 X136.097 Y91.787 E.54316
G2 X136.117 Y91.232 I-11.559 J-.694 E.0166
G1 X148.414 Y78.935 E.51971
G1 X147.879 Y78.935 E.01599
G1 X136.128 Y90.687 E.49664
G2 X136.132 Y90.147 I-11.259 J-.363 E.01613
G1 X147.344 Y78.935 E.47384
G1 X146.809 Y78.935 E.01599
G1 X136.13 Y89.614 E.45133
G2 X136.125 Y89.084 I-10.142 J-.166 E.01584
G1 X146.274 Y78.935 E.42893
G1 X145.739 Y78.935 E.01599
G1 X136.109 Y88.565 E.40699
G1 X136.093 Y88.046 E.01552
G1 X145.204 Y78.935 E.38505
G1 X144.669 Y78.935 E.01599
G1 X136.067 Y87.537 E.36355
G1 X136.039 Y87.03 E.01518
G1 X144.134 Y78.935 E.34211
G1 X143.599 Y78.935 E.01599
G1 X136.001 Y86.533 E.32111
G1 X135.962 Y86.037 E.01487
G1 X143.064 Y78.935 E.30014
G1 X142.529 Y78.935 E.01599
G1 X135.917 Y85.547 E.27942
G1 X135.867 Y85.063 E.01455
G1 X141.994 Y78.935 E.25896
G1 X141.459 Y78.935 E.01599
G1 X135.816 Y84.579 E.2385
G1 X135.754 Y84.105 E.01428
G1 X140.924 Y78.935 E.21848
G1 X140.389 Y78.935 E.01599
G1 X135.693 Y83.631 E.19846
G2 X135.623 Y83.166 I-9.701 J1.229 E.01405
G1 X140.025 Y78.764 E.18605
G1 X139.921 Y78.334 E.01324
G1 X135.551 Y82.703 E.18465
G2 X135.477 Y82.242 I-9.611 J1.318 E.01394
G1 X139.816 Y77.903 E.18337
G2 X139.71 Y77.474 I-10.937 J2.48 E.0132
G1 X135.396 Y81.788 E.18231
G2 X135.314 Y81.335 I-9.464 J1.487 E.01375
G1 X139.598 Y77.051 E.18107
G1 X139.486 Y76.628 E.01308
G1 X135.223 Y80.891 E.18017
G1 X135.133 Y80.446 E.01356
G1 X139.373 Y76.206 E.17922
G1 X139.253 Y75.791 E.01291
G1 X135.038 Y80.006 E.17815
G1 X134.937 Y79.572 E.01333
G1 X139.133 Y75.376 E.17731
G2 X139.008 Y74.966 I-9.485 J2.649 E.01282
G1 X134.837 Y79.137 E.1763
G2 X134.73 Y78.709 I-8.987 J2.021 E.01318
G1 X138.881 Y74.558 E.17542
G1 X138.753 Y74.151 E.01276
G1 X134.621 Y78.283 E.17464
G2 X134.508 Y77.861 I-9.712 J2.37 E.01306
G1 X138.618 Y73.751 E.17372
G1 X138.483 Y73.351 E.01262
G1 X134.391 Y77.443 E.17295
G2 X134.273 Y77.026 I-8.724 J2.25 E.01295
G1 X138.346 Y72.953 E.17214
G1 X138.203 Y72.561 E.01247
G1 X134.147 Y76.616 E.17139
G1 X134.022 Y76.207 E.0128
G1 X138.06 Y72.169 E.17064
G2 X137.916 Y71.778 I-7.585 J2.561 E.01246
G1 X133.894 Y75.8 E.16999
G1 X133.76 Y75.399 E.01263
G1 X137.765 Y71.394 E.16927
G1 X137.613 Y71.01 E.01233
G1 X133.626 Y74.998 E.16854
G2 X133.487 Y74.601 I-7.647 J2.443 E.01256
G1 X137.462 Y70.627 E.16798
G2 X137.304 Y70.249 I-7.958 J3.101 E.01222
G1 X133.345 Y74.209 E.16735
G1 X133.202 Y73.817 E.01247
G1 X137.145 Y69.873 E.16667
G2 X136.986 Y69.498 I-8.638 J3.448 E.01219
G1 X133.054 Y73.429 E.16617
G1 X132.903 Y73.046 E.01233
G1 X136.82 Y69.128 E.16556
G1 X136.655 Y68.759 E.0121
G1 X132.752 Y72.662 E.16494
G2 X132.595 Y72.283 I-7.938 J3.062 E.01224
G1 X136.487 Y68.392 E.16446
G1 X136.314 Y68.029 E.012
G1 X132.437 Y71.907 E.16389
G2 X132.277 Y71.532 I-8.548 J3.425 E.01219
G1 X136.142 Y67.666 E.16337
G2 X135.966 Y67.307 I-7.547 J3.484 E.01195
G1 X132.111 Y71.162 E.16291
G1 X131.946 Y70.793 E.0121
G1 X135.786 Y66.952 E.16232
G1 X135.607 Y66.596 E.0119
G1 X131.775 Y70.428 E.16195
G1 X131.602 Y70.066 E.01199
G1 X135.426 Y66.242 E.16162
G1 X135.24 Y65.894 E.01181
G1 X131.43 Y69.704 E.16103
G2 X131.251 Y69.347 I-6.925 J3.237 E.01192
G1 X135.053 Y65.545 E.16068
G2 X134.865 Y65.199 I-8.071 J4.174 E.01179
G1 X131.071 Y68.993 E.16034
G1 X130.89 Y68.638 E.01189
G1 X134.672 Y64.857 E.15982
G1 X134.479 Y64.514 E.01174
G1 X130.705 Y68.288 E.1595
M73 P85 R4
G1 X130.517 Y67.941 E.0118
G1 X134.283 Y64.176 E.15914
G1 X134.083 Y63.84 E.01166
G1 X130.329 Y67.594 E.15866
G1 X130.134 Y67.254 E.01172
G1 X133.883 Y63.505 E.15844
G2 X133.683 Y63.17 I-7.066 J3.996 E.01166
G1 X129.94 Y66.914 E.1582
G2 X129.745 Y66.573 I-6.538 J3.519 E.01172
G1 X133.476 Y62.842 E.15771
G1 X133.27 Y62.513 E.0116
G1 X129.543 Y66.24 E.15752
G1 X129.341 Y65.907 E.01164
G1 X133.062 Y62.186 E.15728
G1 X132.849 Y61.864 E.01154
G1 X129.139 Y65.574 E.15681
G2 X128.93 Y65.248 I-6.93 J4.19 E.01158
G1 X132.636 Y61.542 E.1566
G1 X132.422 Y61.22 E.01154
G1 X128.721 Y64.922 E.15642
G2 X128.51 Y64.598 I-6.933 J4.285 E.01156
G1 X132.205 Y60.903 E.15612
G1 X131.985 Y60.588 E.01148
G1 X128.295 Y64.278 E.15594
G1 X128.08 Y63.958 E.01152
G1 X131.765 Y60.273 E.15575
G2 X131.54 Y59.963 I-6.559 J4.529 E.01145
G1 X127.862 Y63.641 E.15542
G1 X127.64 Y63.328 E.01147
G1 X131.313 Y59.655 E.15523
G1 X131.087 Y59.346 E.01144
G1 X127.418 Y63.015 E.15504
G2 X127.192 Y62.705 I-6.478 J4.497 E.01144
G1 X130.858 Y59.04 E.15493
G1 X130.624 Y58.738 E.0114
G1 X126.964 Y62.399 E.15472
G1 X126.735 Y62.093 E.01142
G1 X130.391 Y58.437 E.15452
G1 X130.157 Y58.135 E.0114
G1 X126.503 Y61.79 E.15444
G1 X126.267 Y61.49 E.01139
G1 X129.918 Y57.839 E.1543
G1 X129.678 Y57.545 E.01136
G1 X126.031 Y61.191 E.1541
G2 X125.794 Y60.894 I-6.354 J4.827 E.01138
G1 X129.437 Y57.251 E.15396
G2 X129.194 Y56.958 I-6.221 J4.918 E.01136
G1 X125.552 Y60.601 E.15395
G1 X125.309 Y60.308 E.01136
G1 X128.947 Y56.67 E.15375
G1 X128.7 Y56.383 E.01134
G1 X125.063 Y60.019 E.15371
G1 X124.814 Y59.733 E.01133
G1 X128.451 Y56.097 E.1537
G1 X128.197 Y55.815 E.01132
G1 X124.565 Y59.447 E.1535
G2 X124.314 Y59.164 I-6.016 J5.082 E.01133
G1 X127.944 Y55.534 E.15341
G1 X127.69 Y55.252 E.01132
G1 X124.059 Y58.884 E.15348
G1 X123.803 Y58.604 E.01132
G1 X127.429 Y54.978 E.15324
G1 X127.166 Y54.706 E.01131
G1 X123.543 Y58.329 E.15312
M73 P85 R3
G1 X123.282 Y58.056 E.01131
G1 X126.903 Y54.434 E.15307
G1 X126.641 Y54.162 E.01131
G1 X123.02 Y57.782 E.15301
G2 X122.754 Y57.513 I-5.276 J4.937 E.01131
G1 X126.378 Y53.89 E.15313
G1 X126.115 Y53.618 E.01131
G1 X122.486 Y57.247 E.15337
G1 X122.217 Y56.98 E.01131
G1 X125.844 Y53.353 E.1533
G1 X125.573 Y53.09 E.01131
G1 X121.946 Y56.716 E.15327
G1 X121.671 Y56.456 E.01131
G1 X125.301 Y52.826 E.15341
G2 X125.024 Y52.568 I-6.006 J6.172 E.01131
G1 X121.396 Y56.196 E.15333
G2 X121.116 Y55.941 I-5.454 J5.693 E.01132
G1 X124.746 Y52.311 E.15342
G1 X124.469 Y52.054 E.01131
G1 X120.835 Y55.688 E.15358
G1 X120.553 Y55.434 E.01132
G1 X124.185 Y51.802 E.15351
G1 X123.901 Y51.551 E.01133
G1 X120.268 Y55.184 E.15356
G1 X119.979 Y54.938 E.01134
G1 X123.617 Y51.3 E.15375
G2 X123.331 Y51.051 I-5.388 J5.928 E.01134
G1 X119.691 Y54.691 E.15383
G2 X119.4 Y54.447 I-5.26 J5.984 E.01135
G1 X123.04 Y50.807 E.15386
G1 X122.75 Y50.562 E.01135
G1 X119.105 Y54.207 E.15405
G1 X118.81 Y53.967 E.01137
G1 X122.457 Y50.32 E.15413
G1 X122.16 Y50.082 E.01137
G1 X118.51 Y53.732 E.15426
G1 X118.209 Y53.498 E.0114
G1 X121.864 Y49.843 E.15448
G2 X121.564 Y49.608 I-5.064 J6.144 E.01139
G1 X117.907 Y53.265 E.15456
G2 X117.602 Y53.035 I-4.552 J5.733 E.01142
G1 X121.261 Y49.376 E.15466
G1 X120.959 Y49.143 E.0114
G1 X117.293 Y52.809 E.15491
G1 X116.984 Y52.582 E.01144
G1 X120.656 Y48.911 E.15516
G1 X120.346 Y48.686 E.01145
G1 X116.672 Y52.36 E.15525
G1 X116.354 Y52.143 E.01151
G1 X120.036 Y48.461 E.1556
G1 X119.726 Y48.236 E.01145
G1 X116.036 Y51.926 E.15596
G1 X115.717 Y51.709 E.01151
G1 X119.412 Y48.014 E.15617
G1 X119.096 Y47.796 E.01149
G1 X115.399 Y51.493 E.15624
G2 X115.079 Y51.277 I-3.247 J4.477 E.01152
G1 X118.779 Y47.577 E.15637
G2 X118.458 Y47.363 I-4.248 J6.023 E.01153
G1 X114.751 Y51.07 E.15667
G1 X114.423 Y50.863 E.01159
G1 X118.134 Y47.152 E.15685
G1 X117.811 Y46.941 E.01155
G1 X114.095 Y50.657 E.15704
G1 X113.759 Y50.457 E.01166
G1 X117.487 Y46.73 E.15753
G2 X117.158 Y46.524 I-3.316 J4.927 E.0116
G1 X113.424 Y50.258 E.1578
G1 X113.089 Y50.058 E.01166
G1 X116.825 Y46.322 E.1579
G1 X116.492 Y46.12 E.01164
G1 X112.746 Y49.865 E.1583
G1 X112.403 Y49.673 E.01175
G1 X116.159 Y45.918 E.15872
G1 X115.825 Y45.716 E.01164
G1 X112.06 Y49.481 E.15914
G2 X111.711 Y49.296 I-3.734 J6.612 E.01183
G1 X115.483 Y45.524 E.15943
G1 X115.14 Y45.332 E.01175
G1 X111.36 Y49.111 E.15974
G1 X111.01 Y48.927 E.01184
G1 X114.797 Y45.14 E.16006
G1 X114.454 Y44.948 E.01175
G1 X110.65 Y48.751 E.16075
G1 X110.289 Y48.577 E.01197
G1 X114.106 Y44.76 E.16132
G1 X113.752 Y44.579 E.01188
G1 X109.928 Y48.403 E.16161
G1 X109.568 Y48.229 E.01197
G1 X113.398 Y44.398 E.16191
G1 X113.045 Y44.217 E.01188
G1 X109.207 Y48.055 E.1622
G2 X108.837 Y47.889 I-2.537 J5.162 E.0121
G1 X112.691 Y44.035 E.16286
G2 X112.333 Y43.858 I-2.565 J4.728 E.01193
G1 X108.466 Y47.725 E.16344
G1 X108.094 Y47.562 E.01213
G1 X111.968 Y43.688 E.16372
G1 X111.603 Y43.518 E.01203
G1 X107.716 Y47.405 E.16428
G1 X107.336 Y47.25 E.01226
G1 X111.238 Y43.348 E.1649
G1 X110.873 Y43.178 E.01203
G1 X106.957 Y47.094 E.16553
G2 X106.57 Y46.946 I-3.278 J7.941 E.01237
G1 X110.498 Y43.018 E.16602
G1 X110.123 Y42.858 E.01219
G1 X106.183 Y46.798 E.16651
G2 X105.792 Y46.654 I-3.196 J8.058 E.01245
G1 X109.747 Y42.699 E.16715
G1 X109.371 Y42.54 E.01219
G1 X105.397 Y46.514 E.16797
G1 X105.002 Y46.374 E.01253
G1 X108.99 Y42.386 E.16855
G1 X108.603 Y42.238 E.01238
G1 X104.602 Y46.239 E.16911
G1 X104.198 Y46.108 E.01269
G1 X108.217 Y42.089 E.16984
G1 X107.83 Y41.941 E.01238
G1 X103.794 Y45.977 E.17056
G2 X103.385 Y45.851 I-2.821 J8.49 E.01281
G1 X107.441 Y41.795 E.17143
G1 X107.042 Y41.659 E.01259
G1 X102.973 Y45.728 E.17199
G2 X102.557 Y45.608 I-2.698 J8.566 E.01292
G1 X106.643 Y41.522 E.17269
G1 X106.245 Y41.386 E.01259
G1 X102.137 Y45.494 E.17361
G1 X101.717 Y45.379 E.01302
G1 X105.846 Y41.25 E.17452
G2 X105.441 Y41.12 I-1.96 J5.41 E.01271
G1 X101.291 Y45.27 E.1754
G1 X100.862 Y45.164 E.01321
G1 X105.03 Y40.996 E.17615
G1 X104.619 Y40.872 E.01283
G1 X100.43 Y45.061 E.17703
G1 X99.992 Y44.964 E.01341
G1 X104.207 Y40.748 E.17816
G2 X103.793 Y40.628 I-1.919 J5.831 E.0129
G1 X99.554 Y44.867 E.17915
G2 X99.11 Y44.776 I-1.956 J8.447 E.01355
G1 X103.369 Y40.516 E.18002
G1 X102.946 Y40.405 E.01309
G1 X98.662 Y44.689 E.18105
G1 X98.214 Y44.602 E.01364
G1 X102.522 Y40.293 E.18208
G2 X102.096 Y40.185 I-1.678 J5.679 E.01315
G1 X97.756 Y44.524 E.1834
G1 X97.299 Y44.447 E.01387
G1 X101.659 Y40.087 E.18426
G1 X101.222 Y39.989 E.01339
G1 X96.833 Y44.377 E.18546
G1 X96.366 Y44.309 E.01411
G1 X100.785 Y39.891 E.18673
G1 X100.347 Y39.793 E.01339
G1 X95.896 Y44.244 E.18812
G1 X95.419 Y44.187 E.01437
G1 X99.9 Y39.705 E.1894
G1 X99.449 Y39.622 E.01372
G1 X94.94 Y44.131 E.19058
G1 X94.451 Y44.084 E.01465
G1 X98.997 Y39.538 E.19213
G1 X98.546 Y39.454 E.01372
G1 X93.963 Y44.037 E.19367
G2 X93.468 Y43.998 I-1.065 J10.321 E.01487
G1 X98.083 Y39.383 E.19504
G1 X97.616 Y39.314 E.01409
G1 X92.969 Y43.962 E.19642
G2 X92.462 Y43.934 I-.837 J10.541 E.01518
G1 X97.15 Y39.245 E.19814
G1 X96.683 Y39.177 E.01409
G1 X91.951 Y43.909 E.2
G2 X91.436 Y43.889 I-.643 J9.825 E.0154
G1 X96.209 Y39.117 E.20169
G1 X95.726 Y39.064 E.0145
G1 X90.913 Y43.878 E.20344
G2 X90.389 Y43.866 I-.494 J10.934 E.01566
G1 X95.244 Y39.011 E.2052
G1 X94.762 Y38.958 E.0145
G1 X89.853 Y43.868 E.20748
G2 X89.314 Y43.871 I-.204 J11.159 E.01608
G1 X94.266 Y38.919 E.20928
G1 X93.768 Y38.882 E.01492
G1 X88.765 Y43.885 E.21145
G1 X88.216 Y43.9 E.01642
G1 X93.27 Y38.845 E.21362
G2 X92.767 Y38.813 I-.658 J6.392 E.01507
G1 X87.652 Y43.928 E.21619
G1 X87.087 Y43.958 E.0169
G1 X92.25 Y38.795 E.21821
G1 X91.733 Y38.777 E.01546
G1 X86.51 Y44 E.22073
G2 X85.93 Y44.045 I.665 J12.188 E.01741
G1 X91.216 Y38.759 E.22342
G1 X90.699 Y38.741 E.01546
G1 X85.335 Y44.105 E.22671
G2 X84.739 Y44.166 I.873 J11.467 E.01791
G1 X90.164 Y38.741 E.22929
G1 X89.628 Y38.742 E.01602
G1 X84.126 Y44.244 E.23253
G2 X83.511 Y44.324 I1.356 J12.843 E.01853
G1 X89.091 Y38.744 E.23585
G1 X88.542 Y38.758 E.01642
G1 X82.88 Y44.42 E.23928
G2 X82.239 Y44.525 I1.88 J13.394 E.01941
G1 X87.986 Y38.778 E.24288
G1 X87.422 Y38.808 E.0169
G1 X81.59 Y44.64 E.24647
G2 X80.925 Y44.77 I2.155 J12.79 E.02025
G1 X86.857 Y38.838 E.25072
G2 X86.287 Y38.873 I.186 J7.685 E.01707
G1 X80.253 Y44.907 E.25501
G2 X79.561 Y45.064 I2.915 J14.439 E.02121
G1 X85.699 Y38.925 E.25943
G1 X85.112 Y38.978 E.01763
G1 X78.855 Y45.235 E.26442
G1 X78.138 Y45.417 E.02211
G1 X84.524 Y39.031 E.26989
G2 X83.915 Y39.104 I.686 J8.238 E.01832
G1 X77.396 Y45.624 E.27554
G2 X76.64 Y45.844 I3.834 J14.548 E.02352
G1 X83.302 Y39.182 E.28156
G1 X82.69 Y39.26 E.01847
G1 X75.864 Y46.085 E.28845
G2 X75.062 Y46.352 I5.176 J16.879 E.02527
G1 X82.052 Y39.362 E.29542
G1 X81.413 Y39.466 E.01935
G1 X74.233 Y46.647 E.30347
G2 X73.38 Y46.965 I6.202 J17.938 E.02721
G1 X80.769 Y39.575 E.3123
G1 X80.1 Y39.71 E.02041
G1 X72.49 Y47.319 E.3216
G2 X71.567 Y47.708 I7.594 J19.353 E.02993
G1 X79.43 Y39.844 E.33232
G2 X78.752 Y39.988 I1.598 J9.232 E.02073
G1 X70.593 Y48.146 E.3448
G2 X69.569 Y48.636 I9.661 J21.539 E.03393
G1 X78.048 Y40.156 E.35836
G1 X77.344 Y40.325 E.02162
G1 X68.47 Y49.2 E.37506
G2 X67.288 Y49.846 I11.777 J22.92 E.04027
G1 X76.613 Y40.521 E.39411
G1 X75.873 Y40.726 E.02295
G1 X65.995 Y50.605 E.41748
G2 X64.527 Y51.537 I30.226 J49.191 E.05196
G1 X75.115 Y40.949 E.44747
G1 X74.334 Y41.196 E.02449
G1 X61.906 Y53.623 E.52521
M204 S10000
G1 X56.7 Y50.804 F42000
G1 F6343.835
M204 S6000
G1 X53.525 Y53.979 E.13419
G2 X49.626 Y58.413 I37.015 J36.48 E.17655
G1 X58.403 Y49.636 E.37095
G3 X60.489 Y48.085 I30.716 J39.14 E.07766
G1 X48.078 Y60.496 E.5245
G2 X46.977 Y62.132 I46.42 J32.435 E.05896
G1 X62.133 Y46.976 E.64056
G1 X63.563 Y46.081 E.05041
G1 X46.073 Y63.571 E.73916
G2 X45.332 Y64.847 I144.389 J84.721 E.04411
G1 X64.835 Y45.344 E.82428
G3 X66.01 Y44.704 I9.202 J15.506 E.03996
G1 X44.688 Y66.026 E.90112
G2 X44.125 Y67.124 I24.944 J13.487 E.03689
G1 X67.115 Y44.134 E.97167
G1 X68.153 Y43.631 E.03446
G1 X43.623 Y68.161 E1.03673
G2 X43.166 Y69.153 I20.436 J10.009 E.03262
G1 X69.14 Y43.179 E1.09771
G1 X70.095 Y42.759 E.03118
G1 X42.757 Y70.097 E1.15536
G2 X42.388 Y71.002 I20.243 J8.802 E.02921
G1 X70.991 Y42.398 E1.20886
G3 X71.878 Y42.046 I5.234 J11.882 E.02855
G1 X42.049 Y71.875 E1.26066
G2 X41.74 Y72.719 I17.431 J6.861 E.02687
G1 X72.71 Y41.749 E1.30887
G1 X73.542 Y41.453 E.02639
G1 X41.449 Y73.546 E1.35635
G1 X41.19 Y74.339 E.02494
G1 X52.765 Y62.765 E.48917
G2 X51.543 Y64.521 I39.907 J29.055 E.06395
G1 X40.946 Y75.119 E.44788
G2 X40.719 Y75.881 I16.021 J5.186 E.02376
G1 X50.602 Y65.998 E.41769
G2 X49.847 Y67.288 I24.276 J15.075 E.04468
G1 X40.517 Y76.617 E.39429
G2 X40.325 Y77.345 I14.276 J4.168 E.0225
G1 X49.2 Y68.47 E.37509
G2 X48.643 Y69.561 I22.455 J12.137 E.03662
G1 X39.917 Y78.287 E.36878
; CHANGE_LAYER
; Z_HEIGHT: 3.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F6343.835
G1 X41.332 Y76.873 E-.76
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 19/20
; update layer progress
M73 L19
M991 S0 P18 ;notify layer change
; OBJECT_ID: 15
M204 S10000
G17
G3 Z4 I-.684 J1.006 P1  F42000
G1 X116.033 Y127.68 Z4
G1 Z3.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F5895.652
M204 S6000
G1 X115.61 Y127.966 E.01643
M73 P86 R3
G3 X89.4 Y44.202 I-25.614 J-37.968 E5.48172
G1 X89.816 Y44.198 E.01339
G3 X116.581 Y127.293 I.18 J45.8 E3.72054
G1 X116.082 Y127.645 E.01965
M204 S250
G1 X115.81 Y127.357 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6364.704
M204 S5000
G1 X115.39 Y127.642 E.0151
G3 X89.405 Y44.594 I-25.394 J-37.644 E5.03426
G1 X89.817 Y44.59 E.01226
G3 X116.354 Y126.973 I.179 J45.408 E3.41685
G1 X115.859 Y127.323 E.01806
; WIPE_START
M204 S6000
G1 X115.39 Y127.642 E-.21544
G1 X114.566 Y128.192 E-.37651
G1 X114.191 Y128.426 E-.16805
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X107.015 Y125.825 Z4.2 F42000
G1 X39.627 Y101.398 Z4.2
G1 Z3.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F5895.652
M204 S6000
G1 X29.402 Y101.398 E.3288
G1 X29.402 Y78.602 E.73303
G1 X39.671 Y78.602 E.33022
G3 X90.676 Y38.406 I50.342 J11.422 E2.25843
G3 X140.329 Y78.602 I-.691 J51.619 E2.21493
G1 X150.598 Y78.602 E.33022
G1 X150.598 Y101.398 E.73303
G1 X140.329 Y101.398 E.33022
G3 X39.675 Y101.413 I-50.329 J-11.407 E4.47303
M204 S250
G1 X39.363 Y101.79 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6364.704
M204 S5000
G1 X29.01 Y101.79 E.30838
G1 X29.01 Y78.21 E.70237
G1 X39.363 Y78.21 E.30838
G3 X90.681 Y38.014 I50.647 J11.805 E2.09849
G3 X140.637 Y78.21 I-.692 J52.001 E2.05793
G1 X150.99 Y78.21 E.30838
G1 X150.99 Y101.79 E.70237
G1 X140.637 Y101.79 E.30838
G3 X39.377 Y101.848 I-50.637 J-11.794 E4.15472
; WIPE_START
M204 S6000
G1 X37.377 Y101.837 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G17
G3 Z4.2 I1.217 J0 P1  F42000
;===================== date: 20250206 =====================

; don't support timelapse gcode in spiral_mode and by object sequence for I3 structure printer
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
G92 E0
G1 Z4.2
G1 X0 Y90 F18000 ; move to safe pos
G1 X-13.0 F3000 ; move to safe pos
M400
M1004 S5 P1  ; external shutter
M400 P300
M971 S11 C11 O0
G92 E0
G1 X0 F18000
M623

; SKIPTYPE: head_wrap_detect
M622.1 S1
M1002 judge_flag g39_3rd_layer_detect_flag
M622 J1
    ; enable nozzle clog detect at 3rd layer
    


    M622.1 S1
    M1002 judge_flag g39_detection_flag
    M622 J1
      
        M622.1 S0
        M1002 judge_flag g39_mass_exceed_flag
        M622 J1
        
            G392 S0
            M400
            G90
            M83
            M204 S5000
            G0 Z4.2 F4000
            G39.3 S1
            G0 Z4.2 F4000
            G392 S0
          
        M623
    
    M623
M623
; SKIPPABLE_END




G1 X39.915 Y101.709 F42000
G1 Z3.8
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.42124
G1 F6343.835
M204 S6000
G1 X48.634 Y110.428 E.36849
G2 X49.193 Y111.522 I23.199 J-11.158 E.03669
G1 X40.324 Y102.653 E.37482
G1 X40.516 Y103.38 E.02246
G1 X49.844 Y112.708 E.39426
G2 X50.602 Y114.001 I27.311 J-15.141 E.04479
G1 X40.728 Y104.127 E.41729
G1 X40.959 Y104.893 E.02391
G1 X51.534 Y115.468 E.4469
G2 X52.752 Y117.221 I34.282 J-22.52 E.06381
G1 X41.19 Y105.659 E.48863
G2 X41.454 Y106.458 I11.495 J-3.348 E.02512
G1 X73.537 Y138.541 E1.35594
G1 X74.347 Y138.816 E.02555
G1 X62.764 Y127.233 E.4895
G2 X64.527 Y128.461 I25.214 J-34.327 E.06418
G1 X75.114 Y139.048 E.44744
G1 X75.879 Y139.278 E.02388
G1 X66.002 Y129.401 E.41744
G2 X67.292 Y130.156 I15.069 J-24.27 E.04467
G1 X76.614 Y139.478 E.394
G1 X77.338 Y139.667 E.02236
G1 X68.473 Y130.802 E.37465
G2 X69.565 Y131.359 I12.131 J-22.448 E.03661
G1 X78.06 Y139.854 E.35906
G1 X78.748 Y140.007 E.02104
G1 X70.591 Y131.85 E.34474
G2 X71.554 Y132.278 I6.612 J-13.579 E.0315
G1 X79.435 Y140.159 E.33309
G2 X80.107 Y140.296 I2.3 J-9.551 E.02051
G1 X72.484 Y132.672 E.32221
G2 X73.38 Y133.033 I5.616 J-12.646 E.02888
G1 X80.764 Y140.418 E.31209
G1 X81.421 Y140.54 E.01996
G1 X74.238 Y133.357 E.30357
G1 X75.066 Y133.65 E.02626
G1 X82.054 Y140.637 E.2953
G1 X82.681 Y140.73 E.01895
G1 X75.866 Y133.915 E.28803
G2 X76.641 Y134.155 I5.393 J-16.035 E.02426
G1 X83.308 Y140.822 E.28177
G2 X83.919 Y140.897 I1.319 J-8.182 E.01838
M73 P87 R3
G1 X77.402 Y134.38 E.27542
G1 X78.137 Y134.581 E.02278
G1 X84.519 Y140.963 E.26973
G1 X85.12 Y141.029 E.01806
G1 X78.858 Y134.767 E.26464
G2 X79.564 Y134.938 I3.914 J-14.629 E.02171
G1 X85.705 Y141.079 E.25954
G1 X86.283 Y141.122 E.01732
G1 X80.252 Y135.09 E.25492
G2 X80.928 Y135.231 I3.031 J-12.836 E.02064
G1 X86.861 Y141.165 E.25077
G2 X87.426 Y141.195 I.682 J-7.593 E.0169
G1 X81.592 Y135.36 E.24657
G2 X82.242 Y135.476 I2.722 J-13.472 E.01974
G1 X87.982 Y141.215 E.24257
G1 X88.537 Y141.236 E.01662
G1 X82.883 Y135.582 E.23895
G1 X83.509 Y135.673 E.0189
G1 X89.093 Y141.256 E.23598
G2 X89.628 Y141.257 I.274 J-7.195 E.01601
G1 X84.131 Y135.759 E.23235
G1 X84.739 Y135.832 E.01831
G1 X90.163 Y141.257 E.22925
G1 X90.698 Y141.257 E.01599
G1 X85.337 Y135.896 E.22657
G1 X85.929 Y135.953 E.01777
G1 X91.221 Y141.245 E.22365
G1 X91.737 Y141.226 E.01543
G1 X86.512 Y136 E.22084
G1 X87.087 Y136.04 E.01723
G1 X92.253 Y141.206 E.21833
G1 X92.769 Y141.187 E.01543
G1 X87.655 Y136.074 E.21612
G1 X88.216 Y136.099 E.01677
G1 X93.272 Y141.155 E.21367
G1 X93.77 Y141.118 E.01492
G1 X88.767 Y136.116 E.21142
G1 X89.314 Y136.127 E.01635
G1 X94.268 Y141.081 E.20935
G2 X94.763 Y141.042 I-.319 J-7.138 E.01486
G1 X89.854 Y136.132 E.20747
G1 X90.387 Y136.13 E.01592
G1 X95.246 Y140.989 E.20534
G1 X95.728 Y140.936 E.0145
G1 X90.917 Y136.125 E.20332
G1 X91.437 Y136.11 E.01555
G1 X96.21 Y140.883 E.20171
G2 X96.685 Y140.823 I-.618 J-6.832 E.01432
G1 X91.954 Y136.092 E.19995
G1 X92.463 Y136.066 E.01522
G1 X97.153 Y140.756 E.19821
G1 X97.62 Y140.688 E.01411
G1 X92.971 Y136.039 E.19647
G2 X93.469 Y136.002 I-.529 J-10.419 E.01492
G1 X98.087 Y140.62 E.19519
G2 X98.544 Y140.542 I-.828 J-6.233 E.01386
G1 X93.966 Y135.964 E.19349
G2 X94.453 Y135.916 I-.748 J-10.149 E.01463
G1 X98.997 Y140.46 E.19202
G1 X99.449 Y140.377 E.01374
G1 X94.939 Y135.867 E.19059
G2 X95.421 Y135.814 I-.783 J-9.199 E.01447
G1 X99.901 Y140.294 E.18937
G2 X100.349 Y140.207 I-.959 J-6.087 E.01363
G1 X95.895 Y135.753 E.18822
G1 X96.37 Y135.693 E.0143
G1 X100.787 Y140.11 E.18667
G1 X101.225 Y140.013 E.01341
G1 X96.836 Y135.623 E.1855
G1 X97.3 Y135.553 E.01404
G1 X101.663 Y139.916 E.18438
G2 X102.096 Y139.814 I-1.066 J-5.519 E.01331
G1 X97.757 Y135.475 E.18337
G1 X98.212 Y135.395 E.0138
G1 X102.52 Y139.703 E.18205
G1 X102.943 Y139.591 E.01309
G1 X98.666 Y135.313 E.18079
G1 X99.11 Y135.223 E.01356
G1 X103.367 Y139.48 E.1799
G1 X103.79 Y139.368 E.01309
G1 X99.555 Y135.133 E.17901
G2 X99.995 Y135.037 I-1.598 J-8.452 E.01345
G1 X104.212 Y139.254 E.17822
G1 X104.622 Y139.13 E.01282
G1 X100.429 Y134.937 E.17719
G1 X100.864 Y134.837 E.01333
G1 X105.033 Y139.005 E.17617
G1 X105.443 Y138.881 E.01282
G1 X101.292 Y134.73 E.17544
G1 X101.718 Y134.62 E.01314
G1 X105.849 Y138.752 E.17459
G1 X106.251 Y138.619 E.01266
G1 X102.14 Y134.507 E.17377
G1 X102.557 Y134.39 E.01296
G1 X106.65 Y138.482 E.17297
G1 X107.044 Y138.341 E.0125
G1 X102.974 Y134.272 E.17198
G2 X103.386 Y134.148 I-2.364 J-8.629 E.01284
G1 X107.437 Y138.2 E.17122
G1 X107.831 Y138.058 E.0125
G1 X103.795 Y134.022 E.17058
G2 X104.201 Y133.894 I-2.471 J-8.503 E.01274
G1 X108.223 Y137.915 E.16996
G1 X108.604 Y137.762 E.01229
G1 X104.602 Y133.759 E.16915
G1 X105.003 Y133.625 E.01263
G1 X108.986 Y137.609 E.16835
G1 X109.368 Y137.455 E.01229
G1 X105.4 Y133.487 E.16772
G1 X105.792 Y133.344 E.01247
G1 X109.75 Y137.302 E.16728
G2 X110.128 Y137.146 I-1.921 J-5.178 E.01224
G1 X106.184 Y133.201 E.16669
G2 X106.571 Y133.054 I-2.633 J-7.487 E.01239
G1 X110.499 Y136.981 E.16597
G1 X110.869 Y136.816 E.01211
G1 X106.955 Y132.903 E.1654
G1 X107.339 Y132.751 E.01233
G1 X111.239 Y136.651 E.16482
G1 X111.609 Y136.487 E.01211
G1 X107.718 Y132.595 E.16447
G1 X108.094 Y132.436 E.01221
G1 X111.97 Y136.313 E.16382
G1 X112.33 Y136.137 E.01196
G1 X108.469 Y132.276 E.16318
G1 X108.838 Y132.11 E.01209
G1 X112.69 Y135.962 E.16279
G1 X113.05 Y135.787 E.01196
G1 X109.207 Y131.944 E.16241
G2 X109.574 Y131.776 I-3.308 J-7.732 E.01207
G1 X113.405 Y135.607 E.1619
G1 X113.754 Y135.421 E.01182
G1 X109.936 Y131.603 E.16135
G1 X110.297 Y131.429 E.01198
G1 X114.102 Y135.234 E.16081
G1 X114.451 Y135.048 E.01182
G1 X110.654 Y131.251 E.16048
G1 X111.008 Y131.07 E.01189
G1 X114.8 Y134.862 E.16024
G2 X115.145 Y134.672 I-2.398 J-4.759 E.01177
G1 X111.363 Y130.89 E.15984
G2 X111.712 Y130.704 I-3.391 J-6.801 E.01182
G1 X115.483 Y134.475 E.15937
G1 X115.821 Y134.278 E.01169
G1 X112.059 Y130.516 E.159
G1 X112.406 Y130.328 E.01179
G1 X116.159 Y134.081 E.15863
G1 X116.497 Y133.884 E.01169
G1 X112.748 Y130.135 E.15845
G1 X113.088 Y129.94 E.01171
G1 X116.828 Y133.68 E.15806
G1 X117.156 Y133.473 E.01159
G1 X113.427 Y129.744 E.15757
G1 X113.76 Y129.542 E.01164
G1 X117.484 Y133.266 E.15737
G1 X117.812 Y133.059 E.01159
G1 X114.093 Y129.34 E.15716
G1 X114.426 Y129.138 E.01164
G1 X118.139 Y132.851 E.15691
G1 X118.459 Y132.636 E.01152
G1 X114.753 Y128.929 E.15666
G1 X115.078 Y128.72 E.01157
G1 X118.78 Y132.421 E.15643
G2 X119.098 Y132.205 I-4.37 J-6.776 E.01151
G1 X115.404 Y128.51 E.15614
G2 X115.724 Y128.295 I-4.333 J-6.789 E.01152
G1 X119.412 Y131.983 E.15587
G1 X119.725 Y131.762 E.01147
G1 X116.043 Y128.079 E.15564
G2 X116.36 Y127.862 I-4.759 J-7.299 E.0115
G1 X120.039 Y131.541 E.15547
G2 X120.347 Y131.314 I-4.594 J-6.578 E.01144
G1 X116.673 Y127.64 E.15528
G1 X116.986 Y127.418 E.01147
G1 X120.654 Y131.086 E.15503
G1 X120.961 Y130.858 E.01143
G1 X117.295 Y127.192 E.15495
G1 X117.602 Y126.963 E.01142
G1 X121.264 Y130.625 E.15477
G1 X121.565 Y130.391 E.01139
G1 X117.908 Y126.734 E.15455
G2 X118.211 Y126.503 I-4.65 J-6.413 E.01141
G1 X121.866 Y130.157 E.15444
G2 X122.161 Y129.917 I-4.922 J-6.363 E.01137
G1 X118.511 Y126.268 E.15425
G1 X118.811 Y126.032 E.01139
G1 X122.456 Y129.677 E.15403
G1 X122.75 Y129.436 E.01136
G1 X119.106 Y125.792 E.15403
G1 X119.399 Y125.55 E.01136
G1 X123.042 Y129.194 E.15398
G1 X123.33 Y128.947 E.01134
G1 X119.692 Y125.308 E.15376
G2 X119.981 Y125.062 I-4.542 J-5.629 E.01134
G1 X123.618 Y128.7 E.15372
G2 X123.904 Y128.45 I-5.574 J-6.674 E.01133
G1 X120.267 Y124.814 E.1537
G1 X120.554 Y124.565 E.01133
G1 X124.186 Y128.198 E.15353
G1 X124.469 Y127.945 E.01132
G1 X120.837 Y124.313 E.15348
G1 X121.116 Y124.057 E.01132
G1 X124.748 Y127.689 E.15348
G1 X125.024 Y127.43 E.01131
G1 X121.395 Y123.801 E.15334
G2 X121.673 Y123.544 I-4.811 J-5.467 E.01132
G1 X125.299 Y127.17 E.15326
G1 X125.575 Y126.911 E.01131
G1 X121.945 Y123.281 E.15341
G1 X122.217 Y123.018 E.01131
G1 X125.844 Y126.646 E.15329
G1 X126.113 Y126.379 E.01131
G1 X122.489 Y122.755 E.15317
G1 X122.755 Y122.486 E.01131
G1 X126.382 Y126.113 E.1533
G2 X126.648 Y125.844 I-5.462 J-5.673 E.01131
G1 X123.021 Y122.217 E.15331
G2 X123.284 Y121.945 I-5.483 J-5.58 E.01131
G1 X126.911 Y125.572 E.15327
G1 X127.173 Y125.299 E.01131
G1 X123.543 Y121.669 E.1534
G1 X123.803 Y121.394 E.01131
G1 X127.433 Y125.024 E.15342
M73 P88 R3
G1 X127.689 Y124.745 E.01132
G1 X124.061 Y121.117 E.15332
G1 X124.314 Y120.835 E.01132
G1 X127.945 Y124.466 E.15345
G1 X128.201 Y124.187 E.01132
G1 X124.567 Y120.553 E.15358
G2 X124.816 Y120.267 I-5.827 J-5.344 E.01133
G1 X128.451 Y123.902 E.15361
G1 X128.7 Y123.616 E.01133
G1 X125.063 Y119.979 E.15374
G1 X125.309 Y119.69 E.01134
G1 X128.95 Y123.331 E.15387
G2 X129.194 Y123.04 I-6.407 J-5.619 E.01135
G1 X125.553 Y119.399 E.15386
G1 X125.793 Y119.104 E.01137
G1 X129.438 Y122.748 E.15401
G1 X129.681 Y122.457 E.01135
G1 X126.033 Y118.809 E.15417
G2 X126.269 Y118.51 I-6.098 J-5.035 E.01139
G1 X129.919 Y122.159 E.15425
G1 X130.156 Y121.861 E.01138
G1 X126.502 Y118.208 E.1544
G1 X126.736 Y117.906 E.0114
G1 X130.393 Y121.563 E.15456
G2 X130.627 Y121.263 I-6.182 J-5.051 E.01139
G1 X126.966 Y117.601 E.15474
G1 X127.192 Y117.292 E.01144
G1 X130.858 Y120.958 E.15492
G1 X131.088 Y120.654 E.01141
G1 X127.418 Y116.984 E.1551
G2 X127.642 Y116.672 I-6.388 J-4.824 E.01146
G1 X131.315 Y120.346 E.15525
G1 X131.539 Y120.035 E.01145
G1 X127.862 Y116.357 E.15543
G1 X128.081 Y116.042 E.01148
G1 X131.763 Y119.724 E.15561
G2 X131.987 Y119.413 I-5.861 J-4.451 E.01146
G1 X128.296 Y115.722 E.156
G1 X128.509 Y115.4 E.01154
G1 X132.204 Y119.095 E.15616
G1 X132.421 Y118.776 E.01151
G1 X128.722 Y115.078 E.15632
G2 X128.929 Y114.75 I-4.583 J-3.12 E.01159
G1 X132.638 Y118.458 E.15673
G2 X132.851 Y118.136 I-6.598 J-4.602 E.01154
G1 X129.133 Y114.418 E.15715
G1 X129.336 Y114.086 E.01163
G1 X133.061 Y117.812 E.15744
G1 X133.271 Y117.487 E.01156
G1 X129.539 Y113.755 E.15774
G1 X129.743 Y113.423 E.01163
G1 X133.478 Y117.158 E.15785
G1 X133.682 Y116.827 E.01162
G1 X129.941 Y113.087 E.15808
G1 X130.135 Y112.745 E.01173
G1 X133.886 Y116.496 E.15853
G2 X134.085 Y116.16 I-7.582 J-4.722 E.01167
G1 X130.328 Y112.403 E.15878
G2 X130.518 Y112.059 I-6.511 J-3.823 E.01177
G1 X134.283 Y115.823 E.15909
G1 X134.481 Y115.486 E.01168
G1 X130.704 Y111.709 E.1596
G1 X130.89 Y111.36 E.01182
G1 X134.672 Y115.142 E.15984
G1 X134.863 Y114.798 E.01176
G1 X131.073 Y111.008 E.16016
G1 X131.252 Y110.652 E.01191
G1 X135.054 Y114.454 E.16068
G2 X135.241 Y114.106 I-7.131 J-4.066 E.0118
G1 X131.431 Y110.296 E.16105
G2 X131.603 Y109.933 I-7.493 J-3.8 E.01199
G1 X135.425 Y113.755 E.16152
G1 X135.609 Y113.404 E.01184
G1 X131.775 Y109.57 E.16205
G1 X131.946 Y109.206 E.01201
G1 X135.788 Y113.048 E.16236
G1 X135.965 Y112.69 E.01194
G1 X132.111 Y108.836 E.16286
G1 X132.275 Y108.465 E.01213
G1 X136.142 Y112.332 E.16343
G2 X136.316 Y111.971 I-7.439 J-3.82 E.01197
G1 X132.438 Y108.093 E.16389
G2 X132.595 Y107.715 I-7.122 J-3.175 E.01224
G1 X136.486 Y111.606 E.16443
G1 X136.656 Y111.24 E.01204
G1 X132.751 Y107.335 E.16504
G1 X132.906 Y106.956 E.01226
G1 X136.821 Y110.871 E.16547
G1 X136.983 Y110.498 E.01215
G1 X133.054 Y106.569 E.16607
G1 X133.201 Y106.181 E.0124
G1 X137.146 Y110.126 E.16672
G2 X137.306 Y109.751 I-7.719 J-3.523 E.01218
G1 X133.348 Y105.793 E.16728
G2 X133.487 Y105.397 I-7.687 J-2.916 E.01255
G1 X137.461 Y109.371 E.16796
G1 X137.616 Y108.99 E.01227
G1 X133.625 Y105 E.16865
G2 X133.763 Y104.603 I-8.223 J-3.067 E.01257
G1 X137.767 Y108.606 E.16922
G1 X137.915 Y108.219 E.01238
G1 X133.893 Y104.198 E.16995
G1 X134.024 Y103.794 E.0127
G1 X138.063 Y107.832 E.17069
G2 X138.204 Y107.438 I-8.202 J-3.165 E.0125
G1 X134.148 Y103.383 E.17139
G1 X134.271 Y102.97 E.01286
G1 X138.344 Y107.044 E.17215
G1 X138.484 Y106.649 E.01252
G1 X134.393 Y102.558 E.1729
G2 X134.508 Y102.137 I-8.688 J-2.593 E.01302
G1 X138.619 Y106.248 E.17375
G1 X138.75 Y105.845 E.01269
G1 X134.621 Y101.716 E.17449
G2 X134.73 Y101.289 I-8.822 J-2.473 E.01315
G1 X138.881 Y105.441 E.17545
G2 X139.009 Y105.033 I-8.432 J-2.86 E.01276
G1 X134.835 Y100.86 E.1764
G1 X134.94 Y100.43 E.01322
G1 X139.132 Y104.622 E.17716
G1 X139.255 Y104.21 E.01285
G1 X135.037 Y99.991 E.17829
G1 X135.132 Y99.552 E.01344
G1 X139.372 Y103.791 E.17918
G1 X139.488 Y103.372 E.013
G1 X135.226 Y99.11 E.1801
G1 X135.312 Y98.662 E.01366
G1 X139.6 Y102.95 E.18122
G1 X139.707 Y102.521 E.0132
G1 X135.398 Y98.213 E.18208
G1 X135.475 Y97.755 E.01389
G1 X139.813 Y102.092 E.18333
G1 X139.919 Y101.664 E.0132
G1 X135.552 Y97.296 E.18458
G2 X135.624 Y96.834 I-8.804 J-1.616 E.01399
G1 X140.026 Y101.235 E.18602
G1 X140.068 Y101.065 E.00525
G1 X140.39 Y101.065 E.00963
G1 X135.69 Y96.365 E.19864
G1 X135.756 Y95.895 E.01416
G1 X140.926 Y101.065 E.21847
G1 X141.461 Y101.065 E.01599
G1 X135.814 Y95.418 E.23866
G1 X135.869 Y94.938 E.01442
G1 X141.996 Y101.065 E.25892
G1 X142.531 Y101.065 E.01599
G1 X135.917 Y94.451 E.27952
G1 X135.962 Y93.961 E.01471
G1 X143.066 Y101.065 E.30023
G1 X143.601 Y101.065 E.01599
G1 X136.003 Y93.468 E.32108
G1 X136.037 Y92.966 E.01501
G1 X144.136 Y101.065 E.34226
G1 X144.671 Y101.065 E.01599
G1 X136.068 Y92.462 E.36358
G1 X136.09 Y91.949 E.01533
G1 X145.206 Y101.065 E.38525
G1 X145.741 Y101.065 E.01599
G1 X136.113 Y91.437 E.40691
G2 X136.124 Y90.912 I-10.909 J-.49 E.01567
G1 X146.276 Y101.065 E.42906
G1 X146.811 Y101.065 E.01599
G1 X136.134 Y90.387 E.45125
G1 X136.131 Y89.85 E.01606
G1 X147.346 Y101.065 E.47397
G1 X147.881 Y101.065 E.01599
G1 X136.129 Y89.313 E.49668
G2 X136.116 Y88.765 I-11.426 J-.009 E.01638
G1 X148.416 Y101.065 E.51983
G1 X148.951 Y101.065 E.01599
G1 X136.101 Y88.214 E.5431
G2 X136.072 Y87.65 I-11.915 J.327 E.01687
G1 X149.486 Y101.065 E.56693
G1 X150.021 Y101.065 E.01599
G1 X136.042 Y87.086 E.59079
G2 X136 Y86.509 I-12.079 J.588 E.01729
G1 X150.265 Y100.773 E.60286
G1 X150.265 Y100.238 E.01599
G1 X135.955 Y85.928 E.60478
G1 X135.895 Y85.333 E.01787
G1 X150.265 Y99.703 E.60732
G1 X150.265 Y99.168 E.01599
G1 X135.834 Y84.737 E.6099
G1 X135.756 Y84.124 E.01847
G1 X150.265 Y98.633 E.61319
G1 X150.265 Y98.098 E.01599
G1 X135.676 Y83.509 E.61657
G1 X135.58 Y82.879 E.01906
G1 X150.265 Y97.563 E.62062
G1 X150.265 Y97.028 E.01599
G1 X135.474 Y82.238 E.62508
G1 X135.36 Y81.588 E.01971
G1 X150.265 Y96.493 E.62992
G1 X150.265 Y95.958 E.01599
G1 X135.23 Y80.923 E.63542
G1 X135.093 Y80.252 E.02048
G1 X150.265 Y95.423 E.6412
G1 X150.265 Y94.888 E.01599
G1 X134.934 Y79.557 E.64792
G2 X134.768 Y78.856 I-14.691 J3.116 E.02155
G1 X150.265 Y94.353 E.65496
G1 X150.265 Y93.818 E.01599
G1 X134.583 Y78.137 E.66275
G2 X134.376 Y77.394 I-15.549 J3.943 E.02304
G1 X150.265 Y93.283 E.67152
G1 X150.265 Y92.748 E.01599
G1 X134.156 Y76.64 E.68079
G2 X133.915 Y75.864 I-16.346 J4.651 E.02429
G1 X150.265 Y92.213 E.69098
G1 X150.265 Y91.678 E.01599
G1 X133.646 Y75.06 E.70235
G2 X133.355 Y74.233 I-17.348 J5.655 E.0262
G1 X150.265 Y91.143 E.71467
G1 X150.265 Y90.608 E.01599
G1 X133.032 Y73.375 E.72832
G2 X132.68 Y72.488 I-17.121 J6.28 E.02852
G1 X150.265 Y90.073 E.74319
G1 X150.265 Y89.538 E.01599
G1 X132.291 Y71.565 E.75961
G1 X131.853 Y70.591 E.03191
G1 X150.265 Y89.003 E.77815
G1 X150.265 Y88.468 E.01599
G1 X140.732 Y78.935 E.40287
G1 X141.267 Y78.935 E.01599
G1 X150.265 Y87.933 E.38026
G1 X150.265 Y87.398 E.01599
G1 X141.802 Y78.935 E.35765
G1 X142.337 Y78.935 E.01599
G1 X150.265 Y86.863 E.33504
G1 X150.265 Y86.328 E.01599
G1 X142.872 Y78.935 E.31243
G1 X143.407 Y78.935 E.01599
G1 X150.265 Y85.793 E.28981
G1 X150.265 Y85.258 E.01599
G1 X143.942 Y78.935 E.2672
G1 X144.477 Y78.935 E.01599
G1 X150.265 Y84.723 E.24459
G1 X150.265 Y84.188 E.01599
G1 X145.012 Y78.935 E.22198
G1 X145.547 Y78.935 E.01599
G1 X150.265 Y83.653 E.19937
G1 X150.265 Y83.118 E.01599
G1 X146.082 Y78.935 E.17676
G1 X146.617 Y78.935 E.01599
G1 X150.265 Y82.583 E.15414
G1 X150.265 Y82.048 E.01599
G1 X147.152 Y78.935 E.13153
G1 X147.688 Y78.935 E.01599
G1 X150.265 Y81.512 E.10892
G1 X150.265 Y80.977 E.01599
G1 X148.223 Y78.935 E.08631
G1 X148.758 Y78.935 E.01599
G1 X150.265 Y80.442 E.0637
G1 X150.265 Y79.907 E.01599
G1 X149.293 Y78.935 E.04108
G1 X149.828 Y78.935 E.01599
G1 X150.434 Y79.542 E.02564
; WIPE_START
G1 X149.828 Y78.935 E-.32607
G1 X149.293 Y78.935 E-.20331
G1 X149.722 Y79.364 E-.23062
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X142.137 Y78.513 Z4.2 F42000
G1 X140.079 Y78.283 Z4.2
G1 Z3.8
G1 E.8 F1800
G1 F6343.835
M204 S6000
G1 X131.363 Y69.566 E.36839
G2 X130.804 Y68.472 I-21.212 J10.149 E.03672
G1 X139.665 Y77.333 E.3745
M73 P88 R2
G1 X139.484 Y76.618 E.02205
G1 X130.156 Y67.289 E.39426
G2 X129.392 Y65.99 I-27.484 J15.286 E.04502
G1 X139.275 Y75.873 E.41769
G2 X139.057 Y75.12 I-15.811 J4.176 E.02345
G1 X128.46 Y64.523 E.44784
G2 X127.236 Y62.764 I-41.806 J27.788 E.06407
G1 X139.071 Y74.599 E.50021
M204 S10000
G1 X129.191 Y56.693 F42000
G1 F6343.835
M204 S6000
G1 X126.045 Y53.548 E.13293
G2 X121.581 Y49.619 I-37.612 J38.233 E.17781
G1 X130.362 Y58.4 E.3711
G3 X131.906 Y60.479 I-37.902 J29.762 E.0774
G1 X119.515 Y48.088 E.52368
G2 X117.876 Y46.984 I-20.385 J28.494 E.05907
M73 P89 R2
G1 X133.031 Y62.138 E.64048
G3 X133.916 Y63.559 I-50.583 J32.52 E.05004
G1 X116.455 Y46.098 E.73798
G2 X115.172 Y45.349 I-11.354 J17.999 E.0444
G1 X134.659 Y64.837 E.82361
G3 X135.308 Y66.021 I-24.335 J14.104 E.04034
G1 X113.986 Y44.698 E.90114
G1 X112.889 Y44.137 E.03681
G1 X135.87 Y67.118 E.97126
G3 X136.376 Y68.159 I-21.425 J11.055 E.03459
G1 X111.851 Y43.633 E1.03653
G1 X110.849 Y43.166 E.03304
G1 X136.828 Y69.146 E1.09798
G3 X137.237 Y70.09 I-21.462 J9.857 E.03074
G1 X109.919 Y42.772 E1.15454
G2 X109.003 Y42.391 I-5.591 J12.155 E.02964
G1 X137.609 Y70.997 E1.20898
G3 X137.949 Y71.872 I-18.077 J7.527 E.02806
G1 X108.139 Y42.062 E1.25988
G2 X107.277 Y41.735 I-4.845 J11.478 E.02755
G1 X138.263 Y72.721 E1.30956
G3 X138.545 Y73.538 I-15.439 J5.784 E.02583
G1 X106.468 Y41.461 E1.3557
G1 X105.658 Y41.186 E.02555
G1 X117.247 Y52.775 E.48978
G2 X115.495 Y51.558 I-18.296 J24.474 E.06374
G1 X104.891 Y40.954 E.44817
G1 X104.126 Y40.724 E.02387
G1 X114.005 Y50.603 E.41751
G2 X112.716 Y49.849 I-16.372 J26.518 E.04461
G1 X103.39 Y40.523 E.39417
G1 X102.666 Y40.334 E.02235
G1 X111.535 Y49.204 E.37486
G2 X110.441 Y48.644 I-11.239 J20.641 E.03673
G1 X101.943 Y40.146 E.35915
G1 X101.256 Y39.994 E.02104
G1 X109.415 Y48.153 E.34481
G2 X108.451 Y47.724 I-6.627 J13.603 E.03152
G1 X100.569 Y39.842 E.33314
G2 X99.896 Y39.704 I-2.291 J9.505 E.02051
G1 X107.521 Y47.33 E.32226
G2 X106.625 Y46.968 I-5.619 J12.648 E.02889
G1 X99.24 Y39.583 E.31213
G1 X98.583 Y39.461 E.01995
G1 X105.767 Y46.645 E.30359
G1 X104.938 Y46.351 E.02626
G1 X97.95 Y39.363 E.29536
G1 X97.322 Y39.271 E.01895
G1 X104.141 Y46.089 E.28817
G2 X103.361 Y45.844 I-5.499 J16.145 E.02444
G1 X96.695 Y39.179 E.28171
G2 X96.085 Y39.103 I-1.325 J8.219 E.01839
G1 X102.602 Y45.621 E.27545
G1 X101.867 Y45.42 E.02278
G1 X95.484 Y39.037 E.26976
G1 X94.883 Y38.972 E.01806
G1 X101.147 Y45.235 E.26472
G1 X100.438 Y45.062 E.02179
G1 X94.298 Y38.921 E.25952
G1 X93.72 Y38.878 E.01732
G1 X99.751 Y44.91 E.2549
G2 X99.076 Y44.769 I-3.255 J13.979 E.02061
G1 X93.142 Y38.835 E.25079
G2 X92.578 Y38.806 I-.652 J7.178 E.01688
G1 X98.412 Y44.64 E.24656
G2 X97.761 Y44.525 I-2.732 J13.52 E.01974
G1 X92.023 Y38.787 E.2425
G1 X91.469 Y38.768 E.01658
G1 X97.12 Y44.419 E.23882
G1 X96.494 Y44.328 E.0189
G1 X90.915 Y38.748 E.23581
G2 X90.372 Y38.74 I-.377 J7.3 E.01623
G1 X95.873 Y44.241 E.23249
G1 X95.264 Y44.168 E.01831
G1 X89.838 Y38.742 E.22934
G1 X89.304 Y38.743 E.01595
G1 X94.666 Y44.105 E.2266
G1 X94.074 Y44.048 E.01777
G1 X88.778 Y38.752 E.22382
G1 X88.257 Y38.765 E.01559
G1 X93.491 Y43.999 E.2212
G1 X92.914 Y43.958 E.01728
G1 X87.747 Y38.791 E.21837
G1 X87.239 Y38.818 E.01521
G1 X92.349 Y43.928 E.21599
G1 X91.787 Y43.901 E.01682
G1 X86.73 Y38.844 E.21373
G2 X86.229 Y38.878 I.204 J6.805 E.01502
G1 X91.236 Y43.885 E.2116
G1 X90.689 Y43.873 E.01635
G1 X85.738 Y38.922 E.20924
G1 X85.247 Y38.966 E.01473
G1 X90.148 Y43.867 E.20714
G1 X89.614 Y43.868 E.01595
G1 X84.756 Y39.01 E.20534
G2 X84.27 Y39.059 I.428 J6.572 E.01458
G1 X89.088 Y43.877 E.20359
G1 X88.566 Y43.89 E.01559
G1 X83.796 Y39.12 E.20162
G1 X83.321 Y39.18 E.0143
G1 X88.049 Y43.908 E.19981
G1 X87.54 Y43.934 E.01521
G1 X82.846 Y39.24 E.19838
G2 X82.38 Y39.309 I.746 J6.67 E.01409
G1 X87.032 Y43.961 E.1966
G2 X86.534 Y43.998 I.52 J10.385 E.01493
G1 X81.92 Y39.384 E.195
G1 X81.46 Y39.459 E.01393
G1 X86.037 Y44.036 E.19344
G2 X85.549 Y44.083 I.752 J10.207 E.01464
G1 X81 Y39.534 E.19229
G2 X80.55 Y39.619 I.937 J6.125 E.01367
G1 X85.063 Y44.132 E.19073
G2 X84.582 Y44.186 I.783 J9.211 E.01448
G1 X80.105 Y39.709 E.18922
G1 X79.659 Y39.798 E.01358
G1 X84.107 Y44.246 E.18799
G1 X83.633 Y44.307 E.0143
G1 X79.214 Y39.888 E.18676
G2 X78.773 Y39.982 I1.057 J6.004 E.01347
G1 X83.167 Y44.376 E.18569
G1 X82.702 Y44.447 E.01404
G1 X78.342 Y40.086 E.1843
G1 X77.91 Y40.189 E.01326
G1 X82.245 Y44.524 E.18321
G1 X81.79 Y44.605 E.0138
G1 X77.479 Y40.293 E.18223
G2 X77.051 Y40.4 I1.314 J6.157 E.01319
G1 X81.337 Y44.686 E.18115
G1 X80.892 Y44.777 E.01356
G1 X76.632 Y40.516 E.18006
G1 X76.213 Y40.632 E.01299
G1 X80.448 Y44.867 E.17898
G2 X80.007 Y44.962 I1.744 J9.177 E.01346
G1 X75.794 Y40.748 E.17807
G2 X75.377 Y40.866 I1.482 J6.019 E.01295
G1 X79.572 Y45.061 E.17728
G2 X79.138 Y45.163 I1.903 J9.115 E.01331
G1 X74.97 Y40.995 E.17615
G1 X74.564 Y41.123 E.01275
G1 X78.712 Y45.271 E.17531
G1 X78.285 Y45.379 E.01316
G1 X74.157 Y41.251 E.17447
G1 X73.75 Y41.38 E.01275
G1 X77.863 Y45.492 E.17381
G1 X77.445 Y45.61 E.01296
G1 X73.355 Y41.519 E.17287
G1 X72.96 Y41.66 E.01251
G1 X77.028 Y45.728 E.1719
G2 X76.617 Y45.851 I2.158 J7.905 E.01283
G1 X72.566 Y41.801 E.1712
G1 X72.172 Y41.941 E.01251
G1 X76.209 Y45.978 E.17061
G1 X75.8 Y46.105 E.01278
G1 X71.779 Y42.084 E.16994
G1 X71.397 Y42.237 E.01231
G1 X75.399 Y46.239 E.16915
G1 X74.999 Y46.374 E.01262
G1 X71.014 Y42.389 E.1684
G1 X70.632 Y42.542 E.01231
G1 X74.603 Y46.512 E.16781
G1 X74.21 Y46.655 E.01247
G1 X70.249 Y42.694 E.1674
G2 X69.876 Y42.856 I2.004 J5.119 E.01215
G1 X73.818 Y46.798 E.16658
G2 X73.43 Y46.945 I2.877 J8.156 E.0124
G1 X69.505 Y43.02 E.16588
G1 X69.134 Y43.184 E.01212
G1 X73.046 Y47.096 E.1653
G2 X72.662 Y47.247 I2.947 J8.015 E.01232
G1 X68.763 Y43.348 E.16478
G1 X68.392 Y43.512 E.01212
G1 X72.285 Y47.405 E.16452
G1 X71.908 Y47.563 E.01222
G1 X68.032 Y43.687 E.16384
G1 X67.672 Y43.862 E.01196
G1 X71.533 Y47.723 E.16318
G1 X71.164 Y47.889 E.01209
G1 X67.312 Y44.037 E.16279
G1 X66.952 Y44.212 E.01196
G1 X70.795 Y48.055 E.1624
G2 X70.428 Y48.223 I3.321 J7.747 E.01207
G1 X66.597 Y44.392 E.16191
G1 X66.248 Y44.578 E.01182
G1 X70.066 Y48.396 E.16139
G1 X69.705 Y48.57 E.01199
G1 X65.898 Y44.763 E.16087
G1 X65.549 Y44.949 E.01182
G1 X69.348 Y48.748 E.16056
G1 X68.994 Y48.929 E.01189
G1 X65.2 Y45.135 E.16034
G2 X64.859 Y45.329 I2.464 J4.704 E.01172
G1 X68.639 Y49.109 E.15975
G2 X68.29 Y49.295 I3.699 J7.394 E.01183
G1 X64.521 Y45.526 E.15929
G1 X64.182 Y45.722 E.0117
G1 X67.942 Y49.482 E.15891
G2 X67.595 Y49.671 I3.737 J7.292 E.01179
G1 X63.843 Y45.919 E.15857
G1 X63.505 Y46.115 E.0117
G1 X67.255 Y49.865 E.1585
G1 X66.915 Y50.06 E.01172
G1 X63.174 Y46.32 E.15807
G1 X62.846 Y46.526 E.01159
G1 X66.574 Y50.255 E.15756
G1 X66.241 Y50.456 E.01165
G1 X62.518 Y46.733 E.15734
G1 X62.19 Y46.94 E.01159
G1 X65.907 Y50.657 E.15711
G2 X65.577 Y50.862 I4.097 J6.994 E.01162
G1 X61.863 Y47.148 E.15696
G1 X61.543 Y47.363 E.01152
G1 X65.25 Y51.07 E.15666
G1 X64.923 Y51.278 E.01158
G1 X61.223 Y47.579 E.15635
G1 X60.904 Y47.794 E.01152
G1 X64.599 Y51.489 E.15615
G1 X64.279 Y51.704 E.01152
G1 X60.589 Y48.014 E.15596
G1 X60.276 Y48.236 E.01147
G1 X63.96 Y51.92 E.15569
G2 X63.642 Y52.137 I2.936 J4.631 E.0115
G1 X59.963 Y48.458 E.15549
G2 X59.654 Y48.685 I5 J7.137 E.01144
G1 X63.332 Y52.363 E.15544
G1 X63.022 Y52.588 E.01145
G1 X59.347 Y48.913 E.15532
G1 X59.04 Y49.141 E.01143
G1 X62.712 Y52.813 E.1552
G1 X62.403 Y53.038 E.01145
G1 X58.738 Y49.374 E.15485
G1 X58.438 Y49.609 E.01139
G1 X62.093 Y53.263 E.15446
G2 X61.791 Y53.497 I3.239 J4.483 E.0114
G1 X58.138 Y49.843 E.15443
G2 X57.839 Y50.08 I4.79 J6.342 E.01138
G1 X61.491 Y53.732 E.15434
G1 X61.191 Y53.967 E.01139
G1 X57.545 Y50.321 E.15408
G1 X57.251 Y50.562 E.01136
G1 X60.896 Y54.207 E.15404
M73 P90 R2
G1 X60.603 Y54.448 E.01136
G1 X56.959 Y50.805 E.15398
G1 X56.671 Y51.052 E.01134
G1 X60.309 Y54.69 E.15376
G2 X60.02 Y54.936 I4.538 J5.626 E.01134
G1 X56.383 Y51.299 E.15372
G2 X56.097 Y51.548 I5.585 J6.687 E.01133
G1 X59.734 Y55.185 E.1537
G1 X59.448 Y55.434 E.01133
G1 X55.815 Y51.801 E.15353
G1 X55.533 Y52.054 E.01132
G1 X59.165 Y55.685 E.15348
G1 X58.885 Y55.941 E.01132
G1 X55.254 Y52.31 E.15348
G1 X54.978 Y52.569 E.01131
G1 X58.606 Y56.197 E.15334
G2 X58.329 Y56.455 I5.263 J5.951 E.01132
G1 X54.702 Y52.828 E.15326
G1 X54.426 Y53.087 E.01131
G1 X58.056 Y56.717 E.15339
G1 X57.783 Y56.979 E.01131
G1 X54.157 Y53.353 E.15326
G1 X53.887 Y53.618 E.01131
G1 X57.514 Y57.245 E.15327
G1 X57.247 Y57.513 E.01131
G1 X53.618 Y53.884 E.15339
G2 X53.354 Y54.156 I5.452 J5.552 E.01131
G1 X56.981 Y57.782 E.15327
G2 X56.717 Y58.053 I5.042 J5.166 E.01131
G1 X53.092 Y54.428 E.15324
G1 X52.829 Y54.7 E.01131
G1 X56.458 Y58.329 E.15339
G1 X56.199 Y58.605 E.01131
G1 X52.569 Y54.975 E.15342
G1 X52.313 Y55.254 E.01132
G1 X55.94 Y58.882 E.15332
G1 X55.688 Y59.164 E.01132
G1 X52.057 Y55.533 E.15345
G1 X51.801 Y55.812 E.01132
G1 X55.435 Y59.446 E.15358
G2 X55.185 Y59.731 I5.823 J5.342 E.01133
G1 X51.55 Y56.097 E.15361
G1 X51.301 Y56.382 E.01133
G1 X54.939 Y60.02 E.15374
G1 X54.692 Y60.308 E.01134
G1 X51.051 Y56.668 E.15387
G2 X50.807 Y56.959 I6.449 J5.655 E.01135
G1 X54.448 Y60.599 E.15386
G1 X54.208 Y60.894 E.01137
G1 X50.564 Y57.25 E.15401
G1 X50.32 Y57.542 E.01135
G1 X53.968 Y61.189 E.15416
G2 X53.732 Y61.489 I6.119 J5.053 E.01139
G1 X50.083 Y57.839 E.15425
G1 X49.846 Y58.137 E.01138
G1 X53.499 Y61.79 E.1544
G1 X53.265 Y62.092 E.0114
G1 X49.608 Y58.435 E.15456
G2 X49.374 Y58.736 I6.203 J5.069 E.01139
G1 X53.036 Y62.397 E.15474
G1 X52.809 Y62.706 E.01144
G1 X49.144 Y59.04 E.15493
G1 X48.913 Y59.345 E.01141
G1 X52.583 Y63.015 E.15511
G2 X52.359 Y63.326 I6.374 J4.823 E.01146
G1 X48.686 Y59.652 E.15524
G1 X48.462 Y59.963 E.01145
G1 X52.139 Y63.641 E.15543
G1 X51.92 Y63.956 E.01148
G1 X48.238 Y60.274 E.15561
G2 X48.014 Y60.586 I6.367 J4.817 E.01146
G1 X51.705 Y64.277 E.15599
G1 X51.492 Y64.598 E.01154
G1 X47.796 Y60.903 E.15618
G1 X47.579 Y61.221 E.0115
G1 X51.279 Y64.92 E.15636
G2 X51.07 Y65.247 I6.725 J4.531 E.01158
G1 X47.362 Y61.539 E.1567
G1 X47.151 Y61.863 E.01156
G1 X50.864 Y65.575 E.15689
G2 X50.657 Y65.904 I6.633 J4.39 E.0116
G1 X46.941 Y62.187 E.15708
G1 X46.73 Y62.512 E.01156
G1 X50.458 Y66.24 E.15755
G1 X50.258 Y66.575 E.01166
G1 X46.524 Y62.84 E.15784
G1 X46.32 Y63.171 E.01162
G1 X50.059 Y66.91 E.15803
G2 X49.866 Y67.253 I6.43 J3.841 E.01174
G1 X46.115 Y63.502 E.15851
G2 X45.916 Y63.838 I7.541 J4.698 E.01167
G1 X49.674 Y67.596 E.15881
G1 X49.482 Y67.939 E.01175
G1 X45.719 Y64.175 E.15905
G1 X45.521 Y64.513 E.01168
G1 X49.296 Y68.288 E.15955
G1 X49.111 Y68.638 E.01183
G1 X45.329 Y64.856 E.15983
G1 X45.138 Y65.2 E.01176
G1 X48.928 Y68.99 E.16018
G1 X48.75 Y69.347 E.01192
G1 X44.947 Y65.544 E.16072
G2 X44.76 Y65.892 I7.219 J4.106 E.01181
G1 X48.572 Y69.704 E.16111
G2 X48.396 Y70.063 I6.769 J3.533 E.01195
G1 X44.576 Y66.243 E.16146
G1 X44.392 Y66.594 E.01184
G1 X48.226 Y70.428 E.16205
G1 X48.056 Y70.793 E.01203
G1 X44.212 Y66.95 E.16244
G1 X44.035 Y67.307 E.01193
G1 X47.888 Y71.16 E.16284
G1 X47.725 Y71.532 E.01214
G1 X43.857 Y67.665 E.16346
G2 X43.686 Y68.028 I7.437 J3.726 E.01202
G1 X47.562 Y71.905 E.16382
G2 X47.406 Y72.283 I7.824 J3.463 E.01224
G1 X43.516 Y68.393 E.16439
G1 X43.346 Y68.758 E.01203
G1 X47.25 Y72.663 E.16502
G1 X47.095 Y73.042 E.01226
G1 X43.18 Y69.127 E.16547
G1 X43.017 Y69.5 E.01215
G1 X46.947 Y73.429 E.16607
G1 X46.8 Y73.817 E.0124
G1 X42.855 Y69.873 E.16671
G2 X42.695 Y70.247 I7.726 J3.528 E.01218
G1 X46.653 Y74.205 E.16727
G1 X46.513 Y74.601 E.01254
G1 X42.54 Y70.627 E.16793
G1 X42.385 Y71.008 E.01227
G1 X46.374 Y74.997 E.16859
G2 X46.239 Y75.397 I8.206 J2.986 E.01262
G1 X42.234 Y71.392 E.16926
G1 X42.087 Y71.78 E.0124
G1 X46.108 Y75.801 E.16994
G1 X45.977 Y76.204 E.01269
G1 X41.94 Y72.167 E.17062
G2 X41.795 Y72.558 I8.059 J3.205 E.01244
G1 X45.852 Y76.614 E.17143
G1 X45.729 Y77.026 E.01285
G1 X41.656 Y72.953 E.17213
G1 X41.516 Y73.349 E.01253
G1 X45.609 Y77.441 E.17296
G1 X45.494 Y77.862 E.01302
G1 X41.382 Y73.749 E.17381
G1 X41.249 Y74.152 E.01267
G1 X45.38 Y78.282 E.17455
G2 X45.271 Y78.708 I8.082 J2.293 E.01315
G1 X41.117 Y74.555 E.17553
G1 X40.993 Y74.966 E.01283
G1 X45.165 Y79.138 E.17633
G1 X45.06 Y79.568 E.01322
G1 X40.869 Y75.377 E.17712
G1 X40.745 Y75.788 E.01283
G1 X44.963 Y80.006 E.17825
G1 X44.867 Y80.444 E.01342
G1 X40.629 Y76.207 E.17908
G1 X40.514 Y76.627 E.01302
G1 X44.776 Y80.889 E.18011
G1 X44.689 Y81.337 E.01364
G1 X40.4 Y77.047 E.18129
G2 X40.292 Y77.475 I8.395 J2.332 E.01318
G1 X44.602 Y81.785 E.18214
G1 X44.525 Y82.243 E.01388
G1 X40.187 Y77.904 E.18337
G1 X40.081 Y78.334 E.01321
G1 X44.448 Y82.701 E.1846
G2 X44.376 Y83.164 I9.605 J1.751 E.01398
G1 X39.975 Y78.763 E.18599
G1 X39.932 Y78.935 E.00531
G1 X39.612 Y78.935 E.00956
G1 X44.309 Y83.632 E.19848
G2 X44.245 Y84.103 I9.761 J1.571 E.0142
G1 X39.077 Y78.935 E.21838
G1 X38.542 Y78.935 E.01599
G1 X44.188 Y84.581 E.2386
G1 X44.131 Y85.059 E.0144
G1 X38.007 Y78.935 E.25882
G1 X37.472 Y78.935 E.01599
G1 X44.083 Y85.546 E.27938
G1 X44.037 Y86.035 E.01468
G1 X36.937 Y78.935 E.30005
G1 X36.402 Y78.935 E.01599
G1 X43.998 Y86.532 E.32104
G1 X43.964 Y87.032 E.01498
G1 X35.867 Y78.935 E.34217
G1 X35.332 Y78.935 E.01599
G1 X43.932 Y87.535 E.36347
G1 X43.91 Y88.048 E.01533
G1 X34.797 Y78.935 E.38513
G1 X34.262 Y78.935 E.01599
G1 X43.887 Y88.561 E.4068
G2 X43.876 Y89.085 I11.064 J.494 E.01567
G1 X33.727 Y78.935 E.42894
G1 X33.192 Y78.935 E.01599
G1 X43.866 Y89.61 E.45113
G1 X43.869 Y90.147 E.01606
G1 X32.657 Y78.935 E.47384
G1 X32.122 Y78.935 E.01599
G1 X43.871 Y90.684 E.49655
G2 X43.885 Y91.233 I10.493 J.014 E.0164
G1 X31.587 Y78.935 E.51974
G1 X31.052 Y78.935 E.01599
G1 X43.902 Y91.785 E.54306
G2 X43.927 Y92.345 I11.667 J-.243 E.01676
G1 X30.517 Y78.935 E.56674
G1 X29.982 Y78.935 E.01599
G1 X43.958 Y92.911 E.59066
G2 X44.001 Y93.489 I12.071 J-.606 E.01732
G1 X29.735 Y79.224 E.60289
G1 X29.735 Y79.759 E.01599
G1 X44.046 Y94.07 E.60482
G2 X44.105 Y94.663 I11.386 J-.82 E.01782
G1 X29.735 Y80.294 E.60729
G1 X29.735 Y80.829 E.01599
G1 X44.167 Y95.261 E.60995
G2 X44.242 Y95.871 I12.759 J-1.26 E.01837
G1 X29.735 Y81.364 E.61312
G1 X29.735 Y81.899 E.01599
G1 X44.324 Y96.487 E.61656
G1 X44.421 Y97.12 E.01912
G1 X29.735 Y82.434 E.62067
G1 X29.735 Y82.969 E.01599
G1 X44.523 Y97.756 E.62496
G1 X44.639 Y98.408 E.01977
G1 X29.735 Y83.504 E.62988
G1 X29.735 Y84.039 E.01599
G1 X44.769 Y99.073 E.63539
G1 X44.906 Y99.745 E.02048
G1 X29.735 Y84.574 E.64117
G1 X29.735 Y85.109 E.01599
G1 X45.065 Y100.439 E.64789
G2 X45.232 Y101.141 I13.451 J-2.828 E.02156
G1 X29.735 Y85.644 E.65494
G1 X29.735 Y86.179 E.01599
G1 X45.419 Y101.862 E.66283
G2 X45.623 Y102.602 I14.286 J-3.549 E.02292
G1 X29.735 Y86.714 E.67146
G1 X29.735 Y87.249 E.01599
G1 X45.841 Y103.354 E.68066
G1 X46.084 Y104.133 E.02437
G1 X29.735 Y87.784 E.69094
G1 X29.735 Y88.319 E.01599
G1 X46.351 Y104.935 E.70225
G2 X46.646 Y105.765 I17.449 J-5.728 E.02631
G1 X29.735 Y88.854 E.71469
G1 X29.735 Y89.389 E.01599
G1 X46.964 Y106.618 E.72813
G2 X47.318 Y107.507 I18.65 J-6.915 E.02861
G1 X29.735 Y89.924 E.74311
G1 X29.735 Y90.459 E.01599
G1 X47.706 Y108.43 E.75951
G2 X48.145 Y109.404 I20.513 J-8.655 E.03192
G1 X29.735 Y90.994 E.77804
G1 X29.735 Y91.529 E.01599
G1 X39.271 Y101.065 E.403
G1 X38.736 Y101.065 E.01599
G1 X29.735 Y92.064 E.38038
G1 X29.735 Y92.599 E.01599
G1 X38.201 Y101.065 E.35777
G1 X37.666 Y101.065 E.01599
G1 X29.735 Y93.134 E.33516
G1 X29.735 Y93.669 E.01599
G1 X37.131 Y101.065 E.31255
G1 X36.596 Y101.065 E.01599
G1 X29.735 Y94.204 E.28994
G1 X29.735 Y94.739 E.01599
G1 X36.061 Y101.065 E.26732
G1 X35.526 Y101.065 E.01599
G1 X29.735 Y95.274 E.24471
G1 X29.735 Y95.81 E.01599
G1 X34.991 Y101.065 E.2221
G1 X34.455 Y101.065 E.01599
G1 X29.735 Y96.345 E.19949
G1 X29.735 Y96.88 E.01599
G1 X33.92 Y101.065 E.17688
G1 X33.385 Y101.065 E.01599
G1 X29.735 Y97.415 E.15426
G1 X29.735 Y97.95 E.01599
G1 X32.85 Y101.065 E.13165
G1 X32.315 Y101.065 E.01599
G1 X29.735 Y98.485 E.10904
G1 X29.735 Y99.02 E.01599
G1 X31.78 Y101.065 E.08643
G1 X31.245 Y101.065 E.01599
G1 X29.735 Y99.555 E.06382
G1 X29.735 Y100.09 E.01599
G1 X30.71 Y101.065 E.04121
G1 X30.175 Y101.065 E.01599
G1 X29.566 Y100.455 E.02577
; WIPE_START
G1 X30.175 Y101.065 E-.32762
G1 X30.71 Y101.065 E-.20331
G1 X30.284 Y100.638 E-.22907
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X35.467 Y106.241 Z4.2 F42000
G1 X56.697 Y129.192 Z4.2
G1 Z3.8
G1 E.8 F1800
G1 F6343.835
M204 S6000
G1 X53.691 Y126.186 E.12703
G3 X49.622 Y121.582 I34.928 J-34.969 E.18374
G1 X58.424 Y130.383 E.37197
G2 X60.502 Y131.926 I39.991 J-51.688 E.07735
G1 X48.087 Y119.511 E.52468
M73 P91 R2
G3 X46.963 Y117.852 I46.648 J-32.818 E.0599
G1 X62.132 Y133.022 E.64111
G2 X63.552 Y133.907 I14.243 J-21.27 E.05002
G1 X46.083 Y116.438 E.73829
G3 X45.332 Y115.152 I26.63 J-16.415 E.04452
G1 X64.835 Y134.654 E.82424
G2 X66.02 Y135.305 I9.369 J-15.67 E.04042
G1 X44.691 Y113.975 E.90146
G3 X44.122 Y112.871 I22.741 J-12.414 E.0371
G1 X67.117 Y135.866 E.97182
G2 X68.155 Y136.369 I7.295 J-13.73 E.03449
G1 X43.623 Y111.837 E1.03679
G3 X43.169 Y110.849 I20.406 J-9.961 E.03251
G1 X69.157 Y136.836 E1.09831
G1 X70.082 Y137.226 E.03001
G1 X42.763 Y109.908 E1.15458
G3 X42.387 Y108.996 I18.807 J-8.297 E.02946
G1 X71.007 Y137.616 E1.20958
G2 X71.869 Y137.943 I5.031 J-11.978 E.02753
G1 X42.045 Y108.119 E1.26044
G1 X41.735 Y107.274 E.02692
G1 X72.998 Y138.537 E1.3213
; CHANGE_LAYER
; Z_HEIGHT: 4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F6343.835
G1 X71.584 Y137.123 E-.76
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 20/20
; update layer progress
M73 L20
M991 S0 P19 ;notify layer change
; OBJECT_ID: 15
M204 S10000
G17
G3 Z4.2 I.263 J1.188 P1  F42000
G1 X115.822 Y127.349 Z4.2
G1 Z4
G1 E.8 F1800
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6364.704
M204 S5000
G1 X115.39 Y127.643 E.01555
G3 X89.405 Y44.594 I-25.392 J-37.645 E5.03412
G1 X89.807 Y44.59 E.01197
G3 X116.367 Y126.965 I.191 J45.408 E3.41682
G1 X115.871 Y127.315 E.01808
; WIPE_START
M204 S6000
G1 X115.39 Y127.643 E-.22112
G1 X114.566 Y128.192 E-.37641
G1 X114.203 Y128.418 E-.16247
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X107.012 Y125.86 Z4.4 F42000
G1 X39.363 Y101.79 Z4.4
G1 Z4
G1 E.8 F1800
G1 F6364.704
M204 S5000
G1 X29.01 Y101.79 E.30838
G1 X29.01 Y78.21 E.70237
G1 X39.363 Y78.21 E.30838
G3 X90.681 Y38.014 I50.651 J11.809 E2.09845
G3 X140.637 Y78.21 I-.691 J52.001 E2.05793
G1 X150.99 Y78.21 E.30838
G1 X150.99 Y101.79 E.70237
G1 X140.637 Y101.79 E.30838
G3 X39.377 Y101.848 I-50.637 J-11.794 E4.15472
; WIPE_START
M204 S6000
G1 X37.377 Y101.837 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G17
G3 Z4.4 I1.217 J0 P1  F42000
;===================== date: 20250206 =====================

; don't support timelapse gcode in spiral_mode and by object sequence for I3 structure printer
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
G92 E0
G1 Z4.4
G1 X0 Y90 F18000 ; move to safe pos
G1 X-13.0 F3000 ; move to safe pos
M400
M1004 S5 P1  ; external shutter
M400 P300
M971 S11 C11 O0
G92 E0
G1 X0 F18000
M623

; SKIPTYPE: head_wrap_detect
M622.1 S1
M1002 judge_flag g39_3rd_layer_detect_flag
M622 J1
    ; enable nozzle clog detect at 3rd layer
    


    M622.1 S1
    M1002 judge_flag g39_detection_flag
    M622 J1
      
        M622.1 S0
        M1002 judge_flag g39_mass_exceed_flag
        M622 J1
        
            G392 S0
            M400
            G90
            M83
            M204 S5000
            G0 Z4.4 F4000
            G39.3 S1
            G0 Z4.4 F4000
            G392 S0
          
        M623
    
    M623
M623
; SKIPPABLE_END




G1 X122.393 Y130.396 F42000
G1 Z4
G1 E.8 F1800
; FEATURE: Top surface
G1 F6364.704
M204 S2000
G1 X130.386 Y122.404 E.33668
; WIPE_START
M204 S6000
G1 X128.971 Y123.818 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X132.071 Y120.185 Z4.4 F42000
G1 Z4
G1 E.8 F1800
G1 F6364.704
M204 S2000
G1 X120.175 Y132.081 E.50109
; WIPE_START
M204 S6000
G1 X121.59 Y130.667 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X118.472 Y133.252 Z4.4 F42000
G1 Z4
G1 E.8 F1800
G1 F6364.704
M204 S2000
G1 X133.243 Y118.48 E.62225
; WIPE_START
M204 S6000
G1 X131.829 Y119.894 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X134.173 Y117.017 Z4.4 F42000
G1 Z4
G1 E.8 F1800
G1 F6364.704
M204 S2000
G1 X117.018 Y134.172 E.72263
; WIPE_START
M204 S6000
G1 X118.432 Y132.758 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X115.729 Y134.928 Z4.4 F42000
G1 Z4
G1 E.8 F1800
G1 F6364.704
M204 S2000
G1 X134.952 Y115.704 E.80979
; WIPE_START
M204 S6000
G1 X133.538 Y117.119 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X135.616 Y114.508 Z4.4 F42000
G1 Z4
G1 E.8 F1800
G1 F6364.704
M204 S2000
G1 X114.525 Y135.598 E.88844
; WIPE_START
M204 S6000
G1 X115.939 Y134.184 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X113.397 Y136.193 Z4.4 F42000
G1 Z4
G1 E.8 F1800
G1 F6364.704
M204 S2000
G1 X136.195 Y113.395 E.96034
G1 X136.71 Y112.347
G1 X112.362 Y136.695 E1.02566
G1 X111.355 Y137.169
G1 X137.177 Y111.346 E1.08777
G1 X137.596 Y110.394
G1 X110.403 Y137.588 E1.1455
G1 X109.489 Y137.968
G1 X137.972 Y109.485 E1.19984
G1 X138.324 Y108.6
G1 X108.603 Y138.321 E1.25198
G1 X107.756 Y138.634
G1 X138.644 Y107.746 E1.30114
G1 X138.938 Y106.92
G1 X106.928 Y138.929 E1.34839
G1 X106.119 Y139.205
G1 X139.206 Y106.118 E1.39376
G1 X139.461 Y105.33
G1 X105.34 Y139.45 E1.43731
G1 X104.569 Y139.689
M73 P92 R2
G1 X119.297 Y124.96 E.62042
; WIPE_START
M204 S6000
G1 X117.883 Y126.375 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X116.843 Y126.882 Z4.4 F42000
G1 Z4
G1 E.8 F1800
G1 F6364.704
M204 S2000
G1 X103.831 Y139.893 E.5481
G1 X103.094 Y140.097
G1 X115.104 Y128.087 E.50593
; WIPE_START
M204 S6000
G1 X113.69 Y129.501 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X113.661 Y128.997 Z4.4 F42000
G1 Z4
G1 E.8 F1800
G1 F6364.704
M204 S2000
G1 X102.387 Y140.271 E.47491
G1 X101.687 Y140.437
G1 X112.374 Y129.75 E.45019
; WIPE_START
M204 S6000
G1 X110.96 Y131.164 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X111.2 Y130.391 Z4.4 F42000
G1 Z4
G1 E.8 F1800
G1 F6364.704
M204 S2000
G1 X100.988 Y140.603 E.43017
G1 X100.322 Y140.736
G1 X110.117 Y130.941 E.41259
G1 X109.097 Y131.428
G1 X99.656 Y140.868 E.39768
G1 X99 Y140.991
G1 X108.134 Y131.858 E.38474
G1 X107.214 Y132.244
G1 X98.363 Y141.095 E.37284
G1 X97.726 Y141.198
G1 X106.334 Y132.59 E.36261
G1 X105.488 Y132.904
G1 X97.1 Y141.292 E.35334
G1 X96.484 Y141.374
G1 X104.667 Y133.192 E.34469
G1 X103.867 Y133.458
G1 X95.885 Y141.44 E.33623
G1 X95.287 Y141.505
G1 X103.099 Y133.693 E.32909
G1 X102.347 Y133.912
G1 X94.69 Y141.569 E.32255
G1 X94.114 Y141.612
G1 X101.613 Y134.113 E.31589
G1 X100.896 Y134.296
G1 X93.538 Y141.655 E.30996
G1 X92.961 Y141.697
G1 X100.2 Y134.458 E.30494
G1 X99.513 Y134.613
G1 X92.407 Y141.719 E.29936
G1 X91.853 Y141.739
G1 X98.844 Y134.749 E.29448
G1 X98.185 Y134.874
G1 X91.299 Y141.76 E.29008
G1 X90.751 Y141.775
G1 X97.538 Y134.988 E.28588
G1 X96.903 Y135.089
G1 X90.218 Y141.775 E.28162
G1 X89.685 Y141.775
G1 X96.277 Y135.183 E.27769
G1 X95.666 Y135.26
G1 X89.151 Y141.775 E.27441
G1 X88.634 Y141.759
G1 X95.058 Y135.335 E.27058
G1 X94.463 Y135.396
G1 X88.119 Y141.741 E.26725
G1 X87.604 Y141.723
G1 X93.877 Y135.449 E.26425
G1 X93.298 Y135.495
G1 X87.095 Y141.698 E.26129
G1 X86.598 Y141.662
G1 X92.727 Y135.533 E.25816
G1 X92.164 Y135.563
G1 X86.101 Y141.626 E.25541
G1 X85.603 Y141.59
G1 X91.606 Y135.587 E.25286
G1 X91.057 Y135.603
G1 X85.111 Y141.549 E.25046
G1 X84.63 Y141.496
G1 X90.515 Y135.612 E.24788
G1 X89.979 Y135.614
G1 X84.15 Y141.444 E.24557
G1 X83.669 Y141.391
G1 X89.448 Y135.613 E.24341
G1 X88.925 Y135.602
G1 X83.198 Y141.329 E.24124
G1 X82.733 Y141.261
G1 X88.406 Y135.587 E.23899
G1 X87.895 Y135.565
G1 X82.268 Y141.192 E.23705
G1 X81.803 Y141.124
G1 X87.385 Y135.542 E.23513
G1 X86.886 Y135.508
G1 X81.342 Y141.052 E.23352
G1 X80.892 Y140.968
G1 X86.387 Y135.474 E.23146
G1 X85.899 Y135.429
G1 X80.442 Y140.885 E.22984
M73 P92 R1
G1 X79.992 Y140.802
G1 X85.41 Y135.384 E.22822
G1 X84.929 Y135.332
G1 X79.547 Y140.714 E.22674
G1 X79.11 Y140.617
G1 X84.452 Y135.275 E.22504
G1 X83.977 Y135.217
G1 X78.674 Y140.521 E.22341
G1 X78.237 Y140.424
G1 X83.511 Y135.15 E.22218
G1 X83.046 Y135.082
G1 X77.804 Y140.324 E.2208
G1 X77.381 Y140.213
G1 X82.586 Y135.008 E.21927
G1 X82.131 Y134.93
G1 X76.958 Y140.103 E.21792
G1 X76.535 Y139.993
G1 X81.677 Y134.851 E.21658
G1 X81.235 Y134.76
G1 X76.112 Y139.882 E.2158
G1 X75.697 Y139.764
G1 X80.794 Y134.668 E.21468
G1 X80.352 Y134.576
G1 X75.288 Y139.641 E.21336
G1 X74.878 Y139.517
G1 X79.911 Y134.484 E.21203
G1 X79.477 Y134.384
G1 X74.468 Y139.394 E.21103
G1 X74.063 Y139.266
G1 X79.049 Y134.28 E.21005
G1 X78.621 Y134.175
G1 X73.665 Y139.13 E.20874
G1 X73.268 Y138.994
G1 X78.2 Y134.062 E.20777
G1 X77.78 Y133.949
G1 X72.87 Y138.858 E.20682
G1 X72.473 Y138.723
G1 X77.365 Y133.83 E.2061
G1 X76.954 Y133.708
G1 X72.082 Y138.58 E.20523
G1 X71.697 Y138.432
G1 X76.543 Y133.586 E.20413
G1 X76.139 Y133.457
G1 X71.311 Y138.284 E.20335
G1 X70.926 Y138.136
G1 X75.736 Y133.326 E.20263
G1 X75.334 Y133.195
G1 X70.543 Y137.987 E.20183
G1 X70.168 Y137.828
G1 X74.939 Y133.057 E.20098
G1 X74.545 Y132.918
G1 X69.794 Y137.669 E.20013
G1 X69.419 Y137.51
G1 X74.155 Y132.774 E.19949
G1 X73.768 Y132.628
G1 X69.045 Y137.351 E.19897
G1 X68.678 Y137.185
G1 X73.382 Y132.481 E.19812
G1 X73.001 Y132.329
G1 X68.315 Y137.015 E.19741
G1 X67.951 Y136.845
G1 X72.623 Y132.174 E.19679
G1 X72.244 Y132.019
G1 X67.587 Y136.676 E.19617
G1 X67.226 Y136.504
G1 X71.872 Y131.858 E.19573
G1 X71.502 Y131.695
G1 X66.873 Y136.324 E.19501
G1 X66.519 Y136.144
G1 X71.132 Y131.532 E.1943
G1 X70.768 Y131.362
G1 X66.166 Y135.964 E.19385
G1 X65.813 Y135.784
G1 X70.405 Y131.192 E.19344
G1 X70.045 Y131.019
G1 X65.466 Y135.598 E.19288
G1 X65.122 Y135.408
G1 X69.689 Y130.842 E.19237
G1 X69.333 Y130.664
G1 X64.778 Y135.219 E.19186
G1 X64.434 Y135.029
G1 X68.98 Y130.484 E.19147
G1 X68.631 Y130.3
G1 X64.098 Y134.833 E.19096
M73 P93 R1
G1 X63.764 Y134.633
G1 X68.282 Y130.115 E.1903
G1 X67.939 Y129.925
G1 X63.431 Y134.433 E.1899
G1 X63.098 Y134.233
G1 X67.597 Y129.733 E.18954
G1 X67.256 Y129.542
G1 X62.765 Y134.033 E.18917
G1 X62.432 Y133.833
G1 X66.919 Y129.345 E.18904
G1 X66.584 Y129.147
G1 X62.107 Y133.624 E.1886
G1 X61.785 Y133.413
G1 X66.251 Y128.947 E.18815
G1 X65.923 Y128.741
G1 X61.462 Y133.203 E.18793
G1 X61.139 Y132.992
G1 X65.595 Y128.536 E.1877
G1 X65.268 Y128.33
G1 X60.822 Y132.776 E.1873
G1 X60.506 Y132.559
G1 X64.947 Y128.118 E.18707
G1 X64.626 Y127.905
G1 X60.191 Y132.341 E.18685
G1 X59.88 Y132.118
G1 X64.306 Y127.693 E.18642
G1 X63.991 Y127.473
G1 X59.571 Y131.894 E.1862
G1 X59.262 Y131.669
G1 X63.677 Y127.254 E.18598
G1 X63.366 Y127.032
G1 X58.955 Y131.443 E.1858
G1 X58.653 Y131.212
G1 X63.058 Y126.807 E.18556
G1 X62.751 Y126.581
G1 X58.352 Y130.98 E.18531
G1 X58.05 Y130.749
G1 X62.445 Y126.353 E.18517
G1 X62.145 Y126.121
G1 X57.752 Y130.513 E.18503
G1 X57.457 Y130.275
G1 X61.844 Y125.888 E.18481
G1 X61.545 Y125.654
G1 X57.162 Y130.037 E.18465
G1 X56.871 Y129.795
G1 X61.251 Y125.415 E.18452
G1 X60.957 Y125.175
G1 X56.581 Y129.551 E.18433
G1 X56.292 Y129.308
G1 X60.667 Y124.933 E.18429
G1 X60.379 Y124.687
G1 X56.006 Y129.059 E.18419
G1 X55.723 Y128.81
G1 X60.091 Y124.441 E.18402
G1 X59.807 Y124.193
G1 X55.439 Y128.56 E.18397
G1 X55.16 Y128.306
G1 X59.526 Y123.94 E.1839
G1 X59.245 Y123.687
G1 X54.883 Y128.05 E.18376
G1 X54.606 Y127.794
G1 X58.966 Y123.433 E.18369
G1 X58.692 Y123.174
G1 X54.33 Y127.537 E.18377
G1 X54.059 Y127.274
G1 X58.418 Y122.915 E.18363
G1 X58.148 Y122.652
G1 X53.788 Y127.012 E.18365
G1 X53.518 Y126.748
G1 X57.88 Y122.387 E.18374
G1 X57.612 Y122.121
G1 X53.254 Y126.48 E.1836
G1 X52.989 Y126.211
G1 X57.347 Y121.853 E.18358
G1 X57.087 Y121.58
G1 X52.725 Y125.942 E.18373
G1 X52.464 Y125.669
G1 X56.826 Y121.308 E.18373
G1 X56.567 Y121.033
G1 X52.206 Y125.394 E.18369
G1 X51.948 Y125.119
G1 X56.312 Y120.755 E.18384
G1 X56.058 Y120.476
G1 X51.693 Y124.84 E.18386
G1 X51.441 Y124.559
G1 X55.808 Y120.193 E.18394
G1 X55.56 Y119.908
G1 X51.189 Y124.278 E.18411
G1 X50.941 Y123.993
G1 X55.312 Y119.622 E.18413
G1 X55.067 Y119.334
G1 X50.695 Y123.706 E.18417
G1 X50.449 Y123.418
G1 X54.825 Y119.042 E.18435
G1 X54.584 Y118.75
G1 X50.203 Y123.131 E.18453
G1 X49.967 Y122.834
G1 X54.348 Y118.453 E.18454
G1 X54.113 Y118.155
G1 X49.731 Y122.537 E.1846
G1 X49.494 Y122.24
G1 X53.878 Y117.857 E.18465
G1 X53.648 Y117.554
G1 X49.258 Y121.943 E.18492
G1 X49.021 Y121.647
G1 X53.42 Y117.248 E.18527
G1 X53.192 Y116.943
G1 X48.785 Y121.349 E.18561
G1 X48.559 Y121.043
G1 X52.967 Y116.634 E.18573
G1 X52.746 Y116.322
G1 X48.332 Y120.737 E.18596
G1 X48.105 Y120.43
G1 X52.525 Y116.01 E.18619
G1 X52.31 Y115.692
G1 X47.881 Y120.12 E.18654
G1 X47.662 Y119.807
G1 X52.095 Y115.374 E.18675
G1 X51.88 Y115.055
G1 X47.442 Y119.493 E.18696
G1 X47.222 Y119.18
G1 X51.671 Y114.731 E.18741
G1 X51.463 Y114.406
G1 X47.009 Y118.86 E.18763
G1 X46.795 Y118.54
G1 X51.257 Y114.079 E.18793
G1 X51.055 Y113.747
G1 X46.582 Y118.22 E.18842
G1 X46.376 Y117.893
G1 X50.854 Y113.415 E.18863
G1 X50.654 Y113.081
G1 X46.17 Y117.566 E.18891
G1 X45.963 Y117.239
G1 X50.46 Y112.742 E.18943
G1 X50.266 Y112.403
G1 X45.76 Y116.909 E.18982
G1 X45.56 Y116.575
G1 X50.073 Y112.062 E.1901
G1 X49.886 Y111.716
G1 X45.361 Y116.242 E.19064
G1 X45.165 Y115.904
G1 X49.699 Y111.37 E.19099
G1 X49.517 Y111.019
G1 X44.972 Y115.564 E.19142
G1 X44.78 Y115.223
G1 X49.337 Y110.666 E.19197
G1 X49.157 Y110.313
G1 X44.588 Y114.882 E.19246
G1 X44.402 Y114.534
G1 X48.981 Y109.955 E.19292
G1 X48.809 Y109.594
G1 X44.216 Y114.187 E.19349
G1 X44.032 Y113.838
G1 X48.637 Y109.233 E.19399
G1 X48.469 Y108.867
G1 X43.852 Y113.484 E.1945
G1 X43.673 Y113.13
G1 X48.304 Y108.499 E.19511
G1 X48.141 Y108.129
G1 X43.496 Y112.774 E.19564
G1 X43.324 Y112.413
G1 X47.983 Y107.754 E.19627
G1 X47.826 Y107.378
G1 X43.152 Y112.052 E.19689
G1 X42.979 Y111.691
G1 X47.67 Y107 E.19758
G1 X47.52 Y106.617
G1 X42.814 Y111.323 E.19822
G1 X42.649 Y110.954
G1 X47.37 Y106.234 E.19885
G1 X47.226 Y105.844
G1 X42.486 Y110.585 E.19968
G1 X42.328 Y110.209
G1 X47.084 Y105.453 E.20033
G1 X46.941 Y105.062
G1 X42.17 Y109.833 E.20098
G1 X42.013 Y109.458
G1 X46.807 Y104.664 E.20194
G1 X46.672 Y104.265
G1 X41.862 Y109.076 E.20263
G1 X41.712 Y108.692
G1 X46.542 Y103.862 E.20347
G1 X46.415 Y103.456
G1 X41.563 Y108.308 E.20439
G1 X41.42 Y107.917
G1 X46.29 Y103.048 E.20512
G1 X46.171 Y102.633
G1 X41.278 Y107.527 E.20612
G1 X41.135 Y107.136
G1 X46.052 Y102.219 E.20712
G1 X45.938 Y101.8
G1 X41 Y106.738 E.20799
G1 X40.865 Y106.339
G1 X45.828 Y101.377 E.20905
G1 X45.718 Y100.953
G1 X40.732 Y105.939 E.21003
G1 X40.605 Y105.533
G1 X45.616 Y100.522 E.21108
G1 X45.516 Y100.089
G1 X40.478 Y105.127 E.21223
G1 X40.355 Y104.716
G1 X45.416 Y99.655 E.2132
G1 X45.326 Y99.212
G1 X40.236 Y104.302 E.21441
G1 X40.117 Y103.888
G1 X45.236 Y98.769 E.21563
G1 X45.15 Y98.322
G1 X40.003 Y103.469 E.21681
G1 X39.895 Y103.043
G1 X45.069 Y97.869 E.21795
G1 X44.991 Y97.415
G1 X39.787 Y102.618 E.21919
G1 X39.679 Y102.193
G1 X44.919 Y96.953 E.22074
G1 X44.848 Y96.49
G1 X39.571 Y101.767 E.22229
G1 X39.223 Y101.583
G1 X44.784 Y96.021 E.23427
G1 X44.723 Y95.549
G1 X38.69 Y101.583 E.25416
G1 X38.156 Y101.583
G1 X44.668 Y95.071 E.27431
G1 X44.618 Y94.588
G1 X37.623 Y101.583 E.29464
G1 X37.09 Y101.583
G1 X44.568 Y94.104 E.31503
G1 X44.53 Y93.61
G1 X36.557 Y101.583 E.33586
G1 X36.023 Y101.583
G1 X44.491 Y93.115 E.35668
G1 X44.46 Y92.613
G1 X35.49 Y101.583 E.37786
G1 X34.957 Y101.583
G1 X44.432 Y92.107 E.39916
G1 X44.414 Y91.592
G1 X34.424 Y101.583 E.42084
G1 X33.89 Y101.583
G1 X44.398 Y91.075 E.44264
G1 X44.388 Y90.551
G1 X33.357 Y101.583 E.4647
G1 X32.824 Y101.583
G1 X44.386 Y90.02 E.48706
G1 X44.387 Y89.487
G1 X32.291 Y101.583 E.50954
G1 X31.757 Y101.583
G1 X44.397 Y88.943 E.53246
G1 X44.413 Y88.393
G1 X31.224 Y101.583 E.55559
G1 X30.691 Y101.583
G1 X44.438 Y87.836 E.57908
M73 P94 R1
G1 X44.466 Y87.274
G1 X30.157 Y101.583 E.60273
G1 X29.624 Y101.583
G1 X44.506 Y86.701 E.62688
G1 X44.548 Y86.125
G1 X29.217 Y101.456 E.64581
G1 X29.217 Y100.923
G1 X44.604 Y85.537 E.64815
G1 X44.667 Y84.94
G1 X29.217 Y100.39 E.65081
G1 X29.217 Y99.856
G1 X44.739 Y84.335 E.65383
G1 X44.82 Y83.721
G1 X29.217 Y99.323 E.65725
G1 X29.217 Y98.79
G1 X44.91 Y83.097 E.66106
G1 X45.012 Y82.462
G1 X29.217 Y98.257 E.66536
G1 X29.217 Y97.723
G1 X45.123 Y81.818 E.67003
G1 X45.252 Y81.156
G1 X29.217 Y97.19 E.67545
G1 X29.217 Y96.657
G1 X45.388 Y80.486 E.68119
G1 X45.54 Y79.801
G1 X29.217 Y96.124 E.68759
G1 X29.217 Y95.59
G1 X45.706 Y79.101 E.6946
G1 X45.888 Y78.387
G1 X29.217 Y95.057 E.70224
G1 X29.217 Y94.524
G1 X46.088 Y77.654 E.71066
G1 X46.315 Y76.893
G1 X29.217 Y93.991 E.72025
G1 X29.217 Y93.457
G1 X46.556 Y76.119 E.73037
G1 X46.806 Y75.335
G1 X29.217 Y92.924 E.74093
G1 X29.217 Y92.391
G1 X47.093 Y74.516 E.75298
G1 X47.412 Y73.663
G1 X29.217 Y91.858 E.76645
G1 X29.217 Y91.324
G1 X47.762 Y72.78 E.78118
G1 X48.148 Y71.861
G1 X29.217 Y90.791 E.79742
G1 X29.217 Y90.258
G1 X48.581 Y70.894 E.81567
G1 X49.078 Y69.864
G1 X29.217 Y89.725 E.83661
G1 X29.217 Y89.191
G1 X49.617 Y68.792 E.85931
; WIPE_START
M204 S6000
G1 X48.202 Y70.206 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X50.252 Y67.623 Z4.4 F42000
G1 Z4
G1 E.8 F1800
G1 F6364.704
M204 S2000
G1 X39.548 Y78.328 E.45094
G1 X39.723 Y77.619
G1 X50.998 Y66.344 E.47499
; WIPE_START
M204 S6000
G1 X49.584 Y67.758 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X51.922 Y64.887 Z4.4 F42000
G1 Z4
G1 E.8 F1800
G1 F6364.704
M204 S2000
G1 X39.901 Y76.908 E.50639
G1 X40.102 Y76.174
G1 X53.127 Y63.149 E.54868
; WIPE_START
M204 S6000
G1 X51.713 Y64.563 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X55.018 Y60.724 Z4.4 F42000
G1 Z4
G1 E.8 F1800
G1 F6364.704
M204 S2000
G1 X40.312 Y75.431 E.61951
; WIPE_START
M204 S6000
G1 X41.726 Y74.017 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X39.458 Y78.417 Z4.4 F42000
G1 Z4
G1 E.8 F1800
G1 F6364.704
M204 S2000
G1 X29.217 Y88.658 E.43138
G1 X29.217 Y88.125
G1 X38.925 Y78.417 E.40892
G1 X38.392 Y78.417
G1 X29.217 Y87.592 E.38646
G1 X29.217 Y87.058
G1 X37.858 Y78.417 E.36399
G1 X37.325 Y78.417
G1 X29.217 Y86.525 E.34153
G1 X29.217 Y85.992
G1 X36.792 Y78.417 E.31907
G1 X36.259 Y78.417
G1 X29.217 Y85.459 E.29661
G1 X29.217 Y84.925
G1 X35.725 Y78.417 E.27414
G1 X35.192 Y78.417
G1 X29.217 Y84.392 E.25168
G1 X29.217 Y83.859
G1 X34.659 Y78.417 E.22922
G1 X34.125 Y78.417
G1 X29.217 Y83.325 E.20675
G1 X29.217 Y82.792
G1 X33.592 Y78.417 E.18429
G1 X33.059 Y78.417
G1 X29.217 Y82.259 E.16183
G1 X29.217 Y81.726
G1 X32.526 Y78.417 E.13936
G1 X31.992 Y78.417
G1 X29.217 Y81.192 E.1169
G1 X29.217 Y80.659
G1 X31.459 Y78.417 E.09444
G1 X30.926 Y78.417
G1 X29.217 Y80.126 E.07197
G1 X29.217 Y79.593
G1 X30.393 Y78.417 E.04951
G1 X29.859 Y78.417
G1 X29.217 Y79.059 E.02705
; WIPE_START
M204 S6000
G1 X29.859 Y78.417 E-.34504
G1 X30.393 Y78.417 E-.20264
G1 X29.998 Y78.812 E-.21232
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X37.02 Y81.803 Z4.4 F42000
G1 X124.989 Y119.269 Z4.4
G1 Z4
G1 E.8 F1800
G1 F6364.704
M204 S2000
G1 X139.689 Y104.569 E.61922
G1 X139.899 Y103.826
G1 X126.874 Y116.851 E.54867
; WIPE_START
M204 S6000
G1 X128.288 Y115.436 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X128.078 Y115.113 Z4.4 F42000
G1 Z4
G1 E.8 F1800
G1 F6364.704
M204 S2000
G1 X140.099 Y103.092 E.50638
G1 X140.277 Y102.38
G1 X129.002 Y113.656 E.47498
; WIPE_START
M204 S6000
G1 X130.416 Y112.242 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X129.748 Y112.377 Z4.4 F42000
G1 Z4
G1 E.8 F1800
G1 F6364.704
M204 S2000
G1 X140.452 Y101.672 E.45093
; WIPE_START
M204 S6000
G1 X139.038 Y103.086 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X146.602 Y102.062 Z4.4 F42000
G1 X150.14 Y101.583 Z4.4
G1 Z4
G1 E.8 F1800
G1 F6364.704
M204 S2000
G1 X150.783 Y100.94 E.02705
G1 X150.783 Y100.407
G1 X149.607 Y101.583 E.04951
G1 X149.074 Y101.583
G1 X150.783 Y99.874 E.07198
G1 X150.783 Y99.341
G1 X148.541 Y101.583 E.09444
M73 P95 R1
G1 X148.007 Y101.583
G1 X150.783 Y98.807 E.1169
G1 X150.783 Y98.274
G1 X147.474 Y101.583 E.13937
G1 X146.941 Y101.583
G1 X150.783 Y97.741 E.16183
G1 X150.783 Y97.208
G1 X146.408 Y101.583 E.18429
G1 X145.874 Y101.583
G1 X150.783 Y96.674 E.20676
G1 X150.783 Y96.141
G1 X145.341 Y101.583 E.22922
G1 X144.808 Y101.583
G1 X150.783 Y95.608 E.25168
G1 X150.783 Y95.075
G1 X144.275 Y101.583 E.27415
G1 X143.741 Y101.583
G1 X150.783 Y94.541 E.29661
G1 X150.783 Y94.008
G1 X143.208 Y101.583 E.31907
G1 X142.675 Y101.583
G1 X150.783 Y93.475 E.34154
G1 X150.783 Y92.942
G1 X142.142 Y101.583 E.364
G1 X141.608 Y101.583
G1 X150.783 Y92.408 E.38646
G1 X150.783 Y91.875
G1 X141.075 Y101.583 E.40893
G1 X140.542 Y101.583
G1 X150.783 Y91.342 E.43139
G1 X150.783 Y90.809
G1 X130.387 Y111.204 E.85917
G1 X130.936 Y110.122
G1 X150.783 Y90.275 E.83602
G1 X150.783 Y89.742
G1 X131.421 Y109.104 E.81562
G1 X131.84 Y108.151
G1 X150.783 Y89.209 E.79793
G1 X150.783 Y88.676
G1 X132.234 Y107.224 E.78136
G1 X132.587 Y106.338
G1 X150.783 Y88.142 E.76647
G1 X150.783 Y87.609
G1 X132.905 Y105.487 E.75309
G1 X133.197 Y104.661
G1 X150.783 Y87.076 E.74078
G1 X150.783 Y86.543
G1 X133.454 Y103.871 E.72997
G1 X133.694 Y103.098
G1 X150.783 Y86.009 E.71987
G1 X150.783 Y85.476
G1 X133.912 Y102.346 E.71066
G1 X134.112 Y101.613
G1 X150.783 Y84.943 E.70224
G1 X150.783 Y84.409
G1 X134.292 Y100.9 E.69466
G1 X134.463 Y100.196
G1 X150.783 Y83.876 E.68747
G1 X150.783 Y83.343
G1 X134.612 Y99.513 E.68116
G1 X134.748 Y98.844
G1 X150.783 Y82.81 E.67545
G1 X150.783 Y82.276
G1 X134.877 Y98.182 E.67003
G1 X134.988 Y97.538
G1 X150.783 Y81.743 E.66536
G1 X150.783 Y81.21
G1 X135.09 Y96.903 E.66106
G1 X135.18 Y96.279
G1 X150.783 Y80.677 E.65725
G1 X150.783 Y80.143
G1 X135.261 Y95.665 E.65382
G1 X135.333 Y95.06
G1 X150.783 Y79.61 E.65081
G1 X150.783 Y79.077
G1 X135.395 Y94.464 E.64818
G1 X135.449 Y93.877
G1 X150.783 Y78.544 E.64591
G1 X150.376 Y78.417
G1 X135.493 Y93.3 E.62694
G1 X135.525 Y92.735
G1 X149.842 Y78.417 E.60312
G1 X149.309 Y78.417
G1 X135.557 Y92.17 E.57931
G1 X135.589 Y91.604
G1 X148.776 Y78.417 E.55549
G1 X148.243 Y78.417
G1 X135.601 Y91.059 E.53251
G1 X135.613 Y90.514
G1 X147.709 Y78.417 E.50955
G1 X147.176 Y78.417
G1 X135.614 Y89.98 E.48706
G1 X135.612 Y89.449
G1 X146.643 Y78.417 E.46469
G1 X146.11 Y78.417
G1 X135.602 Y88.925 E.44263
G1 X135.586 Y88.408
G1 X145.576 Y78.417 E.42083
G1 X145.043 Y78.417
G1 X135.567 Y87.893 E.39916
G1 X135.539 Y87.388
G1 X144.51 Y78.417 E.3779
G1 X143.977 Y78.417
G1 X135.51 Y86.884 E.35665
G1 X135.472 Y86.389
G1 X143.443 Y78.417 E.33581
G1 X142.91 Y78.417
G1 X135.432 Y85.896 E.31502
G1 X135.383 Y85.412
G1 X142.377 Y78.417 E.29463
G1 X141.844 Y78.417
G1 X135.332 Y84.929 E.2743
G1 X135.277 Y84.451
G1 X141.31 Y78.417 E.25415
G1 X140.777 Y78.417
G1 X135.216 Y83.979 E.23426
G1 X135.152 Y83.509
G1 X140.429 Y78.232 E.22229
G1 X140.321 Y77.807
G1 X135.081 Y83.047 E.22074
G1 X135.009 Y82.585
G1 X140.213 Y77.382 E.21919
G1 X140.105 Y76.956
G1 X134.931 Y82.13 E.21795
G1 X134.85 Y81.678
G1 X139.997 Y76.531 E.21681
G1 X139.883 Y76.112
G1 X134.764 Y81.231 E.21563
G1 X134.674 Y80.788
G1 X139.764 Y75.698 E.21441
G1 X139.645 Y75.284
G1 X134.584 Y80.345 E.2132
G1 X134.484 Y79.911
G1 X139.522 Y74.873 E.21222
G1 X139.395 Y74.467
G1 X134.384 Y79.478 E.21107
G1 X134.282 Y79.047
G1 X139.267 Y74.061 E.21002
G1 X139.134 Y73.661
G1 X134.173 Y78.622 E.20898
G1 X134.064 Y78.198
G1 X138.999 Y73.263 E.20786
G1 X138.863 Y72.865
G1 X133.947 Y77.782 E.2071
G1 X133.83 Y77.366
G1 X138.723 Y72.472 E.20614
G1 X138.579 Y72.083
G1 X133.71 Y76.952 E.2051
G1 X133.585 Y76.544
G1 X138.436 Y71.693 E.20433
G1 X138.289 Y71.306
G1 X133.459 Y76.137 E.20347
G1 X133.326 Y75.736
G1 X138.138 Y70.925 E.20268
G1 X137.986 Y70.543
G1 X133.193 Y75.336 E.20193
G1 X133.059 Y74.937
G1 X137.831 Y70.165 E.20104
G1 X137.673 Y69.79
G1 X132.916 Y74.546 E.20036
G1 X132.774 Y74.156
G1 X137.514 Y69.415 E.19968
G1 X137.351 Y69.045
G1 X132.63 Y73.767 E.19888
G1 X132.476 Y73.387
G1 X137.186 Y68.677 E.19839
G1 X137.021 Y68.309
G1 X132.323 Y73.007 E.19789
G1 X132.169 Y72.627
G1 X136.848 Y67.948 E.19711
G1 X136.676 Y67.587
G1 X132.016 Y72.247 E.19631
M73 P96 R1
G1 X131.859 Y71.871
G1 X136.504 Y67.226 E.19567
G1 X136.327 Y66.869
G1 X131.694 Y71.502 E.19515
G1 X131.53 Y71.133
G1 X136.148 Y66.516 E.19451
G1 X135.968 Y66.162
G1 X131.363 Y70.767 E.194
G1 X131.191 Y70.406
G1 X135.784 Y65.813 E.19347
G1 X135.597 Y65.467
G1 X131.018 Y70.045 E.19287
G1 X130.843 Y69.687
G1 X135.41 Y65.12 E.19239
G1 X135.222 Y64.775
G1 X130.663 Y69.334 E.19203
G1 X130.483 Y68.981
G1 X135.029 Y64.435 E.19147
G1 X134.835 Y64.096
G1 X130.301 Y68.63 E.19101
G1 X130.114 Y68.284
G1 X134.639 Y63.758 E.19063
G1 X134.439 Y63.425
G1 X129.927 Y67.937 E.19007
G1 X129.734 Y67.597
G1 X134.238 Y63.092 E.18975
G1 X134.038 Y62.76
G1 X129.54 Y67.258 E.18949
G1 X129.346 Y66.918
G1 X133.832 Y62.433 E.18896
G1 X133.625 Y62.106
G1 X129.146 Y66.585 E.18866
G1 X128.945 Y66.253
G1 X133.418 Y61.78 E.18842
G1 X133.204 Y61.461
G1 X128.743 Y65.921 E.1879
G1 X128.537 Y65.594
G1 X132.99 Y61.141 E.18759
G1 X132.776 Y60.822
G1 X128.329 Y65.269 E.18735
G1 X128.12 Y64.945
G1 X132.56 Y60.505 E.18702
G1 X132.339 Y60.192
G1 X127.905 Y64.626 E.18679
G1 X127.69 Y64.308
G1 X132.119 Y59.879 E.18655
G1 X131.895 Y59.57
G1 X127.475 Y63.99 E.18619
G1 X127.253 Y63.678
G1 X131.668 Y59.263 E.18598
G1 X131.441 Y58.957
G1 X127.031 Y63.367 E.18578
G1 X126.809 Y63.056
G1 X131.215 Y58.651 E.18557
G1 X130.981 Y58.351
G1 X126.581 Y62.751 E.18537
G1 X126.352 Y62.447
G1 X130.748 Y58.051 E.18519
G1 X130.515 Y57.751
G1 X126.122 Y62.143 E.18501
G1 X125.886 Y61.846
G1 X130.275 Y57.457 E.18489
G1 X130.036 Y57.163
G1 X125.647 Y61.551 E.18486
G1 X125.409 Y61.257
G1 X129.797 Y56.869 E.18483
G1 X129.551 Y56.582
G1 X125.17 Y60.962 E.18453
G1 X124.932 Y60.667
G1 X129.305 Y56.294 E.18423
G1 X129.059 Y56.007
G1 X124.688 Y60.378 E.18413
G1 X124.44 Y60.092
G1 X128.811 Y55.722 E.1841
M73 P96 R0
G1 X128.558 Y55.442
G1 X124.192 Y59.807 E.1839
G1 X123.942 Y59.524
G1 X128.305 Y55.161 E.1838
G1 X128.052 Y54.881
G1 X123.688 Y59.245 E.18387
G1 X123.433 Y58.966
G1 X127.794 Y54.605 E.18371
G1 X127.535 Y54.331
G1 X123.174 Y58.692 E.1837
G1 X122.913 Y58.42
G1 X127.276 Y54.057 E.18377
G1 X127.012 Y53.788
G1 X122.652 Y58.147 E.18364
G1 X122.388 Y57.879
G1 X126.747 Y53.52 E.18362
G1 X126.482 Y53.252
G1 X122.12 Y57.613 E.18374
G1 X121.852 Y57.348
G1 X126.211 Y52.989 E.18363
G1 X125.94 Y52.727
G1 X121.582 Y57.085 E.18359
G1 X121.307 Y56.827
G1 X125.669 Y52.465 E.18374
G1 X125.396 Y52.205
G1 X121.032 Y56.568 E.18381
G1 X120.756 Y56.311
G1 X125.118 Y51.949 E.18375
G1 X124.84 Y51.694
G1 X120.475 Y56.059 E.18389
G1 X120.194 Y55.807
G1 X124.561 Y51.44 E.18397
G1 X124.277 Y51.19
G1 X119.909 Y55.558 E.18401
G1 X119.622 Y55.312
G1 X123.994 Y50.94 E.18415
G1 X123.708 Y50.692
G1 X119.335 Y55.066 E.18423
G1 X119.042 Y54.826
G1 X123.419 Y50.449 E.18438
G1 X123.129 Y50.205
G1 X118.748 Y54.586 E.18455
G1 X118.455 Y54.346
G1 X122.838 Y49.963 E.18464
G1 X122.542 Y49.726
G1 X118.156 Y54.112 E.18478
G1 X117.855 Y53.879
G1 X122.246 Y49.488 E.18498
G1 X121.95 Y49.251
G1 X117.554 Y53.647 E.18517
G1 X117.25 Y53.418
G1 X121.65 Y49.018 E.18535
G1 X121.347 Y48.787
G1 X116.943 Y53.192 E.18555
G1 X116.635 Y52.966
G1 X121.045 Y48.557 E.18576
G1 X120.738 Y48.331
G1 X116.321 Y52.747 E.18603
G1 X116.008 Y52.527
G1 X120.429 Y48.106 E.18622
G1 X120.12 Y47.882
G1 X115.694 Y52.307 E.18642
G1 X115.374 Y52.094
G1 X119.809 Y47.659 E.18682
G1 X119.494 Y47.441
G1 X115.054 Y51.881 E.18702
G1 X114.731 Y51.67
G1 X119.178 Y47.224 E.18732
G1 X118.861 Y47.008
G1 X114.405 Y51.464 E.18773
G1 X114.078 Y51.258
G1 X118.538 Y46.797 E.1879
G1 X118.215 Y46.587
G1 X113.749 Y51.053 E.18816
G1 X113.414 Y50.855
G1 X117.893 Y46.376 E.18864
G1 X117.568 Y46.167
G1 X113.08 Y50.656 E.18907
G1 X112.744 Y50.458
G1 X117.236 Y45.966 E.18923
G1 X116.904 Y45.765
G1 X112.402 Y50.267 E.18965
G1 X112.061 Y50.075
G1 X116.573 Y45.563 E.19006
G1 X116.241 Y45.362
G1 X111.718 Y49.885 E.19052
G1 X111.368 Y49.701
G1 X115.904 Y45.166 E.19105
G1 X115.562 Y44.974
G1 X111.019 Y49.517 E.19137
G1 X110.669 Y49.334
G1 X115.22 Y44.783 E.19172
G1 X114.878 Y44.592
G1 X110.312 Y49.157 E.19233
G1 X109.956 Y48.981
G1 X114.536 Y44.4 E.19295
G1 X114.185 Y44.218
G1 X109.595 Y48.808 E.19334
G1 X109.231 Y48.639
G1 X113.832 Y44.038 E.19381
G1 X113.479 Y43.857
G1 X108.867 Y48.469 E.19427
G1 X108.499 Y48.304
G1 X113.126 Y43.677 E.19493
G1 X112.774 Y43.496
G1 X108.128 Y48.142 E.1957
G1 X107.756 Y47.981
G1 X112.413 Y43.324 E.19617
G1 X112.049 Y43.154
G1 X107.377 Y47.826 E.19679
G1 X106.999 Y47.671
G1 X111.685 Y42.985 E.19741
G1 X111.322 Y42.815
G1 X106.618 Y47.519 E.19812
G1 X106.232 Y47.372
G1 X110.955 Y42.649 E.19897
G1 X110.58 Y42.491
G1 X105.845 Y47.226 E.19946
G1 X105.455 Y47.082
G1 X110.205 Y42.333 E.20008
G1 X109.83 Y42.174
G1 X105.06 Y46.944 E.20093
G1 X104.664 Y46.806
G1 X109.454 Y42.016 E.20178
G1 X109.076 Y41.861
G1 X104.265 Y46.672 E.20267
G1 X103.862 Y46.542
G1 X108.689 Y41.715 E.20336
G1 X108.303 Y41.568
G1 X103.457 Y46.414 E.20411
G1 X103.046 Y46.292
G1 X107.916 Y41.422 E.20515
G1 X107.529 Y41.275
G1 X102.634 Y46.17 E.20618
G1 X102.22 Y46.051
G1 X107.132 Y41.139 E.20693
G1 X106.734 Y41.004
G1 X101.8 Y45.938 E.20784
G1 X101.379 Y45.825
G1 X106.336 Y40.869 E.20878
G1 X105.938 Y40.734
G1 X100.951 Y45.72 E.21006
G1 X100.523 Y45.616
G1 X105.532 Y40.606 E.21103
G1 X105.122 Y40.483
G1 X100.091 Y45.514 E.21196
G1 X99.653 Y45.418
G1 X104.712 Y40.359 E.21311
G1 X104.302 Y40.236
G1 X99.214 Y45.324 E.21433
G1 X98.768 Y45.237
G1 X103.888 Y40.117 E.21566
G1 X103.465 Y40.007
G1 X98.322 Y45.15 E.21665
G1 X97.87 Y45.069
G1 X103.042 Y39.897 E.21786
G1 X102.619 Y39.787
G1 X97.414 Y44.991 E.21925
G1 X96.954 Y44.918
G1 X102.196 Y39.676 E.2208
G1 X101.763 Y39.576
G1 X96.488 Y44.85 E.22218
G1 X96.023 Y44.783
G1 X101.326 Y39.479 E.22341
G1 X100.89 Y39.382
G1 X95.548 Y44.724 E.22501
G1 X95.072 Y44.667
G1 X100.453 Y39.286 E.22666
G1 X100.007 Y39.199
G1 X94.588 Y44.617 E.22825
G1 X94.102 Y44.571
G1 X99.556 Y39.116 E.22975
G1 X99.105 Y39.034
M73 P97 R0
G1 X93.612 Y44.527 E.23141
G1 X93.115 Y44.491
G1 X98.655 Y38.951 E.23337
G1 X98.2 Y38.873
G1 X92.613 Y44.459 E.23534
G1 X92.104 Y44.435
G1 X97.734 Y38.805 E.23715
G1 X97.268 Y38.738
G1 X91.596 Y44.411 E.23896
G1 X91.074 Y44.399
G1 X96.803 Y38.67 E.24132
G1 X96.331 Y38.609
G1 X90.552 Y44.388 E.24343
G1 X90.021 Y44.385
G1 X95.85 Y38.556 E.24554
G1 X95.369 Y38.504
G1 X89.487 Y44.386 E.2478
G1 X88.941 Y44.399
G1 X94.889 Y38.451 E.25053
G1 X94.397 Y38.409
G1 X88.394 Y44.413 E.2529
G1 X87.836 Y44.437
G1 X93.901 Y38.372 E.25549
G1 X93.405 Y38.335
G1 X87.273 Y44.467 E.25828
G1 X86.702 Y44.505
G1 X92.907 Y38.3 E.26139
G1 X92.392 Y38.282
G1 X86.123 Y44.551 E.26407
G1 X85.537 Y44.604
G1 X91.877 Y38.264 E.26707
G1 X91.361 Y38.246
G1 X84.942 Y44.665 E.2704
G1 X84.334 Y44.74
G1 X90.846 Y38.228 E.27431
G1 X90.318 Y38.223
G1 X83.723 Y44.817 E.2778
G1 X83.095 Y44.912
G1 X89.784 Y38.224 E.28174
G1 X89.249 Y38.225
G1 X82.465 Y45.009 E.28579
G1 X81.814 Y45.127
G1 X88.705 Y38.236 E.2903
G1 X88.157 Y38.251
G1 X81.159 Y45.249 E.29479
G1 X80.487 Y45.387
G1 X87.594 Y38.28 E.29937
G1 X87.031 Y38.31
G1 X79.801 Y45.54 E.30458
G1 X79.101 Y45.706
G1 X86.469 Y38.339 E.31034
G1 X85.886 Y38.389
G1 X78.387 Y45.888 E.31591
G1 X77.651 Y46.09
G1 X85.3 Y38.441 E.3222
G1 X84.715 Y38.494
G1 X76.904 Y46.304 E.32903
G1 X76.133 Y46.542
G1 X84.118 Y38.556 E.33639
G1 X83.507 Y38.634
G1 X75.333 Y46.808 E.34434
G1 X74.512 Y47.096
G1 X82.897 Y38.712 E.3532
G1 X82.273 Y38.802
G1 X73.666 Y47.409 E.36259
G1 X72.784 Y47.758
G1 X81.636 Y38.905 E.37291
G1 X81 Y39.009
G1 X71.866 Y48.143 E.38476
G1 X70.903 Y48.572
G1 X80.342 Y39.133 E.39763
G1 X79.675 Y39.267
G1 X69.883 Y49.059 E.41246
G1 X68.8 Y49.609
G1 X79.007 Y39.402 E.42997
G1 X78.316 Y39.559
G1 X67.625 Y50.25 E.45035
; WIPE_START
M204 S6000
G1 X69.04 Y48.836 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X66.339 Y51.003 Z4.4 F42000
G1 Z4
G1 E.8 F1800
G1 F6364.704
M204 S2000
G1 X77.615 Y39.728 E.47499
G1 X76.906 Y39.902
G1 X64.896 Y51.913 E.50595
; WIPE_START
M204 S6000
G1 X66.31 Y50.499 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X63.164 Y53.112 Z4.4 F42000
G1 Z4
G1 E.8 F1800
G1 F6364.704
M204 S2000
G1 X76.169 Y40.107 E.54784
G1 X75.431 Y40.311
G1 X60.721 Y55.022 E.61966
; WIPE_START
M204 S6000
G1 X62.135 Y53.607 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X67.418 Y48.099 Z4.4 F42000
G1 X74.66 Y40.55 Z4.4
G1 Z4
G1 E.8 F1800
G1 F6364.704
M204 S2000
G1 X40.539 Y74.67 E1.4373
G1 X40.795 Y73.881
G1 X73.881 Y40.795 E1.39375
G1 X73.072 Y41.071
G1 X41.062 Y73.081 E1.34842
G1 X41.352 Y72.258
G1 X72.243 Y41.366 E1.3013
G1 X71.396 Y41.68
G1 X41.678 Y71.398 E1.25186
G1 X42.028 Y70.515
G1 X70.506 Y42.037 E1.19963
G1 X69.602 Y42.408
G1 X42.404 Y69.605 E1.14569
G1 X42.823 Y68.654
G1 X68.641 Y42.835 E1.0876
G1 X67.644 Y43.299
G1 X43.29 Y67.653 E1.02589
G1 X43.806 Y66.604
G1 X66.603 Y43.807 E.96034
; WIPE_START
M204 S6000
G1 X65.189 Y45.221 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X65.469 Y44.408 Z4.4 F42000
G1 Z4
G1 E.8 F1800
G1 F6364.704
M204 S2000
G1 X44.385 Y65.492 E.88815
; WIPE_START
M204 S6000
G1 X45.799 Y64.078 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X45.048 Y64.296 Z4.4 F42000
G1 Z4
G1 E.8 F1800
G1 F6364.704
M204 S2000
G1 X64.279 Y45.064 E.81011
; WIPE_START
M204 S6000
G1 X62.865 Y46.479 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X62.982 Y45.829 Z4.4 F42000
G1 Z4
G1 E.8 F1800
G1 F6364.704
M204 S2000
G1 X45.827 Y62.983 E.72261
; WIPE_START
M204 S6000
G1 X47.242 Y61.568 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X46.757 Y61.52 Z4.4 F42000
G1 Z4
G1 E.8 F1800
G1 F6364.704
M204 S2000
G1 X61.527 Y46.75 E.62219
; WIPE_START
M204 S6000
G1 X60.113 Y48.164 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X59.817 Y47.926 Z4.4 F42000
G1 Z4
G1 E.8 F1800
G1 F6364.704
M204 S2000
G1 X47.935 Y59.809 E.50053
; WIPE_START
M204 S6000
G1 X49.349 Y58.394 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X49.615 Y57.595 Z4.4 F42000
G1 Z4
G1 E.8 F1800
G1 F6364.704
M204 S2000
G1 X57.606 Y49.604 E.33663
; WIPE_START
M204 S6000
G1 X56.192 Y51.018 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X61.563 Y56.441 Z4.4 F42000
G1 X128.782 Y124.305 Z4.4
G1 Z4
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.0961207
G1 F15000
M204 S6000
G1 X128.605 Y124.495 E.00109
; LINE_WIDTH: 0.118619
G1 X128.139 Y124.981 E.00403
; LINE_WIDTH: 0.147707
G1 X127.673 Y125.468 E.00558
; LINE_WIDTH: 0.172192
G3 X125.11 Y128.019 I-86.193 J-84.047 E.03692
; LINE_WIDTH: 0.13066
G1 X124.712 Y128.396 E.0038
; LINE_WIDTH: 0.102337
G1 X124.315 Y128.773 E.00257
; WIPE_START
G1 X124.712 Y128.396 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X129.884 Y122.783 Z4.4 F42000
G1 X131.218 Y121.335 Z4.4
G1 Z4
G1 E.8 F1800
; LINE_WIDTH: 0.104171
G1 F15000
M204 S6000
G1 X131.059 Y121.517 E.00117
; LINE_WIDTH: 0.136169
G1 X130.901 Y121.7 E.00178
; LINE_WIDTH: 0.173759
M73 P98 R0
G1 X130.613 Y122.022 E.00446
; LINE_WIDTH: 0.21698
G1 F13788.346
G1 X130.326 Y122.344 E.00594
; WIPE_START
G1 X130.613 Y122.022 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X132.628 Y119.391 Z4.4 F42000
G1 Z4
G1 E.8 F1800
; LINE_WIDTH: 0.105745
G1 F15000
M204 S6000
G1 X132.499 Y119.546 E.001
; LINE_WIDTH: 0.14089
G1 X132.37 Y119.701 E.00156
; LINE_WIDTH: 0.177217
G1 X132.19 Y119.913 E.00295
; LINE_WIDTH: 0.21473
G1 F13968.988
G1 X132.011 Y120.125 E.00377
; WIPE_START
G1 X132.19 Y119.913 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X133.68 Y117.805 Z4.4 F42000
G1 Z4
G1 E.8 F1800
; LINE_WIDTH: 0.111607
G1 F15000
M204 S6000
G1 X133.514 Y118.01 E.00143
; LINE_WIDTH: 0.158497
G1 X133.348 Y118.215 E.00241
; LINE_WIDTH: 0.205388
G1 F14772.2
G1 X133.182 Y118.419 E.00338
; WIPE_START
G1 X133.348 Y118.215 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X134.532 Y116.419 Z4.4 F42000
G1 Z4
G1 E.8 F1800
; LINE_WIDTH: 0.106995
G1 F15000
M204 S6000
G1 X134.435 Y116.545 E.00081
; LINE_WIDTH: 0.144644
G1 X134.337 Y116.671 E.00128
; LINE_WIDTH: 0.179218
G1 X134.225 Y116.814 E.00195
; LINE_WIDTH: 0.210673
G1 F14306.783
G1 X134.112 Y116.956 E.00241
; WIPE_START
G1 X134.225 Y116.814 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X135.249 Y115.169 Z4.4 F42000
G1 Z4
G1 E.8 F1800
; LINE_WIDTH: 0.110439
G1 F15000
M204 S6000
G1 X135.129 Y115.327 E.00106
; LINE_WIDTH: 0.154973
G1 X135.01 Y115.485 E.00175
; LINE_WIDTH: 0.199507
G1 X134.891 Y115.643 E.00245
; WIPE_START
G1 X135.01 Y115.485 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X135.878 Y114.006 Z4.4 F42000
G1 Z4
G1 E.8 F1800
; LINE_WIDTH: 0.110032
G1 F15000
M204 S6000
G1 X135.77 Y114.153 E.00097
; LINE_WIDTH: 0.153755
G1 X135.662 Y114.3 E.0016
; LINE_WIDTH: 0.197479
G1 X135.554 Y114.446 E.00223
; WIPE_START
G1 X135.662 Y114.3 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X136.921 Y111.896 Z4.4 F42000
G1 Z4
G1 E.8 F1800
; LINE_WIDTH: 0.109256
G1 F15000
M204 S6000
G1 X136.83 Y112.026 E.00083
; LINE_WIDTH: 0.151441
G1 X136.739 Y112.155 E.00136
; LINE_WIDTH: 0.193627
G1 X136.648 Y112.285 E.00188
; WIPE_START
G1 X136.739 Y112.155 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X137.774 Y109.981 Z4.4 F42000
G1 Z4
G1 E.8 F1800
; LINE_WIDTH: 0.20739
G1 F14592.356
M204 S6000
G1 X137.534 Y110.332 E.00553
; WIPE_START
G1 X137.774 Y109.981 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X134.352 Y103.159 Z4.4 F42000
G1 X133.977 Y102.411 Z4.4
G1 Z4
G1 E.8 F1800
; LINE_WIDTH: 0.136794
G1 F15000
M204 S6000
G1 X133.816 Y102.687 E.00237
; WIPE_START
G1 X133.977 Y102.411 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X132.969 Y105.551 Z4.4 F42000
G1 Z4
G1 E.8 F1800
; LINE_WIDTH: 0.113603
G1 F15000
M204 S6000
G1 X132.768 Y105.866 E.00208
; WIPE_START
G1 X132.969 Y105.551 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X132.296 Y107.286 Z4.4 F42000
G1 Z4
G1 E.8 F1800
; LINE_WIDTH: 0.190608
G1 F15000
M204 S6000
G1 X132.216 Y107.405 E.00167
; LINE_WIDTH: 0.149631
G1 X132.136 Y107.524 E.00121
; LINE_WIDTH: 0.108655
G1 X132.055 Y107.643 E.00075
; WIPE_START
G1 X132.136 Y107.524 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X131.482 Y109.166 Z4.4 F42000
G1 Z4
G1 E.8 F1800
; LINE_WIDTH: 0.193579
G1 F15000
M204 S6000
G1 X131.392 Y109.295 E.00188
; LINE_WIDTH: 0.151418
G1 X131.301 Y109.425 E.00135
; LINE_WIDTH: 0.109256
G1 X131.21 Y109.554 E.00083
; WIPE_START
G1 X131.301 Y109.425 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X130.448 Y111.266 Z4.4 F42000
G1 Z4
G1 E.8 F1800
; LINE_WIDTH: 0.197798
G1 F15000
M204 S6000
G1 X130.338 Y111.414 E.00226
; LINE_WIDTH: 0.153942
G1 X130.229 Y111.563 E.00162
; LINE_WIDTH: 0.110086
G1 X130.119 Y111.711 E.00098
M204 S10000
G1 X129.809 Y112.438 F42000
; LINE_WIDTH: 0.204556
G1 F14848.182
M204 S6000
G1 X129.713 Y112.564 E.00203
; LINE_WIDTH: 0.169325
G1 F15000
G1 X129.617 Y112.691 E.00158
; LINE_WIDTH: 0.133987
G1 X129.521 Y112.818 E.00115
; LINE_WIDTH: 0.102196
G1 X129.438 Y112.925 E.00064
M204 S10000
G1 X129.063 Y113.717 F42000
; LINE_WIDTH: 0.212732
G1 F14133.297
M204 S6000
G1 X128.946 Y113.867 E.00255
; LINE_WIDTH: 0.181721
G1 F15000
G1 X128.837 Y114.003 E.00191
; LINE_WIDTH: 0.1443
G1 X128.729 Y114.14 E.0014
; LINE_WIDTH: 0.10688
G1 X128.62 Y114.276 E.00088
; WIPE_START
G1 X128.729 Y114.14 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X128.139 Y115.173 Z4.4 F42000
G1 Z4
G1 E.8 F1800
; LINE_WIDTH: 0.210837
G1 F14292.794
M204 S6000
G1 X128 Y115.343 E.00291
; LINE_WIDTH: 0.173152
G1 F15000
G1 X127.861 Y115.513 E.00226
; LINE_WIDTH: 0.13539
G1 X127.722 Y115.684 E.00161
; LINE_WIDTH: 0.102308
G1 X127.604 Y115.824 E.00086
; WIPE_START
G1 X127.722 Y115.684 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X126.934 Y116.911 Z4.4 F42000
G1 Z4
G1 E.8 F1800
; LINE_WIDTH: 0.210159
G1 F14350.759
M204 S6000
G1 X126.694 Y117.19 E.00486
; LINE_WIDTH: 0.161276
G1 F15000
G1 X126.454 Y117.47 E.00345
; LINE_WIDTH: 0.112478
G1 X126.185 Y117.776 E.00224
; WIPE_START
G1 X126.454 Y117.47 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X125.049 Y119.329 Z4.4 F42000
G1 Z4
G1 E.8 F1800
; LINE_WIDTH: 0.222432
G1 F13369.579
M204 S6000
G1 X124.69 Y119.718 E.00751
; LINE_WIDTH: 0.185764
G1 F15000
G1 X124.329 Y120.107 E.00599
; LINE_WIDTH: 0.151776
G1 X123.918 Y120.54 E.00513
; LINE_WIDTH: 0.108373
G1 X123.081 Y121.412 E.00625
; WIPE_START
G1 X123.918 Y120.54 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X121.438 Y123.055 Z4.4 F42000
G1 Z4
G1 E.8 F1800
; LINE_WIDTH: 0.0928059
G1 F15000
M204 S6000
G1 X121.117 Y123.368 E.00177
; LINE_WIDTH: 0.12031
G1 X120.396 Y124.057 E.0061
; LINE_WIDTH: 0.164027
G1 X119.959 Y124.465 E.00571
; LINE_WIDTH: 0.205831
G1 F14732.012
G1 X119.52 Y124.874 E.00773
; LINE_WIDTH: 0.233129
G1 F12617.692
G1 X119.357 Y125.02 E.00329
; WIPE_START
G1 X119.52 Y124.874 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X117.77 Y126.191 Z4.4 F42000
G1 Z4
G1 E.8 F1800
; LINE_WIDTH: 0.110837
G1 F15000
M204 S6000
G1 X117.519 Y126.409 E.00178
; LINE_WIDTH: 0.156162
G1 X117.269 Y126.627 E.00297
; LINE_WIDTH: 0.201649
G1 X117.016 Y126.846 E.0042
; LINE_WIDTH: 0.228864
G1 F12907.131
G1 X116.903 Y126.942 E.00217
; WIPE_START
G1 X117.016 Y126.846 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X115.828 Y127.601 Z4.4 F42000
G1 Z4
G1 E.8 F1800
; LINE_WIDTH: 0.111906
G1 F15000
M204 S6000
G1 X115.607 Y127.783 E.00156
; LINE_WIDTH: 0.159366
G1 X115.386 Y127.965 E.00264
; LINE_WIDTH: 0.206827
G1 F14642.508
G1 X115.164 Y128.148 E.00371
; WIPE_START
G1 X115.386 Y127.965 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X114.27 Y128.625 Z4.4 F42000
G1 Z4
G1 E.8 F1800
; LINE_WIDTH: 0.0981051
G1 F15000
M204 S6000
G1 X114.181 Y128.698 E.0005
; LINE_WIDTH: 0.127667
G1 X114.028 Y128.818 E.0013
; LINE_WIDTH: 0.16688
G1 X113.875 Y128.938 E.0019
; LINE_WIDTH: 0.206092
G1 F14708.441
G1 X113.722 Y129.058 E.00251
M204 S10000
G1 X112.929 Y129.434 F42000
; LINE_WIDTH: 0.110655
G1 F15000
M204 S6000
G1 X112.765 Y129.559 E.00111
; LINE_WIDTH: 0.155615
G1 X112.6 Y129.685 E.00184
; LINE_WIDTH: 0.200574
G1 X112.435 Y129.811 E.00258
M204 S10000
G1 X111.716 Y130.114 F42000
; LINE_WIDTH: 0.110268
G1 F15000
M204 S6000
G1 X111.564 Y130.227 E.00101
; LINE_WIDTH: 0.15437
G1 X111.413 Y130.34 E.00166
; LINE_WIDTH: 0.198472
G1 X111.261 Y130.453 E.00232
M204 S10000
G1 X110.6 Y130.697 F42000
; LINE_WIDTH: 0.109574
G1 F15000
M204 S6000
G1 X110.46 Y130.799 E.00091
; LINE_WIDTH: 0.152401
G1 X110.319 Y130.901 E.0015
; LINE_WIDTH: 0.195228
G1 X110.179 Y131.003 E.00209
; WIPE_START
G1 X110.319 Y130.901 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X108.567 Y131.665 Z4.4 F42000
G1 Z4
G1 E.8 F1800
; LINE_WIDTH: 0.109012
G1 F15000
M204 S6000
G1 X108.443 Y131.75 E.00078
; LINE_WIDTH: 0.150574
G1 X108.32 Y131.835 E.00128
; LINE_WIDTH: 0.192135
G1 X108.196 Y131.92 E.00177
; WIPE_START
G1 X108.32 Y131.835 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X101.947 Y134.023 Z4.4 F42000
G1 Z4
G1 E.8 F1800
; LINE_WIDTH: 0.15563
G1 F15000
M204 S6000
G1 X101.677 Y134.177 E.00276
; WIPE_START
G1 X101.947 Y134.023 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X96.484 Y135.242 Z4.4 F42000
G1 Z4
G1 E.8 F1800
; LINE_WIDTH: 0.12829
G1 F15000
M204 S6000
G1 X96.261 Y135.167 E.00159
; WIPE_START
G1 X96.484 Y135.242 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X91.9 Y135.559 Z4.4 F42000
G1 Z4
G1 E.8 F1800
; LINE_WIDTH: 0.128603
G1 F15000
M204 S6000
G1 X91.676 Y135.657 E.00166
; WIPE_START
G1 X91.9 Y135.559 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X88.679 Y135.581 Z4.4 F42000
G1 Z4
G1 E.8 F1800
; LINE_WIDTH: 0.106651
G1 F15000
M204 S6000
G1 X88.477 Y135.659 E.00109
; WIPE_START
G1 X88.679 Y135.581 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X81.126 Y134.487 Z4.4 F42000
G1 X78.37 Y134.089 Z4.4
G1 Z4
G1 E.8 F1800
; LINE_WIDTH: 0.0963213
G1 F15000
M204 S6000
G3 X78.23 Y134.068 I-.052 J-.131 E.00063
; WIPE_START
G1 X78.265 Y134.089 E-.21369
G1 X78.37 Y134.089 E-.54631
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X85.97 Y134.785 Z4.4 F42000
G1 X111.293 Y137.107 Z4.4
G1 Z4
G1 E.8 F1800
; LINE_WIDTH: 0.191699
G1 F15000
M204 S6000
G1 X111.17 Y137.191 E.00175
; LINE_WIDTH: 0.150284
G1 X111.047 Y137.275 E.00126
; LINE_WIDTH: 0.108869
G1 X110.925 Y137.358 E.00077
; WIPE_START
G1 X111.047 Y137.275 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X113.335 Y136.132 Z4.4 F42000
G1 Z4
G1 E.8 F1800
; LINE_WIDTH: 0.194839
G1 F15000
M204 S6000
G1 X113.201 Y136.227 E.00198
; LINE_WIDTH: 0.152168
G1 X113.066 Y136.323 E.00143
; LINE_WIDTH: 0.109497
G1 X112.931 Y136.419 E.00087
; WIPE_START
G1 X113.066 Y136.323 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X114.464 Y135.537 Z4.4 F42000
G1 Z4
G1 E.8 F1800
; LINE_WIDTH: 0.19795
G1 F15000
M204 S6000
G1 X114.314 Y135.648 E.00228
; LINE_WIDTH: 0.154041
G1 X114.165 Y135.758 E.00163
; LINE_WIDTH: 0.110131
G1 X114.015 Y135.869 E.00099
; WIPE_START
G1 X114.165 Y135.758 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X115.668 Y134.867 Z4.4 F42000
G1 Z4
G1 E.8 F1800
; LINE_WIDTH: 0.201086
G1 F15000
M204 S6000
G1 X115.499 Y134.996 E.00265
; LINE_WIDTH: 0.155916
G1 X115.331 Y135.126 E.00189
; LINE_WIDTH: 0.110746
G1 X115.163 Y135.255 E.00114
; WIPE_START
G1 X115.331 Y135.126 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X116.957 Y134.111 Z4.4 F42000
G1 Z4
G1 E.8 F1800
; LINE_WIDTH: 0.217868
G1 F13718.419
M204 S6000
G1 X116.818 Y134.223 E.00247
; LINE_WIDTH: 0.188288
G1 F15000
G1 X116.689 Y134.321 E.00186
; LINE_WIDTH: 0.148237
G1 X116.561 Y134.42 E.00135
; LINE_WIDTH: 0.108186
G1 X116.432 Y134.519 E.00084
; WIPE_START
G1 X116.561 Y134.42 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X118.482 Y133.267 Z4.4 F42000
G1 Z4
G1 E.8 F1800
; LINE_WIDTH: 0.229743
G1 F12846.381
M204 S6000
G1 X118.338 Y133.251 E.00213
; LINE_WIDTH: 0.206604
G1 F14662.396
G1 X118.166 Y133.388 E.00285
; LINE_WIDTH: 0.159233
G1 F15000
G1 X117.994 Y133.526 E.00203
; LINE_WIDTH: 0.111861
G1 X117.821 Y133.664 E.0012
; WIPE_START
G1 X117.994 Y133.526 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X120.115 Y132.02 Z4.4 F42000
G1 Z4
G1 E.8 F1800
; LINE_WIDTH: 0.208444
G1 F14499.421
M204 S6000
G1 X119.871 Y132.225 E.00416
; LINE_WIDTH: 0.160336
G1 F15000
G1 X119.628 Y132.43 E.00295
; LINE_WIDTH: 0.112229
G1 X119.384 Y132.635 E.00174
; WIPE_START
G1 X119.628 Y132.43 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X122.333 Y130.336 Z4.4 F42000
G1 Z4
G1 E.8 F1800
; LINE_WIDTH: 0.234093
G1 F12554.107
M204 S6000
G1 X122.175 Y130.479 E.00321
; LINE_WIDTH: 0.204972
G1 F14810.132
G1 X121.893 Y130.728 E.00481
; LINE_WIDTH: 0.158247
G1 F15000
G1 X121.611 Y130.976 E.00343
; LINE_WIDTH: 0.111523
G1 X121.329 Y131.225 E.00204
; WIPE_START
G1 X121.611 Y130.976 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X116.265 Y125.528 Z4.4 F42000
G1 X49.675 Y57.656 Z4.4
G1 Z4
G1 E.8 F1800
; LINE_WIDTH: 0.216945
G1 F13791.16
M204 S6000
G1 X49.387 Y57.978 E.00595
; LINE_WIDTH: 0.173624
G1 F15000
G1 X49.099 Y58.301 E.00447
; LINE_WIDTH: 0.136032
G1 X48.938 Y58.485 E.0018
; LINE_WIDTH: 0.104126
G1 X48.778 Y58.669 E.00118
; WIPE_START
G1 X48.938 Y58.485 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X47.995 Y59.869 Z4.4 F42000
G1 Z4
G1 E.8 F1800
; LINE_WIDTH: 0.215053
G1 F13942.698
M204 S6000
G1 X47.814 Y60.082 E.00381
; LINE_WIDTH: 0.177711
G1 F15000
G1 X47.632 Y60.296 E.00298
; LINE_WIDTH: 0.141318
G1 X47.502 Y60.452 E.00158
; LINE_WIDTH: 0.105887
G1 X47.373 Y60.608 E.00101
; WIPE_START
G1 X47.502 Y60.452 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X46.818 Y61.58 Z4.4 F42000
G1 Z4
G1 E.8 F1800
; LINE_WIDTH: 0.2054
G1 F14771.09
M204 S6000
G1 X46.652 Y61.785 E.00338
; LINE_WIDTH: 0.158506
G1 F15000
G1 X46.486 Y61.99 E.00241
; LINE_WIDTH: 0.111612
G1 X46.32 Y62.195 E.00143
M204 S10000
G1 X45.888 Y63.043 F42000
; LINE_WIDTH: 0.210765
G1 F14298.967
M204 S6000
G1 X45.776 Y63.185 E.0024
; LINE_WIDTH: 0.179493
G1 F15000
G1 X45.664 Y63.327 E.00195
; LINE_WIDTH: 0.144941
G1 X45.566 Y63.454 E.00129
; LINE_WIDTH: 0.107096
G1 X45.468 Y63.581 E.00081
M204 S10000
G1 X45.109 Y64.357 F42000
; LINE_WIDTH: 0.199511
G1 F15000
M204 S6000
G1 X44.99 Y64.515 E.00245
; LINE_WIDTH: 0.154976
G1 X44.871 Y64.673 E.00175
; LINE_WIDTH: 0.110441
G1 X44.751 Y64.831 E.00106
M204 S10000
G1 X44.446 Y65.553 F42000
; LINE_WIDTH: 0.197491
G1 F15000
M204 S6000
G1 X44.338 Y65.7 E.00223
; LINE_WIDTH: 0.153762
G1 X44.23 Y65.847 E.0016
; LINE_WIDTH: 0.110033
G1 X44.122 Y65.994 E.00097
; WIPE_START
G1 X44.23 Y65.847 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X43.352 Y67.715 Z4.4 F42000
G1 Z4
G1 E.8 F1800
; LINE_WIDTH: 0.193614
G1 F15000
M204 S6000
G1 X43.261 Y67.845 E.00188
; LINE_WIDTH: 0.151434
G1 X43.17 Y67.974 E.00136
; LINE_WIDTH: 0.109253
G1 X43.079 Y68.104 E.00083
; WIPE_START
G1 X43.17 Y67.974 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X42.466 Y69.667 Z4.4 F42000
G1 Z4
G1 E.8 F1800
; LINE_WIDTH: 0.206082
G1 F14709.311
M204 S6000
G1 X42.226 Y70.019 E.00549
; WIPE_START
G1 X42.466 Y69.667 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X43.109 Y77.273 Z4.4 F42000
G1 X44.648 Y95.474 Z4.4
G1 Z4
G1 E.8 F1800
; LINE_WIDTH: 0.0997582
G1 F15000
M204 S6000
G1 X44.711 Y95.295 E.00085
; WIPE_START
G1 X44.648 Y95.474 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X44.406 Y90.569 Z4.4 F42000
G1 Z4
G1 E.8 F1800
; LINE_WIDTH: 0.0894815
G1 F15000
M204 S6000
G1 X44.32 Y90.353 E.00085
; WIPE_START
G1 X44.406 Y90.569 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X45.942 Y83.092 Z4.4 F42000
G1 X48.337 Y71.431 Z4.4
G1 Z4
G1 E.8 F1800
; LINE_WIDTH: 0.10888
G1 F15000
M204 S6000
G1 X48.253 Y71.554 E.00077
; LINE_WIDTH: 0.150298
G1 X48.169 Y71.676 E.00126
; LINE_WIDTH: 0.191716
G1 X48.085 Y71.799 E.00175
; WIPE_START
G1 X48.169 Y71.676 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X49.301 Y69.401 Z4.4 F42000
G1 Z4
G1 E.8 F1800
; LINE_WIDTH: 0.109471
G1 F15000
M204 S6000
G1 X49.206 Y69.535 E.00086
; LINE_WIDTH: 0.152072
G1 X49.111 Y69.669 E.00142
; LINE_WIDTH: 0.194674
G1 X49.016 Y69.803 E.00197
; WIPE_START
G1 X49.111 Y69.669 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X49.881 Y68.288 Z4.4 F42000
G1 Z4
G1 E.8 F1800
; LINE_WIDTH: 0.110061
G1 F15000
M204 S6000
G1 X49.773 Y68.436 E.00097
; LINE_WIDTH: 0.153847
G1 X49.664 Y68.583 E.00161
; LINE_WIDTH: 0.197632
G1 X49.555 Y68.731 E.00224
; WIPE_START
G1 X49.664 Y68.583 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X50.563 Y67.074 Z4.4 F42000
G1 Z4
G1 E.8 F1800
; LINE_WIDTH: 0.102397
G1 F15000
M204 S6000
G1 X50.478 Y67.183 E.00065
; LINE_WIDTH: 0.134267
G1 X50.383 Y67.309 E.00114
; LINE_WIDTH: 0.169433
G1 X50.287 Y67.436 E.00158
; LINE_WIDTH: 0.204599
G1 F14844.27
G1 X50.191 Y67.562 E.00202
; WIPE_START
G1 X50.287 Y67.436 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X51.38 Y65.724 Z4.4 F42000
G1 Z4
G1 E.8 F1800
; LINE_WIDTH: 0.106907
G1 F15000
M204 S6000
G1 X51.272 Y65.86 E.00088
; LINE_WIDTH: 0.144383
G1 X51.163 Y65.997 E.0014
; LINE_WIDTH: 0.182064
G1 X51.053 Y66.135 E.00194
; LINE_WIDTH: 0.21293
G1 F14116.867
G1 X50.938 Y66.283 E.00252
; WIPE_START
G1 X51.053 Y66.135 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X52.396 Y64.176 Z4.4 F42000
G1 Z4
G1 E.8 F1800
; LINE_WIDTH: 0.102412
G1 F15000
M204 S6000
G1 X52.278 Y64.317 E.00087
; LINE_WIDTH: 0.135527
G1 X52.139 Y64.487 E.0016
; LINE_WIDTH: 0.173188
G1 X52 Y64.656 E.00226
; LINE_WIDTH: 0.210849
G1 F14291.771
G1 X51.862 Y64.826 E.00291
; WIPE_START
G1 X52 Y64.656 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X53.811 Y62.228 Z4.4 F42000
G1 Z4
G1 E.8 F1800
; LINE_WIDTH: 0.112621
G1 F15000
M204 S6000
G1 X53.545 Y62.531 E.00222
; LINE_WIDTH: 0.161455
G1 X53.306 Y62.81 E.00344
; LINE_WIDTH: 0.210192
G1 F14347.937
G1 X53.067 Y63.089 E.00486
; WIPE_START
G1 X53.306 Y62.81 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X56.942 Y58.566 Z4.4 F42000
G1 Z4
G1 E.8 F1800
; LINE_WIDTH: 0.100683
G1 F15000
M204 S6000
G1 X56.355 Y59.17 E.00384
; LINE_WIDTH: 0.126786
G1 X56.013 Y59.532 E.0033
; LINE_WIDTH: 0.153975
G1 X55.67 Y59.895 E.00438
; LINE_WIDTH: 0.186239
G1 X55.314 Y60.279 E.00593
; LINE_WIDTH: 0.223487
G1 F13291.458
G1 X54.958 Y60.664 E.00747
; WIPE_START
G1 X55.314 Y60.279 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X60.661 Y54.962 Z4.4 F42000
G1 Z4
G1 E.8 F1800
; LINE_WIDTH: 0.233573
G1 F12588.315
M204 S6000
G1 X60.477 Y55.129 E.00374
; LINE_WIDTH: 0.205742
G1 F14740.051
G1 X60.041 Y55.536 E.00767
; LINE_WIDTH: 0.16405
G1 F15000
G1 X59.603 Y55.944 E.00572
; LINE_WIDTH: 0.130199
G1 X59.174 Y56.355 E.0041
; LINE_WIDTH: 0.100876
G1 X58.617 Y56.891 E.00354
; WIPE_START
G1 X59.174 Y56.355 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X63.103 Y53.052 Z4.4 F42000
G1 Z4
G1 E.8 F1800
; LINE_WIDTH: 0.210873
G1 F14289.761
M204 S6000
G1 X62.815 Y53.301 E.00505
; LINE_WIDTH: 0.161788
G1 F15000
G1 X62.527 Y53.55 E.00358
; LINE_WIDTH: 0.112704
G1 X62.239 Y53.8 E.0021
; WIPE_START
G1 X62.527 Y53.55 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X64.835 Y51.853 Z4.4 F42000
G1 Z4
G1 E.8 F1800
; LINE_WIDTH: 0.206823
G1 F14642.876
M204 S6000
G1 X64.614 Y52.035 E.00371
; LINE_WIDTH: 0.159364
G1 F15000
G1 X64.393 Y52.217 E.00263
; LINE_WIDTH: 0.111905
G1 X64.172 Y52.399 E.00156
; WIPE_START
G1 X64.393 Y52.217 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X66.278 Y50.943 Z4.4 F42000
G1 Z4
G1 E.8 F1800
; LINE_WIDTH: 0.206106
G1 F14707.199
M204 S6000
G1 X66.125 Y51.062 E.0025
; LINE_WIDTH: 0.166945
G1 F15000
G1 X65.972 Y51.182 E.0019
; LINE_WIDTH: 0.127705
G1 X65.819 Y51.303 E.00131
; LINE_WIDTH: 0.0980964
G1 X65.73 Y51.375 E.0005
; WIPE_START
G1 X65.819 Y51.303 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X67.564 Y50.189 Z4.4 F42000
G1 Z4
G1 E.8 F1800
; LINE_WIDTH: 0.200576
G1 F15000
M204 S6000
G1 X67.4 Y50.315 E.00258
; LINE_WIDTH: 0.155616
G1 X67.235 Y50.441 E.00185
; LINE_WIDTH: 0.110655
G1 X67.07 Y50.567 E.00111
; WIPE_START
G1 X67.235 Y50.441 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X68.739 Y49.548 Z4.4 F42000
G1 Z4
G1 E.8 F1800
; LINE_WIDTH: 0.198475
G1 F15000
M204 S6000
G1 X68.587 Y49.66 E.00232
; LINE_WIDTH: 0.154372
G1 X68.436 Y49.773 E.00166
; LINE_WIDTH: 0.110269
G1 X68.284 Y49.886 E.00101
; WIPE_START
G1 X68.436 Y49.773 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X70.841 Y48.511 Z4.4 F42000
G1 Z4
G1 E.8 F1800
; LINE_WIDTH: 0.194275
G1 F15000
M204 S6000
G1 X70.709 Y48.604 E.00194
; LINE_WIDTH: 0.15183
G1 X70.576 Y48.698 E.00139
; LINE_WIDTH: 0.109384
G1 X70.444 Y48.791 E.00085
; WIPE_START
G1 X70.576 Y48.698 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X72.722 Y47.695 Z4.4 F42000
G1 Z4
G1 E.8 F1800
; LINE_WIDTH: 0.190247
G1 F15000
M204 S6000
G1 X72.604 Y47.774 E.00165
; LINE_WIDTH: 0.149418
G1 X72.486 Y47.854 E.00119
; LINE_WIDTH: 0.108589
G1 X72.369 Y47.933 E.00074
; WIPE_START
G1 X72.486 Y47.854 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X79.757 Y45.533 Z4.4 F42000
G1 X80.421 Y45.321 Z4.4
G1 Z4
G1 E.8 F1800
; LINE_WIDTH: 0.163616
G1 F15000
M204 S6000
G1 X80.173 Y45.457 E.0027
; WIPE_START
G1 X80.421 Y45.321 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X87.929 Y43.948 Z4.4 F42000
G1 X105.706 Y40.698 Z4.4
G1 Z4
G1 E.8 F1800
; LINE_WIDTH: 0.0901611
G1 F15000
M204 S6000
G1 X105.564 Y40.614 E.00062
; WIPE_START
G1 X105.706 Y40.698 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X101.506 Y39.566 Z4.4 F42000
G1 Z4
G1 E.8 F1800
; LINE_WIDTH: 0.0907473
G1 F15000
M204 S6000
G1 X101.353 Y39.482 E.00066
; WIPE_START
G1 X101.506 Y39.566 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X93.907 Y40.287 Z4.4 F42000
G1 X69.075 Y42.642 Z4.4
G1 Z4
G1 E.8 F1800
; LINE_WIDTH: 0.108941
G1 F15000
M204 S6000
G1 X68.951 Y42.727 E.00078
; LINE_WIDTH: 0.1505
G1 X68.827 Y42.812 E.00128
; LINE_WIDTH: 0.192058
G1 X68.703 Y42.897 E.00177
; WIPE_START
G1 X68.827 Y42.812 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X67.071 Y43.579 Z4.4 F42000
G1 Z4
G1 E.8 F1800
; LINE_WIDTH: 0.109545
G1 F15000
M204 S6000
G1 X66.936 Y43.675 E.00088
; LINE_WIDTH: 0.152285
G1 X66.8 Y43.772 E.00144
; LINE_WIDTH: 0.195025
G1 X66.665 Y43.868 E.002
M204 S10000
G1 X65.981 Y44.134 F42000
; LINE_WIDTH: 0.110172
G1 F15000
M204 S6000
G1 X65.831 Y44.246 E.00099
; LINE_WIDTH: 0.154167
G1 X65.681 Y44.358 E.00165
; LINE_WIDTH: 0.198162
G1 X65.53 Y44.469 E.0023
M204 S10000
G1 X64.836 Y44.746 F42000
; LINE_WIDTH: 0.105979
G1 F15000
M204 S6000
G1 X64.721 Y44.832 E.00072
; LINE_WIDTH: 0.14047
G1 X64.594 Y44.93 E.00123
; LINE_WIDTH: 0.173841
G1 X64.467 Y45.028 E.00166
; LINE_WIDTH: 0.207212
G1 F14608.191
G1 X64.34 Y45.125 E.00208
M204 S10000
G1 X63.57 Y45.478 F42000
; LINE_WIDTH: 0.108182
G1 F15000
M204 S6000
G1 X63.441 Y45.578 E.00084
; LINE_WIDTH: 0.148195
G1 X63.312 Y45.678 E.00136
; LINE_WIDTH: 0.188208
G1 X63.182 Y45.777 E.00187
; LINE_WIDTH: 0.217834
G1 F13721.026
G1 X63.042 Y45.889 E.00248
M204 S10000
G1 X62.178 Y46.336 F42000
; LINE_WIDTH: 0.111885
G1 F15000
M204 S6000
G1 X62.006 Y46.474 E.0012
; LINE_WIDTH: 0.159306
G1 X61.833 Y46.612 E.00203
; LINE_WIDTH: 0.213845
G1 F14041.312
G2 X61.589 Y46.811 I2.74 J3.608 E.00426
; WIPE_START
G1 X61.833 Y46.612 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X60.614 Y47.367 Z4.4 F42000
G1 Z4
G1 E.8 F1800
; LINE_WIDTH: 0.0988683
G1 F15000
M204 S6000
G1 X60.511 Y47.452 E.00059
; LINE_WIDTH: 0.130132
G1 X60.3 Y47.63 E.0019
; LINE_WIDTH: 0.17125
G1 X60.089 Y47.809 E.0028
; LINE_WIDTH: 0.212369
G1 F14163.585
G1 X59.877 Y47.987 E.0037
; WIPE_START
G1 X60.089 Y47.809 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X58.685 Y48.762 Z4.4 F42000
G1 Z4
G1 E.8 F1800
; LINE_WIDTH: 0.111515
G1 F15000
M204 S6000
G1 X58.398 Y49.015 E.00207
; LINE_WIDTH: 0.158195
G1 X58.112 Y49.268 E.00348
; LINE_WIDTH: 0.204874
G1 F14819.047
G1 X57.825 Y49.521 E.00489
; LINE_WIDTH: 0.234026
G1 F12558.479
G1 X57.666 Y49.664 E.00323
; WIPE_START
G1 X57.825 Y49.521 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X55.684 Y51.228 Z4.4 F42000
G1 Z4
G1 E.8 F1800
; LINE_WIDTH: 0.102308
G1 F15000
M204 S6000
G1 X55.287 Y51.605 E.00257
; LINE_WIDTH: 0.130575
G1 X54.891 Y51.981 E.00379
; LINE_WIDTH: 0.172102
G2 X52.328 Y54.532 I79.576 J82.524 E.0369
; LINE_WIDTH: 0.138989
G1 X51.546 Y55.346 E.00857
; LINE_WIDTH: 0.101999
G1 X51.239 Y55.673 E.00209
; close powerlost recovery
M1003 S0
; WIPE_START
G1 F15000
G1 X51.546 Y55.346 E-.76
; WIPE_END
G1 E-.04 F1800
M106 S0
M981 S0 P20000 ; close spaghetti detector
; FEATURE: Custom
; MACHINE_END_GCODE_START
; filament end gcode 

;===== date: 20231229 =====================
;turn off nozzle clog detect
G392 S0

M400 ; wait for buffer to clear
G92 E0 ; zero the extruder
G1 E-0.8 F1800 ; retract
G1 Z4.5 F900 ; lower z a little
G1 X0 Y90 F18000 ; move to safe pos
G1 X-13.0 F3000 ; move to safe pos

M1002 judge_flag timelapse_record_flag
M622 J1
M400 P100
M971 S11 C11 O0
M400 P100
M971 S11 C11 O0
M400 P100
M971 S11 C11 O0
M400 P100
M971 S11 C11 O0
M400 P100
M971 S11 C11 O0
M400 P100
M971 S11 C11 O0
M400 P100
M971 S11 C11 O0
M400 P100
M971 S11 C11 O0
M400 P100
M971 S11 C11 O0
M400 P100
M971 S11 C11 O0
M400 P100
M971 S11 C11 O0
M400 P100
M971 S11 C11 O0
M400 P100
M971 S11 C11 O0
M400 P100
M971 S11 C11 O0
M400 P100
M971 S11 C11 O0
M400 P100
M971 S11 C11 O0
M400 P100
M971 S11 C11 O0
M400 P100
M971 S11 C11 O0
M400 P100
M971 S11 C11 O0
M400 P100
M971 S11 C11 O0
M400 P100
M971 S11 C11 O0
M400 P100
M971 S11 C11 O0
M400 P100
M971 S11 C11 O0
M400 P100
M971 S11 C11 O0
M400 P100
M971 S11 C11 O0
M400 P100
M971 S11 C11 O0
M400 P100
M971 S11 C11 O0
M400 P100
M971 S11 C11 O0
M400 P100
M971 S11 C11 O0
M400 P100
M971 S11 C11 O0
M991 S0 P-1 ;end timelapse at safe pos
M623


M140 S0 ; turn off bed
M106 S0 ; turn off fan
M106 P2 S0 ; turn off remote part cooling fan
M106 P3 S0 ; turn off chamber cooling fan

;G1 X27 F15000 ; wipe

; pull back filament to AMS
M620 S255
G1 X181 F12000
T255
G1 X0 F18000
G1 X-13.0 F3000
G1 X0 F18000 ; wipe
M621 S255

M104 S0 ; turn off hotend

M400 ; wait all motion done
M17 S
M17 Z0.4 ; lower z motor current to reduce impact if there is something in the bottom

    G1 Z104 F600
    G1 Z102

M400 P100
M17 R ; restore z current

G90
G1 X-13 Y180 F3600

G91
G1 Z-1 F600
G90
M83

M220 S100  ; Reset feedrate magnitude
M201.2 K1.0 ; Reset acc magnitude
M73.2   R1.0 ;Reset left time magnitude
M1002 set_gcode_claim_speed_level : 0

;=====printer finish  sound=========
M17
M400 S1
M1006 S1
M1006 A0 B20 L100 C37 D20 M100 E42 F20 N100
M1006 A0 B10 L100 C44 D10 M100 E44 F10 N100
M1006 A0 B10 L100 C46 D10 M100 E46 F10 N100
M1006 A44 B20 L100 C39 D20 M100 E48 F20 N100
M1006 A0 B10 L100 C44 D10 M100 E44 F10 N100
M1006 A0 B10 L100 C0 D10 M100 E0 F10 N100
M1006 A0 B10 L100 C39 D10 M100 E39 F10 N100
M1006 A0 B10 L100 C0 D10 M100 E0 F10 N100
M1006 A0 B10 L100 C44 D10 M100 E44 F10 N100
M1006 A0 B10 L100 C0 D10 M100 E0 F10 N100
M1006 A0 B10 L100 C39 D10 M100 E39 F10 N100
M1006 A0 B10 L100 C0 D10 M100 E0 F10 N100
M1006 A44 B10 L100 C0 D10 M100 E48 F10 N100
M1006 A0 B10 L100 C0 D10 M100 E0 F10 N100
M1006 A44 B20 L100 C41 D20 M100 E49 F20 N100
M1006 A0 B20 L100 C0 D20 M100 E0 F20 N100
M1006 A0 B20 L100 C37 D20 M100 E37 F20 N100
M1006 W
;=====printer finish  sound=========
M400 S1
M18 X Y Z
M73 P100 R0
; EXECUTABLE_BLOCK_END

