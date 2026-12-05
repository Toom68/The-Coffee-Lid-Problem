; HEADER_BLOCK_START
; BambuStudio 02.05.00.66
; model printing time: 8m 22s; total estimated time: 15m 38s
; total layer number: 27
; total filament length [mm] : 893.38
; total filament volume [cm^3] : 2148.82
; total filament weight [g] : 2.73
; filament_density: 1.27
; filament_diameter: 1.75
; max_z_height: 5.40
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
M73 P0 R15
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
M73 P9 R14
    G1 E50 F200
    M400
    M1002 set_filament_type:PETG
    M104 S270
    G92 E0
    G1 E50 F199.559
    M400
    M106 P1 S178
    G92 E0
M73 P11 R13
    G1 E5 F199.559
    M109 S235 ; drop nozzle temp, make filament shink a bit
    M104 S215
    G92 E0
M73 P12 R13
    G1 E-0.5 F300

M73 P13 R13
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
M73 P41 R9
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
    G29 A1 X69.4411 Y64.5013 I41.1197 J50.9974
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
M73 P42 R9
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
    
M73 P43 R8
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
; layer num/total_layer_count: 1/27
; update layer progress
M73 L1
M991 S0 P0 ;notify layer change
M106 S0
; OBJECT_ID: 15
G1 X106.854 Y100.136 F42000
M204 S6000
G1 Z.4
M73 P44 R8
G1 Z.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.5
G1 F3000
M204 S500
G1 X107.07 Y102.535 E.08699
G1 X104.877 Y102.68 E.07935
G3 X81.84 Y93.908 I-1.277 J-31.282 E.91481
G1 X80.299 Y92.341 E.07936
M73 P45 R8
G1 X82.06 Y90.69 E.08718
G1 X83.52 Y92.174 E.07519
G2 X104.775 Y100.268 I20.077 J-20.768 E.84403
G1 X106.799 Y100.134 E.07322
M204 S6000
G1 X106.438 Y100.616 F42000
; FEATURE: Outer wall
G1 F3000
M204 S500
G1 X106.573 Y102.11 E.05416
G3 X93.308 Y100.491 I-2.925 J-31.189 E.48624
G3 X80.953 Y92.354 I10.532 J-29.439 E.53925
G1 X82.047 Y91.328 E.05416
G2 X92.502 Y98.58 I21.835 J-20.318 E.46296
G2 X106.378 Y100.622 I11.15 J-27.599 E.51121
; WIPE_START
G1 X106.573 Y102.11 E-.57045
G1 X106.075 Y102.143 E-.18955
; WIPE_END
M73 P46 R8
G1 E-.04 F1800
M204 S6000
G1 X98.649 Y100.379 Z.6 F42000
G1 X77.701 Y95.403 Z.6
G1 Z.2
G1 E.8 F1800
; FEATURE: Inner wall
G1 F3000
M204 S500
G1 X77.381 Y95.077 E.0165
G1 X79.142 Y93.426 E.08718
G1 X80.736 Y95.047 E.08209
G2 X104.944 Y104.265 I22.825 J-23.546 E.96146
G1 X107.212 Y104.114 E.08209
G1 X107.429 Y106.519 E.08718
G1 X105.046 Y106.677 E.08625
G3 X79.056 Y96.78 I-1.441 J-35.292 E1.03207
G1 X77.743 Y95.446 E.06758
M204 S6000
G1 X78.035 Y95.09 F42000
; FEATURE: Outer wall
G1 F3000
M204 S500
G1 X79.129 Y94.064 E.05416
G1 X80.418 Y95.375 E.06637
G2 X101.788 Y104.704 I23.203 J-24.011 E.86001
G1 X102.182 Y104.715 E.01423
G2 X106.797 Y104.6 I1.381 J-37.2 E.16681
G1 X106.932 Y106.094 E.05416
G1 X105.026 Y106.22 E.06896
G3 X79.374 Y96.452 I-1.422 J-34.833 E1.01866
G1 X78.077 Y95.133 E.06679
; WIPE_START
G1 X79.129 Y94.064 E-.56996
G1 X79.48 Y94.421 E-.19005
; WIPE_END
G1 E-.04 F1800
M204 S6000
G1 X76.228 Y96.165 Z.6 F42000
G1 Z.2
G1 E.8 F1800
; FEATURE: Inner wall
G1 F3000
M204 S500
G1 X77.952 Y97.919 E.08879
G2 X105.113 Y108.261 I25.656 J-26.54 E1.07853
G1 X107.572 Y108.098 E.08899
G1 X107.789 Y110.503 E.08718
G1 X105.215 Y110.673 E.09315
G3 X76.272 Y99.652 I-1.607 J-39.294 E1.14933
G1 X74.463 Y97.813 E.09315
G1 X75.538 Y96.805 E.05323
G1 X76.184 Y96.199 E.03198
M204 S6000
G1 X76.211 Y96.8 F42000
; FEATURE: Outer wall
G1 F3000
M204 S500
G1 X77.634 Y98.247 E.07326
G2 X101.575 Y108.698 I25.985 J-26.879 E.9635
G1 X103.353 Y108.75 E.06425
G1 X105.132 Y108.718 E.06423
G1 X107.157 Y108.584 E.07327
G1 X107.291 Y110.078 E.05416
G1 X105.195 Y110.217 E.07585
M73 P47 R8
G3 X76.59 Y99.324 I-1.589 J-38.835 E1.13593
G1 X75.117 Y97.826 E.07585
G1 X75.851 Y97.138 E.03632
G1 X76.167 Y96.841 E.01567
; WIPE_START
G1 X77.611 Y98.225 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S6000
G1 X83.641 Y93.546 Z.6 F42000
G1 X103.868 Y77.849 Z.6
G1 Z.2
G1 E.8 F1800
; FEATURE: Inner wall
G1 F3000
M204 S500
G1 X109.747 Y114.337 E1.33445
G1 X108.309 Y114.533 E.05242
G1 X106.158 Y114.716 E.07793
G1 X104.001 Y114.791 E.07793
G1 X101.843 Y114.76 E.07795
G1 X99.689 Y114.62 E.07794
G1 X97.544 Y114.373 E.07794
G1 X95.414 Y114.02 E.07794
G1 X93.305 Y113.561 E.07794
G1 X91.221 Y112.998 E.07795
G1 X89.168 Y112.331 E.07793
G1 X87.151 Y111.563 E.07794
G1 X85.174 Y110.695 E.07794
G1 X83.244 Y109.73 E.07794
G1 X81.363 Y108.67 E.07794
G1 X79.538 Y107.517 E.07794
G1 X77.773 Y106.275 E.07793
G1 X76.071 Y104.946 E.07796
G1 X74.439 Y103.534 E.07793
G1 X72.878 Y102.043 E.07794
G1 X71.394 Y100.475 E.07794
G1 X70.45 Y99.373 E.0524
G1 X99.114 Y76.034 E1.33463
G3 X97.988 Y74.422 I7.836 J-6.674 E.07111
G3 X103.804 Y65.213 I5.587 J-2.913 E.47495
G3 X104.864 Y77.657 I-.252 J6.289 E.65711
G1 X103.92 Y77.833 E.03465
M204 S6000
G1 X104.389 Y78.211 F42000
; FEATURE: Outer wall
G1 F3000
M204 S500
G1 X110.273 Y114.727 E1.33547
G1 X108.359 Y114.987 E.06975
G1 X106.186 Y115.172 E.07875
G1 X104.006 Y115.249 E.07877
G1 X101.825 Y115.216 E.07876
G1 X99.648 Y115.076 E.07876
G1 X97.481 Y114.826 E.07876
G1 X95.328 Y114.469 E.07877
G1 X93.197 Y114.006 E.07876
G1 X91.091 Y113.436 E.07877
G1 X89.016 Y112.762 E.07876
G1 X86.978 Y111.986 E.07876
G1 X84.98 Y111.109 E.07877
G1 X83.029 Y110.134 E.07876
G1 X81.129 Y109.062 E.07876
G1 X79.284 Y107.897 E.07876
G1 X77.501 Y106.642 E.07875
G1 X75.781 Y105.299 E.07878
G1 X74.131 Y103.873 E.07875
G1 X72.554 Y102.365 E.07877
G1 X71.054 Y100.781 E.07876
G1 X69.798 Y99.315 E.06973
G1 X98.48 Y75.961 E1.33547
G3 X103.822 Y64.756 I5.1 J-4.444 E.56748
G3 X104.449 Y78.203 I-.275 J6.751 E.72383
; WIPE_START
G1 X104.763 Y80.178 E-.76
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
G1 X0 Y90.0001 F18000 ; move to safe pos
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




G1 X108.841 Y68.442 F42000
M73 P48 R8
G1 Z.2
G1 E.8 F1800
; FEATURE: Bottom surface
; LINE_WIDTH: 0.50021
G1 F5248.311
M204 S500
G1 X107.526 Y67.127 E.06718
G2 X105.785 Y66.032 I-4.292 J4.895 E.07461
G1 X109.032 Y69.283 E.16597
G3 X109.319 Y70.213 I-5.132 J2.092 E.03522
G1 X104.852 Y65.747 E.22819
G2 X104.079 Y65.62 I-1.948 J9.478 E.02831
G1 X109.434 Y70.975 E.27356
G3 X109.461 Y71.648 I-4.548 J.517 E.02436
G1 X103.418 Y65.605 E.3087
G2 X102.814 Y65.649 I-.007 J4.135 E.02188
G1 X109.414 Y72.248 E.33715
G3 X109.318 Y72.799 I-2.802 J-.204 E.02023
G1 X102.262 Y65.743 E.36045
G2 X101.753 Y65.881 I1.673 J7.181 E.01905
G1 X109.181 Y73.309 E.37943
G1 X109.004 Y73.778 E.01813
G1 X101.283 Y66.058 E.3944
G2 X100.844 Y66.265 I1.591 J3.946 E.01756
G1 X108.795 Y74.216 E.40622
G3 X108.56 Y74.628 I-2.174 J-.968 E.01715
G1 X100.429 Y66.497 E.41541
G2 X100.049 Y66.763 I1.593 J2.673 E.01678
G1 X108.299 Y75.014 E.42147
G3 X108.014 Y75.375 I-1.929 J-1.227 E.01666
G1 X99.688 Y67.049 E.42536
G1 X99.355 Y67.363 E.01652
G1 X107.698 Y75.706 E.42618
G3 X107.358 Y76.013 I-1.686 J-1.529 E.01657
G1 X99.047 Y67.701 E.42458
G1 X98.763 Y68.064 E.01664
G1 X106.994 Y76.296 E.42049
G3 X106.606 Y76.554 I-1.487 J-1.81 E.01687
G1 X98.508 Y68.456 E.41368
G2 X98.276 Y68.871 I2.649 J1.759 E.01717
G1 X106.191 Y76.786 E.40433
G3 X105.741 Y76.982 I-1.21 J-2.153 E.01777
G1 X98.081 Y69.322 E.39131
G2 X97.91 Y69.798 I3.093 J1.38 E.01828
G1 X105.26 Y77.148 E.37548
G3 X104.739 Y77.274 I-.819 J-2.246 E.0194
G1 X97.78 Y70.315 E.35548
G2 X97.692 Y70.873 I3.674 J.871 E.02043
G1 X104.2 Y77.381 E.33246
G1 X103.66 Y77.488 E.01987
G1 X97.664 Y71.492 E.30632
G2 X97.702 Y72.177 I4.071 J.116 E.02481
G1 X103.494 Y77.969 E.29586
G1 X103.618 Y78.74 E.02821
G1 X97.846 Y72.968 E.29484
G2 X98.21 Y73.979 I4.903 J-1.194 E.03886
G1 X103.742 Y79.511 E.2826
G1 X103.866 Y80.281 E.02821
G1 X99.556 Y75.971 E.22019
G1 X99.653 Y76.096 E.00571
G1 X99.312 Y76.374 E.01587
G1 X103.991 Y81.052 E.23902
G1 X104.115 Y81.823 E.02821
G1 X98.955 Y76.664 E.26357
G1 X98.599 Y76.954 E.0166
G1 X104.239 Y82.594 E.28813
G1 X104.363 Y83.365 E.02821
G1 X98.242 Y77.244 E.31269
G1 X97.886 Y77.535 E.0166
G1 X104.487 Y84.136 E.33724
M73 P48 R7
G1 X104.612 Y84.907 E.02821
G1 X97.529 Y77.825 E.3618
G1 X97.173 Y78.115 E.01661
G1 X104.736 Y85.678 E.38635
G1 X104.86 Y86.449 E.02821
G1 X96.817 Y78.405 E.41091
M73 P49 R7
G1 X96.46 Y78.696 E.0166
G1 X104.984 Y87.22 E.43546
G1 X105.109 Y87.991 E.02821
G1 X96.104 Y78.986 E.46002
G1 X95.747 Y79.276 E.0166
G1 X105.233 Y88.762 E.48458
G1 X105.357 Y89.533 E.02821
G1 X95.391 Y79.566 E.50913
G1 X95.034 Y79.857 E.0166
G1 X105.481 Y90.304 E.53369
G1 X105.605 Y91.074 E.02821
G1 X94.678 Y80.147 E.55824
G1 X94.321 Y80.437 E.0166
G1 X105.73 Y91.845 E.5828
G1 X105.854 Y92.616 E.02821
G1 X93.965 Y80.727 E.60736
G1 X93.608 Y81.017 E.0166
G1 X105.978 Y93.387 E.63191
G1 X106.102 Y94.158 E.02821
G1 X93.252 Y81.308 E.65647
G1 X92.895 Y81.598 E.0166
G1 X106.227 Y94.929 E.68102
G1 X106.351 Y95.7 E.02821
G1 X92.539 Y81.888 E.70558
G1 X92.183 Y82.178 E.01661
G1 X106.475 Y96.471 E.73014
G1 X106.599 Y97.242 E.02821
G1 X91.826 Y82.469 E.75469
G1 X91.47 Y82.759 E.0166
G1 X106.723 Y98.013 E.77925
G1 X106.848 Y98.784 E.02821
G1 X91.113 Y83.049 E.8038
G1 X90.757 Y83.339 E.0166
G1 X106.933 Y99.516 E.82639
G1 X106.598 Y99.558 E.0122
G1 X106.62 Y99.757 E.00721
G1 X106.533 Y99.762 E.00315
G1 X90.4 Y83.63 E.82415
G1 X90.044 Y83.92 E.01661
G1 X105.926 Y99.803 E.81137
G1 X105.32 Y99.843 E.02196
G1 X89.687 Y84.21 E.79859
G1 X89.331 Y84.5 E.01661
G1 X104.711 Y99.881 E.78571
G1 X104.076 Y99.892 E.02294
G1 X88.974 Y84.791 E.77147
G1 X88.618 Y85.081 E.0166
G1 X103.441 Y99.904 E.75724
G3 X102.777 Y99.886 I-.147 J-6.95 E.02402
G1 X88.261 Y85.371 E.74151
G1 X87.905 Y85.661 E.0166
G1 X102.11 Y99.867 E.72567
G3 X101.413 Y99.816 I.184 J-7.326 E.02528
G1 X87.549 Y85.952 E.70825
G1 X87.192 Y86.242 E.01661
G1 X100.712 Y99.761 E.69065
G3 X99.973 Y99.669 I.586 J-7.717 E.0269
G1 X86.836 Y86.532 E.67112
G1 X86.479 Y86.822 E.0166
M73 P50 R7
G1 X99.227 Y99.57 E.6512
G1 X98.443 Y99.433 E.02873
G1 X86.123 Y87.113 E.62939
G1 X85.766 Y87.403 E.0166
G1 X97.637 Y99.274 E.60643
G1 X96.804 Y99.087 E.03086
G1 X85.41 Y87.693 E.58206
G1 X85.053 Y87.983 E.0166
G1 X95.92 Y98.85 E.55512
G3 X95.001 Y98.577 I2.389 J-9.746 E.03464
G1 X84.697 Y88.274 E.52637
G1 X84.34 Y88.564 E.01661
G1 X94.035 Y98.259 E.49527
G1 X92.991 Y97.861 E.04037
G1 X83.984 Y88.854 E.46013
G1 X83.627 Y89.144 E.0166
G1 X91.86 Y97.377 E.42056
G3 X90.612 Y96.776 I5.663 J-13.356 E.05003
G1 X83.271 Y89.435 E.37504
G1 X82.915 Y89.725 E.0166
G1 X89.191 Y96.002 E.32066
G1 X89.177 Y95.994 E.00061
G3 X87.376 Y94.834 I11.225 J-19.397 E.07739
G1 X82.558 Y90.015 E.24615
G1 X82.388 Y90.153 E.00792
G1 X82.635 Y90.436 E.01357
G1 X82.485 Y90.568 E.00721
G2 X85.896 Y94 I207.411 J-202.728 E.1748
; WIPE_START
G1 X84.486 Y92.581 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S6000
G1 X82.023 Y90.326 Z.6 F42000
G1 Z.2
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.196041
G1 F3000
M204 S500
G1 X81.481 Y90.799 E.0087
; LINE_WIDTH: 0.242333
G1 X80.94 Y91.272 E.01132
; LINE_WIDTH: 0.288624
G1 X80.399 Y91.745 E.01395
; LINE_WIDTH: 0.334915
G1 X79.857 Y92.218 E.01658
; WIPE_START
G1 X80.399 Y91.745 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S6000
G1 X79.007 Y92.962 Z.6 F42000
G1 Z.2
G1 E.8 F1800
; LINE_WIDTH: 0.48332
G1 F3000
M204 S500
G1 X78.465 Y93.435 E.02501
; LINE_WIDTH: 0.524719
G1 X77.924 Y93.908 E.02736
; LINE_WIDTH: 0.566119
G1 X77.383 Y94.381 E.02971
; LINE_WIDTH: 0.607518
G1 X76.841 Y94.854 E.03206
; WIPE_START
M73 P51 R7
G1 X77.383 Y94.381 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S6000
G1 X76.113 Y95.953 Z.6 F42000
G1 Z.2
G1 E.8 F1800
; LINE_WIDTH: 0.345
G1 F3000
M204 S500
G1 X75.64 Y95.442 E.01661
; WIPE_START
G1 X76.113 Y95.953 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S6000
G1 X83.685 Y96.912 Z.6 F42000
G1 X107.123 Y99.884 Z.6
G1 Z.2
G1 E.8 F1800
; LINE_WIDTH: 0.196032
G1 F3000
M204 S500
G1 X107.213 Y100.597 E.0087
; LINE_WIDTH: 0.242336
G1 X107.302 Y101.31 E.01132
; LINE_WIDTH: 0.288639
G1 X107.392 Y102.024 E.01395
; LINE_WIDTH: 0.334943
G1 X107.481 Y102.737 E.01658
M204 S6000
G1 X107.571 Y103.681 F42000
; FEATURE: Bottom surface
; LINE_WIDTH: 0.50509
G1 F5192.895
M204 S500
G1 X106.831 Y102.94 E.03822
G1 X106.218 Y102.981 E.02243
G1 X106.972 Y103.741 E.0391
G1 X106.364 Y103.781 E.02224
G1 X105.605 Y103.022 E.03922
G1 X104.992 Y103.062 E.02243
G1 X105.751 Y103.822 E.03922
G1 X105.138 Y103.862 E.02243
G1 X104.354 Y103.078 E.04047
G1 X103.713 Y103.09 E.02344
G1 X104.506 Y103.884 E.04099
G1 X103.865 Y103.896 E.02344
G1 X103.055 Y103.087 E.04178
G1 X102.382 Y103.067 E.0246
G1 X103.215 Y103.9 E.04301
G1 X102.541 Y103.88 E.0246
G1 X101.7 Y103.038 E.04346
G1 X100.991 Y102.983 E.02594
G1 X101.868 Y103.86 E.04527
G3 X101.161 Y103.807 I.202 J-7.43 E.02588
G1 X100.278 Y102.924 E.04562
G1 X99.53 Y102.83 E.02751
G1 X100.453 Y103.752 E.04764
G3 X99.714 Y103.667 I.52 J-7.77 E.02715
G1 X98.777 Y102.73 E.04838
G1 X97.986 Y102.592 E.02934
G1 X98.967 Y103.573 E.05066
G3 X98.188 Y103.448 I.925 J-8.22 E.02882
G1 X97.181 Y102.442 E.05195
G1 X96.339 Y102.253 E.03152
G1 X97.396 Y103.31 E.05457
G3 X96.564 Y103.131 I1.448 J-8.788 E.03107
G1 X95.467 Y102.034 E.05663
G1 X94.566 Y101.787 E.03413
G1 X95.722 Y102.942 E.05968
G1 X94.82 Y102.695 E.03412
G1 X93.603 Y101.477 E.06287
G3 X92.597 Y101.125 I3.178 J-10.695 E.03891
G1 X93.895 Y102.423 E.06701
G1 X92.924 Y102.105 E.03731
G1 X91.534 Y100.716 E.07174
G1 X90.374 Y100.21 E.04621
G1 X91.883 Y101.718 E.07788
G3 X90.779 Y101.268 I4.152 J-11.764 E.04351
G1 X89.097 Y99.586 E.08685
G1 X87.656 Y98.799 E.05995
G1 X89.588 Y100.731 E.09974
G3 X88.266 Y100.062 I6.332 J-14.164 E.05411
G1 X85.882 Y97.678 E.12309
G3 X83.198 Y95.648 I17.951 J-26.52 E.12289
G1 X86.735 Y99.185 E.18259
G3 X84.836 Y97.94 I12.069 J-20.474 E.08293
G1 X79.446 Y92.549 E.27831
G1 X79.28 Y92.684 E.00781
G1 X79.714 Y93.181 E.02407
G1 X79.57 Y93.306 E.00698
G2 X83.268 Y97.025 I224.395 J-219.464 E.19145
; WIPE_START
G1 X81.857 Y95.607 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S6000
G1 X89.126 Y97.935 Z.6 F42000
G1 X107.622 Y103.858 Z.6
G1 Z.2
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.483333
G1 F3000
M204 S500
G1 X107.712 Y104.572 E.02501
; LINE_WIDTH: 0.52473
G1 X107.801 Y105.285 E.02736
; LINE_WIDTH: 0.566126
G1 X107.891 Y105.998 E.02971
; LINE_WIDTH: 0.607523
G1 X107.98 Y106.712 E.03206
M204 S6000
G1 X107.266 Y106.713 F42000
; FEATURE: Bottom surface
; LINE_WIDTH: 0.5134
G1 F5101.174
M204 S500
G1 X107.987 Y107.434 E.0379
G1 X107.38 Y107.492 E.02267
G1 X106.836 Y106.948 E.02863
G1 X106.212 Y106.989 E.02324
G1 X106.971 Y107.749 E.03993
G1 X106.347 Y107.79 E.02324
G1 X105.587 Y107.03 E.03993
G3 X104.959 Y107.067 I-.697 J-6.551 E.02341
G1 X105.723 Y107.831 E.04017
G1 X105.099 Y107.873 E.02324
G1 X104.305 Y107.079 E.04172
G1 X103.652 Y107.091 E.02429
G1 X104.446 Y107.885 E.04172
G1 X103.792 Y107.897 E.02429
G1 X102.981 Y107.085 E.04266
G1 X102.295 Y107.065 E.02549
G1 X103.128 Y107.898 E.04379
G1 X102.443 Y107.878 E.02549
G1 X101.607 Y107.042 E.04393
G1 X100.886 Y106.986 E.02688
G1 X101.757 Y107.857 E.0458
G3 X101.043 Y107.809 I.152 J-7.492 E.02661
G1 X100.164 Y106.93 E.04618
G3 X99.414 Y106.845 I.513 J-7.896 E.02807
G1 X100.322 Y107.753 E.0477
G3 X99.585 Y107.681 I.38 J-7.744 E.02753
G1 X98.653 Y106.75 E.04897
G3 X97.869 Y106.631 I.849 J-8.261 E.02948
G1 X98.824 Y107.586 E.05017
G3 X98.057 Y107.484 I.679 J-8.081 E.02876
G1 X97.063 Y106.49 E.05224
G3 X96.235 Y106.327 I1.29 J-8.742 E.03139
G1 X97.251 Y107.344 E.05341
G3 X96.445 Y107.203 I1.034 J-8.296 E.03043
G1 X95.377 Y106.135 E.05611
G3 X94.49 Y105.913 I1.881 J-9.397 E.03402
G1 X95.587 Y107.011 E.05768
G3 X94.728 Y106.817 I1.599 J-9.092 E.03275
G1 X93.572 Y105.661 E.06076
G3 X92.604 Y105.358 I2.681 J-10.269 E.03772
G1 X93.81 Y106.564 E.06342
G3 X92.879 Y106.298 I2.319 J-9.875 E.03603
G1 X91.608 Y105.028 E.06676
G1 X90.534 Y104.619 E.04273
G1 X91.89 Y105.975 E.07127
G3 X90.856 Y105.606 I3.338 J-10.998 E.04081
G1 X89.396 Y104.146 E.07675
G3 X88.177 Y103.592 I5.176 J-13.017 E.04977
G1 X89.78 Y105.195 E.08425
G1 X88.599 Y104.68 E.04788
G1 X86.838 Y102.919 E.09255
G1 X85.308 Y102.054 E.06532
G1 X87.328 Y104.074 E.10616
G3 X85.924 Y103.336 I7.019 J-15.048 E.05897
G1 X83.441 Y100.853 E.13049
G1 X82.689 Y100.335 E.03395
G1 X81.336 Y99.306 E.06316
G1 X80.669 Y98.746 E.03236
G1 X84.309 Y102.386 E.19128
G1 X83.648 Y101.976 E.0289
G1 X82.32 Y101.063 E.05989
G1 X76.338 Y95.08 E.31444
G1 X76.184 Y95.205 E.00735
G1 X76.788 Y95.856 E.033
G1 X76.621 Y96.011 E.00848
G2 X80.625 Y100.033 I243.057 J-237.991 E.21092
; WIPE_START
G1 X79.214 Y98.615 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S6000
G1 X86.464 Y101 Z.6 F42000
G1 X107.794 Y108.016 Z.6
G1 Z.2
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.344944
G1 F3000
M204 S500
G1 X108.487 Y107.95 E.0166
; WIPE_START
G1 X107.794 Y108.016 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S6000
G1 X108.768 Y109.408 Z.6 F42000
G1 Z.2
G1 E.8 F1800
; FEATURE: Bottom surface
; LINE_WIDTH: 0.50292
M73 P52 R7
G1 F5217.391
M204 S500
G1 X108.012 Y108.652 E.03886
G1 X108.076 Y109.367 E.02609
G1 X108.645 Y109.935 E.02921
G1 X108.77 Y110.711 E.02854
G1 X108.141 Y110.082 E.03232
G1 X108.205 Y110.797 E.02609
G1 X108.895 Y111.486 E.03542
G1 X109.019 Y112.262 E.02854
G1 X107.659 Y110.901 E.06993
G1 X107.048 Y110.941 E.02222
G1 X109.144 Y113.037 E.10771
G1 X109.269 Y113.813 E.02854
G1 X106.438 Y110.982 E.14549
G1 X105.828 Y111.022 E.02222
G1 X108.87 Y114.064 E.15634
G1 X108.298 Y114.142 E.02101
G1 X105.217 Y111.062 E.15829
G1 X104.578 Y111.073 E.02322
G1 X107.7 Y114.195 E.16039
G1 X107.1 Y114.246 E.02186
G1 X103.94 Y111.085 E.16241
G3 X103.299 Y111.095 I-.423 J-6.708 E.0233
G1 X106.501 Y114.297 E.16454
G3 X105.89 Y114.336 I-.703 J-6.095 E.02225
G1 X102.629 Y111.075 E.16759
G1 X101.958 Y111.055 E.02437
G1 X105.261 Y114.359 E.16974
G1 X104.633 Y114.381 E.02285
G1 X101.28 Y111.027 E.17232
G1 X100.574 Y110.973 E.0257
G1 X104.004 Y114.403 E.17626
G3 X103.345 Y114.393 I-.236 J-6.633 E.02399
G1 X99.869 Y110.918 E.17858
G3 X99.142 Y110.841 I.438 J-7.644 E.02658
G1 X102.684 Y114.384 E.18202
G1 X102.024 Y114.374 E.024
G1 X98.398 Y110.748 E.18632
G3 X97.652 Y110.652 I.627 J-7.861 E.02734
G1 X101.337 Y114.338 E.18937
G1 X100.642 Y114.293 E.02533
G1 X96.864 Y110.515 E.19412
G1 X96.076 Y110.377 E.02907
G1 X99.946 Y114.248 E.19888
G3 X99.224 Y114.176 I.359 J-7.272 E.02639
G1 X95.254 Y110.206 E.20402
G1 X94.415 Y110.018 E.03123
G1 X98.489 Y114.091 E.20933
G1 X97.754 Y114.007 E.02689
G1 X93.548 Y109.801 E.2161
G1 X92.651 Y109.555 E.03381
G1 X96.983 Y113.887 E.22261
G1 X96.203 Y113.757 E.02873
G1 X91.723 Y109.277 E.23024
G1 X90.756 Y108.961 E.03696
G1 X95.419 Y113.624 E.23962
G1 X94.588 Y113.443 E.03092
G1 X89.74 Y108.595 E.2491
G1 X88.69 Y108.195 E.04085
G1 X93.756 Y113.262 E.26036
G3 X92.891 Y113.047 I1.723 J-8.782 E.03243
G1 X87.545 Y107.701 E.27471
G3 X86.336 Y107.143 I5.231 J-12.919 E.04838
G1 X91.999 Y112.806 E.29098
G3 X91.089 Y112.547 I2.143 J-9.249 E.03439
G1 X85.034 Y106.491 E.31118
G1 X83.57 Y105.678 E.06085
G1 X90.126 Y112.234 E.33691
G3 X89.15 Y111.909 I2.768 J-9.934 E.03738
G1 X81.061 Y103.819 E.41569
; WIPE_START
G1 X82.475 Y105.234 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S6000
G1 X77.789 Y99.209 Z.6 F42000
G1 X75.646 Y96.453 Z.6
G1 Z.2
G1 E.8 F1800
G1 F5217.391
M204 S500
G1 X75.2 Y96.006 E.02294
G1 X74.841 Y96.298 E.0168
G1 X75.165 Y96.622 E.01663
G1 X74.829 Y96.937 E.01672
G1 X74.483 Y96.59 E.0178
G1 X74.124 Y96.882 E.0168
G1 X74.639 Y97.397 E.02645
; WIPE_START
G1 X74.124 Y96.882 E-.27665
G1 X74.483 Y96.59 E-.17571
G1 X74.829 Y96.937 E-.18618
G1 X75.062 Y96.718 E-.12145
; WIPE_END
G1 E-.04 F1800
M204 S6000
G1 X73.619 Y97.028 Z.6 F42000
G1 Z.2
G1 E.8 F1800
G1 F5217.391
M204 S500
G1 X74.157 Y97.566 E.02766
G1 X73.907 Y97.801 E.01249
G1 X76.001 Y99.931 E.10854
G2 X78.839 Y102.43 I27.555 J-28.424 E.13745
G1 X79.603 Y103.012 E.03489
G1 X88.1 Y111.509 E.43663
G3 X87.023 Y111.083 I3.729 J-10.997 E.04208
G1 X73.407 Y97.466 E.69972
M73 P53 R7
G1 X73.048 Y97.758 E.0168
G1 X85.864 Y110.574 E.65855
G3 X84.626 Y109.987 I5.256 J-12.684 E.04977
G1 X72.69 Y98.05 E.61341
G1 X72.331 Y98.342 E.0168
G1 X83.311 Y109.322 E.56423
G1 X81.819 Y108.481 E.06222
G1 X71.972 Y98.634 E.506
G1 X71.614 Y98.926 E.0168
G1 X80.101 Y107.413 E.43612
G1 X79.754 Y107.194 E.01491
G1 X77.985 Y105.948 E.07863
G1 X71.255 Y99.218 E.34582
G1 X71.004 Y99.423 E.01179
G1 X71.682 Y100.215 E.03791
G1 X73.116 Y101.729 E.07576
G1 X76.206 Y104.82 E.15881
; CHANGE_LAYER
; Z_HEIGHT: 0.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F5217.391
G1 X74.792 Y103.405 E-.76
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 2/27
; update layer progress
M73 L2
M991 S0 P1 ;notify layer change
; open powerlost recovery
M1003 S1
; OBJECT_ID: 15
M204 S10000
G17
G3 Z.6 I1.066 J.587 P1  F42000
G1 X80.724 Y92.624 Z.6
G1 Z.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F5895.652
M204 S6000
G1 X80.449 Y92.344 E.01261
G1 X82.057 Y90.836 E.07089
G1 X83.447 Y92.25 E.06374
G2 X103.062 Y100.388 I20.136 J-20.823 E.69918
G1 X103.4 Y100.398 E.01087
G1 X104.78 Y100.373 E.04437
G1 X106.758 Y100.242 E.06375
G1 X106.956 Y102.438 E.07089
G1 X104.873 Y102.576 E.06713
G3 X81.913 Y93.833 I-1.273 J-31.177 E.812
G1 X80.766 Y92.666 E.0526
M204 S250
G1 X81.01 Y92.356 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6364.704
M204 S5000
G1 X82.046 Y91.384 E.0423
G2 X89.648 Y97.268 I21.845 J-20.37 E.28758
G1 X89.951 Y97.437 E.01034
G2 X106.402 Y100.659 I13.673 J-26.206 E.50627
G1 X106.529 Y102.073 E.0423
G3 X95.071 Y101.007 I-2.893 J-31.025 E.34475
G1 X94.715 Y100.909 E.011
G3 X81.051 Y92.399 I9.051 J-29.757 E.485
; WIPE_START
M204 S6000
G1 X82.046 Y91.384 E-.54016
G1 X82.452 Y91.797 E-.21984
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X77.806 Y95.36 Z.8 F42000
G1 Z.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F5895.652
M204 S6000
G1 X77.531 Y95.08 E.01261
G1 X79.139 Y93.572 E.07089
G1 X80.663 Y95.122 E.06989
G2 X104.948 Y104.369 I22.939 J-23.729 E.85887
G1 X107.117 Y104.226 E.0699
G1 X107.315 Y106.422 E.07089
G1 X105.041 Y106.572 E.07327
G3 X79.129 Y96.705 I-1.436 J-35.187 E.91643
G1 X77.848 Y95.402 E.05874
M204 S250
G1 X78.092 Y95.091 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6364.704
M204 S5000
G1 X79.128 Y94.12 E.0423
G1 X80.39 Y95.403 E.05361
G2 X93.972 Y103.38 I23.344 J-24.198 E.47357
G2 X106.761 Y104.642 I9.668 J-32.527 E.38512
G1 X106.889 Y106.057 E.0423
G1 X105.025 Y106.18 E.05564
G3 X83.552 Y99.854 I-1.419 J-34.791 E.67883
G1 X83.209 Y99.618 E.01242
G1 X81.889 Y98.614 E.04938
G3 X78.133 Y95.135 I25.19 J-30.961 E.1526
; WIPE_START
M204 S6000
G1 X79.128 Y94.12 E-.53999
G1 X79.534 Y94.533 E-.22001
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X74.613 Y97.816 Z.8 F42000
G1 Z.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F5895.652
M204 S6000
G1 X75.245 Y97.223 E.02787
G1 X76.221 Y96.308 E.04302
G1 X77.879 Y97.994 E.07604
G2 X101.593 Y108.346 I25.749 J-26.646 E.84997
G1 X103.355 Y108.398 E.05667
G1 X105.117 Y108.366 E.05666
G1 X107.476 Y108.21 E.07604
G1 X107.674 Y110.405 E.07089
G1 X105.21 Y110.568 E.07942
G3 X76.345 Y99.577 I-1.6 J-39.196 E1.02086
G1 X74.655 Y97.859 E.07749
M204 S250
G1 X75.174 Y97.827 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6364.704
M204 S5000
G1 X75.513 Y97.509 E.01385
G1 X76.21 Y96.856 E.02845
G1 X77.606 Y98.276 E.05931
G2 X101.573 Y108.738 I26.022 J-26.929 E.7957
G1 X103.353 Y108.79 E.05305
G1 X105.134 Y108.758 E.05305
G1 X107.12 Y108.626 E.05931
G1 X107.248 Y110.041 E.0423
G1 X105.194 Y110.177 E.06133
G3 X76.618 Y99.295 I-1.584 J-38.803 E.93614
G1 X75.216 Y97.87 E.05954
; WIPE_START
M204 S6000
G1 X75.513 Y97.509 E-.17764
G1 X76.21 Y96.856 E-.36291
G1 X76.615 Y97.268 E-.21944
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X82.849 Y92.864 Z.8 F42000
G1 X103.991 Y77.927 Z.8
G1 Z.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F5895.652
M204 S6000
G1 X103.987 Y77.927 E.00015
G1 X109.868 Y114.427 E1.18883
G1 X108.321 Y114.637 E.05022
G1 X106.165 Y114.821 E.06958
G1 X104.002 Y114.896 E.06959
G1 X101.839 Y114.865 E.06956
G1 X99.679 Y114.725 E.0696
G1 X97.529 Y114.477 E.06958
G1 X95.395 Y114.123 E.06958
G1 X93.28 Y113.663 E.06959
G1 X91.191 Y113.098 E.06958
G1 X89.134 Y112.43 E.06957
G1 X87.111 Y111.66 E.06959
G1 X85.13 Y110.79 E.06958
G1 X83.194 Y109.823 E.06958
G1 X81.309 Y108.76 E.06958
G1 X79.48 Y107.604 E.06958
G1 X77.71 Y106.359 E.06958
G1 X76.005 Y105.027 E.06959
G1 X74.368 Y103.612 E.06958
G1 X72.804 Y102.117 E.06958
G1 X71.316 Y100.546 E.06958
G1 X70.3 Y99.36 E.05022
G1 X98.967 Y76.018 E1.18878
G3 X97.888 Y74.458 I7.542 J-6.373 E.06109
G3 X103.793 Y65.108 I5.685 J-2.95 E.42914
G3 X104.872 Y77.763 I-.241 J6.394 E.59591
G1 X104.05 Y77.916 E.02687
M204 S250
G1 X104.435 Y78.243 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6364.704
M204 S5000
G1 X110.319 Y114.761 E1.1018
G1 X108.364 Y115.027 E.05878
G1 X106.188 Y115.212 E.06503
M73 P54 R7
G1 X104.006 Y115.289 E.06505
G1 X101.823 Y115.256 E.06502
G1 X99.644 Y115.115 E.06505
G1 X97.475 Y114.866 E.06504
G1 X95.321 Y114.509 E.06503
G1 X93.187 Y114.044 E.06504
G1 X91.08 Y113.474 E.06504
G1 X89.003 Y112.8 E.06503
G1 X86.963 Y112.023 E.06504
G1 X84.963 Y111.145 E.06504
G1 X83.01 Y110.169 E.06503
G1 X81.108 Y109.097 E.06504
G1 X79.262 Y107.931 E.06504
G1 X77.477 Y106.674 E.06504
G1 X75.756 Y105.33 E.06504
G1 X74.104 Y103.902 E.06504
G1 X72.526 Y102.394 E.06504
G1 X71.024 Y100.808 E.06504
G1 X69.741 Y99.31 E.05878
G1 X98.424 Y75.955 E1.10178
G3 X103.809 Y64.716 I5.154 J-4.44 E.46924
G3 X104.494 Y78.235 I-.254 J6.79 E.60016
; WIPE_START
M204 S6000
G1 X104.809 Y80.21 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G17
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
G1 X0 Y90.0001 F18000 ; move to safe pos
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




G1 X105.959 Y77.252 F42000
G1 Z.4
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.42425
G1 F6293.761
M204 S6000
G1 X108.966 Y74.245 E.12807
G1 X108.993 Y74.196 E.00172
G2 X109.331 Y73.34 I-4.108 J-2.118 E.02775
G1 X105.389 Y77.283 E.16795
G3 X104.671 Y77.461 I-1.586 J-4.85 E.02229
G1 X109.725 Y72.408 E.21527
M204 S10000
G1 X99.143 Y75.978 F42000
G1 F6293.761
M204 S6000
G1 X107.873 Y67.248 E.37189
G2 X107.601 Y66.981 I-1.47 J1.226 E.01151
G1 X99.03 Y75.553 E.36514
G1 X98.795 Y75.248 E.01158
G1 X107.305 Y66.739 E.36249
G2 X106.994 Y66.51 I-1.338 J1.489 E.01163
G1 X98.567 Y74.937 E.35901
G3 X98.36 Y74.604 I2.108 J-1.539 E.01181
G1 X106.67 Y66.295 E.35399
G2 X106.32 Y66.105 I-1.39 J2.141 E.01199
G1 X98.164 Y74.261 E.34746
G1 X97.993 Y73.893 E.01223
G1 X105.952 Y65.934 E.33905
G2 X105.563 Y65.784 I-.968 J1.934 E.01259
G1 X97.839 Y73.507 E.32901
G3 X97.715 Y73.092 I2.695 J-1.032 E.01307
G1 X105.152 Y65.656 E.3168
G1 X104.719 Y65.549 E.01342
G1 X97.61 Y72.658 E.30287
G3 X97.541 Y72.188 I3.104 J-.692 E.01434
G1 X104.248 Y65.481 E.28569
G2 X103.748 Y65.441 I-.672 J5.29 E.0151
G1 X97.501 Y71.689 E.26615
G3 X97.517 Y71.133 I3.567 J-.174 E.01676
G1 X103.203 Y65.448 E.24221
G2 X102.597 Y65.514 I.324 J5.743 E.01837
G1 X97.583 Y70.528 E.21357
G3 X97.735 Y69.837 I4.022 J.52 E.02133
G1 X101.901 Y65.671 E.17748
G2 X101.048 Y65.985 I2.423 J7.903 E.02739
G1 X98.046 Y68.986 E.12786
G3 X99.335 Y67.159 I5.42 J2.453 E.06775
G1 X100.308 Y66.185 E.04147
; WIPE_START
G1 X99.335 Y67.159 E-.52312
G1 X98.987 Y67.52 E-.19037
G1 X98.912 Y67.616 E-.04651
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X94.243 Y73.654 Z.8 F42000
G1 X79.956 Y92.132 Z.8
G1 Z.4
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.575698
G1 F4504.694
M204 S6000
G1 X80.612 Y91.559 E.03669
; LINE_WIDTH: 0.526107
G1 F4967.025
G1 X81.268 Y90.985 E.03327
; LINE_WIDTH: 0.476516
G1 F5535.11
G1 X81.925 Y90.411 E.02986
M204 S10000
G1 X82.082 Y90.343 F42000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.42425
G1 F6293.761
M204 S6000
G1 X82.875 Y89.55 E.03378
G1 X85.778 Y87.187 E.11277
G1 X82.454 Y90.511 E.14161
G1 X82.552 Y90.622 E.00447
G1 X82.424 Y90.734 E.00511
G1 X82.595 Y90.908 E.00737
G1 X88.681 Y84.823 E.25925
G1 X91.584 Y82.459 E.11277
G1 X82.863 Y91.18 E.37152
G1 X83.13 Y91.452 E.01149
G1 X94.487 Y80.095 E.4838
G1 X97.39 Y77.732 E.11277
G1 X83.398 Y91.724 E.59607
G1 X83.665 Y91.996 E.01149
G1 X108.134 Y67.527 E1.04238
G1 X108.377 Y67.823 E.01154
G1 X83.945 Y92.256 E1.04082
G1 X84.225 Y92.515 E.0115
G1 X108.604 Y68.135 E1.03855
G3 X108.806 Y68.473 I-2.062 J1.464 E.01185
G1 X84.505 Y92.774 E1.03521
G2 X84.79 Y93.028 I2.803 J-2.857 E.01151
G1 X108.996 Y68.822 E1.03115
G1 X109.167 Y69.191 E.01223
G1 X85.083 Y93.274 E1.02593
G1 X85.377 Y93.52 E.01153
G1 X109.308 Y69.588 E1.01948
G3 X109.43 Y70.006 I-2.025 J.819 E.01312
G1 X85.67 Y93.766 E1.01219
G2 X85.974 Y94.002 I2.61 J-3.052 E.01158
G1 X109.531 Y70.444 E1.00353
G3 X109.591 Y70.924 I-3.041 J.622 E.01457
G1 X86.28 Y94.235 E.99302
G1 X86.586 Y94.468 E.01159
G1 X109.62 Y71.434 E.98124
G3 X109.6 Y71.993 I-2.897 J.177 E.01688
G1 X86.896 Y94.697 E.96719
G1 X87.215 Y94.917 E.01168
G1 X103.726 Y78.406 E.70337
G1 X103.801 Y78.87 E.01417
G1 X87.535 Y95.137 E.69294
G1 X87.854 Y95.357 E.01168
G1 X103.876 Y79.335 E.68252
G1 X103.951 Y79.799 E.01417
G1 X88.184 Y95.567 E.67168
G1 X88.517 Y95.773 E.0118
G1 X104.026 Y80.264 E.66068
G1 X104.101 Y80.728 E.01417
G1 X88.85 Y95.979 E.64969
G2 X89.186 Y96.182 I2.293 J-3.424 E.01184
G1 X104.175 Y81.193 E.63854
G1 X104.25 Y81.657 E.01417
G1 X89.533 Y96.375 E.62696
G1 X89.879 Y96.567 E.01195
M73 P55 R7
G1 X104.325 Y82.122 E.61538
G1 X104.4 Y82.586 E.01417
G1 X90.226 Y96.76 E.6038
G2 X90.584 Y96.941 I2.068 J-3.649 E.0121
G1 X104.475 Y83.05 E.59173
G1 X104.55 Y83.515 E.01417
G1 X90.945 Y97.119 E.57955
G1 X91.306 Y97.298 E.01213
G1 X104.625 Y83.979 E.56736
G1 X104.699 Y84.444 E.01417
G1 X91.673 Y97.47 E.55491
G1 X92.048 Y97.634 E.01234
G1 X104.774 Y84.908 E.54211
G1 X104.849 Y85.373 E.01417
G1 X92.424 Y97.798 E.52931
G2 X92.801 Y97.96 I1.891 J-3.872 E.01237
M73 P55 R6
G1 X104.924 Y85.837 E.51644
G1 X104.999 Y86.301 E.01417
G1 X93.191 Y98.109 E.50299
G1 X93.582 Y98.258 E.01259
G1 X105.074 Y86.766 E.48954
G1 X105.148 Y87.23 E.01417
G1 X93.972 Y98.406 E.47609
G2 X94.376 Y98.542 I1.618 J-4.151 E.01283
G1 X105.223 Y87.695 E.46208
G1 X105.298 Y88.159 E.01417
G1 X94.783 Y98.675 E.44795
G1 X95.189 Y98.808 E.01288
G1 X105.373 Y88.624 E.43383
G1 X105.448 Y89.088 E.01417
G1 X95.606 Y98.93 E.41925
G1 X96.029 Y99.046 E.01321
G1 X105.523 Y89.553 E.40442
G1 X105.597 Y90.017 E.01417
G1 X96.452 Y99.162 E.38959
G2 X96.884 Y99.269 I1.335 J-4.472 E.01342
G1 X105.672 Y90.481 E.37436
G1 X105.747 Y90.946 E.01417
G1 X97.325 Y99.368 E.35878
G1 X97.765 Y99.467 E.0136
G1 X105.822 Y91.41 E.3432
G1 X105.897 Y91.875 E.01417
G1 X98.216 Y99.556 E.32722
G1 X98.675 Y99.636 E.01404
G1 X105.972 Y92.339 E.31084
G1 X106.046 Y92.804 E.01417
G1 X99.134 Y99.716 E.29447
G2 X99.605 Y99.785 I.951 J-4.889 E.01434
G1 X106.121 Y93.268 E.2776
G1 X106.196 Y93.733 E.01417
G1 X100.084 Y99.845 E.26038
G1 X100.563 Y99.905 E.01454
G1 X106.271 Y94.197 E.24316
G1 X106.346 Y94.661 E.01417
G1 X101.058 Y99.949 E.22524
G1 X101.559 Y99.988 E.01512
G1 X106.421 Y95.126 E.20711
G1 X106.495 Y95.59 E.01417
G1 X102.06 Y100.025 E.18893
G1 X102.584 Y100.041 E.01579
G1 X106.57 Y96.055 E.1698
G1 X106.645 Y96.519 E.01417
G1 X103.108 Y100.056 E.15068
G2 X103.643 Y100.061 I.312 J-5.587 E.01612
G1 X106.72 Y96.984 E.13107
G1 X106.795 Y97.448 E.01417
G1 X104.192 Y100.051 E.11086
G1 X104.742 Y100.04 E.01655
G1 X106.87 Y97.913 E.09065
G1 X106.944 Y98.377 E.01417
G1 X105.318 Y100.004 E.06929
G1 X105.896 Y99.965 E.01743
G1 X107.019 Y98.841 E.04787
G1 X107.094 Y99.306 E.01417
G1 X106.291 Y100.109 E.03422
M204 S10000
G1 X107.14 Y100.013 F42000
; FEATURE: Gap infill
; LINE_WIDTH: 0.476529
G1 F5534.942
M204 S6000
G1 X107.248 Y100.878 E.02986
; LINE_WIDTH: 0.526122
G1 F4966.871
G1 X107.357 Y101.743 E.03327
; LINE_WIDTH: 0.575715
G1 F4504.554
G1 X107.465 Y102.608 E.03669
M204 S10000
G1 X108.366 Y109.785 F42000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.384095
G1 F7034.513
M204 S6000
G1 X108.41 Y110.135 E.00949
; LINE_WIDTH: 0.410765
G1 F6524.487
G1 X108.454 Y110.484 E.01023
M204 S10000
G1 X107.041 Y103.448 F42000
; LINE_WIDTH: 0.45224
G1 F5863.383
M204 S6000
G1 X107.236 Y103.43 E.00634
; WIPE_START
M73 P56 R6
G1 X107.041 Y103.448 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X99.414 Y103.723 Z.8 F42000
G1 X79.125 Y104.456 Z.8
G1 Z.4
G1 E.8 F1800
; LINE_WIDTH: 0.477728
G1 F5519.68
M204 S6000
G3 X73.395 Y99.323 I25.454 J-34.188 E.26459
G1 X73.065 Y99.592 E.01461
G2 X107.649 Y112.761 I30.503 J-28.109 E1.31752
G1 X107.582 Y112.341 E.01461
G3 X91.703 Y110.78 I-3.914 J-41.732 E.55138
G1 X89.918 Y110.198 E.06447
G3 X79.174 Y104.491 I13.636 J-38.644 E.41941
M204 S10000
G1 X79.373 Y104.131 F42000
; LINE_WIDTH: 0.41999
G1 F6364.866
M204 S6000
G3 X74.778 Y100.157 I24.248 J-32.673 E.18111
G1 X73.425 Y98.78 E.05751
G1 X72.474 Y99.554 E.0365
G1 X73.884 Y101.042 E.06105
G1 X75.393 Y102.485 E.06219
G1 X76.972 Y103.85 E.06218
G1 X78.618 Y105.135 E.06219
G1 X80.325 Y106.337 E.06218
G1 X82.091 Y107.452 E.0622
G1 X83.909 Y108.477 E.06218
G1 X85.777 Y109.411 E.06218
G1 X87.689 Y110.25 E.06221
G1 X89.64 Y110.993 E.06218
G1 X91.626 Y111.638 E.06218
G1 X93.641 Y112.183 E.0622
G1 X95.682 Y112.627 E.0622
G1 X97.741 Y112.969 E.06217
G1 X99.815 Y113.207 E.0622
G1 X101.899 Y113.342 E.0622
G1 X103.986 Y113.373 E.06218
G1 X106.073 Y113.3 E.06219
G1 X108.116 Y113.126 E.06105
G1 X107.921 Y111.916 E.0365
G1 X105.306 Y112.089 E.07805
G3 X79.42 Y104.167 I-1.752 J-40.527 E.82208
M204 S10000
G1 X79.601 Y103.831 F42000
G1 F6364.866
M204 S6000
G1 X78.439 Y102.947 E.04347
G3 X75.047 Y99.892 I25.624 J-31.866 E.13604
G1 X73.65 Y98.471 E.05938
G1 X73.522 Y98.214 E.00854
G1 X71.935 Y99.507 E.06097
G2 X75.139 Y102.764 I35.824 J-32.04 E.13615
G1 X76.733 Y104.142 E.06274
G1 X78.393 Y105.438 E.06276
G1 X80.116 Y106.65 E.06274
G1 X81.897 Y107.776 E.06276
G1 X83.732 Y108.81 E.06274
G1 X85.616 Y109.752 E.06274
G1 X87.546 Y110.599 E.06277
G1 X89.515 Y111.349 E.06274
G1 X91.518 Y111.999 E.06274
G1 X93.552 Y112.549 E.06276
G1 X95.611 Y112.997 E.06276
G1 X97.689 Y113.342 E.06273
G1 X99.782 Y113.583 E.06276
G1 X101.884 Y113.719 E.06276
G1 X103.99 Y113.75 E.06274
G1 X106.096 Y113.676 E.06275
G1 X108.195 Y113.497 E.06274
G1 X108.55 Y113.449 E.01067
G1 X108.224 Y111.428 E.06097
G1 X107.958 Y111.535 E.00854
G1 X105.281 Y111.712 E.07992
G3 X79.649 Y103.867 I-1.727 J-40.151 E.81403
M204 S10000
G1 X79.829 Y103.531 F42000
; LINE_WIDTH: 0.420083
G1 F6363.31
M204 S6000
G1 X78.672 Y102.65 E.04334
G3 X75.316 Y99.628 I25.377 J-31.553 E.1346
G1 X73.918 Y98.207 E.05939
G1 X73.762 Y97.891 E.0105
G1 X73.89 Y97.436 E.01408
G2 X71.397 Y99.458 I95.591 J120.372 E.09564
G1 X71.888 Y100.031 E.02247
G1 X73.349 Y101.574 E.06332
G1 X74.886 Y103.043 E.06333
G1 X76.493 Y104.433 E.06332
G1 X78.169 Y105.741 E.06333
G1 X79.907 Y106.964 E.06332
G1 X81.704 Y108.099 E.06334
G1 X83.555 Y109.143 E.06332
G1 X85.456 Y110.094 E.06332
G1 X87.403 Y110.948 E.06335
G1 X89.389 Y111.705 E.06332
G1 X91.411 Y112.361 E.06332
G1 X93.463 Y112.916 E.06333
G1 X95.54 Y113.368 E.06334
G1 X97.636 Y113.716 E.06331
G1 X99.748 Y113.958 E.06333
G1 X101.869 Y114.096 E.06333
G1 X103.994 Y114.127 E.06332
G1 X106.118 Y114.053 E.06333
G1 X108.236 Y113.872 E.06331
G1 X108.983 Y113.771 E.02247
G2 X108.461 Y110.544 I-473.982 J75.026 E.0974
G1 X108.26 Y111.027 E.01561
G1 X107.933 Y111.159 E.0105
G1 X105.256 Y111.336 E.07994
G3 X79.877 Y103.567 I-1.703 J-39.774 E.80618
; WIPE_START
G1 X80.188 Y103.803 E-.14849
G1 X81.514 Y104.715 E-.61152
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X82.156 Y101.072 Z.8 F42000
G1 Z.4
G1 E.8 F1800
; LINE_WIDTH: 0.41999
G1 F6364.866
M204 S6000
G2 X105.101 Y107.974 I21.406 J-29.572 E.72716
G1 X107.649 Y107.805 E.07607
; LINE_WIDTH: 0.444695
G1 F5973.493
G1 X107.773 Y107.881 E.00459
; LINE_WIDTH: 0.49668
G1 F5289.148
G1 X107.899 Y107.972 E.00558
; LINE_WIDTH: 0.532033
G1 F4906.847
G1 X107.976 Y108.692 E.02798
; LINE_WIDTH: 0.557318
G1 F4665.652
G1 X108.054 Y109.412 E.02942
; LINE_WIDTH: 0.544965
G1 F4780.448
G1 X108.041 Y109.547 E.00538
; LINE_WIDTH: 0.494975
G1 F5309.089
G1 X108.028 Y109.682 E.00484
; LINE_WIDTH: 0.420076
G1 F6363.425
G1 X108.015 Y109.817 E.00404
G1 X108.084 Y110.578 E.02276
G1 X108.017 Y110.739 E.00519
G1 X107.908 Y110.783 E.0035
G1 X105.225 Y110.96 E.08011
G3 X75.585 Y99.363 I-1.657 J-39.442 E.97601
G1 X74.187 Y97.942 E.05939
G1 X74.135 Y97.837 E.0035
G1 X74.193 Y97.672 E.00519
G1 X74.75 Y97.15 E.02276
; LINE_WIDTH: 0.444984
G1 F5969.209
G1 X74.83 Y97.041 E.00431
; LINE_WIDTH: 0.49497
G1 F5309.147
G1 X74.91 Y96.931 E.00484
; LINE_WIDTH: 0.54469
G1 F4783.068
G1 X74.99 Y96.822 E.00537
G1 X76.064 Y95.85 E.0574
; LINE_WIDTH: 0.494533
G1 F5314.29
G1 X76.195 Y95.857 E.00469
; LINE_WIDTH: 0.420404
G1 F6357.894
G1 X76.326 Y95.864 E.00392
G1 X76.385 Y95.915 E.00231
G1 X78.152 Y97.713 E.07517
G2 X82.108 Y101.036 I28.187 J-29.534 E.15416
M204 S10000
G1 X82.535 Y100.527 F42000
; LINE_WIDTH: 0.361013
G1 F7544.975
M204 S6000
G1 X81.183 Y99.498 E.04269
G3 X78.615 Y97.236 I22.5 J-28.136 E.08603
G1 X76.757 Y95.333 E.06681
G1 X76.789 Y95.045 E.00728
G1 X76.128 Y95.583 E.02142
G1 X76.516 Y95.559 E.00978
G3 X78.409 Y97.477 I-673.998 J666.724 E.06771
G2 X105.086 Y107.627 I25.157 J-25.986 E.73725
G3 X107.754 Y107.454 I5.914 J70.383 E.0672
G1 X108.028 Y107.731 E.00978
G1 X107.892 Y106.889 E.02142
G1 X107.725 Y107.125 E.00728
G1 X105.085 Y107.31 E.06648
G3 X82.584 Y100.561 I-1.471 J-35.981 E.60128
; WIPE_START
G1 X83.966 Y101.512 E-.63745
G1 X84.241 Y101.681 E-.12255
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X84.501 Y97.832 Z.8 F42000
G1 Z.4
G1 E.8 F1800
; LINE_WIDTH: 0.419784
G1 F6368.355
M204 S6000
G2 X104.932 Y103.978 I19.06 J-26.331 E.64712
G1 X107.29 Y103.822 E.07034
G1 X107.47 Y103.995 E.00744
; LINE_WIDTH: 0.402508
G1 F6674.315
G1 X107.61 Y105.293 E.0371
; LINE_WIDTH: 0.447682
G1 F5929.421
G1 X107.75 Y106.592 E.04176
G1 X107.601 Y106.788 E.00787
; LINE_WIDTH: 0.41999
G1 F6364.866
G1 X105.058 Y106.964 E.07594
G3 X78.853 Y96.983 I-1.453 J-35.579 E.85848
G1 X77.074 Y95.163 E.07581
; LINE_WIDTH: 0.432718
G1 F6157.043
G1 X77.083 Y95.041 E.00379
; LINE_WIDTH: 0.458173
G1 F5779.616
G1 X77.093 Y94.918 E.00403
; LINE_WIDTH: 0.448098
G1 F5923.33
G1 X78.062 Y94.041 E.0418
; LINE_WIDTH: 0.416716
G1 F6420.62
G1 X79.03 Y93.165 E.03856
G1 X79.279 Y93.156 E.00738
G1 X80.936 Y94.84 E.06977
G2 X84.453 Y97.796 I25.08 J-26.277 E.13574
M204 S10000
G1 X84.88 Y97.286 F42000
; LINE_WIDTH: 0.359829
G1 F7573.157
M204 S6000
G3 X80.205 Y93.15 I19.009 J-26.196 E.15652
G1 X80.152 Y93.171 E.00144
; LINE_WIDTH: 0.383273
G1 F7051.513
G1 X79.969 Y93.141 E.00497
; LINE_WIDTH: 0.413879
G1 F6469.725
G1 X79.787 Y93.11 E.00541
G1 X80.046 Y93.441 E.0123
; LINE_WIDTH: 0.359884
G1 F7571.84
G2 X106.527 Y103.524 I23.554 J-22.042 E.73452
; LINE_WIDTH: 0.381048
G1 F7097.915
G1 X106.784 Y103.486 E.00694
; LINE_WIDTH: 0.409984
G1 F6538.375
G1 X107.041 Y103.448 E.00753
G1 X106.628 Y103.253 E.01325
; LINE_WIDTH: 0.359853
G1 F7572.59
G1 X106.602 Y103.202 E.00144
G3 X86.143 Y98.156 I-2.983 J-31.906 E.53754
G1 X84.929 Y97.321 E.03689
M204 S10000
G1 X85.094 Y97.013 F42000
; LINE_WIDTH: 0.417535
G1 F6406.575
M204 S6000
G3 X80.291 Y92.742 I20.488 J-27.88 E.19047
G1 X80.135 Y92.825 E.00522
G1 X79.984 Y92.76 E.00486
G1 X79.585 Y92.305 E.01791
G2 X78.808 Y92.912 I9.699 J13.223 E.02918
; LINE_WIDTH: 0.402493
G1 F6674.593
G1 X77.81 Y93.754 E.0371
; LINE_WIDTH: 0.447193
G1 F5936.586
G3 X76.272 Y95.003 I-12.084 J-13.31 E.06331
; LINE_WIDTH: 0.444693
G1 F5973.53
G1 X76.024 Y95.236 E.01081
; LINE_WIDTH: 0.49632
G1 F5293.345
G3 X75.751 Y95.491 I-2.124 J-2.004 E.0134
; LINE_WIDTH: 0.532023
G1 F4906.947
G1 X75.197 Y95.958 E.02798
; LINE_WIDTH: 0.557308
G1 F4665.743
G1 X74.644 Y96.425 E.02942
; LINE_WIDTH: 0.544957
G1 F4780.527
G1 X74.525 Y96.49 E.00538
; LINE_WIDTH: 0.49497
G1 F5309.147
G1 X74.405 Y96.555 E.00484
; LINE_WIDTH: 0.420056
G1 F6363.767
G1 X74.286 Y96.619 E.00404
G1 X70.859 Y99.41 E.13166
G1 X71.607 Y100.283 E.03426
G1 X73.082 Y101.84 E.06388
G1 X74.632 Y103.322 E.06389
G1 X76.254 Y104.724 E.06388
G1 X77.944 Y106.044 E.06389
G1 X79.697 Y107.278 E.06387
G1 X81.511 Y108.423 E.06389
G1 X83.378 Y109.476 E.06387
G1 X85.296 Y110.435 E.06388
G1 X87.26 Y111.297 E.0639
G1 X89.264 Y112.06 E.06387
G1 X91.303 Y112.723 E.06387
G1 X93.373 Y113.282 E.06389
G1 X95.469 Y113.738 E.06389
G1 X97.584 Y114.089 E.06387
G1 X99.714 Y114.334 E.06389
G1 X101.854 Y114.473 E.06389
G1 X103.998 Y114.504 E.06387
G1 X106.141 Y114.429 E.06389
G1 X108.277 Y114.247 E.06387
G1 X109.417 Y114.093 E.03427
G1 X108.714 Y109.729 E.13166
; LINE_WIDTH: 0.444985
G1 F5969.185
G1 X108.668 Y109.602 E.00431
; LINE_WIDTH: 0.494975
G1 F5309.089
G1 X108.622 Y109.474 E.00484
; LINE_WIDTH: 0.5447
G1 F4782.975
G1 X108.576 Y109.347 E.00537
G1 X108.371 Y107.913 E.05741
; LINE_WIDTH: 0.49454
G1 F5314.203
G1 X108.339 Y107.557 E.01274
; LINE_WIDTH: 0.446086
G1 F5952.89
G2 X108.18 Y106.583 I-4.407 J.219 E.03151
; LINE_WIDTH: 0.472245
G1 F5590.171
G1 X108.174 Y106.538 E.00151
; LINE_WIDTH: 0.448103
G1 F5923.257
G1 X107.989 Y105.246 E.0418
; LINE_WIDTH: 0.418654
G1 F6387.511
G2 X107.627 Y102.983 I-50.199 J6.869 E.06802
G1 X107.026 Y103.058 E.01796
G1 X106.871 Y103.006 E.00487
G1 X106.809 Y102.84 E.00524
G1 X104.889 Y102.967 E.0571
G3 X85.144 Y97.047 I-1.327 J-31.464 E.62332
M204 S10000
G1 X79.539 Y92.855 F42000
; LINE_WIDTH: 0.45669
G1 F5800.324
M204 S6000
G1 X79.745 Y93.067 E.00969
M204 S10000
G1 X73.89 Y97.436 F42000
; LINE_WIDTH: 0.41621
G1 F6429.318
M204 S6000
G1 X74.177 Y97.184 E.01126
; LINE_WIDTH: 0.38591
G1 F6997.289
G1 X74.464 Y96.932 E.01034
; CHANGE_LAYER
; Z_HEIGHT: 0.6
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F6997.289
G1 X74.177 Y97.184 E-.76
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 3/27
; update layer progress
M73 L3
M991 S0 P2 ;notify layer change
; OBJECT_ID: 15
M204 S10000
G17
G3 Z.8 I.66 J1.022 P1  F42000
G1 X103.991 Y77.926 Z.8
G1 Z.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F5895.652
M204 S6000
G1 X103.987 Y77.927 E.00015
G1 X109.868 Y114.427 E1.18885
G1 X108.321 Y114.637 E.05022
G1 X106.165 Y114.821 E.06958
G1 X104.002 Y114.896 E.06959
G1 X101.839 Y114.865 E.06956
G1 X99.679 Y114.725 E.0696
G1 X97.529 Y114.477 E.06958
G1 X95.395 Y114.123 E.06958
G1 X93.28 Y113.663 E.06959
G1 X91.191 Y113.098 E.06958
G1 X89.134 Y112.43 E.06957
G1 X87.111 Y111.66 E.06959
G1 X85.13 Y110.79 E.06958
G1 X83.194 Y109.823 E.06958
G1 X81.309 Y108.76 E.06958
G1 X79.48 Y107.604 E.06958
G1 X77.71 Y106.359 E.06958
G1 X76.005 Y105.027 E.06959
G1 X74.368 Y103.612 E.06958
G1 X72.804 Y102.117 E.06959
G1 X71.316 Y100.546 E.06958
G1 X70.3 Y99.36 E.05022
G1 X98.967 Y76.018 E1.18875
G3 X97.881 Y74.445 I7.436 J-6.292 E.06156
G3 X103.78 Y65.107 I5.69 J-2.937 E.42828
G3 X104.859 Y77.765 I-.228 J6.394 E.59674
G1 X104.05 Y77.915 E.02645
M204 S250
M73 P57 R6
G1 X104.435 Y78.243 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6364.704
M204 S5000
G1 X110.319 Y114.761 E1.1018
G1 X108.364 Y115.027 E.05878
G1 X106.188 Y115.212 E.06503
G1 X104.006 Y115.289 E.06505
G1 X101.823 Y115.256 E.06502
G1 X99.644 Y115.115 E.06505
G1 X97.475 Y114.866 E.06504
G1 X95.321 Y114.509 E.06503
G1 X93.187 Y114.044 E.06504
G1 X91.08 Y113.474 E.06504
G1 X89.003 Y112.8 E.06503
G1 X86.963 Y112.023 E.06504
G1 X84.963 Y111.145 E.06504
G1 X83.01 Y110.169 E.06503
G1 X81.108 Y109.097 E.06504
G1 X79.262 Y107.931 E.06504
G1 X77.477 Y106.674 E.06504
G1 X75.756 Y105.33 E.06504
G1 X74.104 Y103.902 E.06504
G1 X72.526 Y102.394 E.06504
G1 X71.024 Y100.808 E.06504
G1 X69.741 Y99.31 E.05878
G1 X98.424 Y75.955 E1.10177
G3 X103.795 Y64.715 I5.155 J-4.44 E.46883
G3 X104.494 Y78.235 I-.24 J6.79 E.60056
; WIPE_START
M204 S6000
G1 X104.809 Y80.21 E-.76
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
G1 X0 Y90.0001 F18000 ; move to safe pos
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




G1 X108.871 Y68.245 F42000
G1 Z.6
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.42073
G1 F6352.399
M204 S6000
G2 X107.615 Y66.991 I-206.795 J205.878 E.05295
G2 X106.089 Y65.997 I-3.91 J4.334 E.05458
G1 X109.065 Y68.974 E.12562
G3 X109.38 Y69.823 I-4.244 J2.058 E.02709
G1 X105.229 Y65.672 E.17519
G2 X104.547 Y65.524 I-1.123 J3.532 E.02086
G1 X109.537 Y70.515 E.21061
G3 X109.606 Y71.118 I-2.98 J.645 E.01814
G1 X103.94 Y65.452 E.23914
G2 X103.399 Y65.444 I-.319 J3.616 E.01618
G1 X109.615 Y71.661 E.26239
G3 X109.581 Y72.162 I-2.517 J.081 E.015
G1 X102.894 Y65.475 E.28223
G2 X102.433 Y65.548 I.61 J5.356 E.01394
G1 X109.514 Y72.629 E.29888
G1 X109.417 Y73.066 E.01336
G1 X101.995 Y65.644 E.31325
G2 X101.588 Y65.771 I.643 J2.775 E.01274
G1 X109.288 Y73.471 E.325
G3 X109.141 Y73.858 I-2.01 J-.544 E.01238
G1 X101.199 Y65.917 E.33517
G2 X100.834 Y66.086 I5.704 J12.835 E.01202
G1 X108.976 Y74.228 E.34366
G3 X108.783 Y74.569 I-1.791 J-.789 E.01172
G1 X100.491 Y66.277 E.34998
G2 X100.161 Y66.481 I1.293 J2.459 E.01159
G1 X108.578 Y74.898 E.35525
G1 X108.357 Y75.212 E.01144
G1 X99.857 Y66.712 E.35875
G2 X99.559 Y66.948 I.967 J1.525 E.01137
G1 X108.113 Y75.502 E.36102
G1 X107.853 Y75.776 E.01128
G1 X99.286 Y67.209 E.36158
G2 X99.023 Y67.481 I1.685 J1.895 E.01129
G1 X107.576 Y76.034 E.36098
G1 X107.288 Y76.28 E.01131
G1 X98.781 Y67.773 E.35906
G1 X98.559 Y68.085 E.01143
G1 X106.976 Y76.502 E.35527
G3 X106.652 Y76.713 I-1.213 J-1.516 E.01155
G1 X98.347 Y68.408 E.35051
G2 X98.162 Y68.757 I2.249 J1.415 E.01181
G1 X106.308 Y76.902 E.34378
G3 X105.941 Y77.07 I-1.021 J-1.749 E.01205
G1 X97.987 Y69.116 E.33569
G2 X97.842 Y69.506 I2.542 J1.169 E.01241
G1 X105.558 Y77.222 E.32566
G1 X105.152 Y77.349 E.01272
G1 X97.71 Y69.908 E.31406
G2 X97.615 Y70.347 I2.89 J.862 E.0134
G1 X104.712 Y77.444 E.29955
G1 X104.266 Y77.532 E.01357
G1 X97.539 Y70.805 E.28392
G1 X97.504 Y71.304 E.01494
G1 X103.82 Y77.62 E.26657
G1 X103.607 Y77.663 E.00649
G1 X103.66 Y77.995 E.01005
G1 X97.508 Y71.843 E.25964
G2 X97.576 Y72.445 I4.344 J-.182 E.01809
G1 X103.763 Y78.632 E.26112
G1 X103.865 Y79.269 E.01925
G1 X97.726 Y73.129 E.25913
G2 X98.026 Y73.963 I4.995 J-1.324 E.02649
G1 X103.968 Y79.906 E.25081
G1 X104.071 Y80.543 E.01925
G1 X98.861 Y75.333 E.21989
G1 X99.428 Y76.072 E.02781
G1 X99.228 Y76.235 E.0077
G1 X104.173 Y81.18 E.2087
G1 X104.276 Y81.817 E.01925
G1 X98.934 Y76.475 E.22546
G1 X98.639 Y76.714 E.01133
G1 X104.379 Y82.454 E.24223
G1 X104.481 Y83.091 E.01925
G1 X98.345 Y76.954 E.25899
G1 X98.05 Y77.194 E.01133
G1 X104.584 Y83.727 E.27575
G1 X104.686 Y84.364 E.01925
G1 X97.756 Y77.434 E.29251
G1 X97.461 Y77.674 E.01133
G1 X104.789 Y85.001 E.30927
G1 X104.892 Y85.638 E.01925
G1 X97.167 Y77.913 E.32603
G1 X96.872 Y78.153 E.01133
G1 X104.994 Y86.275 E.3428
G1 X105.097 Y86.912 E.01925
G1 X96.578 Y78.393 E.35956
G1 X96.283 Y78.633 E.01133
G1 X105.2 Y87.549 E.37632
G1 X105.302 Y88.186 E.01925
G1 X95.989 Y78.873 E.39308
G1 X95.694 Y79.112 E.01133
G1 X105.405 Y88.823 E.40984
G1 X105.508 Y89.46 E.01925
G1 X95.4 Y79.352 E.4266
G1 X95.105 Y79.592 E.01133
G1 X105.61 Y90.097 E.44337
G1 X105.713 Y90.734 E.01925
G1 X94.811 Y79.832 E.46013
G1 X94.516 Y80.072 E.01133
G1 X105.815 Y91.371 E.47689
G1 X105.918 Y92.008 E.01925
G1 X94.222 Y80.311 E.49365
M73 P58 R6
G1 X93.927 Y80.551 E.01133
G1 X106.021 Y92.645 E.51041
G1 X106.123 Y93.282 E.01925
G1 X93.633 Y80.791 E.52718
G1 X93.338 Y81.031 E.01133
G1 X106.226 Y93.918 E.54394
G1 X106.329 Y94.555 E.01925
G1 X93.044 Y81.271 E.5607
G1 X92.749 Y81.51 E.01133
G1 X106.431 Y95.192 E.57746
G1 X106.534 Y95.829 E.01925
G1 X92.455 Y81.75 E.59422
G1 X92.16 Y81.99 E.01133
G1 X106.636 Y96.466 E.61098
G1 X106.739 Y97.103 E.01925
G1 X91.866 Y82.23 E.62775
G1 X91.571 Y82.47 E.01133
G1 X106.842 Y97.74 E.64451
G1 X106.944 Y98.377 E.01925
G1 X91.277 Y82.709 E.66127
G1 X90.982 Y82.949 E.01133
G1 X107.047 Y99.014 E.67803
G1 X107.139 Y99.588 E.01735
G1 X107.007 Y99.508 E.00461
G1 X90.688 Y83.189 E.68878
G1 X90.393 Y83.429 E.01133
G1 X106.254 Y99.29 E.66944
G1 X106.146 Y99.289 E.00324
G2 X105.745 Y99.315 I.328 J8.143 E.012
G1 X90.099 Y83.669 E.66036
G1 X89.804 Y83.908 E.01133
G1 X105.244 Y99.348 E.65164
G1 X104.742 Y99.381 E.01499
G1 X89.51 Y84.148 E.64292
G1 X89.215 Y84.388 E.01133
G1 X104.218 Y99.391 E.63321
G1 X103.693 Y99.4 E.01566
G1 X88.921 Y84.628 E.62349
G1 X88.626 Y84.868 E.01133
G1 X103.157 Y99.398 E.61328
G1 X102.606 Y99.382 E.01644
G1 X88.332 Y85.107 E.60248
G1 X88.037 Y85.347 E.01133
G1 X102.055 Y99.365 E.59163
G1 X101.476 Y99.32 E.01733
G1 X87.743 Y85.587 E.57962
G1 X87.448 Y85.827 E.01133
G1 X100.897 Y99.275 E.56761
G3 X100.294 Y99.207 I.413 J-6.334 E.01811
G1 X87.154 Y86.067 E.5546
G1 X86.859 Y86.306 E.01133
G1 X99.683 Y99.13 E.54124
G3 X99.051 Y99.033 I.705 J-6.662 E.01909
G1 X86.565 Y86.546 E.52701
G1 X86.27 Y86.786 E.01133
G1 X98.404 Y98.92 E.51212
G3 X97.734 Y98.784 I1.084 J-7.084 E.0204
G1 X85.976 Y87.026 E.49628
G1 X85.681 Y87.266 E.01133
G1 X97.045 Y98.63 E.47964
G3 X96.325 Y98.444 I1.585 J-7.625 E.02221
G1 X85.387 Y87.505 E.46167
G1 X85.092 Y87.745 E.01133
G1 X95.588 Y98.241 E.443
G3 X94.799 Y97.987 I2.275 J-8.399 E.02475
G1 X84.798 Y87.985 E.42213
G1 X84.503 Y88.225 E.01133
G1 X93.984 Y97.705 E.40013
G1 X93.121 Y97.377 E.02756
G1 X84.209 Y88.465 E.37614
G1 X83.914 Y88.704 E.01133
G1 X92.183 Y96.974 E.34901
G3 X91.171 Y96.496 I4.495 J-10.832 E.03341
G1 X83.62 Y88.944 E.31872
G1 X83.325 Y89.184 E.01133
G1 X90.048 Y95.907 E.28375
G3 X88.747 Y95.14 I7.377 J-14.006 E.04509
G1 X83.031 Y89.424 E.24127
G1 X82.736 Y89.664 E.01133
G1 X87.112 Y94.04 E.1847
G3 X83.112 Y90.499 I17.191 J-23.447 E.15965
G1 X82.857 Y90.319 E.00931
G1 X82.321 Y89.783 E.02263
; WIPE_START
G1 X82.857 Y90.319 E-.28818
G1 X83.112 Y90.499 E-.11858
G1 X83.766 Y91.16 E-.35325
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X90.748 Y94.243 Z1 F42000
G1 X107.653 Y101.708 Z1
G1 Z.6
G1 E.8 F1800
; FEATURE: Bridge
; LINE_WIDTH: 0.42146
G1 F3000
M204 S6000
G3 X107.38 Y102.423 I-8.203 J-2.728 E.02289
G1 X107.263 Y102.623 E.00693
G1 X107.151 Y102.746 E.00497
G1 X106.965 Y102.885 E.00693
G1 X106.76 Y102.99 E.00692
G1 X107.412 Y101.278 E.0548
G1 X107.291 Y100.53 E.02264
G1 X106.314 Y103.097 E.08212
G1 X105.899 Y103.124 E.01245
G1 X107.077 Y100.029 E.09903
M73 P59 R6
G1 X106.958 Y99.921 E.00482
G1 X106.758 Y99.804 E.00692
G1 X105.483 Y103.152 E.10712
G1 X105.067 Y103.179 E.01245
G1 X106.397 Y99.687 E.11175
G1 X106.187 Y99.665 E.00631
G1 X105.996 Y99.676 E.00572
G1 X104.656 Y103.195 E.11259
G1 X104.249 Y103.202 E.0122
G1 X105.581 Y99.703 E.11195
G1 X105.165 Y99.731 E.01245
G1 X103.841 Y103.21 E.11131
G1 X103.433 Y103.217 E.0122
G1 X104.75 Y99.758 E.11068
G1 X104.342 Y99.766 E.0122
G1 X103.031 Y103.208 E.11013
G1 X102.631 Y103.196 E.01198
G1 X103.934 Y99.773 E.10952
G1 X103.526 Y99.781 E.0122
G1 X102.23 Y103.184 E.1089
G1 X101.83 Y103.17 E.01196
G1 X103.123 Y99.775 E.10865
G1 X102.723 Y99.763 E.01198
G1 X101.437 Y103.14 E.10806
G1 X101.043 Y103.11 E.0118
G1 X102.322 Y99.751 E.10746
G3 X101.924 Y99.733 I-.012 J-4.176 E.01192
G1 X100.65 Y103.079 E.10706
G1 X100.258 Y103.044 E.01176
G1 X101.531 Y99.703 E.10691
G1 X101.137 Y99.672 E.0118
G1 X99.872 Y102.995 E.10633
G1 X99.485 Y102.947 E.01165
G1 X100.744 Y99.642 E.10575
G3 X100.356 Y99.595 I.294 J-4.052 E.01167
G1 X99.099 Y102.898 E.10569
G1 X98.715 Y102.843 E.0116
G1 X99.97 Y99.546 E.10548
G1 X99.583 Y99.498 E.01165
G1 X98.335 Y102.777 E.10491
G1 X97.955 Y102.71 E.01153
G1 X99.2 Y99.441 E.1046
G1 X98.82 Y99.375 E.01153
G1 X97.575 Y102.644 E.1046
G1 X97.391 Y102.612 E.0056
G1 X97.198 Y102.57 E.00589
G1 X98.44 Y99.309 E.10435
G1 X98.06 Y99.243 E.01153
G1 X96.825 Y102.486 E.10379
G1 X96.452 Y102.403 E.01144
G1 X97.687 Y99.16 E.10376
G1 X97.313 Y99.076 E.01144
G1 X96.079 Y102.319 E.10376
G1 X95.709 Y102.227 E.0114
G1 X96.94 Y98.993 E.10349
G3 X96.57 Y98.902 I.761 J-3.918 E.01141
G1 X95.342 Y102.126 E.10316
G1 X94.975 Y102.026 E.01137
G1 X96.203 Y98.801 E.10316
G1 X95.836 Y98.701 E.01137
G1 X94.609 Y101.925 E.10316
G1 X94.245 Y101.815 E.01135
G1 X95.47 Y98.6 E.10289
G3 X95.109 Y98.485 I1.027 J-3.843 E.01134
G1 X93.885 Y101.698 E.10281
G1 X93.525 Y101.58 E.01133
G1 X94.748 Y98.367 E.10281
G1 X94.388 Y98.249 E.01133
G1 X93.165 Y101.462 E.10281
G1 X92.808 Y101.336 E.01132
G1 X94.03 Y98.126 E.10269
G1 X93.676 Y97.992 E.01132
G1 X92.454 Y101.201 E.10269
G1 X92.1 Y101.066 E.01132
G1 X93.322 Y97.857 E.10269
G1 X92.968 Y97.722 E.01132
G1 X91.746 Y100.932 E.10269
G1 X91.595 Y100.874 E.00483
G1 X91.396 Y100.789 E.0065
G1 X92.619 Y97.575 E.10281
G1 X92.272 Y97.424 E.01133
G1 X91.048 Y100.637 E.10281
G1 X90.701 Y100.485 E.01133
G1 X91.925 Y97.272 E.10281
G3 X91.578 Y97.118 I1.438 J-3.695 E.01134
G1 X90.354 Y100.334 E.10289
G1 X90.01 Y100.174 E.01135
G1 X91.238 Y96.949 E.10316
G1 X90.897 Y96.781 E.01137
G1 X89.669 Y100.005 E.10316
G1 X89.328 Y99.836 E.01137
G1 X90.556 Y96.612 E.10316
G3 X90.219 Y96.433 I1.703 J-3.614 E.01141
G1 X88.987 Y99.668 E.10349
G1 X88.65 Y99.49 E.0114
G1 X89.885 Y96.247 E.10375
G1 X89.55 Y96.062 E.01144
G1 X88.315 Y99.304 E.10376
G1 X87.981 Y99.119 E.01144
G1 X89.216 Y95.875 E.10379
G1 X88.889 Y95.672 E.01153
G1 X87.647 Y98.933 E.10435
G1 X87.474 Y98.836 E.00592
G1 X87.316 Y98.737 E.00556
G1 X88.561 Y95.469 E.10459
G1 X88.233 Y95.265 E.01153
G1 X86.988 Y98.534 E.10459
G1 X86.661 Y98.331 E.01153
G1 X87.909 Y95.052 E.10492
G1 X87.588 Y94.831 E.01165
G1 X86.333 Y98.128 E.10548
G1 X86.01 Y97.914 E.0116
G1 X87.267 Y94.611 E.10569
G3 X86.947 Y94.388 I2.178 J-3.476 E.01167
G1 X85.689 Y97.693 E.10575
G1 X85.368 Y97.472 E.01165
G1 X86.633 Y94.149 E.10633
G1 X86.319 Y93.91 E.0118
G1 X85.047 Y97.251 E.10691
G1 X84.731 Y97.017 E.01176
G1 X86.005 Y93.671 E.10706
G3 X85.696 Y93.42 I2.472 J-3.357 E.01192
G1 X84.417 Y96.778 E.10746
G1 X84.103 Y96.539 E.0118
G1 X85.389 Y93.162 E.10806
G1 X85.082 Y92.904 E.01198
G1 X83.789 Y96.3 E.10865
G1 X83.481 Y96.044 E.01196
G1 X84.777 Y92.641 E.1089
G1 X84.477 Y92.364 E.0122
G1 X83.174 Y95.787 E.10952
G1 X82.867 Y95.529 E.01198
G1 X84.178 Y92.087 E.11013
G1 X83.878 Y91.81 E.0122
G1 X82.561 Y95.269 E.11067
G1 X82.261 Y94.992 E.0122
G1 X83.586 Y91.514 E.11131
G1 X83.294 Y91.217 E.01245
G1 X81.962 Y94.715 E.11195
G1 X81.662 Y94.439 E.0122
G1 X83.002 Y90.92 E.11259
G1 X82.867 Y90.785 E.00572
G1 X82.696 Y90.661 E.00631
G1 X81.366 Y94.154 E.11175
G1 X81.074 Y93.857 E.01245
G1 X82.348 Y90.509 E.10712
G1 X82.122 Y90.464 E.00692
G1 X81.96 Y90.465 E.00483
G1 X80.782 Y93.56 E.09902
G1 X80.49 Y93.263 E.01245
G1 X81.467 Y90.697 E.08209
G1 X80.88 Y91.175 E.02264
G1 X80.228 Y92.887 E.05476
G1 X80.144 Y92.672 E.0069
G1 X80.099 Y92.453 E.00667
G1 X80.096 Y92.287 E.00496
G1 X80.132 Y92.09 E.006
G3 X80.413 Y91.336 I5.451 J1.605 E.02407
M204 S10000
G1 X79.714 Y92.228 F42000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.46271
G1 F5717.144
M204 S6000
G1 X78.987 Y92.82 E.03107
G1 X79.304 Y92.811 E.01052
G1 X79.848 Y92.986 E.01894
G1 X79.708 Y92.511 E.01642
G1 X79.712 Y92.288 E.00739
M204 S10000
G1 X80.214 Y93.386 F42000
; LINE_WIDTH: 0.38292
G1 F7058.823
M204 S6000
G1 X80.226 Y93.399 E.00047
G2 X106.431 Y103.371 I23.365 J-21.984 E.77934
; WIPE_START
G1 X104.911 Y103.472 E-.57899
G1 X104.435 Y103.48 E-.18101
; WIPE_END
G1 E-.04 F1800
M204 S10000
G17
G3 Z1 I.399 J-1.15 P1  F42000
G1 X77.299 Y94.057 Z1
G1 Z.6
G1 E.8 F1800
G1 F7058.823
M204 S6000
G3 X78.191 Y93.28 I67.621 J76.688 E.03179
M204 S10000
G1 X76.82 Y94.646 F42000
; LINE_WIDTH: 0.55883
G1 F4651.974
M204 S6000
G1 X75.681 Y95.573 E.05985
; LINE_WIDTH: 0.541642
G1 F4812.304
G1 X75.54 Y95.666 E.00664
; LINE_WIDTH: 0.507265
G1 F5168.571
G1 X75.399 Y95.758 E.00619
; LINE_WIDTH: 0.472889
G1 F5581.807
G1 X75.258 Y95.851 E.00573
G1 X75.402 Y95.762 E.00573
; LINE_WIDTH: 0.507265
G1 F5168.571
G1 X75.545 Y95.673 E.00619
; LINE_WIDTH: 0.557586
G1 F4663.223
G1 X75.688 Y95.584 E.00686
G1 X76.232 Y95.486 E.02249
G3 X76.854 Y95.644 I-.232 J2.218 E.02617
G1 X76.742 Y95.247 E.01676
G1 X76.761 Y94.815 E.01761
G1 X76.8 Y94.703 E.00483
M204 S10000
G1 X75.258 Y95.851 F42000
; LINE_WIDTH: 0.47961
G1 F5495.889
M204 S6000
G1 X74.54 Y96.467 E.03266
; LINE_WIDTH: 0.52274
G1 F5001.876
G1 X74.354 Y96.64 E.00961
; LINE_WIDTH: 0.56118
G1 F4630.88
G1 X74.169 Y96.814 E.01038
M204 S10000
G1 X79.697 Y103.709 F42000
; LINE_WIDTH: 0.41999
G1 F6364.866
M204 S6000
G1 X78.555 Y102.842 E.04271
G1 X77.09 Y101.614 E.05695
G1 X75.679 Y100.313 E.05716
G1 X74.323 Y98.936 E.05755
G1 X74.195 Y98.773 E.0062
G1 X73.96 Y98.286 E.01608
G1 X73.883 Y97.857 E.01298
G1 X73.944 Y97.428 E.01292
; LINE_WIDTH: 0.441515
G1 F6021.15
G1 X73.995 Y97.261 E.0055
; LINE_WIDTH: 0.484565
G1 F5434.229
G1 X74.047 Y97.094 E.00609
; LINE_WIDTH: 0.527615
G1 F4951.567
G1 X74.098 Y96.927 E.00668
; LINE_WIDTH: 0.56549
G1 F4592.686
G1 X74.125 Y96.855 E.00319
; LINE_WIDTH: 0.561609
G1 F4627.052
G1 X73.996 Y96.934 E.0062
; LINE_WIDTH: 0.521147
G1 F5018.545
G1 X73.867 Y97.013 E.00571
; LINE_WIDTH: 0.480684
G1 F5482.409
G1 X73.738 Y97.092 E.00523
; LINE_WIDTH: 0.420051
G1 F6363.847
G1 X73.609 Y97.171 E.00451
G1 X70.859 Y99.41 E.10566
G1 X71.607 Y100.284 E.03426
G1 X73.081 Y101.84 E.06386
G1 X74.632 Y103.322 E.0639
G1 X76.254 Y104.724 E.06387
G1 X77.944 Y106.044 E.06389
G1 X79.697 Y107.278 E.06387
G1 X81.511 Y108.423 E.06389
G1 X83.378 Y109.476 E.06387
G1 X85.296 Y110.435 E.06388
G1 X87.26 Y111.297 E.0639
G1 X89.264 Y112.06 E.06387
G1 X91.303 Y112.723 E.06387
G1 X93.373 Y113.282 E.06389
G1 X95.469 Y113.738 E.06389
G1 X97.584 Y114.089 E.06386
G1 X99.714 Y114.334 E.06389
G1 X101.854 Y114.473 E.06389
G1 X103.998 Y114.504 E.06387
G1 X106.141 Y114.429 E.06389
G1 X108.277 Y114.247 E.06387
G1 X109.417 Y114.093 E.03427
G1 X108.793 Y110.222 E.11679
; LINE_WIDTH: 0.438279
G1 F6070.443
G1 X108.75 Y110.069 E.00497
; LINE_WIDTH: 0.474855
G1 F5556.392
G1 X108.707 Y109.916 E.00543
; LINE_WIDTH: 0.511432
G1 F5122.604
G1 X108.664 Y109.763 E.00589
G1 X108.629 Y109.907 E.00551
; LINE_WIDTH: 0.474855
G1 F5556.392
G1 X108.595 Y110.052 E.00508
; LINE_WIDTH: 0.420077
G1 F6363.397
G1 X108.561 Y110.197 E.00443
G1 X108.369 Y110.679 E.01547
G1 X108.066 Y111.039 E.01402
G1 X107.601 Y111.315 E.01612
G1 X107.199 Y111.429 E.01243
G3 X79.745 Y103.745 I-3.599 J-40.031 E.86827
M204 S10000
G1 X79.469 Y104.009 F42000
; LINE_WIDTH: 0.41999
G1 F6364.866
M204 S6000
G1 X78.323 Y103.139 E.04286
G3 X74.047 Y99.193 I28.729 J-35.426 E.17343
G1 X73.857 Y98.94 E.00942
G1 X73.591 Y98.361 E.01898
G1 X73.509 Y97.812 E.01654
G1 X73.518 Y97.731 E.00243
G1 X71.397 Y99.458 E.08149
G1 X71.888 Y100.031 E.02246
G1 X73.349 Y101.574 E.06329
G1 X74.886 Y103.043 E.06333
G1 X76.493 Y104.433 E.0633
M73 P60 R6
G1 X78.169 Y105.741 E.06332
G1 X79.907 Y106.964 E.0633
G1 X81.704 Y108.099 E.06332
G1 X83.555 Y109.143 E.0633
G1 X85.456 Y110.094 E.0633
G1 X87.403 Y110.948 E.06333
G1 X89.389 Y111.705 E.0633
G1 X91.411 Y112.361 E.0633
G1 X93.463 Y112.916 E.06332
G1 X95.54 Y113.368 E.06332
G1 X97.636 Y113.716 E.06329
G1 X99.748 Y113.958 E.06332
G1 X101.869 Y114.096 E.06332
G1 X103.994 Y114.127 E.0633
G1 X106.119 Y114.053 E.06331
G1 X108.236 Y113.872 E.0633
G1 X108.983 Y113.771 E.02247
G1 X108.548 Y111.068 E.08155
G1 X108.262 Y111.361 E.0122
G1 X107.707 Y111.677 E.01901
G1 X107.225 Y111.805 E.01487
G3 X79.517 Y104.045 I-3.653 J-40.305 E.87623
M204 S10000
G1 X79.241 Y104.309 F42000
G1 F6364.866
M204 S6000
G3 X73.786 Y99.465 I24.73 J-33.344 E.21757
G1 X73.519 Y99.108 E.01329
G1 X73.227 Y98.454 E.02131
G1 X71.935 Y99.507 E.04965
G2 X87.546 Y110.599 I31.805 J-28.229 E.57536
G1 X89.515 Y111.349 E.06274
G1 X91.518 Y111.999 E.06274
G1 X93.552 Y112.549 E.06276
G1 X95.611 Y112.997 E.06276
G1 X97.689 Y113.342 E.06273
G1 X99.782 Y113.583 E.06276
G1 X101.884 Y113.719 E.06276
G1 X103.99 Y113.75 E.06274
G1 X106.096 Y113.676 E.06275
G1 X108.195 Y113.497 E.06274
G1 X108.55 Y113.449 E.01067
G1 X108.282 Y111.79 E.05005
G1 X107.814 Y112.038 E.01579
G1 X107.267 Y112.18 E.01683
G3 X79.289 Y104.346 I-3.667 J-40.78 E.88467
M204 S10000
G1 X78.97 Y104.665 F42000
; LINE_WIDTH: 0.555746
G1 F4679.957
M204 S6000
G3 X73.471 Y99.776 I24.965 J-33.613 E.29849
G1 X73.191 Y99.443 E.0176
G1 X73.051 Y99.18 E.01207
G1 X72.584 Y99.561 E.02441
G2 X108.027 Y113.056 I30.945 J-27.982 E1.59485
G1 X107.933 Y112.476 E.02379
G1 X107.304 Y112.62 E.02614
G3 X79.018 Y104.701 I-3.738 J-41.123 E1.21653
; WIPE_START
G1 X79.404 Y104.987 E-.18262
G1 X80.657 Y105.847 E-.57738
; WIPE_END
G1 E-.04 F1800
M204 S10000
G17
G3 Z1 I.116 J1.211 P1  F42000
G1 X106.979 Y103.32 Z1
G1 Z.6
G1 E.8 F1800
; LINE_WIDTH: 0.46166
G1 F5731.48
M204 S6000
G1 X107.472 Y103.532 E.01776
G1 X107.729 Y103.747 E.01108
G1 X107.583 Y102.84 E.0304
G1 X107.333 Y103.104 E.01203
G1 X107.03 Y103.289 E.01175
M204 S10000
G1 X107.937 Y104.289 F42000
; LINE_WIDTH: 0.38292
G1 F7058.823
M204 S6000
G1 X108.024 Y104.662 E.01027
G1 X108.157 Y105.706 E.02827
M204 S10000
G1 X108.135 Y106.568 F42000
; LINE_WIDTH: 0.552231
G1 F4712.25
M204 S6000
G1 X108.032 Y106.792 E.00991
G1 X107.743 Y107.114 E.01741
G1 X107.445 Y107.296 E.01402
G1 X107.862 Y107.478 E.01834
G1 X108.16 Y107.74 E.01593
G1 X108.413 Y108.175 E.02025
G3 X108.144 Y106.628 I20.262 J-4.315 E.0632
M204 S10000
G1 X106.851 Y107.35 F42000
; LINE_WIDTH: 0.38292
G1 F7058.823
M204 S6000
G1 X106.834 Y107.352 E.00045
G3 X77.338 Y96.165 I-3.236 J-35.947 E.87684
; WIPE_START
G1 X78.527 Y97.37 E-.64345
G1 X78.752 Y97.578 E-.11655
; WIPE_END
G1 E-.04 F1800
M204 S10000
G17
G3 Z1 I-.459 J1.127 P1  F42000
G1 X108.664 Y109.763 Z1
G1 Z.6
G1 E.8 F1800
; LINE_WIDTH: 0.52613
G1 F4966.785
M204 S6000
G1 X108.66 Y109.718 E.00171
; LINE_WIDTH: 0.50408
G1 F5204.268
G1 X108.592 Y109.175 E.01993
; LINE_WIDTH: 0.470826
G1 F5608.713
G2 X108.443 Y108.286 I-4.485 J.293 E.03053
M204 S10000
G1 X108.392 Y109.62 F42000
; FEATURE: Bridge
; LINE_WIDTH: 0.42355
G1 F3000
M204 S6000
G3 X108.098 Y110.39 I-8.739 J-2.89 E.02479
G1 X107.981 Y110.59 E.00697
G1 X107.87 Y110.714 E.005
G1 X107.684 Y110.853 E.00697
G1 X107.474 Y110.96 E.00708
G1 X108.176 Y109.117 E.05928
G1 X108.135 Y108.684 E.0131
G1 X108.045 Y108.392 E.00919
G1 X107.027 Y111.065 E.086
G1 X106.609 Y111.092 E.01259
G1 X107.79 Y107.991 E.09978
G1 X107.637 Y107.861 E.00605
G1 X107.468 Y107.768 E.0058
G1 X106.192 Y111.12 E.10786
G1 X105.774 Y111.148 E.01259
G1 X107.105 Y107.652 E.11247
G1 X106.906 Y107.633 E.00601
G1 X106.701 Y107.644 E.00619
G1 X105.356 Y111.175 E.1136
G1 X104.944 Y111.189 E.0124
G1 X106.283 Y107.672 E.11314
G1 X105.865 Y107.7 E.01259
G1 X104.533 Y111.196 E.11249
G1 X104.123 Y111.204 E.01233
G1 X105.447 Y107.727 E.11184
G3 X105.03 Y107.752 I-.465 J-4.332 E.01255
G1 X103.713 Y111.211 E.11129
G1 X103.304 Y111.217 E.01231
G1 X104.62 Y107.76 E.11124
G1 X104.21 Y107.767 E.01233
G1 X102.901 Y111.205 E.11061
G1 X102.498 Y111.193 E.01212
G1 X103.8 Y107.775 E.10999
G1 X103.39 Y107.782 E.01233
G1 X102.095 Y111.181 E.10937
G1 X101.693 Y111.17 E.01212
G1 X102.986 Y107.772 E.10932
G1 X102.584 Y107.76 E.01212
G1 X101.293 Y111.151 E.10909
G1 X100.897 Y111.12 E.01193
G1 X102.181 Y107.748 E.10849
G1 X101.778 Y107.736 E.01212
G1 X100.501 Y111.089 E.10789
G1 X100.106 Y111.059 E.01193
G1 X101.38 Y107.712 E.10766
G1 X100.984 Y107.682 E.01193
G1 X99.71 Y111.028 E.10766
G1 X99.319 Y110.986 E.01184
G1 X100.589 Y107.651 E.1073
G1 X100.193 Y107.621 E.01193
G1 X98.93 Y110.938 E.10672
G1 X98.541 Y110.889 E.01178
G1 X99.799 Y107.585 E.10628
G1 X99.41 Y107.537 E.01178
G1 X98.152 Y110.84 E.10628
G1 X97.764 Y110.791 E.01178
G1 X99.022 Y107.488 E.10628
G1 X98.633 Y107.439 E.01178
G1 X97.38 Y110.729 E.10585
G1 X96.998 Y110.662 E.01166
G1 X98.244 Y107.39 E.10528
G3 X97.861 Y107.326 I.478 J-4.056 E.01168
G1 X96.616 Y110.596 E.10518
G1 X96.234 Y110.529 E.01166
G1 X97.479 Y107.26 E.10518
G1 X97.097 Y107.193 E.01166
G1 X95.853 Y110.462 E.10518
G1 X95.476 Y110.38 E.01157
G1 X96.715 Y107.126 E.10469
G3 X96.336 Y107.053 I.574 J-4.006 E.01162
G1 X95.101 Y110.296 E.10434
G1 X94.726 Y110.212 E.01156
G1 X95.961 Y106.969 E.10434
G1 X95.585 Y106.885 E.01156
G1 X94.351 Y110.128 E.10434
G1 X93.975 Y110.044 E.01156
G1 X95.21 Y106.801 E.10433
G1 X94.835 Y106.717 E.01156
G1 X93.606 Y109.944 E.10382
G1 X93.238 Y109.842 E.0115
G1 X94.465 Y106.618 E.10374
G1 X94.097 Y106.517 E.0115
G1 X92.869 Y109.741 E.10374
G1 X92.5 Y109.64 E.0115
G1 X93.728 Y106.415 E.10374
G1 X93.359 Y106.314 E.0115
G1 X92.131 Y109.538 E.10373
G1 X91.769 Y109.42 E.01146
G1 X92.993 Y106.207 E.10338
G1 X92.63 Y106.089 E.01146
G1 X91.407 Y109.302 E.10338
G1 X91.045 Y109.183 E.01146
G1 X92.268 Y105.97 E.10338
G1 X91.906 Y105.852 E.01146
G1 X90.682 Y109.065 E.10338
G1 X90.32 Y108.946 E.01146
G1 X91.544 Y105.733 E.10337
G3 X91.187 Y105.602 I1.198 J-3.802 E.01145
G1 X89.965 Y108.811 E.10326
G1 X89.609 Y108.676 E.01144
G1 X90.831 Y105.466 E.10326
G1 X90.475 Y105.331 E.01144
G1 X89.253 Y108.54 E.10326
G1 X88.897 Y108.405 E.01144
G1 X90.12 Y105.195 E.10326
G3 X89.765 Y105.056 I1.281 J-3.779 E.01145
G1 X88.542 Y108.269 E.10337
G1 X88.192 Y108.117 E.01146
G1 X89.416 Y104.904 E.10338
G1 X89.067 Y104.751 E.01146
G1 X87.843 Y107.964 E.10338
G1 X87.494 Y107.812 E.01146
G1 X88.718 Y104.599 E.10338
G1 X88.368 Y104.446 E.01146
G1 X87.145 Y107.659 E.10338
G1 X86.796 Y107.506 E.01146
G1 X88.024 Y104.282 E.10373
G1 X87.681 Y104.113 E.0115
G1 X86.453 Y107.337 E.10374
G1 X86.11 Y107.167 E.0115
G1 X87.338 Y103.943 E.10374
G1 X86.995 Y103.774 E.0115
G1 X85.768 Y106.998 E.10374
G1 X85.425 Y106.828 E.0115
G1 X86.654 Y103.601 E.10382
G1 X86.317 Y103.415 E.01156
G1 X85.083 Y106.658 E.10433
G1 X84.746 Y106.471 E.01156
G1 X85.981 Y103.228 E.10433
G1 X85.645 Y103.041 E.01156
G1 X84.41 Y106.284 E.10434
G1 X84.074 Y106.097 E.01156
G1 X85.309 Y102.854 E.10434
G3 X84.977 Y102.656 I1.905 J-3.572 E.01162
G1 X83.738 Y105.911 E.10469
G1 X83.403 Y105.721 E.01157
G1 X84.647 Y102.452 E.10518
G1 X84.318 Y102.248 E.01166
G1 X83.073 Y105.517 E.10518
G1 X82.744 Y105.313 E.01166
G1 X83.988 Y102.044 E.10518
G3 X83.66 Y101.836 I1.995 J-3.524 E.01168
G1 X82.414 Y105.109 E.10527
G1 X82.085 Y104.904 E.01166
G1 X83.337 Y101.614 E.10585
G1 X83.015 Y101.392 E.01178
G1 X81.757 Y104.696 E.10628
G1 X81.434 Y104.474 E.01178
G1 X82.692 Y101.17 E.10628
G1 X82.369 Y100.948 E.01178
G1 X81.111 Y104.252 E.10628
M73 P61 R6
G1 X80.788 Y104.03 E.01178
G1 X82.052 Y100.713 E.10672
G1 X81.736 Y100.472 E.01193
G1 X80.466 Y103.807 E.1073
G1 X80.146 Y103.578 E.01184
G1 X81.42 Y100.232 E.10766
G1 X81.104 Y99.992 E.01193
G1 X79.83 Y103.338 E.10766
G1 X79.514 Y103.098 E.01193
G1 X80.791 Y99.744 E.10788
G1 X80.482 Y99.485 E.01212
G1 X79.198 Y102.857 E.10849
G1 X78.883 Y102.617 E.01193
G1 X80.174 Y99.226 E.10909
G1 X79.865 Y98.967 E.01212
G1 X78.571 Y102.365 E.10932
G1 X78.263 Y102.106 E.01212
G1 X79.557 Y98.707 E.10937
G1 X79.256 Y98.428 E.01233
G1 X77.954 Y101.847 E.10999
G1 X77.645 Y101.588 E.01212
G1 X78.954 Y98.15 E.11062
G1 X78.653 Y97.871 E.01233
G1 X77.337 Y101.329 E.11124
G1 X77.035 Y101.052 E.01231
G1 X78.352 Y97.593 E.11129
G3 X78.057 Y97.297 I2.944 J-3.231 E.01256
G1 X76.733 Y100.774 E.11184
G1 X76.432 Y100.495 E.01233
G1 X77.764 Y96.999 E.11249
G1 X77.47 Y96.7 E.01259
G1 X76.131 Y100.217 E.11314
G1 X75.832 Y99.933 E.0124
G1 X77.176 Y96.402 E.1136
G1 X77.03 Y96.256 E.0062
G1 X76.869 Y96.139 E.00599
G1 X75.538 Y99.634 E.11246
G1 X75.245 Y99.336 E.01259
G1 X76.521 Y95.983 E.10786
G1 X76.334 Y95.941 E.00578
G1 X76.132 Y95.936 E.00607
G1 X74.951 Y99.037 E.09977
G1 X74.657 Y98.739 E.01259
G1 X75.675 Y96.066 E.08599
G1 X75.414 Y96.224 E.00918
G1 X75.095 Y96.521 E.01311
G1 X74.393 Y98.363 E.05926
G1 X74.308 Y98.143 E.00709
G1 X74.263 Y97.925 E.00669
G1 X74.261 Y97.75 E.00526
G1 X74.304 Y97.531 E.0067
G3 X74.599 Y96.753 I6.656 J2.079 E.02504
M204 S10000
G1 X77.516 Y94.018 F42000
; LINE_WIDTH: 0.42261
G1 F3000
M204 S6000
G2 X77.222 Y94.796 I6.889 J3.052 E.02496
G1 X77.179 Y95.014 E.00667
G1 X77.181 Y95.189 E.00525
G1 X77.226 Y95.408 E.0067
G1 X77.311 Y95.625 E.00698
G1 X78.01 Y93.787 E.05898
G1 X78.332 Y93.488 E.01318
G1 X78.59 Y93.331 E.00905
G1 X77.574 Y96.001 E.08568
G1 X77.867 Y96.299 E.01253
G1 X79.046 Y93.2 E.09943
G1 X79.252 Y93.205 E.00616
G1 X79.435 Y93.246 E.00564
G1 X78.159 Y96.597 E.10753
G1 X78.452 Y96.894 E.01253
G1 X79.783 Y93.4 E.11214
G1 X79.949 Y93.52 E.00615
G1 X80.09 Y93.661 E.00598
G1 X78.746 Y97.189 E.11322
G1 X79.047 Y97.467 E.01227
G1 X80.383 Y93.959 E.11258
G1 X80.675 Y94.257 E.01253
G1 X79.347 Y97.745 E.11193
G1 X79.648 Y98.022 E.01227
G1 X80.968 Y94.555 E.11129
G2 X81.266 Y94.841 I3.142 J-2.967 E.01238
G1 X79.949 Y98.3 E.11101
G1 X80.256 Y98.559 E.01206
G1 X81.566 Y95.118 E.11041
G1 X81.867 Y95.396 E.01227
G1 X80.564 Y98.817 E.10979
G1 X80.872 Y99.075 E.01206
G1 X82.167 Y95.674 E.10917
G2 X82.474 Y95.936 I2.891 J-3.071 E.0121
G1 X81.18 Y99.334 E.10905
G1 X81.493 Y99.578 E.01192
G1 X82.782 Y96.194 E.10861
G1 X83.09 Y96.453 E.01206
G1 X81.808 Y99.818 E.10801
G1 X82.123 Y100.058 E.01187
G1 X83.397 Y96.711 E.10741
G2 X83.712 Y96.951 I2.661 J-3.162 E.01188
G1 X82.438 Y100.298 E.10739
G1 X82.756 Y100.529 E.0118
G1 X84.027 Y97.191 E.10714
G1 X84.342 Y97.431 E.01187
G1 X83.078 Y100.751 E.10655
G1 X83.4 Y100.972 E.01172
G1 X84.658 Y97.669 E.10602
G1 X84.98 Y97.89 E.01172
G1 X83.722 Y101.194 E.10602
G1 X84.044 Y101.414 E.01171
G1 X85.302 Y98.112 E.10598
G1 X85.624 Y98.333 E.01172
G1 X84.373 Y101.618 E.10541
G1 X84.702 Y101.822 E.0116
G1 X85.947 Y98.553 E.10492
G1 X86.275 Y98.756 E.0116
G1 X85.03 Y102.026 E.10492
G1 X85.359 Y102.229 E.0116
G1 X86.604 Y98.96 E.10492
G1 X86.933 Y99.164 E.0116
G1 X85.692 Y102.422 E.10456
G1 X86.027 Y102.608 E.01151
G1 X87.262 Y99.365 E.10408
G1 X87.598 Y99.551 E.01151
G1 X86.363 Y102.794 E.10408
G1 X86.698 Y102.981 E.01151
G1 X87.933 Y99.738 E.10408
G1 X88.268 Y99.924 E.01151
G1 X87.035 Y103.163 E.10396
G1 X87.377 Y103.333 E.01144
G1 X88.604 Y100.108 E.10348
G1 X88.946 Y100.277 E.01144
G1 X87.719 Y103.502 E.10348
G1 X88.06 Y103.671 E.01144
G1 X89.288 Y100.446 E.10348
G1 X89.63 Y100.616 E.01144
G1 X88.402 Y103.84 E.10348
G1 X88.507 Y103.891 E.00349
G1 X88.749 Y103.997 E.00792
G1 X89.973 Y100.783 E.10313
G1 X90.321 Y100.935 E.0114
G1 X89.097 Y104.149 E.10313
G1 X89.446 Y104.301 E.0114
G1 X90.669 Y101.087 E.10313
G1 X91.018 Y101.239 E.0114
G1 X89.794 Y104.453 E.10313
G1 X90.144 Y104.601 E.0114
G1 X91.366 Y101.391 E.10301
G1 X91.721 Y101.526 E.01139
G1 X90.499 Y104.736 E.10301
G1 X90.854 Y104.871 E.01139
G1 X92.076 Y101.661 E.10301
G1 X92.431 Y101.796 E.01139
G1 X91.209 Y105.006 E.10301
G1 X91.563 Y105.141 E.01139
G1 X92.786 Y101.931 E.10301
G2 X93.147 Y102.05 I1.431 J-3.745 E.0114
M73 P61 R5
G1 X91.923 Y105.263 E.10313
G1 X92.284 Y105.382 E.0114
G1 X93.508 Y102.168 E.10313
G1 X93.869 Y102.286 E.0114
G1 X92.646 Y105.5 E.10313
G1 X93.007 Y105.618 E.0114
G1 X94.231 Y102.405 E.10313
G2 X94.598 Y102.507 I1.266 J-3.824 E.01144
G1 X93.37 Y105.732 E.10348
G1 X93.738 Y105.833 E.01144
G1 X94.966 Y102.608 E.10348
G1 X95.333 Y102.709 E.01144
G1 X94.106 Y105.934 E.10348
G1 X94.473 Y106.035 E.01144
G1 X95.701 Y102.811 E.10348
G2 X96.075 Y102.897 I1.087 J-3.862 E.0115
G1 X94.841 Y106.136 E.10396
G1 X95.214 Y106.224 E.01149
G1 X96.449 Y102.981 E.10408
G1 X96.823 Y103.065 E.01151
G1 X95.588 Y106.307 E.10408
G1 X95.963 Y106.391 E.01151
G1 X97.198 Y103.148 E.10408
G2 X97.578 Y103.218 I.912 J-3.939 E.01159
G1 X96.337 Y106.475 E.10455
G1 X96.714 Y106.553 E.01154
G1 X97.959 Y103.284 E.10492
G1 X98.34 Y103.351 E.0116
G1 X97.095 Y106.62 E.10492
G1 X97.476 Y106.686 E.0116
G1 X98.721 Y103.417 E.10492
G2 X99.107 Y103.468 I.728 J-4.017 E.01171
G1 X97.857 Y106.753 E.10541
G1 X98.238 Y106.819 E.0116
G1 X99.495 Y103.517 E.10598
G1 X99.883 Y103.566 E.01172
G1 X98.625 Y106.869 E.10602
G1 X99.013 Y106.918 E.01172
G1 X100.271 Y103.614 E.10602
G2 X100.665 Y103.646 I.533 J-4.116 E.01186
G1 X99.4 Y106.966 E.10656
G1 X99.788 Y107.015 E.01172
G1 X101.059 Y103.677 E.10714
G1 X101.454 Y103.707 E.01187
G1 X100.18 Y107.054 E.10739
G1 X100.574 Y107.084 E.01187
G1 X101.849 Y103.738 E.10741
G1 X102.251 Y103.749 E.01206
G1 X100.969 Y107.115 E.10801
G1 X101.364 Y107.145 E.01187
G1 X102.652 Y103.761 E.10861
G1 X103.054 Y103.773 E.01206
G1 X101.76 Y107.171 E.10905
G1 X102.162 Y107.183 E.01206
G1 X103.457 Y103.781 E.10917
G1 X103.866 Y103.774 E.01227
G1 X102.564 Y107.195 E.10979
G1 X102.966 Y107.206 E.01206
G1 X104.276 Y103.766 E.11041
G1 X104.685 Y103.759 E.01227
G1 X103.368 Y107.218 E.11101
G1 X103.777 Y107.211 E.01227
G1 X105.097 Y103.743 E.11129
G1 X105.514 Y103.715 E.01253
G1 X104.186 Y107.203 E.11193
G1 X104.595 Y107.196 E.01227
G1 X105.931 Y103.688 E.11258
M73 P62 R5
G1 X106.347 Y103.66 E.01253
G1 X105.004 Y107.188 E.11322
G1 X105.42 Y107.164 E.01249
G1 X106.75 Y103.669 E.11215
G1 X107.112 Y103.785 E.0114
G1 X105.836 Y107.136 E.10754
G1 X106.253 Y107.108 E.01253
G1 X107.433 Y104.01 E.09945
G1 X107.572 Y104.191 E.00685
G1 X107.687 Y104.41 E.00742
G1 X106.67 Y107.081 E.08572
G1 X106.878 Y107.056 E.00628
G1 X107.116 Y106.975 E.00755
G1 X107.817 Y105.136 E.05905
G3 X107.875 Y105.868 I-4.449 J.721 E.02208
G1 X107.835 Y106.128 E.00789
G3 X107.543 Y106.922 I-7.338 J-2.248 E.02538
; CHANGE_LAYER
; Z_HEIGHT: 0.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F3000
G1 X107.835 Y106.128 E-.32143
G1 X107.875 Y105.868 E-.09997
G1 X107.817 Y105.136 E-.2794
G1 X107.762 Y105.281 E-.0592
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 4/27
; update layer progress
M73 L4
M991 S0 P3 ;notify layer change
M106 S209.1
; OBJECT_ID: 15
M204 S10000
G17
G3 Z1 I1.206 J-.166 P1  F42000
G1 X103.991 Y77.926 Z1
G1 Z.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F5895.652
M204 S6000
G1 X103.987 Y77.927 E.00014
G1 X109.868 Y114.427 E1.18886
G1 X108.321 Y114.637 E.05022
G1 X106.165 Y114.821 E.06958
G1 X104.002 Y114.896 E.06959
G1 X101.839 Y114.865 E.06956
G1 X99.679 Y114.725 E.0696
G1 X97.529 Y114.477 E.06958
G1 X95.395 Y114.123 E.06958
G1 X93.28 Y113.663 E.06959
G1 X91.191 Y113.098 E.06958
G1 X89.134 Y112.43 E.06957
G1 X87.111 Y111.66 E.06959
G1 X85.13 Y110.79 E.06959
G1 X83.194 Y109.823 E.06958
G1 X81.309 Y108.76 E.06958
G1 X79.48 Y107.604 E.06958
G1 X77.71 Y106.359 E.06958
G1 X77.117 Y105.896 E.02421
G1 X76.005 Y105.027 E.04537
G1 X74.368 Y103.612 E.06959
G1 X72.804 Y102.117 E.06958
G1 X71.316 Y100.546 E.06958
G1 X70.3 Y99.36 E.05022
G1 X98.966 Y76.019 E1.18873
G3 X98.033 Y74.72 I9.304 J-7.675 E.05145
G3 X103.774 Y65.107 I5.53 J-3.218 E.43843
G3 X104.845 Y77.768 I-.215 J6.394 E.59774
G1 X104.05 Y77.915 E.02599
M204 S250
G1 X104.435 Y78.243 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6364.704
M204 S5000
G1 X110.319 Y114.761 E1.1018
G1 X108.364 Y115.027 E.05878
G1 X106.188 Y115.212 E.06503
G1 X104.006 Y115.289 E.06505
G1 X101.823 Y115.256 E.06502
G1 X99.644 Y115.115 E.06505
G1 X97.475 Y114.866 E.06504
G1 X95.321 Y114.509 E.06503
G1 X93.187 Y114.044 E.06504
G1 X91.08 Y113.474 E.06504
G1 X89.003 Y112.8 E.06503
G1 X86.963 Y112.023 E.06504
G1 X84.963 Y111.145 E.06504
G1 X83.01 Y110.169 E.06503
G1 X81.108 Y109.097 E.06504
G1 X79.262 Y107.931 E.06504
G1 X77.477 Y106.674 E.06504
G1 X76.876 Y106.205 E.02272
G1 X75.756 Y105.33 E.04232
G1 X74.104 Y103.902 E.06504
G1 X72.526 Y102.394 E.06504
G1 X71.024 Y100.808 E.06504
G1 X69.741 Y99.31 E.05878
G1 X98.424 Y75.955 E1.10176
G3 X103.783 Y64.715 I5.143 J-4.445 E.46885
G3 X104.494 Y78.234 I-.235 J6.791 E.60056
; WIPE_START
M204 S6000
G1 X104.809 Y80.21 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G17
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
G1 X0 Y90.0001 F18000 ; move to safe pos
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




G1 X97.893 Y69.388 F42000
G1 Z.8
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5895.652
M204 S6000
G3 X98.665 Y67.96 I5.583 J2.095 E.05235
G1 X107.102 Y76.398 E.3837
G3 X105.671 Y77.162 I-5.714 J-8.98 E.05221
; WIPE_START
G1 X106.469 Y76.805 E-.33218
G1 X107.102 Y76.398 E-.286
G1 X106.838 Y76.134 E-.14182
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X103.221 Y82.854 Z1.2 F42000
G1 X94.762 Y98.569 Z1.2
G1 Z.8
G1 E.8 F1800
G1 F5895.652
M204 S6000
G2 X96.324 Y99.029 I5.595 J-16.097 E.05237
G1 X105.548 Y89.805 E.41948
G1 X105.623 Y90.27 E.01515
G1 X95.028 Y79.675 E.48183
G1 X90.797 Y83.12 E.17545
G1 X107.097 Y99.42 E.74129
G1 X106.613 Y96.416 E.09787
G1 X103.068 Y99.961 E.16122
G3 X99.703 Y99.702 I.583 J-29.584 E.10859
G1 X86.566 Y86.565 E.59743
G1 X87.828 Y85.537 E.05236
M204 S10000
G1 X82.506 Y90.427 F42000
G1 F5895.652
M204 S6000
G1 X82.222 Y90.102 E.01387
G3 X82.335 Y90.01 I.509 J.502 E.00469
G1 X86.934 Y94.609 E.20915
G2 X90.756 Y96.921 I16.99 J-23.776 E.14379
G1 X104.483 Y83.194 E.62423
G1 X104.148 Y81.12 E.06757
G1 X99.259 Y76.23 E.22237
G1 X99.448 Y76.075 E.00787
G3 X98.143 Y74.182 I9.022 J-7.618 E.07406
G1 X106.241 Y66.084 E.36826
G2 X103.841 Y65.46 I-2.712 J5.507 E.08028
G1 X109.598 Y71.218 E.26182
G2 X109.516 Y70.485 I-3.697 J.043 E.02376
G1 X86.055 Y93.945 E1.0669
M204 S10000
G1 X81.703 Y92.048 F42000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.432557
G1 F6159.58
M204 S6000
G2 X106.157 Y101.386 I21.882 J-20.613 E.83358
M204 S10000
G1 X86.179 Y95.479 F42000
; LINE_WIDTH: 0.41999
G1 F6364.866
M204 S6000
G3 X81.731 Y91.53 I18.543 J-25.36 E.17743
G1 X81.134 Y92.016 E.02294
G1 X82.412 Y93.315 E.05427
G2 X104.84 Y101.857 I21.187 J-21.914 E.73474
G1 X106.662 Y101.737 E.0544
G1 X106.54 Y100.977 E.02294
G3 X96.374 Y100.232 I-2.875 J-30.5 E.30501
G3 X86.228 Y95.514 I7.183 J-28.721 E.33531
M204 S10000
G1 X86.407 Y95.179 F42000
G1 F6364.866
M204 S6000
G3 X83.201 Y92.487 I19.499 J-26.471 E.12478
G1 X81.924 Y91.188 E.05427
G1 X81.828 Y90.965 E.00722
G1 X80.484 Y92.06 E.05164
G1 X80.763 Y92.177 E.00903
G1 X82.149 Y93.586 E.05887
G2 X104.856 Y102.234 I21.45 J-22.186 E.74386
G1 X106.833 Y102.104 E.059
G1 X107.119 Y102.202 E.00903
G1 X106.843 Y100.491 E.05164
G1 X106.624 Y100.593 E.00722
G3 X104.782 Y100.714 I-3.392 J-37.491 E.05497
G3 X86.456 Y95.214 I-1.222 J-29.207 E.58061
M204 S10000
G1 X86.639 Y94.881 F42000
G1 F6364.866
M204 S6000
G3 X83.47 Y92.222 I19.219 J-26.116 E.12329
G1 X82.193 Y90.923 E.05427
G3 X82.131 Y90.594 I.82 J-.323 E.01004
G1 X81.946 Y90.382 E.00837
G1 X79.862 Y92.08 E.08007
G1 X80.129 Y92.385 E.01209
M73 P63 R5
G1 X80.36 Y92.385 E.00688
G1 X80.495 Y92.441 E.00435
G1 X81.887 Y93.857 E.05914
G2 X104.872 Y102.611 I21.713 J-22.458 E.75298
G1 X106.857 Y102.48 E.05927
G3 X107.168 Y102.681 I-.275 J.764 E.01111
G1 X107.57 Y102.631 E.01209
G1 X107.143 Y99.977 E.08006
G1 X106.864 Y100.012 E.00837
G3 X106.599 Y100.217 I-.396 J-.238 E.01021
G1 X104.779 Y100.337 E.05431
G3 X86.688 Y94.915 I-1.176 J-28.969 E.573
M204 S10000
G1 X79.108 Y95.112 F42000
; LINE_WIDTH: 0.432562
G1 F6159.514
M204 S6000
G2 X106.056 Y105.4 I24.457 J-23.623 E.91688
M204 S10000
G1 X83.833 Y98.72 F42000
; LINE_WIDTH: 0.41999
G1 F6364.866
M204 S6000
G3 X79.119 Y94.576 I19.583 J-27.038 E.18723
G1 X78.559 Y95.101 E.02285
G2 X106.533 Y105.753 I25.028 J-23.668 E.92234
G1 X106.465 Y104.989 E.02284
G3 X83.882 Y98.754 I-2.872 J-33.611 E.71264
M204 S10000
G1 X84.062 Y98.419 F42000
G1 F6364.866
M204 S6000
G3 X80.417 Y95.359 I22.173 J-30.102 E.14185
G1 X79.13 Y94.049 E.05471
G1 X78.02 Y95.09 E.04531
G1 X79.365 Y96.458 E.05715
G2 X105.025 Y106.231 I24.24 J-25.071 E.8406
G1 X106.944 Y106.104 E.05729
G1 X106.807 Y104.589 E.04531
G3 X101.777 Y104.692 I-3.304 J-38.384 E.14997
G3 X84.111 Y98.454 I1.783 J-33.182 E.5657
M204 S10000
G1 X84.293 Y98.122 F42000
G1 F6364.866
M204 S6000
G3 X80.686 Y95.094 I21.892 J-29.746 E.14036
G1 X79.148 Y93.53 E.06534
G1 X77.489 Y95.071 E.06744
G1 X79.102 Y96.729 E.06891
G2 X105.04 Y106.608 I24.503 J-25.343 E.84972
G1 X107.342 Y106.455 E.06871
G1 X107.352 Y106.435 E.00068
G1 X107.15 Y104.199 E.06686
G1 X104.948 Y104.334 E.06572
G3 X84.343 Y98.156 I-1.339 J-32.985 E.65266
M204 S10000
G1 X78.226 Y96.396 F42000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5895.652
M204 S6000
G1 X77.093 Y95.232 E.05224
G1 X76.422 Y95.903 E.03052
G2 X80.367 Y99.634 I31.538 J-29.396 E.17472
G1 X81.034 Y98.967 E.03034
G2 X82.317 Y99.969 I11.211 J-13.018 E.05237
M204 S10000
G1 X84.044 Y105.865 F42000
G1 F5895.652
M204 S6000
G3 X82.646 Y105.031 I8.083 J-15.131 E.05237
G1 X80.096 Y107.581 E.11597
G2 X85.011 Y110.342 I24.788 J-38.386 E.1814
G1 X87.669 Y107.684 E.12088
G2 X89.172 Y108.309 I7.336 J-15.519 E.05237
M204 S10000
G1 X92.261 Y105.176 F42000
G1 F5895.652
M204 S6000
G3 X90.73 Y104.623 I5.067 J-16.407 E.05237
G1 X89.999 Y105.35 E.03316
G1 X88.159 Y103.51 E.08369
G3 X85.55 Y102.127 I22.129 J-44.888 E.09497
G1 X84.867 Y102.809 E.03105
G3 X83.487 Y101.946 I8.336 J-14.849 E.05238
M204 S10000
G1 X91.587 Y101.676 F42000
G1 F5895.652
M204 S6000
G2 X93.115 Y102.237 I6.639 J-15.712 E.05237
G1 X93.861 Y101.492 E.03389
G1 X93.796 Y101.471 E.00218
G1 X95.19 Y102.865 E.06337
G2 X99.342 Y103.687 I12.787 J-53.681 E.13615
G1 X100.183 Y102.845 E.03827
G1 X100.373 Y102.869 E.00615
G2 X103.021 Y103.02 I3.92 J-45.612 E.08528
G1 X103.961 Y103.96 E.04276
G2 X106.892 Y103.812 I-.078 J-30.734 E.09442
G1 X107.678 Y103.026 E.03574
G1 X107.937 Y104.634 E.05236
M204 S10000
G1 X94.301 Y106.767 F42000
G1 F5895.652
M204 S6000
G2 X95.884 Y107.145 I4.737 J-16.377 E.05237
G1 X96.673 Y106.356 E.03588
G2 X99.059 Y106.734 I5.176 J-24.894 E.07772
G1 X100.129 Y107.804 E.04864
G2 X102.752 Y107.953 I2.866 J-27.362 E.08452
G1 X103.68 Y107.024 E.04221
G2 X106.88 Y106.879 I.071 J-33.648 E.10303
G1 X108.572 Y108.571 E.07695
G1 X108.744 Y109.637 E.03473
G1 X108.093 Y110.288 E.02958
G3 X107.538 Y110.843 I-.443 J.112 E.03037
G1 X103.835 Y114.546 E.16839
G2 X106.746 Y114.421 I-1.073 J-59.31 E.09372
G1 X103.346 Y111.03 E.15444
G3 X99.854 Y110.851 I1.222 J-57.882 E.11245
G1 X96.715 Y113.989 E.14273
G2 X98.938 Y114.289 I4.112 J-22.116 E.07215
G1 X94.652 Y110.003 E.19489
G3 X93.35 Y109.679 I2.77 J-13.882 E.04317
G1 X90.516 Y112.513 E.12889
G3 X88.967 Y111.994 I4.42 J-15.767 E.05253
G1 X80.744 Y103.771 E.37396
G3 X78.196 Y101.805 I24.321 J-34.156 E.10352
G1 X75.699 Y104.302 E.11357
G3 X71.788 Y100.537 I29.317 J-34.371 E.17467
G1 X74.259 Y98.066 E.1124
G1 X74.175 Y97.98 E.00386
G3 X74.401 Y97.428 I.383 J-.166 E.02138
G1 X73.873 Y96.9 E.02403
G1 X78.104 Y93.455 E.17545
G1 X78.363 Y93.714 E.01179
G1 X78.98 Y93.135 E.02722
G1 X79.186 Y93.139 E.00661
G1 X79.763 Y92.562 E.02625
G2 X80.289 Y92.791 I.376 J-.144 E.02054
G2 X83.873 Y96.128 I27.066 J-25.475 E.15758
G1 X83.206 Y96.795 E.03034
G2 X87.799 Y99.878 I20.945 J-26.245 E.17808
G1 X88.49 Y99.187 E.03143
G2 X89.939 Y99.929 I8.546 J-14.895 E.05237
M204 S10000
G1 X76.19 Y97.848 F42000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.432557
G1 F6159.592
M204 S6000
G2 X106.416 Y109.384 I27.378 J-26.366 E1.02858
M204 S10000
G1 X81.488 Y101.96 F42000
; LINE_WIDTH: 0.41999
G1 F6364.866
M204 S6000
G3 X76.201 Y97.312 I21.93 J-30.279 E.20998
G1 X75.641 Y97.837 E.02284
G2 X106.893 Y109.737 I27.95 J-26.415 E1.03045
G1 X106.824 Y108.973 E.02284
G3 X81.537 Y101.994 I-3.227 J-37.612 E.798
M204 S10000
G1 X81.716 Y101.659 F42000
G1 F6364.866
M204 S6000
G3 X77.633 Y98.231 I24.842 J-33.728 E.1589
G1 X76.211 Y96.785 E.0604
G1 X75.102 Y97.826 E.04531
G1 X76.581 Y99.33 E.06284
G2 X105.193 Y110.227 I27.029 J-27.957 E.93733
G1 X107.303 Y110.088 E.06298
G1 X107.166 Y108.573 E.04531
G1 X105.147 Y108.706 E.06029
G3 X81.765 Y101.694 I-1.53 J-37.385 E.74064
M204 S10000
G1 X81.947 Y101.362 F42000
G1 F6364.866
M204 S6000
G3 X77.902 Y97.967 I24.563 J-33.374 E.15741
G1 X76.23 Y96.266 E.07104
G1 X74.571 Y97.807 E.06744
G1 X76.318 Y99.601 E.0746
G2 X105.209 Y110.604 I27.292 J-28.229 E.94645
G1 X107.701 Y110.439 E.0744
G1 X107.711 Y110.419 E.00068
G1 X107.51 Y108.183 E.06686
G1 X105.117 Y108.33 E.07141
G3 X81.997 Y101.396 I-1.501 J-37.003 E.73233
; CHANGE_LAYER
; Z_HEIGHT: 1
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F6364.866
G1 X83.398 Y102.36 E-.64643
G1 X83.652 Y102.517 E-.11357
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 5/27
; update layer progress
M73 L5
M991 S0 P4 ;notify layer change
M106 S214.2
; OBJECT_ID: 15
M204 S10000
G17
G3 Z1.2 I.938 J.776 P1  F42000
G1 X103.991 Y77.925 Z1.2
G1 Z1
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F5895.652
M204 S6000
G1 X103.987 Y77.926 E.00014
G1 X109.868 Y114.427 E1.18887
G1 X108.321 Y114.637 E.05022
G1 X106.165 Y114.821 E.06958
M73 P64 R5
G1 X104.002 Y114.896 E.06959
G1 X101.839 Y114.865 E.06956
G1 X99.679 Y114.725 E.0696
G1 X97.529 Y114.477 E.06958
G1 X95.395 Y114.123 E.06958
G1 X93.28 Y113.663 E.06959
G1 X91.191 Y113.098 E.06958
G1 X89.134 Y112.43 E.06957
G1 X87.111 Y111.66 E.06959
G1 X85.13 Y110.79 E.06959
G1 X83.194 Y109.823 E.06958
G1 X81.31 Y108.76 E.06958
G1 X79.48 Y107.604 E.06959
G1 X77.71 Y106.359 E.06957
G1 X76.005 Y105.027 E.06959
G1 X74.368 Y103.612 E.06958
G1 X72.804 Y102.117 E.06959
G1 X71.316 Y100.546 E.06958
G1 X70.3 Y99.36 E.05022
G1 X98.966 Y76.019 E1.18871
G3 X98.026 Y74.708 I8.941 J-7.403 E.05191
G3 X103.76 Y65.107 I5.537 J-3.207 E.43752
G3 X104.832 Y77.771 I-.199 J6.394 E.59874
G1 X104.05 Y77.915 E.02557
M204 S250
G1 X104.435 Y78.242 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6364.704
M204 S5000
G1 X110.319 Y114.761 E1.10181
G1 X108.364 Y115.027 E.05878
G1 X106.188 Y115.212 E.06503
G1 X104.006 Y115.289 E.06505
G1 X101.823 Y115.256 E.06502
G1 X99.644 Y115.115 E.06505
G1 X97.475 Y114.866 E.06504
G1 X95.321 Y114.509 E.06503
G1 X93.187 Y114.044 E.06504
G1 X91.08 Y113.474 E.06504
G1 X89.003 Y112.8 E.06503
G1 X86.963 Y112.023 E.06504
G1 X84.963 Y111.145 E.06504
G1 X83.01 Y110.169 E.06503
G1 X81.108 Y109.097 E.06503
G1 X79.262 Y107.931 E.06504
G1 X77.477 Y106.674 E.06503
G1 X75.756 Y105.33 E.06504
G1 X74.104 Y103.902 E.06504
G1 X72.526 Y102.394 E.06504
G1 X71.024 Y100.808 E.06504
G1 X69.741 Y99.31 E.05878
G1 X98.423 Y75.955 E1.10176
G3 X103.769 Y64.715 I5.149 J-4.442 E.46823
G3 X104.494 Y78.234 I-.216 J6.791 E.60123
; WIPE_START
M204 S6000
G1 X104.809 Y80.209 E-.76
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
G1 X0 Y90.0001 F18000 ; move to safe pos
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




G1 X105.388 Y76.864 F42000
G1 Z1
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5895.652
M204 S6000
G2 X106.834 Y76.129 I-1.962 J-5.647 E.05232
G1 X98.932 Y68.227 E.35937
G2 X98.193 Y69.672 I4.589 J3.255 E.05237
M204 S10000
G1 X97.624 Y70.449 F42000
; Slow Down Start
; FEATURE: Floating vertical shell
; LINE_WIDTH: 0.38292
G1 F3000;_EXTRUDE_SET_SPEED
M204 S6000
G1 X97.85 Y69.581 E.02407
G1 X98.189 Y68.772 E.02356
G1 X98.435 Y68.333 E.01352
G1 X98.961 Y67.6 E.02422
G3 X100.418 Y66.353 I5.136 J4.526 E.05169
G1 X101.213 Y65.952 E.02391
G3 X103.254 Y65.475 I2.492 J6.059 E.05654
G1 X104.158 Y65.5 E.02427
; Slow Down End
M204 S10000
G1 X109.378 Y69.922 F42000
G1 F7058.823
M204 S6000
G1 X109.538 Y70.744 E.02249
G1 X109.567 Y71.053 E.00833
M204 S10000
G1 X108.978 Y74.136 F42000
; Slow Down Start
; LINE_WIDTH: 0.383513
G1 F3000;_EXTRUDE_SET_SPEED
M204 S6000
G3 X106.172 Y76.94 I-5.485 J-2.683 E.10868
G1 X105.324 Y77.268 E.02446
G3 X103.724 Y77.609 I-3.886 J-14.284 E.04404
G1 X103.602 Y77.659 E.00354
G1 X103.597 Y77.79 E.00351
G1 X107.142 Y99.787 E.59946
; Slow Down End
; LINE_WIDTH: 0.38292
G1 F7058.823
G1 X107.629 Y102.813 E.08232
; Slow Down Start
; LINE_WIDTH: 0.386263
G1 F3000;_EXTRUDE_SET_SPEED
G1 X109.425 Y113.956 E.30612
G1 X109.418 Y114.093 E.00372
G1 X109.289 Y114.139 E.00372
G1 X108.281 Y114.276 E.0276
G1 X106.143 Y114.458 E.05819
G1 X103.998 Y114.534 E.0582
G1 X101.853 Y114.502 E.05819
G1 X99.712 Y114.363 E.0582
G1 X97.58 Y114.118 E.0582
G1 X95.463 Y113.767 E.05818
G1 X93.366 Y113.311 E.05821
G1 X91.295 Y112.751 E.0582
G1 X89.254 Y112.088 E.05819
G1 X87.249 Y111.324 E.05819
G1 X85.284 Y110.462 E.05822
G1 X83.365 Y109.502 E.05819
G1 X81.496 Y108.448 E.05819
G1 X79.681 Y107.302 E.05821
G1 X77.927 Y106.068 E.05819
G1 X76.235 Y104.747 E.0582
G1 X74.612 Y103.344 E.05819
G1 X73.061 Y101.861 E.05821
G1 X71.586 Y100.303 E.05818
G1 X70.924 Y99.53 E.0276
G1 X70.858 Y99.41 E.00372
G1 X70.944 Y99.303 E.00372
G1 X79.697 Y92.177 E.30612
; Slow Down End
; LINE_WIDTH: 0.38292
G1 F7058.823
G1 X82.073 Y90.241 E.08232
; Slow Down Start
; LINE_WIDTH: 0.396262
G1 F3000;_EXTRUDE_SET_SPEED
G1 X99.348 Y76.176 E.62177
G1 X99.431 Y76.074 E.00368
G1 X99.374 Y75.956 E.00367
G1 X98.665 Y75.028 E.03258
G1 X98.388 Y74.606 E.01409
G1 X97.984 Y73.802 E.02512
G1 X97.768 Y73.151 E.01914
; Slow Down End
; WIPE_START
G1 X97.984 Y73.802 E-.26055
G1 X98.388 Y74.606 E-.34196
G1 X98.615 Y74.952 E-.15749
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X93.303 Y80.433 Z1.4 F42000
G1 X88.096 Y85.805 Z1.4
G1 Z1
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5895.652
M204 S6000
G1 X86.834 Y86.833 E.05236
G1 X100.542 Y100.541 E.6234
G2 X102.361 Y100.668 I3.987 J-43.97 E.05863
G1 X106.284 Y96.745 E.17842
G1 X106.642 Y98.965 E.07232
G1 X91.065 Y83.388 E.70839
G1 X95.296 Y79.943 E.17545
G1 X105.167 Y89.815 E.44893
G1 X105.219 Y90.134 E.0104
G1 X95.731 Y99.621 E.43145
G3 X94.176 Y99.143 I4.229 J-16.518 E.05237
M204 S10000
G1 X96.004 Y101.359 F42000
G1 F5895.652
M204 S6000
G1 X94.438 Y100.915 E.05235
G1 X92.538 Y102.815 E.08638
G3 X87.264 Y100.413 I11.657 J-32.6 E.18658
G1 X89.025 Y98.651 E.08012
G1 X89.244 Y98.773 E.00806
G2 X92.603 Y100.278 I15.173 J-29.359 E.11842
G1 X96.185 Y103.86 E.16288
G2 X98.69 Y104.339 I9.618 J-43.531 E.08203
G1 X100.852 Y102.176 E.09833
G2 X102.27 Y102.269 I1.689 J-14.925 E.0457
M73 P65 R5
G1 X104.676 Y104.675 E.1094
G2 X106.111 Y104.594 I-.133 J-15.055 E.04625
G1 X107.349 Y103.355 E.05631
G1 X107.608 Y104.963 E.05236
M204 S10000
G1 X87.947 Y105.262 F42000
G1 F5895.652
M204 S6000
G1 X89.44 Y105.913 E.05236
G1 X91.294 Y104.059 E.08433
G2 X92.83 Y104.597 I6.433 J-15.907 E.05237
M204 S10000
G1 X83.866 Y98.711 F42000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F6364.866
M204 S6000
G3 X79.127 Y94.548 I19.6 J-27.083 E.18815
G1 X78.536 Y95.086 E.02382
G2 X83.383 Y99.373 I24.058 J-22.316 E.19304
G2 X106.55 Y105.778 I20.212 J-28.007 E.73124
G1 X106.49 Y104.981 E.02383
G2 X104.978 Y105.061 I.088 J15.857 E.04512
G3 X83.915 Y98.745 I-1.418 J-33.549 E.66729
M204 S10000
G1 X79.108 Y95.112 F42000
; LINE_WIDTH: 0.484993
G1 F5428.967
M204 S6000
G2 X106.056 Y105.4 I24.457 J-23.623 E1.04026
M204 S10000
G1 X86.211 Y95.471 F42000
; LINE_WIDTH: 0.41999
G1 F6364.866
M204 S6000
G3 X82.318 Y92.089 I18.373 J-25.081 E.15376
G1 X82.024 Y91.817 E.01194
G1 X81.449 Y92.356 E.02348
G2 X106.191 Y101.794 I22.101 J-20.788 E.81623
G1 X106.131 Y100.997 E.02383
G3 X99.169 Y100.763 I-2.406 J-32.199 E.20788
G3 X86.26 Y95.505 I4.502 J-29.525 E.41904
M204 S10000
G1 X82.026 Y92.376 F42000
; LINE_WIDTH: 0.484992
G1 F5428.982
M204 S6000
G2 X105.697 Y101.417 I21.537 J-20.882 E.91351
M204 S10000
G1 X81.52 Y101.951 F42000
; LINE_WIDTH: 0.41999
G1 F6364.866
M204 S6000
G3 X76.209 Y97.283 I21.946 J-30.324 E.21091
G1 X75.618 Y97.822 E.02382
G1 X75.898 Y98.135 E.01249
G1 X76.825 Y99.078 E.03939
G2 X106.909 Y109.762 I26.732 J-27.573 E.98068
G1 X106.849 Y108.964 E.02383
G2 X105.147 Y109.058 I.127 J17.881 E.05081
G3 X81.569 Y101.985 I-1.587 J-37.546 E.74697
M204 S10000
G1 X76.19 Y97.848 F42000
; LINE_WIDTH: 0.484994
G1 F5428.957
M204 S6000
G1 X77.11 Y98.784 E.04584
G2 X106.416 Y109.384 I26.437 J-27.277 E1.12135
M204 S10000
G1 X80.314 Y97.391 F42000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5895.652
M204 S6000
G1 X80.555 Y97.614 E.01054
G2 X81.551 Y98.45 I18.204 J-20.672 E.04182
G1 X79.85 Y100.15 E.07733
G2 X84.339 Y103.338 I23.971 J-28.997 E.17718
G1 X86.085 Y101.592 E.0794
G1 X86.437 Y101.788 E.01296
G1 X91.249 Y106.6 E.21885
G2 X95.275 Y107.754 I12.924 J-37.495 E.13472
G1 X97.302 Y105.726 E.09221
G1 X98.21 Y105.885 E.02962
G1 X100.92 Y108.595 E.12327
G2 X102.045 Y108.66 I1.238 J-11.732 E.03623
G1 X104.422 Y106.283 E.1081
G2 X106.195 Y106.195 I-.043 J-18.724 E.05713
G1 X108.116 Y108.115 E.08735
G1 X108.415 Y109.966 E.06028
G1 X104.218 Y114.163 E.19086
G2 X106.398 Y114.073 I.185 J-21.875 E.07019
G1 X102.605 Y110.28 E.17246
G3 X100.532 Y110.173 I.089 J-21.85 E.0668
G1 X97.043 Y113.662 E.15864
G2 X98.509 Y113.86 I2.721 J-14.584 E.04758
G1 X93.657 Y109.008 E.22064
G1 X93.942 Y109.086 E.00951
G1 X90.815 Y112.214 E.14221
G3 X88.316 Y111.343 I7.474 J-25.469 E.08515
G1 X74.141 Y97.168 E.64461
G1 X71.335 Y99.453 E.11637
G2 X72.054 Y100.271 I8.553 J-6.8 E.03505
G1 X79.612 Y92.713 E.34368
G1 X82.603 Y90.278 E.12404
G1 X89.289 Y96.964 E.30407
G1 X89.692 Y97.188 E.01483
G2 X90.213 Y97.464 I3.146 J-5.307 E.01896
G1 X104.154 Y83.523 E.63397
G1 X103.693 Y80.664 E.09312
G1 X99.527 Y76.498 E.18947
G1 X99.969 Y76.137 E.01835
G3 X98.426 Y73.899 I8.037 J-7.189 E.08767
G1 X106.241 Y66.084 E.35538
G2 X105.103 Y65.656 I-2.991 J6.227 E.03914
G1 X105.201 Y65.721 E.00378
G1 X105.065 Y66.035 E.01102
G2 X104.259 Y65.878 I-1.269 J4.382 E.02643
G1 X109.189 Y70.812 E.22427
G1 X85.536 Y94.465 E1.07564
G3 X82.213 Y91.423 I30.089 J-36.208 E.14492
G1 X81.878 Y91.416 E.01078
G1 X81.06 Y92.183 E.03605
G1 X81.053 Y92.53 E.01115
G2 X84.392 Y95.609 I22.334 J-20.87 E.14619
G1 X82.689 Y97.312 E.07746
G3 X79.295 Y94.159 I23.396 J-28.587 E.14906
G1 X78.96 Y94.152 E.01078
G1 X78.878 Y94.229 E.00361
G1 X78.372 Y93.723 E.02302
M204 S10000
G1 X78.713 Y101.288 F42000
G1 F5895.652
M204 S6000
G1 X75.966 Y104.035 E.1249
G2 X80.369 Y107.308 I21.707 J-24.602 E.17662
G1 X83.174 Y104.502 E.12758
G2 X88.222 Y107.131 I20.316 J-32.859 E.18317
G1 X85.292 Y110.061 E.13324
G1 X83.836 Y109.332 E.05236
; CHANGE_LAYER
; Z_HEIGHT: 1.2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F5895.652
G1 X85.292 Y110.061 E-.61876
G1 X85.555 Y109.798 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 6/27
; update layer progress
M73 L6
M991 S0 P5 ;notify layer change
M106 S102
; OBJECT_ID: 15
M204 S10000
G17
G3 Z1.4 I1.053 J.609 P1  F42000
G1 X103.991 Y77.925 Z1.4
G1 Z1.2
G1 E.8 F1800
; FEATURE: Inner wall
G1 F5895.652
M204 S6000
G1 X103.987 Y77.926 E.00013
G1 X109.868 Y114.427 E1.18889
G1 X108.321 Y114.637 E.05022
G1 X106.165 Y114.821 E.06958
G1 X104.002 Y114.896 E.06959
G1 X101.839 Y114.865 E.06956
G1 X99.679 Y114.725 E.0696
G1 X97.529 Y114.477 E.06958
G1 X95.395 Y114.123 E.06958
G1 X93.28 Y113.663 E.06959
G1 X91.191 Y113.098 E.06958
G1 X89.134 Y112.43 E.06957
G1 X87.111 Y111.66 E.06959
G1 X85.13 Y110.79 E.06959
G1 X83.194 Y109.823 E.06958
G1 X81.309 Y108.76 E.06958
G1 X79.48 Y107.604 E.06958
G1 X77.71 Y106.359 E.06958
G1 X76.005 Y105.027 E.06959
G1 X74.368 Y103.612 E.06958
G1 X72.804 Y102.117 E.06958
G1 X71.316 Y100.546 E.06958
G1 X70.3 Y99.36 E.05022
G1 X98.97 Y76.015 E1.18889
G3 X97.79 Y74.26 I6.884 J-5.906 E.06817
G3 X103.746 Y65.106 I5.775 J-2.757 E.42074
G3 X104.818 Y77.773 I-.187 J6.395 E.5995
G1 X104.05 Y77.914 E.02513
M204 S250
G1 X104.435 Y78.242 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6364.704
M204 S5000
G1 X110.319 Y114.761 E1.10181
M73 P66 R5
G1 X108.364 Y115.027 E.05878
G1 X106.188 Y115.212 E.06503
G1 X104.006 Y115.289 E.06505
G1 X101.823 Y115.256 E.06502
G1 X99.644 Y115.115 E.06505
G1 X97.475 Y114.866 E.06504
G1 X95.321 Y114.509 E.06503
G1 X93.187 Y114.044 E.06504
G1 X91.08 Y113.474 E.06504
G1 X89.003 Y112.8 E.06503
G1 X86.963 Y112.023 E.06504
G1 X84.963 Y111.145 E.06504
G1 X83.01 Y110.169 E.06503
G1 X81.108 Y109.097 E.06504
G1 X79.262 Y107.931 E.06504
G1 X77.477 Y106.674 E.06504
G1 X75.756 Y105.33 E.06504
G1 X74.104 Y103.902 E.06504
G1 X72.526 Y102.394 E.06504
G1 X71.024 Y100.808 E.06504
G1 X69.741 Y99.31 E.05878
G1 X98.425 Y75.954 E1.10181
G3 X103.754 Y64.714 I5.153 J-4.44 E.46759
G3 X104.494 Y78.234 I-.206 J6.791 E.6014
; WIPE_START
M204 S6000
G1 X104.809 Y80.209 E-.76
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
G1 X0 Y90.0001 F18000 ; move to safe pos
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




G1 X105.575 Y66.215 F42000
G1 Z1.2
G1 E.8 F1800
; FEATURE: Bridge
; LINE_WIDTH: 0.40037
; LAYER_HEIGHT: 0.4
M106 S229.5
G1 F3000
M204 S6000
G1 X109.407 Y70.047 E.26946
G3 X109.542 Y70.759 I-4.025 J1.132 E.03605
G1 X109.547 Y70.824 E.00326
G1 X104.487 Y65.764 E.35581
G1 X104.083 Y65.499 E.02406
G2 X103.564 Y65.478 I-.399 J3.443 E.02584
G1 X109.168 Y71.081 E.39404
G1 X108.849 Y71.4 E.02239
G1 X102.957 Y65.507 E.41436
G2 X102.504 Y65.568 I.536 J5.69 E.02273
G1 X102.402 Y65.59 E.00515
G1 X108.531 Y71.718 E.43095
G1 X108.212 Y72.037 E.02239
G1 X101.89 Y65.714 E.44461
G2 X101.413 Y65.874 I1.049 J3.915 E.02503
G1 X107.894 Y72.355 E.45574
G1 X107.763 Y72.485 E.00916
G1 X108.589 Y73.687 E.07249
G1 X100.966 Y66.065 E.53601
G2 X100.549 Y66.284 I1.262 J2.901 E.02347
G1 X108.776 Y74.512 E.57855
G1 X108.534 Y74.906 E.02302
G1 X100.161 Y66.533 E.58876
G2 X99.793 Y66.802 I1.359 J2.254 E.0227
G1 X108.259 Y75.268 E.59535
G3 X107.962 Y75.608 I-1.847 J-1.312 E.02248
G1 X99.45 Y67.096 E.5986
G2 X99.133 Y67.416 I2.385 J2.667 E.02241
G1 X107.644 Y75.927 E.59847
G1 X107.305 Y76.224 E.02244
G1 X98.843 Y67.763 E.59503
G2 X98.571 Y68.128 I1.96 J1.746 E.02266
G1 X106.937 Y76.493 E.58829
G1 X106.541 Y76.734 E.02304
G1 X98.329 Y68.523 E.57747
G2 X98.107 Y68.938 I2.672 J1.692 E.02343
G1 X106.12 Y76.95 E.56343
G3 X105.671 Y77.139 I-1.168 J-2.146 E.02422
G1 X97.921 Y69.388 E.54504
G2 X97.786 Y69.788 I2.608 J1.099 E.02101
G1 X97.763 Y69.867 E.00409
G1 X105.193 Y77.297 E.5225
G3 X104.681 Y77.423 I-3.994 J-15.182 E.02619
G1 X99.668 Y72.409 E.35256
G1 X99.35 Y72.728 E.02239
G1 X104.143 Y77.521 E.33709
G1 X103.605 Y77.62 E.02722
G1 X99.031 Y73.046 E.32162
G1 X98.713 Y73.365 E.02239
G1 X103.677 Y78.329 E.34912
G1 X103.8 Y79.089 E.03824
G1 X98.014 Y73.303 E.40684
G1 X97.778 Y73.184 E.01314
G2 X98.087 Y74.013 I5.617 J-1.621 E.04403
G1 X103.922 Y79.848 E.41031
G1 X104.044 Y80.607 E.03824
G1 X99.385 Y75.948 E.32763
G1 X99.483 Y76.075 E.00795
G1 X99.148 Y76.348 E.0215
G1 X104.167 Y81.366 E.35293
G1 X104.289 Y82.126 E.03824
G1 X98.797 Y76.633 E.38622
G1 X98.446 Y76.919 E.02251
G1 X104.411 Y82.885 E.41951
G1 X104.534 Y83.644 E.03824
G1 X98.095 Y77.205 E.4528
G1 X97.743 Y77.491 E.02251
G1 X104.656 Y84.403 E.48609
G1 X104.778 Y85.163 E.03824
G1 X97.392 Y77.777 E.51938
G1 X97.041 Y78.063 E.02251
G1 X104.901 Y85.922 E.55267
G1 X105.023 Y86.681 E.03824
G1 X96.69 Y78.348 E.58596
G1 X96.339 Y78.634 E.02251
G1 X105.145 Y87.44 E.61925
G1 X105.268 Y88.2 E.03824
G1 X95.988 Y78.92 E.65254
G1 X95.637 Y79.206 E.02251
G1 X105.39 Y88.959 E.68583
G1 X105.512 Y89.718 E.03824
G1 X95.286 Y79.492 E.71913
G1 X94.935 Y79.778 E.02251
G1 X105.635 Y90.477 E.75242
G1 X105.757 Y91.237 E.03824
G1 X94.584 Y80.064 E.78571
G1 X94.233 Y80.349 E.02251
G1 X105.879 Y91.996 E.819
M73 P67 R5
G1 X106.002 Y92.755 E.03824
G1 X93.882 Y80.635 E.85229
G1 X93.531 Y80.921 E.02251
G1 X106.124 Y93.515 E.88558
G1 X106.246 Y94.274 E.03824
G1 X93.18 Y81.207 E.91887
G1 X92.829 Y81.493 E.02251
G1 X106.369 Y95.033 E.95216
G1 X106.491 Y95.792 E.03824
G1 X92.477 Y81.779 E.98545
G1 X92.126 Y82.065 E.02251
G1 X106.613 Y96.552 E1.01874
G1 X106.736 Y97.311 E.03824
G1 X91.775 Y82.35 E1.05203
G1 X91.424 Y82.636 E.02251
G1 X106.858 Y98.07 E1.08532
G1 X106.98 Y98.829 E.03824
G1 X91.073 Y82.922 E1.11862
G1 X90.722 Y83.208 E.02251
G1 X107.103 Y99.589 E1.15191
G1 X107.225 Y100.348 E.03824
G1 X90.371 Y83.494 E1.1852
G1 X90.02 Y83.78 E.02251
G1 X107.347 Y101.107 E1.21849
G1 X107.47 Y101.866 E.03824
G1 X89.669 Y84.066 E1.25178
G1 X89.318 Y84.351 E.02251
G1 X107.592 Y102.626 E1.28507
G1 X107.715 Y103.385 E.03824
G1 X88.967 Y84.637 E1.31836
G1 X88.616 Y84.923 E.02251
G1 X107.837 Y104.144 E1.35165
G1 X107.959 Y104.903 E.03824
G1 X88.265 Y85.209 E1.38494
G1 X87.914 Y85.495 E.02251
G1 X108.082 Y105.663 E1.41823
G1 X108.204 Y106.422 E.03824
G1 X87.563 Y85.781 E1.45152
G1 X87.211 Y86.066 E.02251
G1 X108.326 Y107.181 E1.48481
G1 X108.449 Y107.941 E.03824
G1 X86.86 Y86.352 E1.51811
G1 X86.509 Y86.638 E.02251
G1 X108.571 Y108.7 E1.5514
G1 X108.693 Y109.459 E.03824
G1 X86.158 Y86.924 E1.58469
G1 X85.807 Y87.21 E.02251
G1 X108.816 Y110.218 E1.61798
G1 X108.938 Y110.978 E.03824
G1 X85.456 Y87.496 E1.65127
G1 X85.105 Y87.782 E.02251
G1 X109.06 Y111.737 E1.68456
G1 X109.183 Y112.496 E.03824
G1 X84.754 Y88.067 E1.71785
G1 X84.403 Y88.353 E.02251
G1 X109.305 Y113.255 E1.75114
G1 X109.427 Y114.015 E.03824
G1 X84.052 Y88.639 E1.78443
G1 X83.701 Y88.925 E.02251
G1 X108.954 Y114.178 E1.77582
G1 X108.393 Y114.254 E.02814
G1 X83.35 Y89.211 E1.76107
G1 X82.999 Y89.497 E.02251
M73 P68 R5
G1 X107.811 Y114.309 E1.74485
G1 X107.224 Y114.359 E.02929
G1 X82.648 Y89.783 E1.72827
M73 P68 R4
G1 X82.296 Y90.068 E.02251
G1 X106.637 Y114.409 E1.71168
G3 X106.046 Y114.455 I-.751 J-5.893 E.02951
G1 X81.945 Y90.354 E1.69478
G1 X81.594 Y90.64 E.02251
G1 X105.431 Y114.476 E1.6762
G1 X104.815 Y114.498 E.03062
G1 X81.243 Y90.926 E1.65762
G1 X80.892 Y91.212 E.02251
G1 X104.2 Y114.52 E1.63903
G3 X103.564 Y114.52 I-.325 J-6.376 E.03165
G1 X80.541 Y91.498 E1.61898
G1 X80.19 Y91.783 E.02251
G1 X102.917 Y114.511 E1.59821
G1 X102.271 Y114.501 E.03215
G1 X79.839 Y92.069 E1.57743
G1 X79.488 Y92.355 E.02251
G1 X101.612 Y114.479 E1.5558
G1 X100.931 Y114.435 E.03393
G1 X79.137 Y92.641 E1.5326
G1 X78.786 Y92.927 E.02251
G1 X100.25 Y114.391 E1.5094
G3 X99.561 Y114.339 I.178 J-6.93 E.03438
G1 X78.435 Y93.213 E1.48563
G1 X78.084 Y93.499 E.02251
G1 X98.841 Y114.256 E1.45971
G1 X98.122 Y114.174 E.03602
G1 X77.733 Y93.784 E1.43378
M73 P69 R4
G1 X77.382 Y94.07 E.02251
G1 X97.391 Y114.08 E1.4071
G1 X96.628 Y113.953 E.03849
G1 X77.03 Y94.356 E1.37809
G1 X76.679 Y94.642 E.02251
G1 X95.864 Y113.827 E1.34908
G3 X95.076 Y113.676 I1.117 J-7.969 E.03989
G1 X76.328 Y94.928 E1.31838
G1 X75.977 Y95.214 E.02251
G1 X94.262 Y113.499 E1.28582
G1 X93.448 Y113.322 E.04142
G1 X75.626 Y95.5 E1.25327
G1 X75.275 Y95.785 E.02251
G1 X92.581 Y113.091 E1.21697
G1 X91.708 Y112.855 E.04497
G1 X74.924 Y96.071 E1.18027
G1 X74.573 Y96.357 E.02251
G1 X90.798 Y112.582 E1.14096
G1 X89.855 Y112.276 E.04931
G1 X74.222 Y96.643 E1.09932
G1 X73.871 Y96.929 E.02251
G1 X88.88 Y111.938 E1.05549
G1 X87.852 Y111.547 E.05473
G1 X73.52 Y97.215 E1.00784
G1 X73.169 Y97.501 E.02251
G1 X86.779 Y111.111 E.95707
M73 P70 R4
G1 X85.643 Y110.612 E.06166
G1 X72.818 Y97.786 E.90191
G1 X72.467 Y98.072 E.02251
G1 X84.413 Y110.019 E.84009
G3 X83.106 Y109.349 I6.065 J-13.439 E.07307
G1 X72.116 Y98.358 E.77286
G1 X71.764 Y98.644 E.02251
G1 X81.646 Y108.525 E.69486
G1 X79.944 Y107.46 E.09982
G1 X71.413 Y98.93 E.59987
G1 X71.062 Y99.216 E.02251
G1 X77.832 Y105.985 E.47605
G1 X76.24 Y104.742 E.10047
G1 X74.617 Y103.339 E.10667
G1 X73.071 Y101.861 E.10633
G1 X70.567 Y99.358 E.17605
M106 S102
; WIPE_START
G1 X71.982 Y100.772 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X77.345 Y95.341 Z1.6 F42000
G1 X106.241 Y66.084 Z1.6
G1 Z1.2
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
; LAYER_HEIGHT: 0.2
G1 F5895.652
M204 S6000
G1 X106.146 Y66.179 E.00433
; CHANGE_LAYER
; Z_HEIGHT: 1.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F5895.652
G1 X106.241 Y66.084 E-.76
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 7/27
; update layer progress
M73 L7
M991 S0 P6 ;notify layer change
M106 S109.65
; OBJECT_ID: 15
M204 S10000
G17
G3 Z1.6 I-1.196 J-.228 P1  F42000
G1 X103.987 Y77.929 Z1.6
G1 Z1.4
G1 E.8 F1800
; FEATURE: Inner wall
G1 F5895.652
M204 S6000
M73 P71 R4
G1 X109.868 Y114.427 E1.18878
G1 X108.321 Y114.637 E.05022
G1 X106.165 Y114.821 E.06958
G1 X104.002 Y114.896 E.06959
G1 X101.839 Y114.865 E.06956
G1 X99.679 Y114.725 E.0696
G1 X97.529 Y114.477 E.06958
G1 X95.395 Y114.123 E.06958
G1 X93.28 Y113.663 E.06959
G1 X91.191 Y113.098 E.06958
G1 X89.134 Y112.43 E.06957
G1 X87.111 Y111.66 E.06959
G1 X85.13 Y110.79 E.06959
G1 X83.194 Y109.823 E.06958
G1 X81.309 Y108.76 E.06958
G1 X79.48 Y107.604 E.06958
G1 X77.71 Y106.359 E.06958
G1 X76.005 Y105.027 E.06959
G1 X74.368 Y103.612 E.06958
G1 X72.804 Y102.117 E.06958
G1 X71.316 Y100.546 E.06958
G1 X70.3 Y99.36 E.05022
G1 X98.971 Y76.015 E1.18891
G3 X97.796 Y74.273 I6.919 J-5.934 E.06772
G3 X103.732 Y65.106 I5.769 J-2.77 E.42073
G3 X104.805 Y77.776 I-.173 J6.395 E.6004
G1 X104.042 Y77.915 E.02494
M204 S250
G1 X104.435 Y78.242 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6364.704
M204 S5000
G1 X110.319 Y114.761 E1.10182
G1 X108.364 Y115.027 E.05878
G1 X106.188 Y115.212 E.06503
G1 X104.006 Y115.289 E.06505
G1 X101.823 Y115.256 E.06502
G1 X99.644 Y115.115 E.06505
G1 X97.475 Y114.866 E.06504
G1 X95.321 Y114.509 E.06503
G1 X93.187 Y114.044 E.06504
G1 X91.08 Y113.474 E.06504
G1 X89.003 Y112.8 E.06503
G1 X86.963 Y112.023 E.06504
G1 X84.963 Y111.145 E.06504
G1 X83.01 Y110.169 E.06503
G1 X81.108 Y109.097 E.06504
G1 X79.262 Y107.931 E.06504
G1 X77.477 Y106.674 E.06504
G1 X75.756 Y105.33 E.06504
G1 X74.104 Y103.902 E.06504
G1 X72.526 Y102.394 E.06504
G1 X71.024 Y100.808 E.06504
G1 X69.741 Y99.31 E.05878
G1 X98.425 Y75.954 E1.10182
G3 X103.74 Y64.714 I5.148 J-4.442 E.46731
G3 X104.494 Y78.234 I-.192 J6.792 E.60183
; WIPE_START
M204 S6000
G1 X104.809 Y80.209 E-.76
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
G1 X0 Y90.0001 F18000 ; move to safe pos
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




G1 X105.568 Y77.395 F42000
G1 Z1.4
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.42324
G1 F6310.475
M204 S6000
G1 X105.364 Y77.192 E.00866
G1 X104.888 Y77.253 E.01442
G1 X105.015 Y77.38 E.00538
G3 X104.576 Y77.479 I-.972 J-3.279 E.01352
G1 X104.412 Y77.315 E.00696
G3 X103.934 Y77.375 I-.635 J-3.17 E.0145
G1 X104.121 Y77.562 E.00796
G1 X103.666 Y77.645 E.0139
G1 X103.399 Y77.378 E.01133
G3 X102.816 Y77.333 I-.052 J-3.127 E.01759
G1 X103.695 Y78.212 E.03733
G1 X103.798 Y78.853 E.01951
G1 X102.157 Y77.212 E.06973
G3 X101.366 Y76.958 I1.675 J-6.587 E.02499
G1 X103.902 Y79.494 E.10775
G1 X104.005 Y80.135 E.01951
G1 X98.202 Y74.332 E.24655
G1 X98.336 Y74.573 E.00826
G2 X98.627 Y75.027 I3.164 J-1.709 E.01622
G1 X99.433 Y76.068 E.03956
G1 X99.415 Y76.083 E.00069
G1 X104.108 Y80.776 E.19941
G1 X104.212 Y81.418 E.01951
G1 X99.118 Y76.324 E.2164
G1 X98.822 Y76.566 E.01149
G1 X104.315 Y82.059 E.23338
G1 X104.418 Y82.7 E.01951
G1 X98.526 Y76.807 E.25037
G1 X98.229 Y77.049 E.01149
G1 X104.522 Y83.341 E.26735
G1 X104.625 Y83.982 E.01951
G1 X97.933 Y77.29 E.28434
G1 X97.636 Y77.531 E.01149
G1 X104.728 Y84.623 E.30132
G1 X104.832 Y85.265 E.01951
G1 X97.34 Y77.773 E.31831
G1 X97.043 Y78.014 E.01149
G1 X104.935 Y85.906 E.33529
G1 X105.038 Y86.547 E.01951
G1 X96.747 Y78.255 E.35228
G1 X96.45 Y78.497 E.01149
G1 X105.142 Y87.188 E.36926
G1 X105.245 Y87.829 E.01951
G1 X96.154 Y78.738 E.38625
G1 X95.857 Y78.98 E.01149
G1 X105.348 Y88.471 E.40323
G1 X105.452 Y89.112 E.01951
G1 X95.561 Y79.221 E.42022
G1 X95.264 Y79.462 E.01149
G1 X105.555 Y89.753 E.4372
G1 X105.658 Y90.394 E.01951
G1 X94.968 Y79.704 E.45419
G1 X94.671 Y79.945 E.01149
G1 X105.761 Y91.035 E.47117
G1 X105.865 Y91.676 E.01951
G1 X94.375 Y80.187 E.48816
G1 X94.079 Y80.428 E.01149
M73 P72 R4
G1 X105.968 Y92.318 E.50515
G1 X106.071 Y92.959 E.01951
G1 X93.782 Y80.669 E.52213
G1 X93.486 Y80.911 E.01149
G1 X106.175 Y93.6 E.53912
G1 X106.278 Y94.241 E.01951
G1 X93.189 Y81.152 E.5561
G1 X92.893 Y81.394 E.01149
G1 X106.381 Y94.882 E.57309
G1 X106.485 Y95.523 E.01951
G1 X92.596 Y81.635 E.59007
G1 X92.3 Y81.876 E.01149
G1 X106.588 Y96.165 E.60706
G1 X106.691 Y96.806 E.01951
G1 X92.003 Y82.118 E.62404
G1 X91.707 Y82.359 E.01149
G1 X106.795 Y97.447 E.64103
G1 X106.898 Y98.088 E.01951
G1 X91.41 Y82.6 E.65801
G1 X91.114 Y82.842 E.01149
G1 X107.001 Y98.729 E.675
G1 X107.105 Y99.37 E.01951
G1 X90.817 Y83.083 E.69198
G1 X90.521 Y83.325 E.01149
G1 X107.208 Y100.012 E.70897
G1 X107.311 Y100.653 E.01951
G1 X90.225 Y83.566 E.72595
G1 X89.928 Y83.807 E.01149
G1 X107.414 Y101.294 E.74294
G1 X107.518 Y101.935 E.01951
G1 X89.632 Y84.049 E.75992
G1 X89.335 Y84.29 E.01149
G1 X107.621 Y102.576 E.77691
G1 X107.724 Y103.217 E.01951
G1 X89.039 Y84.532 E.79389
G1 X88.742 Y84.773 E.01149
G1 X107.828 Y103.859 E.81088
G1 X107.931 Y104.5 E.01951
G1 X88.446 Y85.014 E.82786
G1 X88.149 Y85.256 E.01149
G1 X108.034 Y105.141 E.84485
G1 X108.138 Y105.782 E.01951
G1 X87.853 Y85.497 E.86183
G1 X87.556 Y85.739 E.01149
G1 X108.241 Y106.423 E.87882
G1 X108.344 Y107.064 E.01951
G1 X87.26 Y85.98 E.8958
G1 X86.963 Y86.221 E.01149
G1 X108.448 Y107.706 E.91279
G1 X108.551 Y108.347 E.01951
G1 X86.667 Y86.463 E.92977
G1 X86.371 Y86.704 E.01149
G1 X108.654 Y108.988 E.94676
G1 X108.758 Y109.629 E.01951
G1 X86.074 Y86.946 E.96374
G1 X85.778 Y87.187 E.01149
G1 X108.861 Y110.27 E.98073
G1 X108.964 Y110.911 E.01951
G1 X85.481 Y87.428 E.99772
G1 X85.185 Y87.67 E.01149
G1 X109.068 Y111.553 E1.0147
G1 X109.171 Y112.194 E.01951
G1 X84.888 Y87.911 E1.03169
G1 X84.592 Y88.152 E.01149
G1 X109.274 Y112.835 E1.04867
G1 X109.377 Y113.476 E.01951
G1 X84.295 Y88.394 E1.06566
G1 X83.999 Y88.635 E.01149
G1 X109.481 Y114.117 E1.08264
G1 X109.485 Y114.143 E.00078
G1 X109.03 Y114.204 E.01379
G1 X83.702 Y88.877 E1.07609
G1 X83.406 Y89.118 E.01149
G1 X108.557 Y114.269 E1.06857
G3 X108.074 Y114.324 I-.792 J-4.813 E.01461
G1 X83.109 Y89.359 E1.06064
G1 X82.813 Y89.601 E.01149
G1 X107.578 Y114.366 E1.05218
G1 X107.082 Y114.408 E.01494
G1 X82.517 Y89.842 E1.04372
G1 X82.22 Y90.084 E.01149
G1 X106.587 Y114.45 E1.03526
G3 X106.088 Y114.49 I-.647 J-4.986 E.01502
G1 X81.924 Y90.325 E1.02668
G1 X81.627 Y90.566 E.01149
G1 X105.569 Y114.508 E1.0172
G1 X105.049 Y114.526 E.01562
G1 X81.331 Y90.808 E1.00772
G1 X81.034 Y91.049 E.01149
G1 X104.53 Y114.545 E.99824
G1 X104.01 Y114.563 E.01562
G1 X80.738 Y91.291 E.98876
G1 X80.441 Y91.532 E.01149
G1 X103.465 Y114.555 E.97819
M73 P73 R4
G1 X102.919 Y114.547 E.0164
G1 X80.145 Y91.773 E.96759
G1 X79.848 Y92.015 E.01149
G1 X102.373 Y114.539 E.95699
G3 X101.826 Y114.53 I-.18 J-5.468 E.01645
G1 X79.552 Y92.256 E.94633
G1 X79.255 Y92.498 E.01149
G1 X101.25 Y114.493 E.9345
G1 X100.675 Y114.455 E.01731
G1 X78.959 Y92.739 E.92266
G1 X78.662 Y92.98 E.01149
G1 X100.1 Y114.418 E.91082
G3 X99.515 Y114.37 I.185 J-5.895 E.01766
G1 X78.366 Y93.222 E.89854
G1 X78.07 Y93.463 E.01149
G1 X98.907 Y114.301 E.88532
G1 X98.299 Y114.231 E.01838
G1 X77.773 Y93.704 E.87209
G1 X77.477 Y93.946 E.01149
G1 X97.692 Y114.161 E.85886
G3 X97.054 Y114.061 I.682 J-6.437 E.0194
G1 X77.18 Y94.187 E.84436
G1 X76.884 Y94.429 E.01149
G1 X96.409 Y113.954 E.82956
G1 X95.764 Y113.847 E.01964
G1 X76.587 Y94.67 E.81476
G1 X76.291 Y94.911 E.01149
G1 X95.097 Y113.718 E.79901
G1 X94.41 Y113.568 E.02114
G1 X75.994 Y95.153 E.7824
G1 X75.698 Y95.394 E.01149
G1 X93.722 Y113.419 E.76579
G3 X93.011 Y113.246 I1.379 J-7.21 E.02199
G1 X75.401 Y95.636 E.74819
G1 X75.105 Y95.877 E.01149
G1 X92.274 Y113.046 E.72946
G1 X91.537 Y112.847 E.02294
G1 X74.808 Y96.118 E.71073
G1 X74.512 Y96.36 E.01149
G1 X90.761 Y112.608 E.69035
G1 X89.964 Y112.35 E.02516
G1 X74.216 Y96.601 E.6691
G1 X73.919 Y96.843 E.01149
G1 X89.161 Y112.084 E.64756
G1 X88.292 Y111.753 E.02792
G1 X73.623 Y97.084 E.62325
G1 X73.326 Y97.325 E.01149
G1 X87.423 Y111.423 E.59895
G3 X86.484 Y111.021 I3.557 J-9.62 E.03071
G1 X73.03 Y97.567 E.57162
G1 X72.733 Y97.808 E.01149
G1 X85.525 Y110.6 E.54348
G3 X84.48 Y110.093 I4.555 J-10.719 E.0349
G1 X72.437 Y98.049 E.5117
M73 P74 R4
G1 X72.14 Y98.291 E.01149
G1 X83.405 Y109.556 E.4786
G1 X82.18 Y108.868 E.04221
G1 X71.844 Y98.532 E.43913
G1 X71.547 Y98.774 E.01149
G1 X80.848 Y108.075 E.39517
G1 X79.665 Y107.327 E.04205
G1 X79.321 Y107.085 E.01262
G1 X71.251 Y99.015 E.34288
G1 X70.954 Y99.256 E.01149
G1 X77.364 Y105.666 E.27233
G1 X76.216 Y104.77 E.04376
G1 X74.592 Y103.366 E.06449
G1 X73.089 Y101.929 E.06248
G1 X70.537 Y99.377 E.10841
; WIPE_START
G1 X71.952 Y100.791 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X77.556 Y95.61 Z1.8 F42000
G1 X100.246 Y74.633 Z1.8
G1 Z1.4
G1 E.8 F1800
; LINE_WIDTH: 0.42283
G1 F6317.285
M204 S6000
G1 X101.207 Y75.594 E.04077
G1 X101.884 Y75.906 E.02236
G1 X102.132 Y75.982 E.00779
G1 X100.129 Y73.979 E.08501
G1 X99.968 Y73.747 E.00846
G1 X99.762 Y73.379 E.01265
G1 X99.554 Y72.867 E.0166
G1 X102.904 Y76.217 E.14219
M73 P74 R3
G1 X103.612 Y76.432 E.02221
G2 X103.633 Y76.408 I-.003 J-.023 E.00105
G1 X99.378 Y72.153 E.18058
G1 X99.331 Y71.755 E.01204
G1 X99.329 Y71.567 E.00564
G1 X103.781 Y76.019 E.18894
G1 X103.853 Y75.831 E.00605
G1 X104.011 Y75.711 E.00594
G1 X99.352 Y71.053 E.19773
G1 X99.426 Y70.59 E.01407
G1 X104.473 Y75.636 E.21419
G1 X104.895 Y75.521 E.01312
G1 X99.542 Y70.168 E.22718
G1 X99.692 Y69.781 E.01246
G1 X105.282 Y75.371 E.23724
G1 X105.639 Y75.19 E.012
G1 X99.872 Y69.424 E.24475
G1 X100.079 Y69.094 E.0117
G1 X105.969 Y74.983 E.24996
G1 X106.274 Y74.751 E.0115
G1 X100.312 Y68.789 E.25302
G1 X100.568 Y68.508 E.01141
G1 X106.554 Y74.494 E.25404
G1 X106.811 Y74.213 E.01141
G1 X100.849 Y68.251 E.25302
G1 X101.154 Y68.019 E.0115
G1 X107.043 Y73.908 E.24996
G1 X107.25 Y73.578 E.0117
G1 X101.483 Y67.811 E.24475
G1 X101.841 Y67.631 E.012
G1 X107.43 Y73.221 E.23724
G1 X107.58 Y72.834 E.01246
G1 X102.228 Y67.481 E.22717
G1 X102.649 Y67.366 E.01312
G1 X107.696 Y72.412 E.21418
G1 X107.77 Y71.949 E.01407
G1 X103.112 Y67.29 E.19773
G1 X103.27 Y67.171 E.00594
G1 X103.341 Y66.983 E.00605
G1 X107.793 Y71.435 E.18894
G1 X107.791 Y71.246 E.00566
G1 X107.748 Y70.852 E.0119
G1 X103.489 Y66.594 E.18072
G3 X103.51 Y66.57 I.023 J-.001 E.00104
G1 X104.218 Y66.785 E.02222
G1 X107.568 Y70.135 E.14216
G1 X107.36 Y69.623 E.01659
G1 X107.155 Y69.255 E.01265
G1 X106.993 Y69.023 E.00849
G1 X104.991 Y67.02 E.08498
G1 X105.239 Y67.096 E.00779
G1 X105.916 Y67.408 E.02237
G1 X106.876 Y68.368 E.04075
M204 S10000
G1 X107.782 Y73.397 F42000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5895.652
M204 S6000
G2 X108.175 Y71.826 I-4.009 J-1.838 E.05237
G1 X109.516 Y70.485 E.06098
G3 X109.597 Y71.217 I-3.609 J.771 E.02371
G1 X107.563 Y69.183 E.09249
G2 X107.069 Y68.487 I-4.067 J2.368 E.02749
G1 X107.307 Y67.862 E.02151
G1 X107.267 Y67.766 E.00334
M204 S10000
G1 X108.277 Y75.279 F42000
G1 F5895.652
M204 S6000
G3 X107.102 Y76.397 I-6.719 J-5.889 E.05224
G1 X106.083 Y75.378 E.04635
G3 X104.173 Y76.09 I-2.575 J-3.987 E.06604
G1 X103.937 Y76.71 E.02132
G1 X103.646 Y76.853 E.01044
G1 X103.265 Y76.736 E.01282
G1 X103.036 Y76.965 E.01041
G3 X99.496 Y75.196 I.514 J-5.454 E.13021
G1 X98.397 Y73.928 E.05395
G1 X99.219 Y73.106 E.03738
G3 X99.684 Y68.979 I4.314 J-1.603 E.13854
G1 X98.663 Y67.958 E.04643
G3 X103.843 Y65.462 I4.925 J3.597 E.19253
G1 X104.992 Y66.611 E.05224
G3 X105.528 Y66.797 I-.455 J2.17 E.0183
G1 X106.242 Y66.083 E.03247
G3 X107.588 Y66.989 I-2.746 J5.537 E.05234
; CHANGE_LAYER
; Z_HEIGHT: 1.6
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F5895.652
G1 X107.093 Y66.59 E-.24167
G1 X106.242 Y66.083 E-.37657
G1 X105.978 Y66.347 E-.14177
; WIPE_END
G1 E-.03999 F1800
; layer num/total_layer_count: 8/27
; update layer progress
M73 L8
M991 S0 P7 ;notify layer change
M106 S102
; OBJECT_ID: 15
M204 S10000
G17
G3 Z1.8 I-1.199 J-.206 P1  F42000
G1 X103.987 Y77.928 Z1.8
G1 Z1.6
G1 E.8 F1800
; FEATURE: Inner wall
G1 F5895.652
M204 S6000
G1 X109.868 Y114.427 E1.18881
G1 X108.321 Y114.637 E.05022
G1 X106.165 Y114.821 E.06958
G1 X104.002 Y114.896 E.06959
G1 X101.839 Y114.865 E.06956
G1 X99.679 Y114.725 E.0696
G1 X97.529 Y114.477 E.06958
G1 X95.395 Y114.123 E.06958
G1 X93.28 Y113.663 E.06959
G1 X91.191 Y113.098 E.06958
M73 P75 R3
G1 X89.134 Y112.43 E.06957
G1 X87.111 Y111.66 E.06959
G1 X85.13 Y110.79 E.06959
G1 X83.194 Y109.823 E.06958
G1 X81.31 Y108.76 E.06958
G1 X79.48 Y107.604 E.06959
G1 X77.71 Y106.359 E.06957
G1 X76.005 Y105.027 E.06959
G1 X74.368 Y103.612 E.06958
G1 X72.804 Y102.117 E.06958
G1 X71.316 Y100.546 E.06958
G1 X70.3 Y99.36 E.05022
G1 X98.971 Y76.015 E1.18893
G3 X97.802 Y74.286 I6.941 J-5.954 E.06727
G3 X103.912 Y65.113 I5.768 J-2.779 E.42682
G3 X104.791 Y77.779 I-.36 J6.388 E.59471
G1 X104.042 Y77.915 E.0245
M204 S250
G1 X104.435 Y78.242 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6364.704
M204 S5000
G1 X110.319 Y114.761 E1.10183
G1 X108.364 Y115.027 E.05878
G1 X106.188 Y115.212 E.06503
G1 X104.006 Y115.289 E.06505
G1 X101.823 Y115.256 E.06502
G1 X99.644 Y115.115 E.06505
G1 X97.475 Y114.866 E.06504
G1 X95.321 Y114.509 E.06503
G1 X93.187 Y114.044 E.06504
G1 X91.08 Y113.474 E.06504
G1 X89.003 Y112.8 E.06503
G1 X86.963 Y112.023 E.06504
G1 X84.963 Y111.145 E.06504
G1 X83.01 Y110.169 E.06503
G1 X81.108 Y109.097 E.06503
G1 X79.262 Y107.931 E.06504
G1 X77.477 Y106.674 E.06503
G1 X75.756 Y105.33 E.06504
G1 X74.104 Y103.902 E.06504
G1 X72.526 Y102.394 E.06504
G1 X71.024 Y100.808 E.06504
G1 X69.741 Y99.31 E.05878
G1 X98.425 Y75.954 E1.10183
G3 X103.935 Y64.722 I5.143 J-4.444 E.47327
G3 X104.494 Y78.234 I-.38 J6.783 E.59636
; WIPE_START
M204 S6000
G1 X104.809 Y80.209 E-.76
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
G1 X0 Y90.0001 F18000 ; move to safe pos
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




G1 X104.304 Y77.701 F42000
G1 Z1.6
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.42125
G1 F6343.668
M204 S6000
G1 X109.543 Y72.461 E.22144
G1 X109.389 Y73.151 E.0211
G1 X105.208 Y77.332 E.17672
G2 X106.053 Y77.022 I-1.961 J-6.652 E.02692
G1 X109.083 Y73.991 E.12809
G3 X108.209 Y75.395 I-5.969 J-2.744 E.04955
G1 X106.779 Y76.83 E.06056
M204 S10000
G1 X99.115 Y75.934 F42000
G1 F6343.668
M204 S6000
G1 X107.84 Y67.209 E.36875
G2 X107.561 Y66.953 I-1.415 J1.265 E.01134
G1 X99.004 Y75.51 E.36163
G1 X98.772 Y75.207 E.01141
G1 X107.271 Y66.708 E.35921
G2 X106.961 Y66.483 I-1.475 J1.714 E.01147
G1 X98.542 Y74.902 E.35583
G3 X98.337 Y74.572 I2.392 J-1.715 E.01162
G1 X106.63 Y66.279 E.35053
G2 X106.285 Y66.089 I-1.214 J1.801 E.01179
G1 X98.145 Y74.228 E.34401
G1 X97.976 Y73.863 E.01205
G1 X105.92 Y65.918 E.33576
G2 X105.531 Y65.772 I-1.056 J2.22 E.01243
G1 X97.83 Y73.474 E.3255
G3 X97.705 Y73.064 I4.754 J-1.678 E.01281
G1 X105.124 Y65.644 E.31359
G2 X104.685 Y65.549 I-.694 J2.144 E.01347
G1 X97.607 Y72.626 E.29912
G3 X97.536 Y72.162 I4.232 J-.883 E.01404
G1 X104.218 Y65.481 E.28239
G2 X103.72 Y65.444 I-.452 J2.721 E.01495
G1 X97.501 Y71.662 E.26281
G3 X97.513 Y71.116 I7.181 J-.127 E.01633
G1 X103.178 Y65.451 E.23944
G2 X102.572 Y65.522 I.171 J4.075 E.01826
G1 X97.587 Y70.507 E.21069
G3 X97.737 Y69.821 I4.113 J.545 E.02101
G1 X101.878 Y65.681 E.17498
G2 X101.025 Y65.999 I1.51 J5.356 E.02723
G1 X98.049 Y68.974 E.12576
G3 X99.291 Y67.197 I5.733 J2.685 E.06512
G1 X100.294 Y66.194 E.04238
; WIPE_START
G1 X99.291 Y67.197 E-.53883
G1 X98.901 Y67.628 E-.22118
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X93.846 Y73.347 Z2 F42000
G1 X70.681 Y99.553 Z2
G1 Z1.6
G1 E.8 F1800
G1 F6343.668
M204 S6000
G1 X71.076 Y99.157 E.01672
G1 X73.956 Y96.812 E.111
G1 X71.048 Y99.721 E.12293
G1 X71.295 Y100.009 E.01134
G1 X76.837 Y94.467 E.23422
G1 X79.717 Y92.122 E.111
G1 X71.542 Y100.297 E.34552
G2 X71.801 Y100.573 I2.886 J-2.449 E.01132
G1 X82.597 Y89.777 E.4563
G1 X85.477 Y87.432 E.111
G1 X72.061 Y100.848 E.56703
G1 X72.321 Y101.123 E.01131
G1 X88.357 Y85.087 E.67776
G1 X91.237 Y82.741 E.111
G1 X72.581 Y101.398 E.78849
G1 X72.842 Y101.672 E.01131
G1 X94.118 Y80.396 E.89922
G1 X96.998 Y78.051 E.111
G1 X73.105 Y101.944 E1.00981
G1 X73.379 Y102.205 E.01131
G1 X108.098 Y67.486 E1.46738
G3 X108.344 Y67.775 I-1.802 J1.784 E.01135
G1 X73.652 Y102.467 E1.46621
G1 X73.926 Y102.728 E.01131
G1 X108.567 Y68.087 E1.46409
G3 X108.772 Y68.417 I-1.553 J1.192 E.01163
G1 X74.199 Y102.99 E1.46118
G1 X74.473 Y103.251 E.01131
G1 X108.964 Y68.761 E1.45773
G3 X109.138 Y69.121 I-2.036 J1.207 E.01199
G1 X74.754 Y103.505 E1.45322
G1 X75.041 Y103.753 E.01134
G1 X109.282 Y69.512 E1.44718
G3 X109.41 Y69.919 I-2.192 J.912 E.01277
G1 X75.328 Y104.001 E1.44045
G1 X75.615 Y104.25 E.01134
G1 X109.509 Y70.355 E1.43252
G3 X109.584 Y70.815 I-2.259 J.604 E.01395
G1 X75.902 Y104.498 E1.42356
G1 X76.189 Y104.746 E.01134
G1 X109.619 Y71.316 E1.4129
G3 X109.609 Y71.86 I-2.728 J.223 E.01631
G1 X76.488 Y104.982 E1.39984
G1 X76.788 Y105.216 E.01139
G1 X103.709 Y78.296 E1.13777
G1 X103.783 Y78.757 E.01395
G1 X77.089 Y105.451 E1.12821
G1 X77.389 Y105.686 E.01139
G1 X103.857 Y79.217 E1.11865
G1 X103.931 Y79.678 E.01395
G1 X77.689 Y105.92 E1.10909
G2 X77.994 Y106.151 I2.463 J-2.928 E.01142
G1 X104.006 Y80.139 E1.09938
G1 X104.08 Y80.6 E.01395
G1 X78.308 Y106.372 E1.08924
G1 X78.622 Y106.593 E.01148
G1 X104.154 Y81.061 E1.07911
G1 X104.228 Y81.521 E.01395
G1 X78.936 Y106.814 E1.06897
G1 X79.25 Y107.035 E.01148
G1 X104.303 Y81.982 E1.05884
M73 P76 R3
G1 X104.377 Y82.443 E.01395
G1 X79.564 Y107.256 E1.0487
G2 X79.887 Y107.468 I2.279 J-3.131 E.01156
G1 X104.451 Y82.904 E1.03817
G1 X104.525 Y83.365 E.01395
G1 X80.215 Y107.675 E1.02745
G1 X80.543 Y107.882 E.01159
G1 X104.6 Y83.825 E1.01673
G1 X104.674 Y84.286 E.01395
G1 X80.871 Y108.089 E1.006
G1 X81.199 Y108.296 E.01159
G1 X104.748 Y84.747 E.99528
G1 X104.822 Y85.208 E.01395
G1 X81.529 Y108.501 E.98448
G1 X81.871 Y108.694 E.01174
G1 X104.897 Y85.669 E.97315
G1 X104.971 Y86.129 E.01395
G1 X82.213 Y108.887 E.96183
G1 X82.555 Y109.08 E.01174
G1 X105.045 Y86.59 E.95051
G1 X105.119 Y87.051 E.01395
G1 X82.898 Y109.273 E.93919
G1 X83.24 Y109.466 E.01174
G1 X105.194 Y87.512 E.92787
G1 X105.268 Y87.972 E.01395
G1 X83.592 Y109.649 E.91613
G1 X83.948 Y109.827 E.01192
G1 X105.342 Y88.433 E.90419
G1 X105.416 Y88.894 E.01395
G1 X84.305 Y110.005 E.89225
G1 X84.662 Y110.184 E.01192
G1 X105.491 Y89.355 E.88032
G1 X105.565 Y89.816 E.01395
G1 X85.018 Y110.362 E.86838
G2 X85.38 Y110.536 I1.923 J-3.531 E.01198
G1 X105.639 Y90.276 E.85625
G1 X105.713 Y90.737 E.01395
G1 X85.751 Y110.699 E.84368
G1 X86.123 Y110.862 E.01214
G1 X105.788 Y91.198 E.8311
G1 X105.862 Y91.659 E.01395
G1 X86.495 Y111.026 E.81853
M73 P77 R3
G1 X86.867 Y111.189 E.01214
G1 X105.936 Y92.12 E.80595
G1 X106.01 Y92.58 E.01395
G1 X87.239 Y111.352 E.79337
G1 X87.626 Y111.5 E.01239
G1 X106.085 Y93.041 E.78013
G1 X106.159 Y93.502 E.01395
G1 X88.014 Y111.647 E.7669
G1 X88.401 Y111.795 E.01239
G1 X106.233 Y93.963 E.75366
G1 X106.307 Y94.424 E.01395
G1 X88.789 Y111.942 E.74042
G1 X89.176 Y112.09 E.01239
G1 X106.382 Y94.884 E.72718
G1 X106.456 Y95.345 E.01395
G1 X89.577 Y112.224 E.71337
G1 X89.981 Y112.355 E.01269
G1 X106.53 Y95.806 E.69944
G1 X106.604 Y96.267 E.01395
G1 X90.385 Y112.486 E.68551
G1 X90.789 Y112.617 E.01269
G1 X106.679 Y96.728 E.67157
G1 X106.753 Y97.188 E.01395
G1 X91.193 Y112.749 E.65764
G2 X91.61 Y112.866 I1.391 J-4.125 E.01296
G1 X106.827 Y97.649 E.64315
G1 X106.901 Y98.11 E.01395
G1 X92.031 Y112.98 E.62849
G1 X92.452 Y113.094 E.01304
G1 X106.976 Y98.571 E.61383
G1 X107.05 Y99.031 E.01395
G1 X92.873 Y113.208 E.59916
G1 X93.294 Y113.322 E.01304
G1 X107.124 Y99.492 E.5845
G1 X107.198 Y99.953 E.01395
G1 X93.731 Y113.42 E.56919
G1 X94.17 Y113.516 E.01344
G1 X107.273 Y100.414 E.55375
G1 X107.347 Y100.875 E.01395
G1 X94.61 Y113.612 E.53832
G1 X95.049 Y113.707 E.01344
G1 X107.421 Y101.335 E.52288
G1 X107.495 Y101.796 E.01395
G1 X95.49 Y113.801 E.50739
G1 X95.949 Y113.878 E.0139
G1 X107.57 Y102.257 E.49114
G1 X107.644 Y102.718 E.01395
G1 X96.408 Y113.954 E.47488
G1 X96.867 Y114.03 E.0139
G1 X107.718 Y103.179 E.45862
G1 X107.792 Y103.639 E.01395
G1 X97.326 Y114.106 E.44236
G2 X97.794 Y114.173 I.902 J-4.664 E.01415
G1 X107.867 Y104.1 E.4257
G1 X107.941 Y104.561 E.01395
G1 X98.274 Y114.228 E.40856
G1 X98.754 Y114.283 E.01443
G1 X108.015 Y105.022 E.39142
G1 X108.089 Y105.483 E.01395
G1 X99.234 Y114.338 E.37427
M73 P78 R3
G2 X99.714 Y114.393 I.776 J-4.653 E.01445
G1 X108.164 Y105.943 E.35712
G1 X108.238 Y106.404 E.01395
G1 X100.216 Y114.426 E.33902
G1 X100.719 Y114.458 E.01505
G1 X108.312 Y106.865 E.32092
G1 X108.386 Y107.326 E.01395
G1 X101.221 Y114.491 E.30282
G1 X101.724 Y114.523 E.01505
G1 X108.461 Y107.786 E.28472
G1 X108.535 Y108.247 E.01395
G1 X102.245 Y114.537 E.26584
G1 X102.772 Y114.545 E.01576
G1 X108.609 Y108.708 E.24669
G1 X108.683 Y109.169 E.01395
G1 X103.299 Y114.553 E.22755
G1 X103.827 Y114.561 E.01576
G1 X108.758 Y109.63 E.2084
G1 X108.832 Y110.09 E.01395
G1 X104.372 Y114.55 E.18848
G1 X104.927 Y114.531 E.01658
G1 X108.906 Y110.551 E.16818
G1 X108.98 Y111.012 E.01395
G1 X105.481 Y114.511 E.14789
G1 X106.036 Y114.492 E.01658
G1 X109.055 Y111.473 E.12759
G1 X109.129 Y111.934 E.01395
G1 X106.615 Y114.448 E.10626
G1 X107.199 Y114.398 E.01754
G1 X109.203 Y112.394 E.08468
G1 X109.277 Y112.855 E.01395
G1 X107.784 Y114.348 E.0631
G2 X108.374 Y114.293 I-.253 J-5.929 E.01771
G1 X109.352 Y113.316 E.04131
G1 X109.426 Y113.777 E.01395
G1 X108.795 Y114.407 E.02666
; CHANGE_LAYER
; Z_HEIGHT: 1.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F6343.668
G1 X109.426 Y113.777 E-.33897
G1 X109.352 Y113.316 E-.17736
G1 X108.898 Y113.769 E-.24368
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 9/27
; update layer progress
M73 L9
M991 S0 P8 ;notify layer change
; OBJECT_ID: 15
M204 S10000
G17
G3 Z2 I1.206 J-.165 P1  F42000
G1 X103.988 Y77.938 Z2
G1 Z1.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F5895.652
M204 S6000
G1 X109.868 Y114.427 E1.1885
G1 X108.321 Y114.637 E.05022
G1 X106.165 Y114.821 E.06958
G1 X104.002 Y114.896 E.06959
G1 X101.839 Y114.865 E.06956
G1 X99.679 Y114.725 E.0696
G1 X97.529 Y114.477 E.06958
G1 X95.395 Y114.123 E.06958
G1 X93.28 Y113.663 E.06959
G1 X91.191 Y113.098 E.06958
G1 X89.134 Y112.43 E.06957
G1 X87.111 Y111.66 E.06959
G1 X85.13 Y110.79 E.06959
G1 X83.194 Y109.823 E.06958
G1 X81.309 Y108.76 E.06958
G1 X79.48 Y107.604 E.06958
G1 X77.71 Y106.359 E.06958
G1 X76.005 Y105.027 E.06959
G1 X74.368 Y103.612 E.06958
G1 X72.804 Y102.117 E.06958
G1 X71.316 Y100.546 E.06958
G1 X70.3 Y99.36 E.05022
G1 X98.972 Y76.014 E1.18895
G3 X97.808 Y74.298 I6.965 J-5.976 E.06682
G3 X103.926 Y65.114 I5.755 J-2.796 E.42791
G3 X104.778 Y77.781 I-.368 J6.387 E.59498
G1 X104.032 Y77.916 E.02437
M204 S250
G1 X104.435 Y78.242 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6364.704
M204 S5000
G1 X110.319 Y114.761 E1.10183
G1 X108.364 Y115.027 E.05878
G1 X106.188 Y115.212 E.06503
G1 X104.006 Y115.289 E.06505
G1 X101.823 Y115.256 E.06502
G1 X99.644 Y115.115 E.06505
G1 X97.475 Y114.866 E.06504
G1 X95.321 Y114.509 E.06503
G1 X93.187 Y114.044 E.06504
G1 X91.08 Y113.474 E.06504
G1 X89.003 Y112.8 E.06503
G1 X86.963 Y112.023 E.06504
G1 X84.963 Y111.145 E.06504
G1 X83.01 Y110.169 E.06503
G1 X81.108 Y109.097 E.06504
G1 X79.262 Y107.931 E.06504
G1 X77.477 Y106.674 E.06504
G1 X75.756 Y105.33 E.06504
G1 X74.104 Y103.902 E.06504
G1 X72.526 Y102.394 E.06504
G1 X71.024 Y100.808 E.06504
G1 X69.741 Y99.31 E.05878
G1 X98.425 Y75.953 E1.10183
G3 X103.95 Y64.723 I5.152 J-4.44 E.47341
G3 X104.494 Y78.234 I-.395 J6.783 E.59594
; WIPE_START
M204 S6000
G1 X104.809 Y80.209 E-.76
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
G1 X0 Y90.0001 F18000 ; move to safe pos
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




G1 X108.85 Y68.215 F42000
G1 Z1.8
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.42081
G1 F6351.054
M204 S6000
G1 X107.781 Y67.147 E.0451
G2 X106.095 Y65.995 I-4.157 J4.276 E.06125
G1 X109.063 Y68.963 E.12528
G3 X109.383 Y69.818 I-4.437 J2.152 E.0273
G1 X105.248 Y65.683 E.17457
G2 X104.552 Y65.521 I-1.156 J3.393 E.02137
G1 X109.544 Y70.513 E.21073
G3 X109.605 Y71.108 I-3.619 J.674 E.0179
G1 X103.948 Y65.452 E.2388
G2 X103.402 Y65.44 I-.337 J2.935 E.01634
G1 X109.617 Y71.655 E.26236
G3 X109.586 Y72.158 I-2.531 J.098 E.01509
G1 X102.907 Y65.479 E.28195
G2 X102.437 Y65.544 I.16 J2.909 E.01417
G1 X109.517 Y72.624 E.29888
G3 X109.415 Y73.056 I-2.211 J-.295 E.01328
G1 X102.003 Y65.645 E.31287
G2 X101.591 Y65.767 I.603 J2.798 E.01285
G1 X109.29 Y73.466 E.32503
G3 X109.147 Y73.857 I-2.197 J-.581 E.01246
G1 X101.205 Y65.915 E.33527
G1 X100.84 Y66.085 E.01201
G1 X108.977 Y74.221 E.34348
G3 X108.785 Y74.564 I-1.94 J-.858 E.01174
G1 X100.493 Y66.272 E.35004
G2 X100.168 Y66.481 I1.239 J2.283 E.01155
G1 X108.582 Y74.895 E.35517
G1 X108.356 Y75.204 E.01142
G1 X99.857 Y66.704 E.35881
G2 X99.565 Y66.947 I1.459 J2.048 E.01134
G1 X108.113 Y75.496 E.36088
M73 P79 R3
G3 X107.86 Y75.776 I-1.531 J-1.127 E.01131
G1 X99.286 Y67.202 E.36196
G2 X99.026 Y67.477 I2.301 J2.438 E.01129
G1 X107.581 Y76.032 E.36115
G3 X107.29 Y76.275 I-1.363 J-1.333 E.01134
G1 X98.785 Y67.771 E.35902
G1 X98.558 Y68.077 E.0114
G1 X106.984 Y76.503 E.35571
G3 X106.654 Y76.708 I-1.187 J-1.545 E.01161
G1 X98.349 Y68.403 E.35059
G2 X98.164 Y68.753 I2.024 J1.293 E.01182
G1 X106.311 Y76.9 E.34392
G1 X105.948 Y77.071 E.01198
G1 X97.993 Y69.116 E.33584
G1 X97.84 Y69.497 E.01227
G1 X105.56 Y77.218 E.32592
G3 X105.154 Y77.346 I-.842 J-1.963 E.01274
G1 X97.714 Y69.906 E.31407
G2 X97.61 Y70.337 I3.143 J.984 E.01324
G1 X104.725 Y77.451 E.30035
G3 X104.273 Y77.534 I-.879 J-3.531 E.01372
G1 X97.544 Y70.805 E.28407
G2 X97.502 Y71.298 I2.952 J.498 E.01478
G1 X103.821 Y77.616 E.26672
G1 X103.605 Y77.654 E.00653
G1 X103.659 Y77.989 E.0101
G1 X97.512 Y71.842 E.25948
G2 X97.572 Y72.435 I3.971 J-.096 E.01783
G1 X103.762 Y78.626 E.26132
G1 X103.864 Y79.263 E.01926
G1 X97.719 Y73.117 E.25943
G2 X98.015 Y73.948 I7.493 J-2.203 E.02633
G1 X103.967 Y79.9 E.25127
G1 X104.07 Y80.537 E.01926
G1 X98.866 Y75.333 E.21967
G1 X99.434 Y76.068 E.02771
G1 X99.231 Y76.233 E.00781
G1 X104.172 Y81.174 E.20859
G1 X104.275 Y81.811 E.01926
G1 X98.937 Y76.473 E.22536
G1 X98.642 Y76.712 E.01134
G1 X104.378 Y82.448 E.24213
G1 X104.48 Y83.085 E.01926
G1 X98.347 Y76.952 E.2589
G1 X98.053 Y77.192 E.01134
G1 X104.583 Y83.722 E.27567
G1 X104.686 Y84.359 E.01926
G1 X97.758 Y77.432 E.29244
G1 X97.464 Y77.672 E.01134
G1 X104.788 Y84.996 E.30921
G1 X104.891 Y85.633 E.01926
G1 X97.169 Y77.912 E.32598
G1 X96.875 Y78.151 E.01134
G1 X104.994 Y86.27 E.34274
G1 X105.096 Y86.908 E.01926
G1 X96.58 Y78.391 E.35951
G1 X96.285 Y78.631 E.01134
G1 X105.199 Y87.545 E.37628
G1 X105.302 Y88.182 E.01926
G1 X95.991 Y78.871 E.39305
G1 X95.696 Y79.111 E.01134
G1 X105.404 Y88.819 E.40982
G1 X105.507 Y89.456 E.01926
G1 X95.402 Y79.351 E.42659
G1 X95.107 Y79.591 E.01134
G1 X105.61 Y90.093 E.44336
G1 X105.712 Y90.73 E.01926
G1 X94.813 Y79.83 E.46013
G1 X94.518 Y80.07 E.01134
G1 X105.815 Y91.367 E.47689
G1 X105.917 Y92.004 E.01926
G1 X94.223 Y80.31 E.49366
G1 X93.929 Y80.55 E.01134
G1 X106.02 Y92.641 E.51043
G1 X106.123 Y93.278 E.01926
G1 X93.634 Y80.79 E.5272
G1 X93.34 Y81.03 E.01134
G1 X106.225 Y93.915 E.54397
G1 X106.328 Y94.552 E.01926
G1 X93.045 Y81.27 E.56074
G1 X92.751 Y81.509 E.01134
G1 X106.431 Y95.189 E.57751
G1 X106.533 Y95.827 E.01926
G1 X92.456 Y81.749 E.59428
G1 X92.162 Y81.989 E.01134
G1 X106.636 Y96.464 E.61105
G1 X106.739 Y97.101 E.01926
G1 X91.867 Y82.229 E.62781
G1 X91.572 Y82.469 E.01134
G1 X106.841 Y97.738 E.64458
G1 X106.944 Y98.375 E.01926
G1 X91.278 Y82.709 E.66135
G1 X90.983 Y82.948 E.01134
G1 X107.047 Y99.012 E.67812
G1 X107.149 Y99.649 E.01926
G1 X90.689 Y83.188 E.69489
G1 X90.394 Y83.428 E.01134
G1 X107.252 Y100.286 E.71166
G1 X107.355 Y100.923 E.01926
G1 X90.1 Y83.668 E.72843
G1 X89.805 Y83.908 E.01134
G1 X107.457 Y101.56 E.7452
G1 X107.56 Y102.197 E.01926
G1 X89.51 Y84.148 E.76196
G1 X89.216 Y84.388 E.01134
G1 X107.663 Y102.834 E.77873
G1 X107.765 Y103.471 E.01926
G1 X88.921 Y84.627 E.7955
G1 X88.627 Y84.867 E.01134
G1 X107.868 Y104.108 E.81227
G1 X107.971 Y104.746 E.01926
G1 X88.332 Y85.107 E.82904
G1 X88.038 Y85.347 E.01134
G1 X108.073 Y105.383 E.84581
G1 X108.176 Y106.02 E.01926
G1 X87.743 Y85.587 E.86258
G1 X87.448 Y85.827 E.01134
G1 X108.279 Y106.657 E.87935
G1 X108.381 Y107.294 E.01926
G1 X87.154 Y86.066 E.89612
G1 X86.859 Y86.306 E.01134
G1 X108.484 Y107.931 E.91288
G1 X108.586 Y108.568 E.01926
G1 X86.565 Y86.546 E.92965
G1 X86.27 Y86.786 E.01134
G1 X108.689 Y109.205 E.94642
G1 X108.792 Y109.842 E.01926
G1 X85.976 Y87.026 E.96319
G1 X85.681 Y87.266 E.01134
G1 X108.894 Y110.479 E.97996
M73 P80 R3
G1 X108.997 Y111.116 E.01926
G1 X85.386 Y87.506 E.99673
G1 X85.092 Y87.745 E.01134
G1 X109.1 Y111.753 E1.0135
G1 X109.202 Y112.39 E.01926
G1 X84.797 Y87.985 E1.03027
G1 X84.503 Y88.225 E.01134
G1 X109.305 Y113.027 E1.04703
G1 X109.408 Y113.665 E.01926
G1 X84.208 Y88.465 E1.0638
G1 X83.914 Y88.705 E.01134
G1 X109.367 Y114.159 E1.07454
G1 X108.897 Y114.222 E.01418
G1 X83.619 Y88.945 E1.0671
G1 X83.324 Y89.185 E.01134
G1 X108.426 Y114.286 E1.05968
G3 X107.94 Y114.335 I-.729 J-4.841 E.01458
G1 X83.03 Y89.424 E1.0516
G1 X82.735 Y89.664 E.01134
G1 X107.448 Y114.377 E1.04324
G1 X106.955 Y114.419 E.01475
G1 X82.441 Y89.904 E1.03489
G1 X82.146 Y90.144 E.01134
G1 X106.463 Y114.461 E1.02654
G3 X105.962 Y114.494 I-.586 J-5.002 E.01499
G1 X81.852 Y90.384 E1.01783
G1 X81.557 Y90.624 E.01134
G1 X105.446 Y114.512 E1.00847
G1 X104.929 Y114.53 E.01542
G1 X81.262 Y90.863 E.99911
G1 X80.968 Y91.103 E.01134
G1 X104.413 Y114.549 E.98974
G3 X103.892 Y114.562 I-.391 J-5.224 E.01558
G1 X80.673 Y91.343 E.98017
G1 X80.379 Y91.583 E.01134
G1 X103.349 Y114.554 E.9697
G1 X102.807 Y114.546 E.01619
G1 X80.084 Y91.823 E.95924
G1 X79.79 Y92.063 E.01134
G1 X102.264 Y114.538 E.94878
G3 X101.715 Y114.523 I-.125 J-5.51 E.01641
G1 X79.495 Y92.303 E.93802
G1 X79.2 Y92.542 E.01134
G1 X101.144 Y114.486 E.92633
G1 X100.572 Y114.449 E.01709
G1 X78.906 Y92.782 E.91465
G1 X78.611 Y93.022 E.01134
G1 X100.001 Y114.412 E.90296
G3 X99.414 Y114.359 I.237 J-5.918 E.01761
G1 X78.317 Y93.262 E.8906
G1 X78.022 Y93.502 E.01134
G1 X98.81 Y114.289 E.87755
G1 X98.206 Y114.22 E.01814
G1 X77.728 Y93.742 E.86449
G1 X77.433 Y93.981 E.01134
G1 X97.602 Y114.15 E.85143
M73 P80 R2
G3 X96.963 Y114.046 I.725 J-6.428 E.01934
G1 X77.138 Y94.221 E.83689
G1 X76.844 Y94.461 E.01134
G1 X96.322 Y113.939 E.82228
G1 X95.682 Y113.833 E.01939
G1 X76.549 Y94.701 E.80767
M73 P81 R2
G1 X76.255 Y94.941 E.01134
G1 X95.013 Y113.699 E.79189
G1 X94.33 Y113.551 E.02087
G1 X75.96 Y95.181 E.77549
G1 X75.666 Y95.421 E.01134
G1 X93.647 Y113.402 E.75909
G3 X92.936 Y113.225 I1.421 J-7.225 E.0219
G1 X75.371 Y95.66 E.74149
G1 X75.077 Y95.9 E.01134
G1 X92.203 Y113.027 E.723
G1 X91.471 Y112.829 E.02265
G1 X74.782 Y96.14 E.70451
G1 X74.487 Y96.38 E.01134
G1 X90.694 Y112.587 E.68417
G1 X89.903 Y112.33 E.02484
G1 X74.193 Y96.62 E.66319
G1 X73.898 Y96.86 E.01134
G1 X89.099 Y112.061 E.64171
G1 X88.236 Y111.732 E.02757
G1 X73.604 Y97.099 E.61771
G1 X73.309 Y97.339 E.01134
G1 X87.373 Y111.403 E.59371
G3 X86.434 Y110.999 I3.583 J-9.613 E.03052
G1 X73.015 Y97.579 E.56652
G1 X72.72 Y97.819 E.01134
G1 X85.482 Y110.581 E.53874
G3 X84.439 Y110.072 I4.573 J-10.702 E.03465
G1 X72.425 Y98.059 E.50714
G1 X72.131 Y98.299 E.01134
G1 X83.37 Y109.538 E.47447
G1 X82.148 Y108.85 E.04188
G1 X71.836 Y98.539 E.43529
G1 X71.542 Y98.778 E.01134
G1 X80.82 Y108.056 E.39167
G1 X79.665 Y107.327 E.04077
G1 X79.297 Y107.068 E.01342
G1 X71.247 Y99.018 E.33984
G1 X70.953 Y99.258 E.01134
G1 X77.347 Y105.653 E.26996
G1 X76.216 Y104.77 E.04284
G1 X74.593 Y103.366 E.06408
G1 X73.082 Y101.922 E.06236
G1 X70.537 Y99.377 E.10743
; CHANGE_LAYER
; Z_HEIGHT: 2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F6351.054
G1 X71.952 Y100.792 E-.76
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 10/27
; update layer progress
M73 L10
M991 S0 P9 ;notify layer change
; OBJECT_ID: 15
M204 S10000
G17
G3 Z2.2 I.769 J.943 P1  F42000
G1 X102.348 Y76.019 Z2.2
G1 Z2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F5895.652
M204 S6000
G1 X102.116 Y75.95 E.00778
G3 X101.68 Y75.784 I1.446 J-4.452 E.015
G1 X100.278 Y75.127 E.04981
G1 X103.521 Y66.61 E.29304
G1 X105.006 Y67.052 E.04982
M73 P82 R2
G3 X105.442 Y67.217 I-1.446 J4.452 E.01499
G1 X106.844 Y67.875 E.04981
G1 X103.601 Y76.392 E.29305
G1 X102.406 Y76.036 E.0401
; WIPE_START
G1 X102.116 Y75.95 E-.1147
G1 X101.68 Y75.784 E-.17723
G1 X100.565 Y75.261 E-.46807
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X103.456 Y77.415 Z2.4 F42000
G1 Z2
G1 E.8 F1800
G1 F5895.652
M204 S6000
G1 X103.118 Y77.402 E.01087
G3 X99.182 Y75.487 I.464 J-5.957 E.14413
G1 X98.105 Y74.244 E.05287
G1 X97.872 Y74.433 E.00965
G3 X103.939 Y65.115 I5.706 J-2.919 E.43282
G3 X105.859 Y77.477 I-.393 J6.391 E.55813
G1 X105.809 Y77.169 E.01002
G1 X104.26 Y77.381 E.05028
G3 X103.688 Y77.419 I-.678 J-5.936 E.01843
G1 X103.516 Y77.416 E.00554
; WIPE_START
G1 X103.118 Y77.402 E-.15119
G1 X102.834 Y77.378 E-.10845
G1 X102.552 Y77.336 E-.1082
G1 X101.996 Y77.212 E-.21671
G1 X101.557 Y77.069 E-.17545
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X104.434 Y78.241 Z2.4 F42000
G1 Z2
G1 E.8 F1800
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6364.704
M204 S5000
G1 X110.319 Y114.761 E1.10185
G1 X108.364 Y115.027 E.05878
G1 X106.188 Y115.212 E.06504
G1 X104.006 Y115.289 E.06505
G1 X101.823 Y115.256 E.06502
G1 X99.644 Y115.115 E.06505
G1 X97.475 Y114.866 E.06504
G1 X95.321 Y114.509 E.06503
G1 X93.187 Y114.044 E.06504
G1 X91.08 Y113.474 E.06504
G1 X89.003 Y112.8 E.06503
G1 X86.963 Y112.023 E.06504
G1 X84.963 Y111.145 E.06504
G1 X83.01 Y110.169 E.06503
G1 X81.108 Y109.097 E.06503
G1 X79.262 Y107.931 E.06504
G1 X77.477 Y106.674 E.06503
G1 X75.756 Y105.33 E.06504
G1 X74.104 Y103.902 E.06504
G1 X72.526 Y102.394 E.06504
G1 X71.024 Y100.808 E.06504
G1 X69.741 Y99.31 E.05878
G1 X98.426 Y75.953 E1.10185
G3 X103.964 Y64.723 I5.141 J-4.445 E.47415
G3 X104.494 Y78.233 I-.409 J6.781 E.59549
; WIPE_START
M204 S6000
G1 X104.809 Y80.208 E-.76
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
G1 X0 Y90.0001 F18000 ; move to safe pos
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




G1 X103.704 Y75.497 F42000
G1 Z2
G1 E.8 F1800
; FEATURE: Top surface
G1 F6364.704
M204 S2000
G1 X103.17 Y76.031 E.02249
G1 X102.759 Y75.909
G1 X104.031 Y74.636 E.05362
G1 X104.359 Y73.775
G1 X102.347 Y75.787 E.08475
G1 X101.948 Y75.653
G1 X104.687 Y72.914 E.1154
G1 X105.015 Y72.053
G1 X101.578 Y75.49 E.14481
G1 X101.215 Y75.32
G1 X105.343 Y71.191 E.17392
G1 X105.671 Y70.33
G1 X100.852 Y75.15 E.20302
G1 X100.624 Y74.844
G1 X105.999 Y69.469 E.22643
G1 X106.327 Y68.608
G1 X100.952 Y73.983 E.22643
G1 X101.28 Y73.122
G1 X106.461 Y67.941 E.21825
G1 X106.098 Y67.771
G1 X101.608 Y72.261 E.18914
G1 X101.935 Y71.4
G1 X105.735 Y67.601 E.16003
G1 X105.372 Y67.43
G1 X102.263 Y70.538 E.13093
G1 X102.591 Y69.677
G1 X104.988 Y67.281 E.10094
G1 X104.579 Y67.157
G1 X102.919 Y68.816 E.0699
G1 X103.247 Y67.955
G1 X104.168 Y67.034 E.03877
M204 S10000
G1 X104.318 Y67.151 F42000
; FEATURE: Gap infill
; LINE_WIDTH: 0.0897761
G1 F15000
M204 S6000
G2 X104.199 Y67.042 I-.275 J.179 E.0006
; WIPE_START
G1 X104.318 Y67.151 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X107.722 Y67.804 Z2.4 F42000
G1 Z2
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.50945
G1 F5144.363
M204 S6000
G1 X107.967 Y68.056 E.01296
; LINE_WIDTH: 0.468922
G1 F5633.781
G3 X106.294 Y76.382 I-4.413 J3.444 E.3244
; WIPE_START
G1 X106.428 Y76.309 E-.0579
G1 X106.871 Y76.007 E-.20375
G1 X107.309 Y75.656 E-.21338
G1 X107.709 Y75.257 E-.21473
G1 X107.825 Y75.113 E-.07025
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X100.314 Y73.758 Z2.4 F42000
G1 X98.299 Y73.395 Z2.4
G1 Z2
G1 E.8 F1800
; LINE_WIDTH: 0.47176
G1 F5596.5
M204 S6000
G1 X98.045 Y72.447 E.03325
G3 X102.43 Y66.021 I5.532 J-.934 E.29121
; LINE_WIDTH: 0.48483
G1 F5430.97
G1 X102.676 Y65.994 E.00864
; LINE_WIDTH: 0.51125
G1 F5124.592
G1 X102.922 Y65.967 E.00915
; LINE_WIDTH: 0.500198
G1 F5248.454
G1 X103.017 Y65.937 E.00358
; LINE_WIDTH: 0.451673
G1 F5871.524
G1 X103.111 Y65.908 E.0032
; LINE_WIDTH: 0.403148
G1 F6662.456
G1 X103.206 Y65.878 E.00282
; LINE_WIDTH: 0.354623
G1 F7699.65
G1 X103.301 Y65.849 E.00244
; LINE_WIDTH: 0.351094
G1 F7787.824
G1 X103.499 Y65.866 E.00484
; LINE_WIDTH: 0.39256
G1 F6864.203
G1 X103.697 Y65.884 E.00549
; LINE_WIDTH: 0.434027
G1 F6136.434
G1 X103.895 Y65.902 E.00614
; LINE_WIDTH: 0.477127
G1 F5527.322
G1 X104.167 Y65.961 E.00954
; LINE_WIDTH: 0.52186
G1 F5011.066
G1 X104.438 Y66.02 E.01052
; LINE_WIDTH: 0.585184
G1 F4425.89
G3 X105.488 Y66.314 I-1.369 J6.92 E.04676
; LINE_WIDTH: 0.6006
G1 F4303.543
G1 X106.063 Y66.565 E.02763
; LINE_WIDTH: 0.583415
G1 F4440.374
G1 X106.314 Y66.706 E.01228
; LINE_WIDTH: 0.536085
G1 F4866.525
G1 X106.565 Y66.846 E.01121
; LINE_WIDTH: 0.488755
G1 F5383.158
G1 X106.816 Y66.987 E.01013
; LINE_WIDTH: 0.441425
G1 F6022.509
G1 X107.067 Y67.127 E.00906
; WIPE_START
G1 X106.816 Y66.987 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X102.405 Y73.216 Z2.4 F42000
G1 X100.407 Y76.037 Z2.4
G1 Z2
G1 E.8 F1800
; LINE_WIDTH: 0.455576
G1 F5815.986
M204 S6000
G2 X102.096 Y76.809 I3.589 J-5.623 E.06071
G1 X102.612 Y76.935 E.01731
; LINE_WIDTH: 0.42379
G1 F6301.363
G1 X103.134 Y77.022 E.01593
; LINE_WIDTH: 0.42335
G1 F6308.651
G1 X103.235 Y77.001 E.00311
; LINE_WIDTH: 0.46657
G1 F5665.053
G1 X103.336 Y76.98 E.00346
; LINE_WIDTH: 0.50979
G1 F5140.617
G1 X103.437 Y76.959 E.00381
; LINE_WIDTH: 0.55301
G1 F4705.052
G1 X103.539 Y76.938 E.00416
; LINE_WIDTH: 0.59623
G1 F4337.533
G1 X103.64 Y76.917 E.00452
G1 X103.553 Y76.868 E.00434
; LINE_WIDTH: 0.55301
G1 F4705.052
G1 X103.467 Y76.819 E.004
; LINE_WIDTH: 0.50979
G1 F5140.617
G1 X103.381 Y76.77 E.00366
; LINE_WIDTH: 0.46657
G1 F5665.053
G1 X103.295 Y76.721 E.00332
; LINE_WIDTH: 0.423719
G1 F6302.549
G1 X103.208 Y76.673 E.00298
G1 X102.714 Y76.545 E.01534
; LINE_WIDTH: 0.450488
G1 F5888.587
G3 X101.74 Y76.255 I4.952 J-18.385 E.03273
G1 X100.608 Y75.714 E.04041
; LINE_WIDTH: 0.404348
G1 F6640.336
G1 X100.283 Y75.54 E.01051
; LINE_WIDTH: 0.360363
G1 F7560.424
G1 X99.958 Y75.366 E.00923
; LINE_WIDTH: 0.355579
G1 F7676.11
G1 X99.917 Y75.298 E.00198
; LINE_WIDTH: 0.389995
G1 F6914.932
G1 X99.875 Y75.229 E.00219
; LINE_WIDTH: 0.420298
G1 F6359.672
G1 X99.834 Y75.161 E.00238
G1 X99.886 Y75.024 E.00435
G1 X99.517 Y74.732 E.01402
G3 X98.44 Y72.362 I3.729 J-3.125 E.07858
G3 X102.534 Y66.41 I5.139 J-.849 E.23795
G1 X103.007 Y66.406 E.01409
G1 X103.165 Y66.445 E.00484
G1 X103.283 Y66.211 E.00782
G1 X103.454 Y66.18 E.00516
M73 P83 R2
G1 X105.353 Y66.758 E.0592
G3 X106.962 Y67.498 I-118.111 J258.94 E.0528
; LINE_WIDTH: 0.444134
G1 F5981.855
G1 X107.069 Y67.526 E.00349
; LINE_WIDTH: 0.49242
G1 F5339.266
G1 X107.176 Y67.554 E.00391
; LINE_WIDTH: 0.53696
G1 F4857.911
G1 X107.282 Y67.581 E.0043
G1 X107.321 Y67.7 E.00488
; LINE_WIDTH: 0.48185
G1 F5467.842
G1 X107.272 Y67.841 E.00517
; LINE_WIDTH: 0.420877
G1 F6349.937
G1 X107.223 Y67.982 E.00445
G1 X107.637 Y68.302 E.01562
G3 X105.725 Y76.222 I-4.068 J3.209 E.27992
G1 X105.248 Y76.426 E.0155
; LINE_WIDTH: 0.423389
G1 F6308.015
G1 X104.585 Y76.583 E.02046
G1 X104.113 Y76.605 E.0142
G1 X103.963 Y76.568 E.00465
; LINE_WIDTH: 0.45477
G1 F5827.365
G1 X103.919 Y76.692 E.00429
; LINE_WIDTH: 0.48897
G1 F5380.563
G1 X103.876 Y76.816 E.00464
; LINE_WIDTH: 0.530963
G1 F4917.605
G1 X103.799 Y76.87 E.0036
; LINE_WIDTH: 0.580748
G1 F4462.397
G1 X103.723 Y76.923 E.00397
; LINE_WIDTH: 0.583935
G1 F4436.106
G1 X103.82 Y76.94 E.00422
; LINE_WIDTH: 0.540525
G1 F4823.102
G1 X103.917 Y76.956 E.00388
; LINE_WIDTH: 0.497115
G1 F5284.074
G1 X104.015 Y76.972 E.00354
; LINE_WIDTH: 0.453705
G1 F5842.472
G1 X104.112 Y76.989 E.0032
; LINE_WIDTH: 0.42053
G1 F6355.767
G2 X105.304 Y76.827 I-.72 J-9.794 E.03589
G1 X105.848 Y76.769 E.01633
G1 X106.062 Y76.773 E.0064
G1 X106.163 Y76.91 E.00507
G1 X106.641 Y76.656 E.01613
G1 X107.377 Y76.138 E.02684
G2 X108.731 Y74.555 I-4.228 J-4.989 E.06241
G1 X109.13 Y73.748 E.02684
G1 X109.326 Y73.182 E.01787
G1 X109.503 Y72.367 E.02489
G2 X109.474 Y70.566 I-5.824 J-.807 E.05394
G2 X108.922 Y68.835 I-5.603 J.836 E.05442
G2 X108.048 Y67.521 I-4.998 J2.374 E.04723
; LINE_WIDTH: 0.444134
G1 F5981.855
G1 X107.913 Y67.415 E.00544
; LINE_WIDTH: 0.49242
G1 F5339.266
G1 X107.778 Y67.31 E.0061
; LINE_WIDTH: 0.540707
G1 F4821.342
G1 X107.643 Y67.204 E.00675
G1 X107.543 Y67.088 E.00603
; LINE_WIDTH: 0.49242
G1 F5339.266
G1 X107.443 Y66.971 E.00544
; LINE_WIDTH: 0.420471
G1 F6356.759
G1 X107.344 Y66.855 E.00457
G1 X106.737 Y66.405 E.02253
G2 X105.73 Y65.902 I-3.165 J5.077 E.03363
G1 X104.807 Y65.627 E.02871
G1 X103.918 Y65.507 E.02674
G1 X103.018 Y65.521 E.02685
G2 X101.282 Y65.946 I.774 J6.922 E.05346
G1 X100.476 Y66.349 E.0269
G2 X98.39 Y68.448 I3.31 J5.374 E.08906
G1 X97.992 Y69.256 E.02688
G2 X97.56 Y71.294 I6.265 J2.392 E.06238
G2 X97.851 Y73.36 I6.696 J.108 E.06246
G1 X98.031 Y73.811 E.01449
G1 X98.225 Y73.799 E.0058
G1 X98.852 Y74.5 E.02804
; LINE_WIDTH: 0.41791
G1 F6400.171
G1 X99.235 Y74.959 E.01772
; LINE_WIDTH: 0.386808
G1 F6979.026
G1 X99.475 Y75.246 E.01017
; LINE_WIDTH: 0.348183
G1 F7862.086
G1 X99.715 Y75.533 E.00903
; LINE_WIDTH: 0.353238
G1 F7734.014
G1 X100.037 Y75.768 E.00976
; LINE_WIDTH: 0.401973
G1 F6684.26
G1 X100.359 Y76.002 E.01129
; WIPE_START
G1 X100.037 Y75.768 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X100.511 Y73.891 Z2.4 F42000
G1 Z2
G1 E.8 F1800
; FEATURE: Top surface
; LINE_WIDTH: 0.42
G1 F6364.704
M204 S2000
G1 X99.737 Y74.665 E.03259
G1 X99.489 Y74.379
G1 X100.839 Y73.03 E.05686
G1 X101.167 Y72.168
G1 X99.279 Y74.056 E.0795
G1 X99.091 Y73.711
G1 X101.495 Y71.307 E.10126
G1 X101.823 Y70.446
G1 X98.927 Y73.341 E.12196
G1 X98.789 Y72.946
G1 X102.15 Y69.585 E.1416
G1 X102.478 Y68.724
G1 X98.68 Y72.522 E.16001
G1 X98.606 Y72.063
G1 X102.806 Y67.863 E.17694
G1 X103.134 Y67.001
G1 X98.574 Y71.561 E.19208
G1 X98.6 Y71.003
G1 X102.994 Y66.609 E.18509
G1 X102.424 Y66.646
G1 X98.706 Y70.363 E.1566
G1 X98.962 Y69.574
G1 X101.634 Y66.902 E.11254
M204 S10000
G1 X101.044 Y67.197 F42000
; FEATURE: Gap infill
; LINE_WIDTH: 0.101633
G1 F15000
M204 S6000
G1 X100.94 Y67.279 E.00062
; LINE_WIDTH: 0.129568
G1 X100.836 Y67.362 E.00091
; LINE_WIDTH: 0.164738
G1 X100.654 Y67.514 E.00228
; LINE_WIDTH: 0.204982
G1 F14809.201
G2 X100.434 Y67.708 I6.687 J7.803 E.00376
; LINE_WIDTH: 0.231723
G1 F12711.686
G2 X99.621 Y68.54 I7.079 J7.733 E.01734
; LINE_WIDTH: 0.17274
G1 F15000
G2 X99.436 Y68.759 I7.674 J6.662 E.00295
; LINE_WIDTH: 0.123989
G1 X99.301 Y68.928 E.00138
; LINE_WIDTH: 0.094081
G1 X99.257 Y68.984 E.00029
M204 S10000
G1 X103.119 Y66.986 F42000
; LINE_WIDTH: 0.170121
G1 F15000
M204 S6000
G1 X103.19 Y66.711 E.00285
G2 X103.021 Y66.603 I-.728 J.959 E.00202
; WIPE_START
G1 X103.19 Y66.711 E-.3146
G1 X103.119 Y66.986 E-.4454
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X107.418 Y73.292 Z2.4 F42000
G1 X107.887 Y73.98 Z2.4
G1 Z2
G1 E.8 F1800
; FEATURE: Top surface
; LINE_WIDTH: 0.42
G1 F6364.704
M204 S2000
G1 X106.04 Y75.827 E.07782
G1 X105.086 Y76.248
G1 X108.308 Y73.026 E.13573
G1 X108.479 Y72.322
G1 X104.394 Y76.407 E.17208
G1 X103.925 Y76.343
G1 X108.543 Y71.725 E.19454
G1 X108.539 Y71.195
G1 X104.144 Y75.59 E.18511
G1 X104.472 Y74.729
G1 X108.486 Y70.715 E.16907
G1 X108.394 Y70.274
G1 X104.8 Y73.867 E.15139
G1 X105.128 Y73.006
G1 X108.271 Y69.864 E.13238
G1 X108.12 Y69.481
G1 X105.456 Y72.145 E.11223
G1 X105.784 Y71.284
G1 X107.944 Y69.124 E.091
G1 X107.745 Y68.789
G1 X106.112 Y70.423 E.06881
G1 X106.44 Y69.562
G1 X107.525 Y68.477 E.0457
G1 X107.241 Y68.227
G1 X106.768 Y68.7 E.01994
; WIPE_START
M204 S6000
G1 X107.241 Y68.227 E-.25439
G1 X107.525 Y68.477 E-.14357
G1 X106.851 Y69.15 E-.36204
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X105.022 Y76.184 Z2.4 F42000
G1 Z2
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.19604
G1 F15000
M204 S6000
G1 X104.746 Y76.352 E.00392
; WIPE_START
G1 X105.022 Y76.184 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X108.39 Y70.246 Z2.4 F42000
G1 Z2
G1 E.8 F1800
; LINE_WIDTH: 0.0981118
G1 F15000
M204 S6000
G1 X108.304 Y70.097 E.00075
M204 S10000
G1 X108.131 Y73.496 F42000
; LINE_WIDTH: 0.111066
G1 F15000
M204 S6000
G1 X108.047 Y73.619 E.0008
; LINE_WIDTH: 0.150295
G1 X107.988 Y73.7 E.00085
; LINE_WIDTH: 0.18272
G1 X107.929 Y73.782 E.00111
; LINE_WIDTH: 0.210228
G1 F14344.798
G1 X107.826 Y73.919 E.00226
; WIPE_START
G1 X107.929 Y73.782 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X108.185 Y81.41 Z2.4 F42000
G1 X109.305 Y114.69 Z2.4
G1 Z2
G1 E.8 F1800
; FEATURE: Top surface
; LINE_WIDTH: 0.42
G1 F6364.704
M204 S2000
G1 X109.988 Y114.007 E.02876
G1 X109.914 Y113.548
G1 X108.688 Y114.773 E.05163
G1 X108.086 Y114.842
G1 X109.84 Y113.089 E.07387
G1 X109.766 Y112.629
G1 X107.503 Y114.892 E.09531
G1 X106.92 Y114.942
G1 X109.692 Y112.17 E.11675
G1 X109.618 Y111.711
G1 X106.337 Y114.991 E.13819
G1 X105.776 Y115.019
G1 X109.544 Y111.252 E.1587
G1 X109.47 Y110.792
G1 X105.223 Y115.038 E.17887
G1 X104.671 Y115.058
G1 X109.396 Y110.333 E.19903
G1 X109.322 Y109.874
G1 X104.118 Y115.077 E.21919
G1 X103.587 Y115.075
G1 X109.248 Y109.414 E.23845
G1 X109.174 Y108.955
G1 X103.061 Y115.067 E.25747
G1 X102.536 Y115.06
G1 X109.1 Y108.496 E.27649
G1 X109.026 Y108.037
G1 X102.01 Y115.052 E.29551
G1 X101.501 Y115.028
G1 X108.952 Y107.577 E.31384
G1 X108.878 Y107.118
G1 X101 Y114.995 E.33182
G1 X100.5 Y114.963
G1 X108.804 Y106.659 E.3498
G1 X108.73 Y106.2
G1 X99.999 Y114.93 E.36778
G1 X99.505 Y114.891
G1 X108.655 Y105.74 E.38545
G1 X108.582 Y105.281
G1 X99.027 Y114.836 E.40248
G1 X98.549 Y114.781
G1 X108.507 Y104.822 E.41951
G1 X108.433 Y104.363
G1 X98.071 Y114.726 E.43654
G1 X97.592 Y114.671
G1 X108.359 Y103.903 E.45356
G1 X108.285 Y103.444
G1 X97.131 Y114.599 E.46988
G1 X96.674 Y114.523
G1 X108.211 Y102.985 E.48603
G1 X108.137 Y102.526
G1 X96.216 Y114.447 E.50218
G1 X95.759 Y114.371
G1 X108.063 Y102.066 E.51833
G1 X107.989 Y101.607
G1 X95.304 Y114.293 E.53437
G1 X94.866 Y114.197
G1 X107.915 Y101.148 E.5497
G1 X107.841 Y100.689
G1 X94.428 Y114.102 E.56504
G1 X93.99 Y114.007
G1 X107.767 Y100.229 E.58037
G1 X107.693 Y99.77
G1 X93.552 Y113.912 E.5957
G1 X93.119 Y113.811
G1 X107.619 Y99.311 E.61082
G1 X107.545 Y98.852
G1 X92.699 Y113.698 E.62538
G1 X92.28 Y113.584
G1 X107.471 Y98.392 E.63995
G1 X107.397 Y97.933
G1 X91.86 Y113.471 E.65451
G1 X91.44 Y113.357
G1 X107.323 Y97.474 E.66908
G1 X107.249 Y97.015
G1 X91.025 Y113.239 E.68344
G1 X90.623 Y113.108
G1 X107.175 Y96.555 E.69728
G1 X107.101 Y96.096
G1 X90.22 Y112.977 E.71112
G1 X89.818 Y112.847
G1 X107.027 Y95.637 E.72496
G1 X106.953 Y95.178
G1 X89.415 Y112.716 E.73879
G1 X89.015 Y112.583
G1 X106.879 Y94.718 E.75253
G1 X106.805 Y94.259
G1 X88.629 Y112.436 E.76568
G1 X88.243 Y112.289
G1 X106.731 Y93.8 E.77883
G1 X106.657 Y93.341
G1 X87.856 Y112.142 E.79199
G1 X87.47 Y111.995
G1 X106.583 Y92.881 E.80514
G1 X106.509 Y92.422
G1 X87.084 Y111.847 E.81829
G1 X86.712 Y111.687
G1 X106.435 Y91.963 E.83085
G1 X106.361 Y91.504
G1 X86.341 Y111.524 E.84335
G1 X85.971 Y111.361
G1 X106.287 Y91.044 E.85584
G1 X106.213 Y90.585
G1 X85.6 Y111.198 E.86833
G1 X85.229 Y111.036
G1 X106.139 Y90.126 E.88082
G1 X106.065 Y89.667
M73 P84 R2
G1 X84.867 Y110.865 E.89299
G1 X84.511 Y110.688
G1 X105.991 Y89.207 E.90485
G1 X105.917 Y88.748
G1 X84.156 Y110.51 E.91671
G1 X83.8 Y110.332
G1 X105.843 Y88.289 E.92857
G1 X105.769 Y87.829
G1 X83.445 Y110.154 E.94042
G1 X83.09 Y109.976
G1 X105.695 Y87.37 E.95225
G1 X105.621 Y86.911
G1 X82.749 Y109.784 E.9635
G1 X82.408 Y109.591
G1 X105.547 Y86.452 E.97474
G1 X105.473 Y85.992
G1 X82.067 Y109.399 E.98599
G1 X81.726 Y109.207
G1 X105.399 Y85.533 E.99724
G1 X105.325 Y85.074
G1 X81.385 Y109.014 E1.00848
G1 X81.051 Y108.815
G1 X105.251 Y84.615 E1.01943
G1 X105.177 Y84.155
G1 X80.724 Y108.609 E1.03008
G1 X80.397 Y108.402
G1 X105.103 Y83.696 E1.04073
G1 X105.029 Y83.237
G1 X80.071 Y108.196 E1.05138
G1 X79.744 Y107.989
G1 X104.955 Y82.778 E1.06203
G1 X104.881 Y82.318
G1 X79.417 Y107.783 E1.07269
G1 X79.102 Y107.564
G1 X104.807 Y81.859 E1.08282
G1 X104.733 Y81.4
G1 X78.789 Y107.344 E1.09289
G1 X78.476 Y107.124
G1 X104.659 Y80.941 E1.10296
G1 X104.585 Y80.481
G1 X78.163 Y106.904 E1.11303
G1 X77.85 Y106.683
G1 X104.511 Y80.022 E1.1231
G1 X104.437 Y79.563
G1 X77.54 Y106.46 E1.13305
G1 X77.24 Y106.227
G1 X104.363 Y79.104 E1.14254
G1 X104.289 Y78.644
G1 X76.941 Y105.993 E1.15204
G1 X76.642 Y105.759
G1 X104.215 Y78.185 E1.16154
G1 X104.356 Y78.044
G1 X104.879 Y77.521 E.02204
G1 X104.263 Y77.604
G1 X76.342 Y105.525 E1.17615
G1 X76.043 Y105.291
G1 X103.69 Y77.644 E1.16464
G1 X103.169 Y77.632
G1 X75.75 Y105.051 E1.15503
G1 X75.464 Y104.804
G1 X102.686 Y77.581 E1.14674
M73 P85 R2
G1 X102.234 Y77.5
G1 X75.178 Y104.556 E1.13973
G1 X74.892 Y104.309
G1 X101.812 Y77.389 E1.13399
G1 X101.411 Y77.256
G1 X74.606 Y104.062 E1.12918
G1 X74.32 Y103.815
G1 X101.034 Y77.1 E1.12533
G1 X100.677 Y76.924
G1 X74.044 Y103.558 E1.12191
G1 X73.771 Y103.297
G1 X100.337 Y76.731 E1.11908
G1 X100.016 Y76.518
G1 X73.498 Y103.036 E1.11706
G1 X73.226 Y102.776
G1 X99.713 Y76.289 E1.11576
G1 X99.425 Y76.043
G1 X72.953 Y102.515 E1.11513
G1 X72.68 Y102.255
G1 X99.154 Y75.781 E1.11517
G1 X98.9 Y75.502
G1 X98.584 Y75.818 E.01333
G1 X98.349 Y75.52
G1 X98.652 Y75.216 E.0128
; WIPE_START
M204 S6000
G1 X98.349 Y75.52 E-.16326
G1 X98.584 Y75.818 E-.14429
G1 X98.9 Y75.502 E-.17011
G1 X99.154 Y75.781 E-.14347
G1 X98.895 Y76.04 E-.13888
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X97.109 Y77.293 Z2.4 F42000
G1 Z2
G1 E.8 F1800
G1 F6364.704
M204 S2000
G1 X72.421 Y101.981 E1.03998
G1 X72.161 Y101.707
G1 X94.238 Y79.63 E.92998
; WIPE_START
M204 S6000
G1 X92.824 Y81.044 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X91.368 Y81.968 Z2.4 F42000
G1 Z2
G1 E.8 F1800
G1 F6364.704
M204 S2000
G1 X71.902 Y101.433 E.81998
G1 X71.642 Y101.159
G1 X88.497 Y84.305 E.70999
; WIPE_START
M204 S6000
M73 P86 R2
G1 X87.083 Y85.719 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X85.626 Y86.642 Z2.4 F42000
G1 Z2
G1 E.8 F1800
G1 F6364.704
M204 S2000
G1 X71.383 Y100.885 E.59999
G1 X71.127 Y100.609
G1 X82.756 Y88.98 E.48987
; WIPE_START
M204 S6000
G1 X81.342 Y90.394 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X79.885 Y91.317 Z2.4 F42000
G1 Z2
G1 E.8 F1800
G1 F6364.704
M204 S2000
G1 X70.881 Y100.322 E.37931
G1 X70.635 Y100.034
G1 X77.015 Y93.654 E.26876
; WIPE_START
M204 S6000
G1 X75.6 Y95.069 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X74.144 Y95.992 Z2.4 F42000
G1 Z2
G1 E.8 F1800
G1 F6364.704
M204 S2000
G1 X70.388 Y99.747 E.1582
; WIPE_START
M204 S6000
G1 X71.803 Y98.333 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X72.526 Y97.312 Z2.4 F42000
G1 Z2
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.110234
G1 F15000
M204 S6000
G1 X72.184 Y97.621 E.00245
; LINE_WIDTH: 0.15435
G1 X71.842 Y97.93 E.00406
; LINE_WIDTH: 0.198467
G1 X71.5 Y98.239 E.00567
; LINE_WIDTH: 0.242583
G1 F12020.267
G1 X71.157 Y98.548 E.00727
; LINE_WIDTH: 0.2867
G1 F9844.971
G1 X70.815 Y98.857 E.00888
; LINE_WIDTH: 0.330816
G1 F8336.35
G1 X70.473 Y99.166 E.01049
; LINE_WIDTH: 0.374933
G1 F7228.647
G1 X70.131 Y99.475 E.01209
; WIPE_START
G1 X70.473 Y99.166 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X75.397 Y94.975 Z2.4 F42000
G1 Z2
G1 E.8 F1800
; LINE_WIDTH: 0.107118
G1 F15000
M204 S6000
G1 X75.099 Y95.244 E.00204
; LINE_WIDTH: 0.145003
G1 X74.8 Y95.513 E.00324
; LINE_WIDTH: 0.182888
G1 X74.502 Y95.783 E.00444
; LINE_WIDTH: 0.220773
G1 F13494.353
G1 X74.204 Y96.052 E.00564
; WIPE_START
G1 X74.502 Y95.783 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X78.267 Y92.638 Z2.4 F42000
G1 Z2
G1 E.8 F1800
; LINE_WIDTH: 0.107118
G1 F15000
M204 S6000
G1 X77.969 Y92.907 E.00204
; LINE_WIDTH: 0.145003
G1 X77.671 Y93.176 E.00324
; LINE_WIDTH: 0.182888
G1 X77.373 Y93.445 E.00444
; LINE_WIDTH: 0.220773
G1 F13494.353
G1 X77.075 Y93.714 E.00564
; WIPE_START
G1 X77.373 Y93.445 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X81.138 Y90.3 Z2.4 F42000
G1 Z2
G1 E.8 F1800
; LINE_WIDTH: 0.107118
G1 F15000
M204 S6000
G1 X80.84 Y90.569 E.00204
; LINE_WIDTH: 0.145003
G1 X80.542 Y90.839 E.00324
; LINE_WIDTH: 0.182888
G1 X80.243 Y91.108 E.00444
; LINE_WIDTH: 0.220773
G1 F13494.353
G1 X79.945 Y91.377 E.00564
; WIPE_START
G1 X80.243 Y91.108 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X84.008 Y87.963 Z2.4 F42000
G1 Z2
G1 E.8 F1800
; LINE_WIDTH: 0.107116
G1 F15000
M204 S6000
G1 X83.71 Y88.232 E.00204
; LINE_WIDTH: 0.144998
G1 X83.412 Y88.501 E.00324
; LINE_WIDTH: 0.18288
G1 X83.114 Y88.771 E.00444
; LINE_WIDTH: 0.220761
G1 F13495.206
G1 X82.816 Y89.04 E.00564
; WIPE_START
G1 X83.114 Y88.771 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X86.879 Y85.626 Z2.4 F42000
G1 Z2
G1 E.8 F1800
; LINE_WIDTH: 0.107118
G1 F15000
M204 S6000
G1 X86.581 Y85.895 E.00204
; LINE_WIDTH: 0.145002
G1 X86.283 Y86.164 E.00324
; LINE_WIDTH: 0.182887
G1 X85.985 Y86.433 E.00444
; LINE_WIDTH: 0.220772
G1 F13494.377
G1 X85.686 Y86.702 E.00564
; WIPE_START
G1 X85.985 Y86.433 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X89.75 Y83.288 Z2.4 F42000
G1 Z2
G1 E.8 F1800
; LINE_WIDTH: 0.107118
G1 F15000
M204 S6000
G1 X89.452 Y83.557 E.00204
; LINE_WIDTH: 0.145002
G1 X89.153 Y83.827 E.00324
; LINE_WIDTH: 0.182887
G1 X88.855 Y84.096 E.00444
; LINE_WIDTH: 0.220772
G1 F13494.377
G1 X88.557 Y84.365 E.00564
; WIPE_START
G1 X88.855 Y84.096 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X92.62 Y80.951 Z2.4 F42000
G1 Z2
G1 E.8 F1800
; LINE_WIDTH: 0.107118
G1 F15000
M204 S6000
G1 X92.322 Y81.22 E.00204
; LINE_WIDTH: 0.145002
G1 X92.024 Y81.489 E.00324
; LINE_WIDTH: 0.182887
G1 X91.726 Y81.759 E.00444
; LINE_WIDTH: 0.220772
G1 F13494.377
G1 X91.428 Y82.028 E.00564
; WIPE_START
G1 X91.726 Y81.759 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X95.491 Y78.613 Z2.4 F42000
G1 Z2
G1 E.8 F1800
; LINE_WIDTH: 0.107118
G1 F15000
M204 S6000
G1 X95.193 Y78.883 E.00204
; LINE_WIDTH: 0.145002
G1 X94.895 Y79.152 E.00324
; LINE_WIDTH: 0.182887
G1 X94.596 Y79.421 E.00444
; LINE_WIDTH: 0.220772
G1 F13494.377
G1 X94.298 Y79.69 E.00564
; WIPE_START
G1 X94.596 Y79.421 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X98.362 Y76.276 Z2.4 F42000
G1 Z2
G1 E.8 F1800
; LINE_WIDTH: 0.107118
G1 F15000
M204 S6000
G1 X98.063 Y76.545 E.00204
; LINE_WIDTH: 0.145003
G1 X97.765 Y76.815 E.00324
; LINE_WIDTH: 0.182888
G1 X97.467 Y77.084 E.00444
; LINE_WIDTH: 0.220772
G1 F13494.358
G1 X97.169 Y77.353 E.00564
; CHANGE_LAYER
; Z_HEIGHT: 2.2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F13494.358
G1 X97.467 Y77.084 E-.76
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 11/27
; update layer progress
M73 L11
M991 S0 P10 ;notify layer change
M106 S226.95
; OBJECT_ID: 15
M204 S10000
G17
G3 Z2.4 I.392 J1.152 P1  F42000
G1 X107.066 Y73.817 Z2.4
G1 Z2.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F3035
M204 S6000
G1 X107.054 Y73.831 E.00059
G3 X103.414 Y67.301 I-3.492 J-2.333 E.55209
G3 X103.83 Y67.307 I.134 J5.208 E.01338
G3 X107.269 Y73.471 I-.268 J4.191 E.26957
G1 X107.097 Y73.765 E.01096
M204 S250
G1 X106.728 Y73.613 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3035
M204 S5000
G3 X103.427 Y67.693 I-3.167 J-2.115 E.46369
G3 X103.806 Y67.699 I.12 J4.745 E.01129
G3 X106.761 Y73.563 I-.245 J3.8 E.23586
; WIPE_START
G1 F6364.704
M204 S6000
G1 X106.505 Y73.92 E-.16705
G1 X106.249 Y74.201 E-.14438
G1 X105.967 Y74.456 E-.14436
G1 X105.661 Y74.68 E-.14428
G1 X105.334 Y74.874 E-.14435
G1 X105.296 Y74.891 E-.01559
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X104.418 Y77.837 Z2.6 F42000
G1 Z2.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F3035
M204 S6000
G1 X104.006 Y77.881 E.01331
M73 P87 R2
G3 X103.675 Y65.104 I-.445 J-6.381 E.66421
G1 X103.995 Y65.118 E.01027
G3 X104.54 Y77.821 I-.434 J6.382 E.60066
G1 X104.477 Y77.829 E.00202
M204 S250
G1 X104.461 Y78.226 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3035
M204 S5000
G1 X104.034 Y78.272 E.01282
G3 X103.682 Y64.712 I-.472 J-6.772 E.65298
G1 X104.021 Y64.727 E.01009
G3 X104.599 Y78.209 I-.46 J6.773 E.59051
G1 X104.521 Y78.219 E.00235
; WIPE_START
G1 F6364.704
M204 S6000
G1 X104.034 Y78.272 E-.18629
G1 X103.38 Y78.288 E-.24837
G1 X102.728 Y78.239 E-.24858
G1 X102.529 Y78.205 E-.07676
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
G1 X0 Y90.0001 F18000 ; move to safe pos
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




G1 X99.913 Y76.271 F42000
G1 Z2.2
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F3035
M204 S6000
G2 X103.687 Y77.505 I3.685 J-4.886 E.12043
G1 X104.682 Y77.4 E.0298
G2 X100.112 Y66.591 I-1.12 J-5.897 E.63762
G1 X99.374 Y67.201 E.02852
G2 X98.925 Y75.318 I4.216 J4.304 E.26576
G1 X99.471 Y75.898 E.02372
G1 X99.867 Y76.232 E.01544
M204 S10000
G1 X100.178 Y75.904 F42000
; LINE_WIDTH: 0.565962
G1 F3035
M204 S6000
G2 X103.651 Y77.056 I3.425 J-4.515 E.15394
G1 X104.588 Y76.958 E.03891
G2 X100.322 Y66.987 I-1.033 J-5.456 E.82044
G1 X99.666 Y67.545 E.03556
G2 X100.132 Y75.866 I3.91 J3.954 E.38924
M204 S10000
G1 X100.498 Y75.489 F42000
; LINE_WIDTH: 0.565227
G1 F3035
M204 S6000
G1 X100.15 Y75.202 E.01861
G1 X99.657 Y74.681 E.0296
G1 X99.153 Y73.926 E.03746
G3 X100.011 Y67.939 I4.436 J-2.419 E.26751
G1 X100.529 Y67.479 E.02858
G3 X101.472 Y66.914 I5.339 J7.848 E.04539
G1 X102.329 Y66.616 E.03742
G3 X103.418 Y66.463 I1.903 J9.592 E.04541
G1 X104.326 Y66.521 E.03754
G3 X104.525 Y76.439 I-.777 J4.977 E.58011
G1 X103.801 Y76.531 E.03013
G3 X102.687 Y76.465 I-.026 J-8.883 E.04606
G1 X102.052 Y76.309 E.02698
G1 X101.317 Y76.002 E.03288
M73 P87 R1
G3 X100.548 Y75.523 I1.825 J-3.79 E.03746
M204 S10000
G1 X100.571 Y74.988 F42000
; LINE_WIDTH: 0.41999
G1 F3035
M204 S6000
G1 X99.983 Y74.372 E.02536
G1 X99.535 Y73.687 E.02439
G3 X99.126 Y72.698 I5.213 J-2.734 E.0319
G3 X99.009 Y70.881 I5.512 J-1.267 E.05448
G3 X99.608 Y69.162 I5.578 J.977 E.05446
G3 X100.831 Y67.806 I4.849 J3.146 E.05461
G1 X101.612 Y67.341 E.02709
G1 X102.475 Y67.038 E.02724
G1 X103.381 Y66.911 E.02725
G1 X104.297 Y66.966 E.02733
G3 X105.801 Y67.49 I-1.199 J5.862 E.04758
G3 X107.183 Y68.675 I-2.945 J4.833 E.05446
G3 X107.996 Y70.304 I-4.595 J3.312 E.05445
G3 X108.113 Y72.121 I-5.518 J1.267 E.05447
G3 X107.514 Y73.84 I-5.578 J-.977 E.05446
G3 X106.296 Y75.192 I-4.76 J-3.067 E.05445
G3 X104.647 Y75.964 I-3.194 J-4.672 E.05445
G1 X103.741 Y76.091 E.02725
G3 X102.793 Y76.031 I1.712 J-34.243 E.02829
G1 X102.158 Y75.876 E.01947
G3 X100.62 Y75.023 I1.857 J-5.161 E.05261
; WIPE_START
G1 F6364.866
G1 X101.175 Y75.413 E-.25786
G1 X101.498 Y75.589 E-.13983
G1 X102.158 Y75.876 E-.27339
G1 X102.385 Y75.931 E-.08892
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X101.704 Y72.72 Z2.6 F42000
G1 Z2.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F3035
M204 S6000
G3 X101.527 Y70.668 I2.06 J-1.211 E.06847
G3 X102.985 Y69.355 I2.199 J.976 E.06496
G1 X101.725 Y72.664 E.11384
M204 S250
G1 X101.848 Y73.443 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3035
M204 S5000
G3 X103.573 Y68.912 I1.714 J-1.942 E.1869
G1 X101.869 Y73.387 E.14263
; WIPE_START
G1 F6364.704
M204 S6000
G1 X101.675 Y73.276 E-.0848
G1 X101.508 Y73.08 E-.09782
G1 X101.296 Y72.758 E-.14672
G1 X101.137 Y72.413 E-.14441
G1 X101.027 Y72.036 E-.14906
G1 X100.979 Y71.678 E-.1372
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X101.647 Y72.054 Z2.6 F42000
G1 Z2.2
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.422032
G1 F3035
M204 S6000
G1 X101.766 Y71.427 E.0191
; LINE_WIDTH: 0.451486
G1 X101.785 Y71.343 E.00278
; LINE_WIDTH: 0.48479
G1 X101.831 Y71.165 E.00641
; LINE_WIDTH: 0.518578
G3 X102.086 Y70.518 I3.606 J1.053 E.02616
; LINE_WIDTH: 0.463359
G3 X102.174 Y70.359 I3.12 J1.607 E.00604
; LINE_WIDTH: 0.420252
G1 X102.343 Y70.083 E.00966
; LINE_WIDTH: 0.386305
G1 X102.513 Y69.807 E.00879
; WIPE_START
G1 F6989.242
G1 X102.343 Y70.083 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X104.137 Y73.647 Z2.6 F42000
G1 Z2.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F3035
M204 S6000
G1 X105.418 Y70.282 E.11577
G1 X105.579 Y70.631 E.01235
G3 X104.489 Y73.493 I-2.02 J.869 E.10896
G1 X104.192 Y73.623 E.01041
M204 S250
G1 X103.549 Y74.09 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3035
M204 S5000
G1 X105.274 Y69.559 E.14442
G1 X105.356 Y69.634 E.0033
G3 X103.609 Y74.09 I-1.799 J1.865 E.18171
; WIPE_START
G1 F6364.704
M204 S6000
G1 X104.299 Y72.213 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X104.624 Y73.186 Z2.6 F42000
G1 Z2.2
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.422551
G1 F3035
M204 S6000
G1 X104.95 Y72.64 E.01905
; LINE_WIDTH: 0.46385
G2 X105.036 Y72.483 I-3.141 J-1.821 E.00595
; LINE_WIDTH: 0.516247
G2 X105.316 Y71.748 I-3.162 J-1.625 E.02948
; LINE_WIDTH: 0.46384
G2 X105.356 Y71.574 I-3.51 J-.903 E.00595
; LINE_WIDTH: 0.42249
G1 X105.476 Y70.947 E.01912
; WIPE_START
G1 F6322.955
G1 X105.356 Y71.574 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X102.271 Y78.555 Z2.6 F42000
G1 X94.87 Y95.307 Z2.6
G1 Z2.2
G1 E.8 F1800
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3035
M204 S5000
G3 X94.648 Y94.375 I-.208 J-.443 E.05175
G1 X94.689 Y94.375 E.00124
G3 X94.922 Y95.279 I-.027 J.489 E.03681
; WIPE_START
G1 F6364.704
M204 S6000
G1 X94.682 Y95.354 E-.0958
G1 X94.49 Y95.322 E-.07384
G1 X94.344 Y95.235 E-.06453
G1 X94.225 Y95.081 E-.07376
G1 X94.176 Y94.894 E-.07377
G1 X94.203 Y94.701 E-.0738
G1 X94.302 Y94.535 E-.07374
G1 X94.459 Y94.42 E-.07372
G1 X94.648 Y94.375 E-.0738
G1 X94.689 Y94.375 E-.01585
G1 X94.861 Y94.416 E-.06718
G1 X94.862 Y94.416 E-.0002
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X87.304 Y95.479 Z2.6 F42000
G1 X81.49 Y96.296 Z2.6
G1 Z2.2
G1 E.8 F1800
G1 F3035
M204 S5000
G2 X86.768 Y100.129 I22.698 J-25.708 E.19457
G2 X103.55 Y104.697 I16.91 J-29.017 E.52404
G1 X103.496 Y112.716 E.23889
G1 X101.325 Y112.65 E.06471
G3 X77.861 Y103.715 I2.302 J-41.323 E.75983
G1 X76.196 Y102.321 E.06471
G1 X80.1 Y97.878 E.17619
G1 X81.45 Y96.341 E.06092
; WIPE_START
G1 F6364.704
M204 S6000
G1 X82.863 Y97.446 E-.68126
G1 X83.028 Y97.571 E-.07874
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X81.549 Y95.283 Z2.6 F42000
G1 Z2.2
G1 E.8 F1800
G1 F3035
M204 S5000
G1 X81.688 Y95.407 E.00557
G2 X104.18 Y103.901 I21.848 J-23.83 E.73377
G1 X104.425 Y113.477 E.28535
G1 X102.592 Y113.48 E.05462
G1 X100.55 Y113.383 E.06088
G1 X98.516 Y113.187 E.06088
G1 X96.493 Y112.892 E.06088
G1 X94.488 Y112.499 E.06088
G1 X92.504 Y112.009 E.06087
G1 X90.546 Y111.423 E.06088
G1 X88.618 Y110.742 E.06088
G1 X86.727 Y109.969 E.06087
G1 X84.875 Y109.104 E.06087
G1 X83.067 Y108.15 E.06089
G1 X81.308 Y107.109 E.06087
G1 X79.602 Y105.984 E.06088
G1 X77.952 Y104.778 E.06088
G1 X76.364 Y103.492 E.06087
G1 X74.996 Y102.271 E.05463
G1 X81.507 Y95.326 E.28357
M204 S10000
G1 X81.573 Y95.845 F42000
; FEATURE: Gap infill
; LINE_WIDTH: 0.431309
G1 F3035
M204 S6000
G2 X103.788 Y104.304 I22.032 J-24.46 E.74613
G1 X103.809 Y104.355 E.00169
; LINE_WIDTH: 0.396006
G1 X103.831 Y104.406 E.00154
; LINE_WIDTH: 0.355838
G1 X103.852 Y104.456 E.00136
; LINE_WIDTH: 0.31567
G1 X103.873 Y104.507 E.00119
; LINE_WIDTH: 0.318201
G1 X103.887 Y105.909 E.03049
; LINE_WIDTH: 0.363432
G1 X103.9 Y107.312 E.0355
; LINE_WIDTH: 0.408663
G1 X103.913 Y108.714 E.04051
; LINE_WIDTH: 0.453894
M73 P88 R1
G1 X103.926 Y110.116 E.04552
; LINE_WIDTH: 0.499125
G1 X103.94 Y111.518 E.05053
; LINE_WIDTH: 0.544356
G1 X103.953 Y112.92 E.05554
; LINE_WIDTH: 0.57054
G1 X103.946 Y113.011 E.00378
G1 X103.881 Y113.033 E.00287
; LINE_WIDTH: 0.518417
G1 X103.816 Y113.056 E.00259
; LINE_WIDTH: 0.47375
G1 X103.751 Y113.078 E.00235
; LINE_WIDTH: 0.429083
G1 X103.685 Y113.1 E.0021
; LINE_WIDTH: 0.429791
G3 X75.799 Y102.482 I-.078 J-41.721 E.93255
G1 X75.765 Y102.421 E.00211
; LINE_WIDTH: 0.473763
G1 X75.732 Y102.361 E.00235
; LINE_WIDTH: 0.518433
G1 X75.698 Y102.301 E.00259
; LINE_WIDTH: 0.563102
G1 X75.664 Y102.241 E.00283
; LINE_WIDTH: 0.576216
G1 X75.719 Y102.169 E.00382
; LINE_WIDTH: 0.542319
G1 X76.747 Y101.037 E.06032
; LINE_WIDTH: 0.492992
G1 X77.775 Y99.905 E.05437
; LINE_WIDTH: 0.443664
G1 X78.803 Y98.773 E.04841
; LINE_WIDTH: 0.394337
G1 X79.83 Y97.64 E.04245
; LINE_WIDTH: 0.332217
G1 X81.374 Y95.94 E.05249
G1 X81.424 Y95.916 E.00126
; LINE_WIDTH: 0.355828
G1 X81.474 Y95.892 E.00136
; LINE_WIDTH: 0.39599
G1 X81.519 Y95.871 E.0014
; CHANGE_LAYER
; Z_HEIGHT: 2.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F6797.52
G1 X82.322 Y96.49 E-.38546
G1 X83.089 Y97.11 E-.37454
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 12/27
; update layer progress
M73 L12
M991 S0 P11 ;notify layer change
; OBJECT_ID: 15
M204 S10000
G17
G3 Z2.6 I.915 J.803 P1  F42000
G1 X102.385 Y75.121 Z2.6
G1 Z2.4
G1 E.8 F1800
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F4305
M204 S5000
G3 X103.473 Y67.693 I1.186 J-3.62 E.31767
G3 X103.807 Y67.699 I.106 J3.35 E.00995
G3 X102.443 Y75.14 I-.236 J3.802 E.38358
; WIPE_START
G1 F6364.704
M204 S6000
G1 X102.029 Y74.99 E-.16701
G1 X101.527 Y74.722 E-.2164
G1 X101.216 Y74.504 E-.14433
G1 X100.929 Y74.255 E-.14432
G1 X100.77 Y74.087 E-.08794
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X104.465 Y78.229 Z2.8 F42000
G1 Z2.4
G1 E.8 F1800
G1 F4305
M204 S5000
G1 X104.102 Y78.267 E.0109
G3 X103.669 Y64.712 I-.541 J-6.767 E.65461
G1 X104.007 Y64.726 E.01009
G3 X104.525 Y78.22 I-.446 J6.774 E.59318
; WIPE_START
G1 F6364.704
M204 S6000
G1 X104.102 Y78.267 E-.16178
G1 X103.434 Y78.29 E-.25394
G1 X102.766 Y78.244 E-.25435
G1 X102.533 Y78.205 E-.08992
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
G1 X0 Y90.0001 F18000 ; move to safe pos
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




G1 X109.326 Y74.674 F42000
G1 Z2.4
G1 E.8 F1800
; FEATURE: Top surface
G1 F4305
M204 S2000
G1 X106.735 Y77.266 E.10917
G1 X105.764 Y77.703
G1 X109.764 Y73.704 E.16847
G1 X109.979 Y72.955
G1 X105.014 Y77.919 E.20914
G1 X104.37 Y78.031
G1 X110.092 Y72.308 E.24104
G1 X110.139 Y71.728
G1 X103.789 Y78.079 E.26751
G1 X103.26 Y78.074
G1 X110.135 Y71.199 E.28962
G1 X110.094 Y70.707
G1 X102.766 Y78.035 E.30869
G1 X102.307 Y77.961
G1 X105.027 Y75.241 E.11458
G1 X104.281 Y75.453
G1 X101.872 Y77.862 E.10149
G1 X101.462 Y77.739
G1 X103.685 Y75.516 E.09362
G1 X103.169 Y75.498
G1 X101.074 Y77.593 E.08826
G1 X100.705 Y77.43
G1 X102.708 Y75.427 E.08437
G1 X102.29 Y75.311
G1 X100.353 Y77.248 E.08159
G1 X100.02 Y77.048
G1 X101.907 Y75.161 E.0795
G1 X101.554 Y74.98
G1 X99.703 Y76.832 E.07799
G1 X99.402 Y76.6
G1 X101.229 Y74.772 E.077
G1 X100.931 Y74.537
G1 X99.115 Y76.353 E.07647
G1 X98.844 Y76.09
G1 X100.658 Y74.277 E.07639
G1 X100.41 Y73.992
G1 X98.588 Y75.813 E.07673
G1 X98.348 Y75.52
G1 X100.188 Y73.681 E.07748
G1 X99.992 Y73.343
G1 X98.125 Y75.21 E.07866
G1 X97.917 Y74.885
G1 X99.826 Y72.976 E.08038
G1 X99.691 Y72.577
G1 X97.726 Y74.543 E.08279
G1 X97.552 Y74.184
G1 X99.595 Y72.14 E.08607
G1 X99.548 Y71.654
G1 X97.396 Y73.806 E.09064
G1 X97.262 Y73.406
G1 X99.564 Y71.105 E.09695
G1 X99.685 Y70.451
G1 X97.15 Y72.985 E.10676
G1 X97.062 Y72.541
G1 X100.048 Y69.554 E.1258
; WIPE_START
G1 F6364.704
M204 S6000
G1 X98.634 Y70.969 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X106.071 Y72.684 Z2.8 F42000
G1 X107.3 Y72.967 Z2.8
G1 Z2.4
G1 E.8 F1800
G1 F4305
M204 S2000
G1 X110.021 Y70.247 E.1146
G1 X109.923 Y69.811
G1 X107.513 Y72.221 E.10152
G1 X107.576 Y71.625
G1 X109.798 Y69.403 E.09362
G1 X109.654 Y69.014
G1 X107.559 Y71.109 E.08825
G1 X107.487 Y70.648
G1 X109.49 Y68.645 E.08439
G1 X109.309 Y68.293
G1 X107.371 Y70.23 E.08161
G1 X107.221 Y69.847
G1 X109.108 Y67.96 E.0795
G1 X108.892 Y67.643
G1 X107.04 Y69.494 E.078
G1 X106.832 Y69.17
G1 X108.66 Y67.341 E.07701
G1 X108.413 Y67.055
G1 X106.597 Y68.871 E.07648
G1 X106.338 Y68.597
G1 X108.151 Y66.784 E.07637
G1 X107.873 Y66.528
G1 X106.052 Y68.35 E.07672
G1 X105.741 Y68.127
G1 X107.58 Y66.289 E.07745
G1 X107.27 Y66.065
G1 X105.403 Y67.932 E.07863
G1 X105.037 Y67.765
M73 P89 R1
G1 X106.945 Y65.857 E.08038
G1 X106.603 Y65.666
G1 X104.638 Y67.631 E.08279
G1 X104.2 Y67.535
G1 X106.244 Y65.491 E.0861
G1 X105.866 Y65.336
G1 X103.714 Y67.488 E.09062
G1 X103.165 Y67.504
G1 X105.466 Y65.202 E.09695
G1 X105.046 Y65.09
G1 X102.511 Y67.624 E.10677
G1 X101.614 Y67.988
G1 X104.6 Y65.002 E.12578
G1 X104.124 Y64.945
G1 X97.005 Y72.064 E.29991
G1 X96.979 Y71.556
G1 X103.616 Y64.92 E.27956
G1 X103.064 Y64.939
G1 X96.999 Y71.003 E.25547
G1 X97.074 Y70.395
G1 X102.455 Y65.014 E.22668
G1 X101.767 Y65.169
G1 X97.23 Y69.706 E.19114
G1 X97.527 Y68.876
G1 X100.936 Y65.467 E.14359
; WIPE_START
G1 F6364.704
M204 S6000
G1 X99.522 Y66.881 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X105.078 Y72.114 Z2.8 F42000
G1 X108.737 Y75.56 Z2.8
G1 Z2.4
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.118238
G1 F4305
M204 S6000
G3 X107.618 Y76.679 I-11.168 J-10.049 E.00942
; WIPE_START
G1 F15000
G1 X108.19 Y76.142 E-.37675
G1 X108.737 Y75.56 E-.38325
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X109.566 Y74.194 Z2.8 F42000
G1 Z2.4
G1 E.8 F1800
; LINE_WIDTH: 0.103782
G1 F4305
M204 S6000
G1 X109.506 Y74.282 E.00051
; LINE_WIDTH: 0.136478
G1 X109.444 Y74.368 E.00079
; LINE_WIDTH: 0.170625
G1 X109.382 Y74.455 E.00107
; LINE_WIDTH: 0.209855
G1 X109.319 Y74.541 E.0014
G1 X109.343 Y74.683 E.0019
; WIPE_START
G1 F14376.848
G1 X109.319 Y74.541 E-.43775
G1 X109.382 Y74.455 E-.32225
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X106.021 Y67.602 Z2.8 F42000
G1 X104.786 Y65.083 Z2.8
G1 Z2.4
G1 E.8 F1800
; LINE_WIDTH: 0.0890518
G1 F4305
M204 S6000
G1 X104.622 Y65.002 E.00067
; WIPE_START
G1 F15000
G1 X104.786 Y65.083 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X101.335 Y65.3 Z2.8 F42000
G1 Z2.4
G1 E.8 F1800
; LINE_WIDTH: 0.202899
G1 F4305
M204 S6000
G1 X100.998 Y65.529 E.00515
M204 S10000
G1 X100.351 Y65.758 F42000
; LINE_WIDTH: 0.10792
G1 F4305
M204 S6000
G1 X100.218 Y65.858 E.00086
; LINE_WIDTH: 0.14543
G1 X100.095 Y65.956 E.00127
; LINE_WIDTH: 0.180884
G1 X99.973 Y66.053 E.00171
; LINE_WIDTH: 0.21365
G1 X99.842 Y66.162 E.0023
; LINE_WIDTH: 0.243699
G1 X99.712 Y66.272 E.0027
; LINE_WIDTH: 0.279099
G1 X99.469 Y66.486 E.00604
; LINE_WIDTH: 0.320634
G2 X98.566 Y67.386 I11.791 J12.721 E.02798
; LINE_WIDTH: 0.281798
G1 X98.342 Y67.639 E.00637
; LINE_WIDTH: 0.247086
G1 X98.238 Y67.764 E.00262
; LINE_WIDTH: 0.218905
G1 X98.133 Y67.888 E.00226
; LINE_WIDTH: 0.186546
G1 X98.031 Y68.017 E.00186
; LINE_WIDTH: 0.149969
G1 X97.928 Y68.145 E.00139
; LINE_WIDTH: 0.109924
G1 X97.818 Y68.291 E.00097
; WIPE_START
G1 F15000
G1 X97.928 Y68.145 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X101.627 Y68 Z2.8 F42000
G1 Z2.4
G1 E.8 F1800
; LINE_WIDTH: 0.207553
G1 F4305
M204 S6000
G1 X101.481 Y67.982 E.00191
G1 X101.32 Y68.11 E.00268
; LINE_WIDTH: 0.157557
G1 X101.165 Y68.24 E.00183
; LINE_WIDTH: 0.109219
G1 X100.723 Y68.649 E.00315
G1 X100.311 Y69.092 E.00317
; LINE_WIDTH: 0.154794
G1 X100.18 Y69.248 E.0018
; LINE_WIDTH: 0.195072
G1 X100.052 Y69.408 E.00246
; LINE_WIDTH: 0.220171
G1 X99.987 Y69.493 E.00151
; WIPE_START
G1 F13540.112
G1 X100.052 Y69.408 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X104.125 Y67.459 Z2.8 F42000
G1 Z2.4
G1 E.8 F1800
; LINE_WIDTH: 0.110487
G1 F4305
M204 S6000
G1 X103.949 Y67.52 E.00099
; WIPE_START
G1 F15000
G1 X104.125 Y67.459 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X107.58 Y72.289 Z2.8 F42000
G1 Z2.4
G1 E.8 F1800
; LINE_WIDTH: 0.124098
G1 F4305
M204 S6000
G1 X107.44 Y72.538 E.00183
M204 S10000
G1 X107.567 Y72.434 F42000
; LINE_WIDTH: 0.0939523
G1 F4305
M204 S6000
G1 X107.497 Y72.206 E.00096
M204 S10000
G1 X107.364 Y73.03 F42000
; LINE_WIDTH: 0.196115
G1 F4305
M204 S6000
G1 X107.298 Y73.126 E.0014
; LINE_WIDTH: 0.168547
G1 X107.231 Y73.224 E.00118
; LINE_WIDTH: 0.137991
G1 X107.164 Y73.317 E.00086
; LINE_WIDTH: 0.105449
G1 X107.096 Y73.41 E.00057
; WIPE_START
G1 F15000
G1 X107.164 Y73.317 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X105.471 Y75.035 Z2.8 F42000
G1 Z2.4
G1 E.8 F1800
; LINE_WIDTH: 0.0915843
G1 F4305
M204 S6000
G1 X105.433 Y75.064 E.00018
; LINE_WIDTH: 0.111604
G1 X105.351 Y75.123 E.00055
; LINE_WIDTH: 0.144919
G1 X105.266 Y75.183 E.00084
; LINE_WIDTH: 0.185956
G1 X105.09 Y75.304 E.00241
; WIPE_START
G1 F15000
G1 X105.266 Y75.183 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X103.951 Y75.495 Z2.8 F42000
G1 Z2.4
G1 E.8 F1800
; LINE_WIDTH: 0.105998
G1 F4305
M204 S6000
G1 X103.756 Y75.587 E.00108
; WIPE_START
G1 F15000
G1 X103.951 Y75.495 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X99.799 Y70.094 Z2.8 F42000
G1 Z2.4
G1 E.8 F1800
; LINE_WIDTH: 0.111622
G1 F4305
M204 S6000
G1 X99.617 Y70.383 E.00186
; WIPE_START
G1 F15000
G1 X99.799 Y70.094 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X101.704 Y72.72 Z2.8 F42000
G1 Z2.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F4305
M204 S6000
G3 X101.527 Y70.668 I2.06 J-1.211 E.06846
G3 X102.985 Y69.355 I2.196 J.973 E.06497
G1 X101.725 Y72.664 E.11383
M204 S250
G1 X101.848 Y73.443 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F4305
M204 S5000
G3 X103.573 Y68.912 I1.713 J-1.941 E.18689
G1 X101.869 Y73.387 E.14262
; WIPE_START
G1 F6364.704
M204 S6000
G1 X101.589 Y73.18 E-.13231
G1 X101.433 Y72.976 E-.09759
G1 X101.306 Y72.774 E-.09066
G1 X101.135 Y72.407 E-.15394
G1 X101.027 Y72.036 E-.14674
G1 X100.978 Y71.674 E-.13876
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X101.642 Y72.039 Z2.8 F42000
G1 Z2.4
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.420913
G1 F4305
M204 S6000
G1 X101.714 Y71.687 E.01072
; LINE_WIDTH: 0.451252
G1 X101.787 Y71.335 E.01158
; LINE_WIDTH: 0.476794
G1 X101.806 Y71.254 E.00287
; LINE_WIDTH: 0.518489
G3 X102.047 Y70.597 I3.452 J.893 E.0263
; LINE_WIDTH: 0.486297
G3 X102.127 Y70.442 I3.152 J1.526 E.00612
; LINE_WIDTH: 0.450517
G1 X102.307 Y70.132 E.01154
; LINE_WIDTH: 0.420092
G1 X102.487 Y69.822 E.01068
; WIPE_START
G1 F6363.157
G1 X102.307 Y70.132 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X104.137 Y73.647 Z2.8 F42000
G1 Z2.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F4305
M204 S6000
G1 X105.419 Y70.282 E.11576
G1 X105.579 Y70.631 E.01234
G3 X104.489 Y73.493 I-2.02 J.869 E.10895
G1 X104.192 Y73.623 E.01041
M204 S250
G1 X103.549 Y74.09 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F4305
M204 S5000
G1 X105.274 Y69.559 E.14443
G1 X105.356 Y69.634 E.00331
G3 X103.609 Y74.09 I-1.799 J1.865 E.18171
; WIPE_START
G1 F6364.704
M204 S6000
G1 X104.299 Y72.213 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X104.624 Y73.186 Z2.8 F42000
G1 Z2.4
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.42249
G1 F4305
M204 S6000
G1 X104.95 Y72.641 E.01904
; LINE_WIDTH: 0.463833
G2 X105.036 Y72.483 I-3.152 J-1.827 E.00597
; LINE_WIDTH: 0.518836
G2 X105.293 Y71.833 I-3.335 J-1.693 E.02631
; LINE_WIDTH: 0.485376
G2 X105.335 Y71.662 I-2.294 J-.664 E.00616
; LINE_WIDTH: 0.450183
G1 X105.356 Y71.571 E.003
; LINE_WIDTH: 0.422054
G1 X105.476 Y70.948 E.019
; WIPE_START
G1 F6330.222
G1 X105.356 Y71.571 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X102.293 Y78.562 Z2.8 F42000
G1 X94.991 Y95.227 Z2.8
G1 Z2.4
G1 E.8 F1800
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F4305
M204 S5000
G3 X94.648 Y94.375 I-.328 J-.363 E.05606
G1 X94.686 Y94.375 E.00114
G3 X95.033 Y95.184 I-.023 J.489 E.03262
; WIPE_START
G1 F6364.704
M204 S6000
G1 X94.87 Y95.309 E-.07787
G1 X94.682 Y95.354 E-.07373
G1 X94.49 Y95.322 E-.07372
G1 X94.326 Y95.219 E-.07373
G1 X94.215 Y95.058 E-.07425
G1 X94.176 Y94.894 E-.06419
G1 X94.203 Y94.702 E-.07372
G1 X94.302 Y94.535 E-.07379
G1 X94.459 Y94.42 E-.07374
G1 X94.648 Y94.375 E-.07402
G1 X94.686 Y94.375 E-.0145
G1 X94.719 Y94.383 E-.01274
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X87.165 Y95.475 Z2.8 F42000
G1 X81.49 Y96.296 Z2.8
G1 Z2.4
G1 E.8 F1800
G1 F4305
M204 S5000
G2 X86.768 Y100.129 I22.698 J-25.708 E.19457
G2 X103.55 Y104.697 I16.91 J-29.017 E.52404
G1 X103.496 Y112.716 E.23889
G1 X101.325 Y112.65 E.06471
G3 X77.861 Y103.715 I2.236 J-41.149 E.75994
G1 X76.196 Y102.321 E.06471
G1 X77.592 Y100.732 E.063
G1 X81.45 Y96.341 E.1741
; WIPE_START
G1 F6364.704
M204 S6000
G1 X82.863 Y97.446 E-.68126
G1 X83.028 Y97.571 E-.07874
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X81.549 Y95.283 Z2.8 F42000
G1 Z2.4
G1 E.8 F1800
G1 F4305
M204 S5000
G1 X82.272 Y95.929 E.02891
G1 X82.569 Y96.194 E.01183
G2 X104.18 Y103.901 I21.025 J-24.802 E.69849
G1 X104.425 Y113.477 E.28535
G1 X102.592 Y113.48 E.05462
G1 X100.55 Y113.383 E.06088
G1 X98.516 Y113.187 E.06088
G1 X96.493 Y112.892 E.06088
G1 X94.488 Y112.499 E.06088
G1 X92.504 Y112.009 E.06087
G1 X90.546 Y111.423 E.06088
G1 X88.618 Y110.742 E.06088
G1 X86.727 Y109.969 E.06087
G1 X84.875 Y109.104 E.06087
G1 X83.067 Y108.15 E.06089
G1 X81.308 Y107.109 E.06087
G1 X79.602 Y105.984 E.06088
G1 X77.952 Y104.778 E.06088
G1 X76.364 Y103.492 E.06087
G1 X74.996 Y102.271 E.05463
G1 X81.507 Y95.326 E.28357
M204 S10000
G1 X81.362 Y95.953 F42000
; FEATURE: Gap infill
; LINE_WIDTH: 0.323505
G1 F4305
M204 S6000
G1 X80.294 Y97.13 E.03522
; LINE_WIDTH: 0.36987
G1 X79.226 Y98.306 E.04104
; WIPE_START
G1 F7340.577
G1 X80.294 Y97.13 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X87.613 Y99.294 Z2.8 F42000
G1 X103.888 Y104.108 Z2.8
G1 Z2.4
G1 E.8 F1800
; FEATURE: Top surface
; LINE_WIDTH: 0.42
G1 F4305
M204 S2000
G1 X103.509 Y104.488 E.01598
G1 X102.992 Y104.472
G1 X103.355 Y104.109 E.01529
G1 X102.821 Y104.11
G1 X102.474 Y104.456 E.0146
G1 X101.957 Y104.441
G1 X102.311 Y104.086 E.01493
G1 X101.802 Y104.062
G1 X101.454 Y104.41 E.01466
G1 X100.959 Y104.371
G1 X101.293 Y104.038 E.01405
G1 X100.803 Y103.994
G1 X100.465 Y104.333 E.01426
G1 X99.98 Y104.284
G1 X100.317 Y103.947 E.01418
G1 X99.83 Y103.9
G1 X99.507 Y104.224 E.01363
G1 X99.033 Y104.164
G1 X99.357 Y103.841 E.01363
G1 X98.892 Y103.773
G1 X98.564 Y104.101 E.01382
G1 X98.11 Y104.021
G1 X98.426 Y103.705 E.01333
G1 X97.965 Y103.632
G1 X97.656 Y103.942 E.01303
G1 X97.202 Y103.862
G1 X97.519 Y103.545 E.01336
G1 X97.074 Y103.458
G1 X96.763 Y103.769 E.0131
G1 X96.327 Y103.671
G1 X96.628 Y103.37 E.01266
G1 X96.195 Y103.269
G1 X95.892 Y103.573 E.01279
G1 X95.461 Y103.471
G1 X95.768 Y103.164 E.01293
G1 X95.34 Y103.058
G1 X95.043 Y103.356 E.01253
G1 X94.624 Y103.241
G1 X94.915 Y102.95 E.01223
G1 X94.504 Y102.827
M73 P90 R1
G1 X94.206 Y103.125 E.01256
G1 X93.798 Y103
G1 X94.094 Y102.704 E.01245
G1 X93.684 Y102.582
G1 X93.397 Y102.868 E.01208
G1 X92.995 Y102.737
G1 X93.28 Y102.452 E.01202
G1 X92.886 Y102.313
G1 X92.593 Y102.606 E.01234
G1 X92.206 Y102.46
G1 X92.492 Y102.173 E.01206
G1 X92.098 Y102.034
G1 X91.819 Y102.313 E.01173
G1 X91.433 Y102.166
G1 X91.714 Y101.885 E.01182
G1 X91.335 Y101.73
G1 X91.049 Y102.017 E.01207
G1 X90.678 Y101.855
G1 X90.957 Y101.576 E.01176
G1 X90.578 Y101.421
G1 X90.306 Y101.693 E.01146
G1 X89.935 Y101.531
G1 X90.211 Y101.255 E.01162
G1 X89.848 Y101.085
G1 X89.567 Y101.365 E.0118
G1 X89.21 Y101.189
G1 X89.484 Y100.915 E.01152
G1 X89.121 Y100.746
G1 X88.854 Y101.012 E.01124
G1 X88.497 Y100.836
G1 X88.769 Y100.564 E.01145
G1 X88.419 Y100.38
G1 X88.144 Y100.656 E.0116
G1 X87.801 Y100.465
G1 X88.07 Y100.196 E.01134
G1 X87.721 Y100.012
G1 X87.458 Y100.275 E.01108
G1 X87.115 Y100.085
G1 X87.383 Y99.817 E.01128
G1 X87.048 Y99.619
G1 X86.776 Y99.89 E.01144
G1 X86.447 Y99.686
G1 X86.713 Y99.42 E.0112
G1 X86.378 Y99.222
G1 X86.118 Y99.482 E.01096
G1 X85.788 Y99.279
G1 X86.052 Y99.014 E.01112
G1 X85.731 Y98.803
G1 X85.462 Y99.071 E.01133
G1 X85.146 Y98.854
G1 X85.41 Y98.591 E.01111
G1 X85.088 Y98.379
G1 X84.83 Y98.637 E.01088
G1 X84.514 Y98.42
G1 X84.774 Y98.159 E.01098
G1 X84.467 Y97.934
G1 X84.2 Y98.201 E.01125
G1 X83.896 Y97.971
G1 X84.159 Y97.709 E.01104
G1 X83.851 Y97.483
G1 X83.593 Y97.741 E.01083
G1 X83.29 Y97.51
G1 X83.548 Y97.253 E.01085
G1 X83.253 Y97.014
G1 X82.987 Y97.28 E.0112
G1 X82.697 Y97.037
G1 X82.958 Y96.776 E.011
G1 X82.664 Y96.537
G1 X82.407 Y96.794 E.01081
G1 X82.117 Y96.551
G1 X82.372 Y96.296 E.01074
G1 X82.09 Y96.044
G1 X81.827 Y96.308 E.0111
G1 X81.536 Y96.065
G1 X81.808 Y95.793 E.01146
M204 S10000
G1 X81.62 Y95.6 F42000
; FEATURE: Gap infill
; LINE_WIDTH: 0.197513
G1 F4305
M204 S6000
G1 X81.321 Y95.909 E.00526
; WIPE_START
G1 F15000
G1 X81.62 Y95.6 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X88.301 Y99.291 Z2.8 F42000
G1 X95.09 Y103.041 Z2.8
G1 Z2.4
G1 E.8 F1800
; LINE_WIDTH: 0.0903768
G1 F4305
M204 S6000
G1 X94.947 Y102.958 E.00062
; WIPE_START
G1 F15000
G1 X95.09 Y103.041 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X102.616 Y104.313 Z2.8 F42000
G1 X103.874 Y104.525 Z2.8
G1 Z2.4
G1 E.8 F1800
; LINE_WIDTH: 0.323472
G1 F4305
M204 S6000
G1 X103.889 Y106.114 E.03522
; LINE_WIDTH: 0.369833
G1 X103.904 Y107.703 E.04104
; WIPE_START
G1 F7341.4
G1 X103.889 Y106.114 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X104.202 Y112.86 Z2.8 F42000
G1 Z2.4
G1 E.8 F1800
; FEATURE: Top surface
; LINE_WIDTH: 0.42
G1 F4305
M204 S2000
G1 X103.791 Y113.271 E.0173
G1 X103.703 Y112.826
G1 X104.189 Y112.34 E.02047
G1 X104.176 Y111.82
G1 X103.707 Y112.289 E.01976
G1 X103.71 Y111.752
G1 X104.162 Y111.3 E.01905
G1 X104.149 Y110.78
G1 X103.714 Y111.216 E.01834
G1 X103.717 Y110.679
G1 X104.136 Y110.26 E.01762
G1 X104.122 Y109.74
G1 X103.721 Y110.142 E.01691
G1 X103.724 Y109.605
G1 X104.109 Y109.22 E.0162
G1 X104.096 Y108.7
G1 X103.728 Y109.068 E.01549
G1 X103.732 Y108.531
G1 X104.082 Y108.18 E.01478
; WIPE_START
G1 F6364.704
M204 S6000
G1 X103.732 Y108.531 E-.18854
G1 X103.728 Y109.068 E-.204
G1 X104.096 Y108.7 E-.19761
G1 X104.107 Y109.147 E-.16984
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X103.602 Y112.927 Z2.8 F42000
G1 Z2.4
G1 E.8 F1800
G1 F4305
M204 S2000
G1 X103.258 Y113.271 E.0145
G1 X102.724 Y113.272
G1 X103.084 Y112.911 E.0152
G1 X102.567 Y112.896
G1 X102.209 Y113.254 E.01509
G1 X101.699 Y113.23
G1 X102.049 Y112.88 E.01474
G1 X101.532 Y112.864
G1 X101.19 Y113.206 E.01438
G1 X100.681 Y113.181
G1 X101.028 Y112.835 E.01459
G1 X100.533 Y112.796
G1 X100.19 Y113.14 E.01446
G1 X99.703 Y113.093
G1 X100.039 Y112.758 E.01412
G1 X99.544 Y112.719
G1 X99.217 Y113.046 E.01377
G1 X98.731 Y112.999
G1 X99.062 Y112.668 E.01397
G1 X98.589 Y112.608
G1 X98.257 Y112.939 E.01397
G1 X97.792 Y112.872
G1 X98.115 Y112.548 E.01364
G1 X97.642 Y112.488
G1 X97.326 Y112.804 E.0133
G1 X96.861 Y112.736
G1 X97.178 Y112.419 E.01335
G1 X96.724 Y112.339
G1 X96.401 Y112.662 E.0136
G1 X95.955 Y112.575
G1 X96.27 Y112.26 E.01327
G1 X95.816 Y112.181
G1 X95.509 Y112.488 E.01294
G1 X95.063 Y112.4
G1 X95.366 Y112.098 E.01275
G1 X94.931 Y112
G1 X94.617 Y112.313 E.01319
G1 X94.186 Y112.211
G1 X94.495 Y111.902 E.01301
G1 X94.06 Y111.804
G1 X93.759 Y112.105 E.01268
G1 X93.331 Y112
G1 X93.624 Y111.706 E.01235
G1 X93.202 Y111.595
G1 X92.903 Y111.894 E.01258
G1 X92.479 Y111.785
G1 X92.784 Y111.48 E.01284
G1 X92.366 Y111.365
G1 X92.069 Y111.662 E.01251
G1 X91.658 Y111.539
G1 X91.948 Y111.25 E.01219
G1 X91.533 Y111.131
G1 X91.248 Y111.416 E.01202
G1 X90.837 Y111.294
G1 X91.131 Y111 E.01238
G1 X90.729 Y110.868
G1 X90.434 Y111.164 E.01244
G1 X90.04 Y111.024
G1 X90.328 Y110.737 E.01211
G1 X89.926 Y110.605
G1 X89.646 Y110.885 E.01179
G1 X89.252 Y110.746
G1 X89.533 Y110.465 E.01183
G1 X89.147 Y110.318
G1 X88.858 Y110.607 E.01216
G1 X88.473 Y110.459
G1 X88.76 Y110.171 E.01211
G1 X88.374 Y110.024
G1 X88.094 Y110.304 E.01179
G1 X87.716 Y110.149
G1 X87.988 Y109.877 E.01146
G1 X87.614 Y109.718
G1 X87.337 Y109.994 E.01163
G1 X86.959 Y109.839
G1 X87.242 Y109.556 E.01193
G1 X86.871 Y109.394
G1 X86.59 Y109.676 E.01186
G1 X86.226 Y109.506
G1 X86.5 Y109.232 E.01153
G1 X86.128 Y109.07
G1 X85.863 Y109.336 E.0112
G1 X85.499 Y109.166
G1 X85.77 Y108.895 E.01143
G1 X85.414 Y108.719
G1 X85.136 Y108.997 E.01171
G1 X84.78 Y108.819
G1 X85.057 Y108.542 E.01167
G1 X84.7 Y108.366
G1 X84.431 Y108.635 E.01134
G1 X84.082 Y108.451
G1 X84.343 Y108.189 E.01101
G1 X84 Y108
G1 X83.733 Y108.267 E.01125
G1 X83.383 Y108.082
G1 X83.657 Y107.809 E.01151
G1 X83.314 Y107.619
G1 X83.04 Y107.893 E.01154
G1 X82.705 Y107.695
G1 X82.971 Y107.429 E.01121
G1 X82.628 Y107.238
G1 X82.37 Y107.496 E.01087
G1 X82.035 Y107.298
G1 X82.298 Y107.035 E.01108
G1 X81.968 Y106.831
G1 X81.7 Y107.1 E.01132
G1 X81.367 Y106.9
G1 X81.639 Y106.627 E.01146
G1 X81.309 Y106.424
G1 X81.045 Y106.688 E.01113
G1 X80.724 Y106.476
G1 X80.98 Y106.22 E.01079
G1 X80.662 Y106.005
G1 X80.403 Y106.264 E.01092
G1 X80.081 Y106.052
G1 X80.346 Y105.787 E.01115
G1 X80.03 Y105.57
G1 X79.76 Y105.84 E.01137
G1 X79.45 Y105.617
G1 X79.714 Y105.353 E.01109
G1 X79.398 Y105.136
G1 X79.142 Y105.391 E.01075
G1 X78.834 Y105.166
G1 X79.091 Y104.91 E.01079
G1 X78.787 Y104.68
G1 X78.526 Y104.941 E.011
G1 X78.218 Y104.715
G1 X78.484 Y104.449 E.01121
G1 X78.181 Y104.219
G1 X77.918 Y104.483 E.01111
G1 X77.623 Y104.244
G1 X77.878 Y103.989 E.01076
G1 X77.582 Y103.752
G1 X77.328 Y104.006 E.01069
G1 X77.033 Y103.767
G1 X77.292 Y103.509 E.01088
G1 X77.001 Y103.266
G1 X76.739 Y103.529 E.01107
G1 X76.446 Y103.288
G1 X76.711 Y103.023 E.01117
G1 X76.421 Y102.78
G1 X76.164 Y103.036 E.01081
G1 X75.883 Y102.785
G1 X76.131 Y102.537 E.01045
G1 X75.319 Y102.282
G1 X79.243 Y98.358 E.1653
; WIPE_START
G1 F6364.704
M204 S6000
G1 X77.829 Y99.772 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X78.361 Y99.538 Z2.8 F42000
G1 Z2.4
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.11093
G1 F4305
M204 S6000
G1 X77.854 Y100.079 E.00398
; LINE_WIDTH: 0.156439
G1 X77.347 Y100.62 E.00665
; LINE_WIDTH: 0.201949
G1 X76.839 Y101.161 E.00932
; LINE_WIDTH: 0.247458
G1 X76.332 Y101.702 E.01198
; LINE_WIDTH: 0.292967
G1 X75.825 Y102.243 E.01465
; WIPE_START
G1 F9598.191
G1 X76.332 Y101.702 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X82.889 Y105.608 Z2.8 F42000
G1 X92.936 Y111.594 Z2.8
G1 Z2.4
G1 E.8 F1800
; LINE_WIDTH: 0.0956359
G1 F4305
M204 S6000
G2 X92.814 Y111.486 I-.266 J.177 E.00069
; WIPE_START
G1 F15000
G1 X92.936 Y111.594 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X95.546 Y112.184 Z2.8 F42000
G1 Z2.4
G1 E.8 F1800
; LINE_WIDTH: 0.105602
G1 F4305
M204 S6000
G1 X95.392 Y112.101 E.00086
; WIPE_START
G1 F15000
G1 X95.546 Y112.184 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X98.302 Y112.628 Z2.8 F42000
G1 Z2.4
G1 E.8 F1800
; LINE_WIDTH: 0.0926992
G1 F4305
M204 S6000
G1 X98.136 Y112.547 E.00073
; CHANGE_LAYER
; Z_HEIGHT: 2.6
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15000
G1 X98.302 Y112.628 E-.76
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 13/27
; update layer progress
M73 L13
M991 S0 P12 ;notify layer change
M106 S229.5
; OBJECT_ID: 15
M204 S10000
G17
G3 Z2.8 I1.197 J-.22 P1  F42000
G1 X95.087 Y95.117 Z2.8
G1 Z2.6
G1 E.8 F1800
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1200
M204 S5000
G3 X94.683 Y94.375 I-.419 J-.252 E.06124
G1 X94.72 Y94.378 E.0011
G3 X95.115 Y95.064 I-.052 J.487 E.02746
; WIPE_START
G1 F6364.704
M204 S6000
G1 X95.027 Y95.194 E-.05981
G1 X94.931 Y95.275 E-.04741
G1 X94.755 Y95.346 E-.07236
G1 X94.609 Y95.351 E-.05557
G1 X94.468 Y95.313 E-.05547
G1 X94.309 Y95.201 E-.07374
G1 X94.206 Y95.037 E-.07372
G1 X94.175 Y94.845 E-.07376
G1 X94.221 Y94.656 E-.07381
G1 X94.337 Y94.5 E-.07379
G1 X94.504 Y94.402 E-.07373
G1 X94.574 Y94.391 E-.02684
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X96.959 Y87.141 Z3 F42000
G1 X101.704 Y72.72 Z3
G1 Z2.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F1200
M204 S6000
G3 X101.527 Y70.668 I2.06 J-1.211 E.06846
G3 X102.985 Y69.355 I2.209 J.987 E.06494
G1 X101.725 Y72.664 E.11383
M204 S250
G1 X101.848 Y73.443 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1200
M204 S5000
G3 X103.573 Y68.913 I1.713 J-1.941 E.18688
G1 X101.869 Y73.387 E.14261
; WIPE_START
G1 F6364.704
M204 S6000
G1 X101.589 Y73.18 E-.13243
G1 X101.362 Y72.869 E-.14635
G1 X101.183 Y72.527 E-.14669
G1 X101.034 Y72.067 E-.18364
G1 X100.979 Y71.674 E-.15089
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
G1 X0 Y90.0001 F18000 ; move to safe pos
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




G1 X101.714 Y71.686 F42000
G1 Z2.6
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.451424
G1 F1200
M204 S6000
G1 X101.787 Y71.334 E.0116
; LINE_WIDTH: 0.476895
G1 X101.806 Y71.254 E.00284
; LINE_WIDTH: 0.518156
G3 X102.047 Y70.598 I4.008 J1.097 E.02626
; LINE_WIDTH: 0.486368
G3 X102.127 Y70.442 I3.126 J1.512 E.00612
; LINE_WIDTH: 0.450406
G1 X102.307 Y70.132 E.01155
; LINE_WIDTH: 0.419679
G1 X102.487 Y69.822 E.01068
M204 S10000
G1 X101.714 Y71.686 F42000
; LINE_WIDTH: 0.420982
G1 F1200
M204 S6000
G1 X101.642 Y72.038 E.01074
; WIPE_START
G1 F6348.167
G1 X101.714 Y71.686 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X104.137 Y73.647 Z3 F42000
G1 Z2.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F1200
M204 S6000
G1 X105.419 Y70.282 E.11577
G1 X105.579 Y70.631 E.01235
G3 X104.489 Y73.493 I-2.02 J.869 E.10894
G1 X104.192 Y73.623 E.01042
M204 S250
G1 X103.549 Y74.089 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1200
M204 S5000
G1 X105.274 Y69.559 E.14439
G1 X105.356 Y69.634 E.0033
G3 X103.609 Y74.089 I-1.798 J1.865 E.18169
; WIPE_START
G1 F6364.704
M204 S6000
G1 X104.299 Y72.212 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X104.623 Y73.188 Z3 F42000
G1 Z2.6
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.422595
G1 F1200
M204 S6000
G1 X104.95 Y72.64 E.01913
; LINE_WIDTH: 0.463502
G2 X105.034 Y72.486 I-3.05 J-1.77 E.00584
; LINE_WIDTH: 0.518339
G2 X105.293 Y71.834 I-3.167 J-1.631 E.0264
; LINE_WIDTH: 0.48547
M73 P91 R1
G2 X105.335 Y71.663 I-2.302 J-.666 E.00615
; LINE_WIDTH: 0.450242
G1 X105.356 Y71.571 E.00303
; LINE_WIDTH: 0.422062
G1 X105.476 Y70.949 E.01898
; CHANGE_LAYER
; Z_HEIGHT: 2.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F6330.087
G1 X105.356 Y71.571 E-.76
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 14/27
; update layer progress
M73 L14
M991 S0 P13 ;notify layer change
; OBJECT_ID: 15
M204 S10000
G17
G3 Z3 I-1.115 J-.487 P1  F42000
G1 X95.126 Y95.027 Z3
G1 Z2.8
G1 E.8 F1800
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1200
M204 S5000
G3 X94.647 Y94.375 I-.462 J-.163 E.06324
G1 X94.696 Y94.376 E.00146
G3 X95.143 Y94.969 I-.032 J.488 E.02511
; WIPE_START
G1 F6364.704
M204 S6000
G1 X95.027 Y95.194 E-.09603
G1 X94.871 Y95.309 E-.07368
G1 X94.682 Y95.354 E-.07377
G1 X94.49 Y95.322 E-.07385
G1 X94.344 Y95.235 E-.06455
G1 X94.225 Y95.081 E-.07376
G1 X94.176 Y94.894 E-.07377
G1 X94.203 Y94.701 E-.07377
G1 X94.302 Y94.535 E-.07371
G1 X94.458 Y94.42 E-.07371
G1 X94.483 Y94.414 E-.0094
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X96.893 Y87.173 Z3.2 F42000
G1 X101.704 Y72.72 Z3.2
G1 Z2.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F1200
M204 S6000
G3 X101.527 Y70.668 I2.061 J-1.211 E.06846
G3 X102.985 Y69.355 I2.196 J.973 E.06497
G1 X101.725 Y72.664 E.11383
M204 S250
G1 X101.848 Y73.441 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1200
M204 S5000
G3 X103.572 Y68.914 I1.71 J-1.941 E.18681
G1 X101.87 Y73.385 E.1425
; WIPE_START
G1 F6364.704
M204 S6000
G1 X101.59 Y73.18 E-.13192
G1 X101.361 Y72.868 E-.14718
G1 X101.183 Y72.527 E-.14626
G1 X101.037 Y72.079 E-.1788
G1 X100.979 Y71.673 E-.15584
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
G1 X0 Y90.0001 F18000 ; move to safe pos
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




G1 X101.706 Y71.768 F42000
G1 Z2.8
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.411599
G1 F1200
M204 S6000
G1 X101.759 Y71.464 E.00898
; LINE_WIDTH: 0.446113
G1 X101.787 Y71.334 E.00423
; LINE_WIDTH: 0.476921
G1 X101.807 Y71.254 E.00284
; LINE_WIDTH: 0.516358
G3 X102.085 Y70.521 I3.439 J.889 E.0294
; LINE_WIDTH: 0.468381
G1 X102.154 Y70.393 E.00486
; LINE_WIDTH: 0.426751
G1 X102.492 Y69.819 E.0202
M204 S10000
G1 X101.706 Y71.768 F42000
; LINE_WIDTH: 0.383594
G1 F1200
M204 S6000
G1 X101.653 Y72.072 E.0083
; WIPE_START
G1 F7044.859
G1 X101.706 Y71.768 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X104.137 Y73.647 Z3.2 F42000
G1 Z2.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F1200
M204 S6000
G1 X105.419 Y70.282 E.11576
G1 X105.579 Y70.631 E.01235
G3 X104.489 Y73.493 I-2.02 J.869 E.10894
G1 X104.192 Y73.623 E.01041
M204 S250
G1 X103.549 Y74.09 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1200
M204 S5000
G1 X105.274 Y69.559 E.14443
G1 X105.356 Y69.634 E.0033
G3 X103.609 Y74.09 I-1.799 J1.865 E.18172
; WIPE_START
G1 F6364.704
M204 S6000
G1 X104.299 Y72.213 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X104.623 Y73.188 Z3.2 F42000
G1 Z2.8
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.422579
G1 F1200
M204 S6000
G1 X104.95 Y72.64 E.01913
; LINE_WIDTH: 0.451428
G1 X104.993 Y72.564 E.00283
; LINE_WIDTH: 0.481059
G1 X105.06 Y72.436 E.005
; LINE_WIDTH: 0.517563
G2 X105.316 Y71.748 I-3.167 J-1.572 E.02756
; LINE_WIDTH: 0.463902
G2 X105.356 Y71.574 I-3.468 J-.893 E.00595
; LINE_WIDTH: 0.423638
G1 X105.476 Y70.949 E.01913
; CHANGE_LAYER
; Z_HEIGHT: 3
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F6303.891
G1 X105.356 Y71.574 E-.76
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 15/27
; update layer progress
M73 L15
M991 S0 P14 ;notify layer change
; OBJECT_ID: 15
M204 S10000
G17
G3 Z3.2 I-1.049 J-.617 P1  F42000
G1 X104.137 Y73.647 Z3.2
G1 Z3
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F1200
M204 S6000
G1 X105.419 Y70.282 E.11577
G1 X105.579 Y70.631 E.01235
G3 X104.489 Y73.493 I-2.02 J.869 E.10894
G1 X104.192 Y73.623 E.01042
M204 S250
G1 X103.549 Y74.09 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1200
M204 S5000
G1 X105.274 Y69.559 E.14443
G1 X105.356 Y69.634 E.00331
G3 X103.609 Y74.09 I-1.799 J1.865 E.18171
; WIPE_START
G1 F6364.704
M204 S6000
G1 X104.299 Y72.213 E-.76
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
G1 X0 Y90.0001 F18000 ; move to safe pos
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




G1 X104.993 Y72.563 F42000
G1 Z3
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.479912
G1 F1200
M204 S6000
G1 X105.054 Y72.447 E.00454
; LINE_WIDTH: 0.520004
G2 X105.293 Y71.833 I-3.354 J-1.658 E.02483
; LINE_WIDTH: 0.485519
G2 X105.335 Y71.664 I-2.316 J-.668 E.00612
; LINE_WIDTH: 0.450295
G1 X105.357 Y71.571 E.00306
; LINE_WIDTH: 0.422029
G1 X105.476 Y70.947 E.01902
M204 S10000
G1 X104.993 Y72.563 F42000
; LINE_WIDTH: 0.451482
G1 F1200
M204 S6000
G1 X104.95 Y72.64 E.00285
; LINE_WIDTH: 0.422539
G1 X104.623 Y73.188 E.01912
; WIPE_START
G1 F6322.133
G1 X104.95 Y72.64 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X101.704 Y72.72 Z3.4 F42000
G1 Z3
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F1200
M204 S6000
G3 X101.527 Y70.668 I2.061 J-1.211 E.06846
G3 X102.985 Y69.355 I2.196 J.973 E.06497
G1 X101.725 Y72.664 E.11384
M204 S250
G1 X101.848 Y73.443 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1200
M204 S5000
G3 X103.573 Y68.913 I1.712 J-1.941 E.18687
G1 X101.869 Y73.387 E.14259
; WIPE_START
G1 F6364.704
M204 S6000
G1 X101.508 Y73.08 E-.17986
G1 X101.296 Y72.758 E-.14674
G1 X101.135 Y72.407 E-.14663
G1 X101.027 Y72.036 E-.14685
G1 X100.978 Y71.671 E-.13992
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X101.646 Y72.052 Z3.4 F42000
G1 Z3
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.42253
G1 F1200
M204 S6000
G1 X101.766 Y71.428 E.01906
; LINE_WIDTH: 0.463895
G3 X101.807 Y71.254 I3.512 J.72 E.00595
; LINE_WIDTH: 0.518851
G3 X102.047 Y70.598 I3.618 J.954 E.0263
; LINE_WIDTH: 0.486371
G3 X102.127 Y70.442 I3.173 J1.536 E.00612
; LINE_WIDTH: 0.450428
G1 X102.307 Y70.132 E.01155
; LINE_WIDTH: 0.419714
G1 X102.488 Y69.822 E.01068
; CHANGE_LAYER
; Z_HEIGHT: 3.2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F6369.533
G1 X102.307 Y70.132 E-.76
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 16/27
; update layer progress
M73 L16
M991 S0 P15 ;notify layer change
; OBJECT_ID: 15
M204 S10000
G17
G3 Z3.4 I-1.08 J.561 P1  F42000
G1 X104.135 Y73.652 Z3.4
G1 Z3.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F1200
M204 S6000
M73 P92 R1
G1 X105.418 Y70.282 E.11595
G1 X105.579 Y70.631 E.01233
G3 X104.537 Y73.469 I-2.018 J.87 E.10724
G1 X104.19 Y73.627 E.01226
M204 S250
G1 X103.549 Y74.09 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1200
M204 S5000
G1 X105.274 Y69.559 E.14443
G1 X105.356 Y69.634 E.00331
G3 X103.609 Y74.09 I-1.799 J1.865 E.18171
; WIPE_START
G1 F6364.704
M204 S6000
G1 X104.299 Y72.213 E-.76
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
G1 X0 Y90.0001 F18000 ; move to safe pos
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




G1 X104.95 Y72.64 F42000
G1 Z3.2
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.463916
G1 F1200
M204 S6000
G2 X105.036 Y72.483 I-3.136 J-1.818 E.00595
; LINE_WIDTH: 0.516232
G2 X105.314 Y71.754 I-3.281 J-1.67 E.02924
; LINE_WIDTH: 0.469518
G1 X105.346 Y71.617 E.00475
; LINE_WIDTH: 0.427563
G1 X105.479 Y70.956 E.02047
M204 S10000
G1 X104.95 Y72.64 F42000
; LINE_WIDTH: 0.422573
G1 F1200
M204 S6000
G1 X104.623 Y73.188 E.01913
; WIPE_START
G1 F6321.566
G1 X104.95 Y72.64 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X101.704 Y72.72 Z3.6 F42000
G1 Z3.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F1200
M204 S6000
G3 X101.549 Y70.619 I2.052 J-1.207 E.07015
G3 X102.985 Y69.355 I2.175 J1.023 E.06326
G1 X101.725 Y72.664 E.11383
M204 S250
G1 X101.848 Y73.443 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1200
M204 S5000
G3 X103.573 Y68.913 I1.721 J-1.938 E.18656
G1 X101.869 Y73.387 E.14258
; WIPE_START
G1 F6364.704
M204 S6000
G1 X101.59 Y73.18 E-.13208
G1 X101.33 Y72.814 E-.17049
G1 X101.183 Y72.526 E-.12289
G1 X101.057 Y72.162 E-.1466
G1 X100.987 Y71.784 E-.14612
G1 X100.983 Y71.674 E-.04182
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X101.65 Y72.064 Z3.6 F42000
G1 Z3.2
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.40016
G1 F1200
M204 S6000
G1 X101.708 Y71.746 E.00912
; LINE_WIDTH: 0.425249
G1 X101.766 Y71.428 E.00976
; LINE_WIDTH: 0.456568
G1 X101.796 Y71.298 E.00436
; LINE_WIDTH: 0.489799
G1 X101.83 Y71.168 E.00474
; LINE_WIDTH: 0.519459
G3 X102.066 Y70.56 I3.507 J1.012 E.0246
; LINE_WIDTH: 0.480153
G1 X102.128 Y70.44 E.00466
; LINE_WIDTH: 0.443038
G1 X102.197 Y70.321 E.00433
; LINE_WIDTH: 0.408054
G1 X102.357 Y70.063 E.00877
; LINE_WIDTH: 0.381043
G1 X102.517 Y69.805 E.00812
; CHANGE_LAYER
; Z_HEIGHT: 3.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F7098.01
G1 X102.357 Y70.063 E-.76
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 17/27
; update layer progress
M73 L17
M991 S0 P16 ;notify layer change
; OBJECT_ID: 15
M204 S10000
G17
G3 Z3.6 I-1.09 J.542 P1  F42000
G1 X104.137 Y73.647 Z3.6
G1 Z3.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F1200
M204 S6000
G1 X105.419 Y70.282 E.11577
G1 X105.579 Y70.631 E.01235
G3 X104.489 Y73.493 I-2.02 J.869 E.10895
G1 X104.192 Y73.623 E.01041
M204 S250
G1 X103.549 Y74.09 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1200
M204 S5000
G1 X105.274 Y69.559 E.14443
G1 X105.356 Y69.634 E.0033
G3 X103.609 Y74.09 I-1.799 J1.865 E.18172
; WIPE_START
G1 F6364.704
M204 S6000
G1 X104.299 Y72.213 E-.76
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
G1 X0 Y90.0001 F18000 ; move to safe pos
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




G1 X104.95 Y72.641 F42000
G1 Z3.4
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.422527
G1 F1200
M204 S6000
G1 X104.624 Y73.186 E.01905
M204 S10000
G1 X104.95 Y72.641 F42000
; LINE_WIDTH: 0.463835
G1 F1200
M204 S6000
G2 X105.036 Y72.483 I-3.152 J-1.827 E.00597
; LINE_WIDTH: 0.518913
G2 X105.292 Y71.837 I-3.333 J-1.693 E.02619
; LINE_WIDTH: 0.483987
G1 X105.339 Y71.654 E.00657
; LINE_WIDTH: 0.450544
G1 X105.356 Y71.574 E.00264
; LINE_WIDTH: 0.422505
G1 X105.476 Y70.947 E.01913
; WIPE_START
G1 F6322.704
G1 X105.356 Y71.574 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X101.704 Y72.72 Z3.8 F42000
G1 Z3.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F1200
M204 S6000
G3 X101.527 Y70.668 I2.061 J-1.211 E.06846
G3 X102.985 Y69.355 I2.196 J.973 E.06498
G1 X101.725 Y72.664 E.11384
M204 S250
G1 X101.848 Y73.443 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1200
M204 S5000
G3 X103.573 Y68.911 I1.714 J-1.942 E.18691
G1 X101.869 Y73.387 E.14264
; WIPE_START
G1 F6364.704
M204 S6000
G1 X101.677 Y73.277 E-.0842
G1 X101.509 Y73.08 E-.09836
G1 X101.297 Y72.758 E-.14677
G1 X101.135 Y72.407 E-.1467
G1 X101.027 Y72.036 E-.14672
G1 X100.979 Y71.678 E-.13725
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X101.652 Y72.07 Z3.8 F42000
G1 Z3.4
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.384946
G1 F1200
M204 S6000
G1 X101.709 Y71.748 E.00884
; LINE_WIDTH: 0.421094
G1 X101.767 Y71.425 E.00978
; LINE_WIDTH: 0.464285
G3 X101.807 Y71.254 I3.48 J.714 E.00587
; LINE_WIDTH: 0.516555
G3 X102.083 Y70.525 I3.432 J.887 E.02921
; LINE_WIDTH: 0.470165
G1 X102.15 Y70.401 E.00476
; LINE_WIDTH: 0.428901
G1 X102.49 Y69.821 E.0205
; CHANGE_LAYER
; Z_HEIGHT: 3.6
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F6217.927
G1 X102.15 Y70.401 E-.76
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 18/27
; update layer progress
M73 L18
M991 S0 P17 ;notify layer change
; OBJECT_ID: 15
M204 S10000
G17
G3 Z3.8 I-1.038 J.635 P1  F42000
G1 X104.136 Y73.65 Z3.8
G1 Z3.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F1200
M204 S6000
G1 X105.418 Y70.282 E.1159
G1 X105.579 Y70.631 E.01234
G3 X104.524 Y73.476 I-2.019 J.869 E.1077
G1 X104.191 Y73.626 E.01175
M204 S250
G1 X103.549 Y74.09 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1200
M204 S5000
G1 X105.274 Y69.559 E.14443
G1 X105.356 Y69.634 E.00331
M73 P93 R1
G3 X103.609 Y74.09 I-1.799 J1.865 E.18171
; WIPE_START
G1 F6364.704
M204 S6000
G1 X104.299 Y72.213 E-.76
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
G1 X0 Y90.0001 F18000 ; move to safe pos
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




G1 X104.95 Y72.64 F42000
G1 Z3.6
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.463892
G1 F1200
M204 S6000
G2 X105.036 Y72.483 I-3.139 J-1.82 E.00596
; LINE_WIDTH: 0.516292
G2 X105.316 Y71.748 I-3.161 J-1.625 E.02947
; LINE_WIDTH: 0.463884
G2 X105.356 Y71.574 I-3.488 J-.898 E.00596
; LINE_WIDTH: 0.422499
G1 X105.476 Y70.947 E.01912
M204 S10000
G1 X104.95 Y72.64 F42000
; LINE_WIDTH: 0.422558
G1 F1200
M204 S6000
G1 X104.624 Y73.186 E.01906
; WIPE_START
G1 F6321.819
G1 X104.95 Y72.64 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X101.704 Y72.72 Z4 F42000
G1 Z3.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F1200
M204 S6000
G3 X101.527 Y70.668 I2.06 J-1.211 E.06845
G3 X102.985 Y69.355 I2.196 J.973 E.06498
G1 X101.725 Y72.664 E.11383
M204 S250
G1 X101.848 Y73.443 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1200
M204 S5000
G3 X103.573 Y68.911 I1.714 J-1.942 E.18691
G1 X101.869 Y73.387 E.14264
; WIPE_START
G1 F6364.704
M204 S6000
G1 X101.676 Y73.277 E-.08427
G1 X101.509 Y73.08 E-.09834
G1 X101.296 Y72.758 E-.14674
G1 X101.135 Y72.407 E-.14672
G1 X101.027 Y72.036 E-.14672
G1 X100.982 Y71.678 E-.13721
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X101.65 Y72.065 Z4 F42000
G1 Z3.6
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.397674
G1 F1200
M204 S6000
G1 X101.708 Y71.745 E.00909
; LINE_WIDTH: 0.425181
G1 X101.767 Y71.426 E.0098
; LINE_WIDTH: 0.464158
G3 X101.807 Y71.254 I3.49 J.716 E.0059
; LINE_WIDTH: 0.517577
G3 X102.062 Y70.569 I3.415 J.881 E.02746
; LINE_WIDTH: 0.48131
G1 X102.129 Y70.438 E.00509
; LINE_WIDTH: 0.451423
G1 X102.172 Y70.362 E.00283
; LINE_WIDTH: 0.422554
G1 X102.498 Y69.816 E.01906
; CHANGE_LAYER
; Z_HEIGHT: 3.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F6321.89
G1 X102.172 Y70.362 E-.76
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 19/27
; update layer progress
M73 L19
M991 S0 P18 ;notify layer change
; OBJECT_ID: 15
M204 S10000
G17
G3 Z4 I-1.045 J.624 P1  F42000
G1 X104.136 Y73.649 Z4
G1 Z3.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F1200
M204 S6000
G1 X105.418 Y70.282 E.11586
G1 X105.579 Y70.631 E.01234
G3 X104.513 Y73.481 I-2.019 J.869 E.10809
G1 X104.191 Y73.625 E.01134
M204 S250
G1 X103.549 Y74.09 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1200
M204 S5000
G1 X105.274 Y69.559 E.14442
G1 X105.356 Y69.634 E.0033
G3 X103.609 Y74.09 I-1.799 J1.865 E.18172
; WIPE_START
G1 F6364.704
M204 S6000
G1 X104.299 Y72.213 E-.76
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
G1 X0 Y90.0001 F18000 ; move to safe pos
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




G1 X104.95 Y72.64 F42000
G1 Z3.8
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.463899
G1 F1200
M204 S6000
G2 X105.036 Y72.483 I-3.147 J-1.824 E.00596
; LINE_WIDTH: 0.516381
G2 X105.315 Y71.75 I-3.161 J-1.624 E.02939
; LINE_WIDTH: 0.466244
G1 X105.351 Y71.595 E.00532
; LINE_WIDTH: 0.424924
G1 X105.478 Y70.952 E.01978
M204 S10000
G1 X104.95 Y72.64 F42000
; LINE_WIDTH: 0.422559
G1 F1200
M204 S6000
G1 X104.624 Y73.186 E.01906
; WIPE_START
G1 F6321.809
G1 X104.95 Y72.64 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X101.704 Y72.72 Z4.2 F42000
G1 Z3.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F1200
M204 S6000
G3 X101.527 Y70.668 I2.061 J-1.211 E.06846
G3 X102.985 Y69.355 I2.196 J.973 E.06498
G1 X101.725 Y72.664 E.11384
M204 S250
G1 X101.848 Y73.443 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1200
M204 S5000
G3 X103.573 Y68.911 I1.714 J-1.942 E.18691
G1 X101.869 Y73.387 E.14263
; WIPE_START
G1 F6364.704
M204 S6000
G1 X101.675 Y73.276 E-.0848
G1 X101.508 Y73.08 E-.09779
G1 X101.297 Y72.758 E-.1467
G1 X101.135 Y72.407 E-.14675
G1 X101.027 Y72.036 E-.14673
G1 X100.979 Y71.678 E-.13723
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X101.646 Y72.052 Z4.2 F42000
G1 Z3.8
M73 P93 R0
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.422877
G1 F1200
M204 S6000
G1 X101.766 Y71.428 E.01907
; LINE_WIDTH: 0.451087
G1 X101.784 Y71.345 E.00276
; LINE_WIDTH: 0.477547
G1 X101.812 Y71.233 E.00394
; LINE_WIDTH: 0.519522
G3 X102.047 Y70.598 I3.422 J.903 E.02554
; LINE_WIDTH: 0.485434
G3 X102.129 Y70.442 I2.157 J1.032 E.00616
; LINE_WIDTH: 0.450131
G1 X102.174 Y70.359 E.00303
; LINE_WIDTH: 0.422046
G1 X102.498 Y69.816 E.01894
; CHANGE_LAYER
; Z_HEIGHT: 4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F6330.357
G1 X102.174 Y70.359 E-.76
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 20/27
; update layer progress
M73 L20
M991 S0 P19 ;notify layer change
; OBJECT_ID: 15
M204 S10000
G17
G3 Z4.2 I-1.045 J.624 P1  F42000
G1 X104.137 Y73.647 Z4.2
G1 Z4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F1200
M204 S6000
G1 X105.419 Y70.282 E.11577
G1 X105.579 Y70.631 E.01235
G3 X104.489 Y73.493 I-2.02 J.869 E.10894
G1 X104.192 Y73.623 E.01041
M204 S250
G1 X103.549 Y74.09 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1200
M204 S5000
G1 X105.274 Y69.559 E.14443
G1 X105.356 Y69.634 E.0033
G3 X103.609 Y74.09 I-1.799 J1.865 E.18172
; WIPE_START
G1 F6364.704
M204 S6000
G1 X104.299 Y72.213 E-.76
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
G1 X0 Y90.0001 F18000 ; move to safe pos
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




G1 X104.993 Y72.564 F42000
G1 Z4
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.451326
G1 F1200
M204 S6000
G1 X104.95 Y72.64 E.00281
; LINE_WIDTH: 0.422539
G1 X104.624 Y73.186 E.01906
M204 S10000
G1 X104.993 Y72.564 F42000
; LINE_WIDTH: 0.476723
G1 F1200
M204 S6000
G1 X105.04 Y72.474 E.00351
; LINE_WIDTH: 0.516409
G2 X105.316 Y71.748 I-3.287 J-1.662 E.02908
; LINE_WIDTH: 0.463907
G2 X105.356 Y71.574 I-3.45 J-.889 E.00595
; LINE_WIDTH: 0.422534
G1 X105.476 Y70.947 E.01913
; WIPE_START
G1 F6322.225
G1 X105.356 Y71.574 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X101.704 Y72.72 Z4.4 F42000
G1 Z4
M73 P94 R0
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F1200
M204 S6000
G3 X101.527 Y70.668 I2.061 J-1.211 E.06846
G3 X102.985 Y69.355 I2.196 J.973 E.06498
G1 X101.725 Y72.664 E.11384
M204 S250
G1 X101.848 Y73.443 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1200
M204 S5000
G3 X103.573 Y68.911 I1.714 J-1.942 E.18691
G1 X101.869 Y73.387 E.14264
; WIPE_START
G1 F6364.704
M204 S6000
G1 X101.676 Y73.277 E-.08455
G1 X101.509 Y73.08 E-.09801
G1 X101.297 Y72.758 E-.14675
G1 X101.135 Y72.407 E-.14673
G1 X101.027 Y72.036 E-.1468
G1 X100.98 Y71.678 E-.13716
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X101.651 Y72.067 Z4.4 F42000
G1 Z4
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.390987
G1 F1200
M204 S6000
G1 X101.709 Y71.747 E.00896
; LINE_WIDTH: 0.423051
G1 X101.767 Y71.426 E.00979
; LINE_WIDTH: 0.46419
G3 X101.806 Y71.254 I3.485 J.715 E.00587
; LINE_WIDTH: 0.518824
G3 X102.047 Y70.598 I3.617 J.953 E.02632
; LINE_WIDTH: 0.484474
G3 X102.134 Y70.43 I3.094 J1.498 E.00658
; LINE_WIDTH: 0.447687
G1 X102.311 Y70.126 E.01124
; LINE_WIDTH: 0.419797
G1 X102.487 Y69.822 E.01047
; CHANGE_LAYER
; Z_HEIGHT: 4.2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F6368.137
G1 X102.311 Y70.126 E-.76
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 21/27
; update layer progress
M73 L21
M991 S0 P20 ;notify layer change
; OBJECT_ID: 15
M204 S10000
G17
G3 Z4.4 I-1.08 J.561 P1  F42000
G1 X104.137 Y73.646 Z4.4
G1 Z4.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F1200
M204 S6000
G1 X105.418 Y70.282 E.11576
G1 X105.579 Y70.631 E.01234
G3 X104.489 Y73.493 I-2.02 J.869 E.10894
G1 X104.192 Y73.623 E.01042
M204 S250
G1 X103.549 Y74.09 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1200
M204 S5000
G1 X105.274 Y69.559 E.14443
G1 X105.356 Y69.634 E.0033
G3 X103.609 Y74.09 I-1.799 J1.865 E.18172
; WIPE_START
G1 F6364.704
M204 S6000
G1 X104.299 Y72.213 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G17
G3 Z4.6 I1.217 J0 P1  F42000
;===================== date: 20250206 =====================

; don't support timelapse gcode in spiral_mode and by object sequence for I3 structure printer
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
G92 E0
G1 Z4.6
G1 X0 Y90.0001 F18000 ; move to safe pos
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
            G0 Z4.6 F4000
            G39.3 S1
            G0 Z4.6 F4000
            G392 S0
          
        M623
    
    M623
M623
; SKIPPABLE_END




G1 X104.95 Y72.64 F42000
G1 Z4.2
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.463891
G1 F1200
M204 S6000
G2 X105.036 Y72.483 I-3.124 J-1.811 E.00595
; LINE_WIDTH: 0.516275
G2 X105.316 Y71.748 I-3.159 J-1.624 E.02947
; LINE_WIDTH: 0.464292
G2 X105.355 Y71.577 I-3.403 J-.877 E.00587
; LINE_WIDTH: 0.422779
G1 X105.476 Y70.948 E.01921
M204 S10000
G1 X104.95 Y72.64 F42000
; LINE_WIDTH: 0.422583
G1 F1200
M204 S6000
G1 X104.624 Y73.186 E.01906
; WIPE_START
G1 F6321.395
G1 X104.95 Y72.64 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X101.704 Y72.72 Z4.6 F42000
G1 Z4.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F1200
M204 S6000
G3 X101.527 Y70.668 I2.061 J-1.211 E.06846
G3 X102.985 Y69.355 I2.196 J.973 E.06498
G1 X101.725 Y72.664 E.11384
M204 S250
G1 X101.848 Y73.443 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1200
M204 S5000
G3 X103.573 Y68.911 I1.714 J-1.942 E.18691
G1 X101.869 Y73.387 E.14264
; WIPE_START
G1 F6364.704
M204 S6000
G1 X101.675 Y73.276 E-.08475
G1 X101.508 Y73.08 E-.09786
G1 X101.297 Y72.758 E-.14671
G1 X101.135 Y72.407 E-.14664
G1 X101.027 Y72.036 E-.14676
G1 X100.979 Y71.678 E-.13727
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X101.646 Y72.052 Z4.6 F42000
G1 Z4.2
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.422432
G1 F1200
M204 S6000
G1 X101.766 Y71.429 E.01904
; LINE_WIDTH: 0.463803
G3 X101.807 Y71.253 I3.614 J.742 E.00598
; LINE_WIDTH: 0.516287
G3 X102.086 Y70.519 I3.441 J.89 E.02945
; LINE_WIDTH: 0.46392
G3 X102.172 Y70.362 I3.219 J1.659 E.00596
; LINE_WIDTH: 0.422588
G1 X102.498 Y69.816 E.01906
; CHANGE_LAYER
; Z_HEIGHT: 4.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F6321.325
G1 X102.172 Y70.362 E-.76
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 22/27
; update layer progress
M73 L22
M991 S0 P21 ;notify layer change
; OBJECT_ID: 15
M204 S10000
G17
G3 Z4.6 I-1.098 J.526 P1  F42000
G1 X103.964 Y74.103 Z4.6
G1 Z4.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F1200
M204 S6000
G1 X103.97 Y74.085 E.00059
G1 X105.586 Y69.843 E.14597
G1 X105.592 Y69.826 E.00059
G1 X105.682 Y69.968 E.00541
G1 X105.817 Y70.183 E.00816
G3 X104.125 Y74.056 I-2.26 J1.319 E.15823
G1 X104.021 Y74.086 E.00346
M204 S250
G1 X103.53 Y74.139 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1200
M204 S5000
G1 X103.533 Y74.132 E.00025
G1 X103.675 Y73.758 E.01191
G1 X103.818 Y73.384 E.01191
G1 X105.005 Y70.266 E.0994
G1 X105.148 Y69.892 E.01191
G1 X105.29 Y69.518 E.01191
G1 X105.429 Y69.154 E.01161
; FEATURE: Overhang wall
; LINE_WIDTH: 0.45
G1 F600
G1 X105.44 Y69.154 E.00035

G3 X103.392 Y74.501 I-1.878 J2.346 E.24381
G1 X103.394 Y74.496 E.00019
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1200
G1 X103.509 Y74.195 E.00958
; WIPE_START
G1 F1800
M204 S6000
G1 X103.533 Y74.132 E-.02594
G1 X103.675 Y73.758 E-.152
G1 X103.818 Y73.384 E-.152
G1 X104.221 Y72.326 E-.43007
; WIPE_END
G1 E-.04
M204 S10000
G17
G3 Z4.8 I1.217 J0 P1  F42000
;===================== date: 20250206 =====================

; don't support timelapse gcode in spiral_mode and by object sequence for I3 structure printer
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
G92 E0
G1 Z4.8
G1 X0 Y90.0001 F18000 ; move to safe pos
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
            G0 Z4.8 F4000
            G39.3 S1
            G0 Z4.8 F4000
            G392 S0
          
        M623
    
    M623
M623
; SKIPPABLE_END




G1 X104.707 Y73.349 F42000
G1 Z4.4
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.4843
G1 F1200
M204 S6000
G1 X104.859 Y73.258 E.00617
G1 X105.212 Y72.926 E.01691
G1 X105.527 Y72.453 E.01983
G1 X105.696 Y71.968 E.0179
G1 X105.747 Y71.44 E.01849
G1 X105.65 Y70.859 E.02054
G2 X104.728 Y73.293 I1735.221 J658.508 E.09077
; WIPE_START
G1 F5437.497
G1 X105.437 Y71.423 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X101.529 Y73.178 Z4.8 F42000
G1 Z4.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F1200
M204 S6000
G1 X101.438 Y73.03 E.00559
G3 X102.993 Y68.947 I2.13 J-1.527 E.16614
G1 X103.159 Y68.897 E.00559
G1 X103.152 Y68.917 E.00067
M73 P95 R0
G1 X103.027 Y69.244 E.01125
G1 X101.551 Y73.122 E.13346
M204 S250
G1 X101.832 Y73.484 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1200
M204 S5000
G1 X101.694 Y73.848 E.01161
; FEATURE: Overhang wall
; LINE_WIDTH: 0.45
G1 F600
G1 X101.691 Y73.854 E.00019
G3 X103.729 Y68.502 I1.871 J-2.352 E.24403
G1 F3000
G1 X103.728 Y68.506 E.00015
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1200
G1 X103.589 Y68.87 E.01161
G1 X103.447 Y69.244 E.01191
G1 X103.304 Y69.618 E.01191
G1 X101.854 Y73.428 E.12144
; WIPE_START
G1 F6364.704
M204 S6000
G1 X101.694 Y73.848 E-.17093
G1 X101.691 Y73.854 E-.00223
G1 X101.311 Y73.493 E-.1992
G1 X101.084 Y73.204 E-.13981
G1 X100.929 Y72.953 E-.11208
G1 X100.8 Y72.688 E-.11206
G1 X100.778 Y72.629 E-.02369
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X101.479 Y72.136 Z4.8 F42000
G1 Z4.4
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.476188
G1 F1200
M204 S6000
G2 X102.426 Y69.642 I-863.914 J-329.465 E.0913
G1 X102.26 Y69.74 E.00658
G1 X101.837 Y70.149 E.02013
G2 X101.393 Y71.182 I2.246 J1.578 E.03876
G1 X101.37 Y71.557 E.01286
G1 X101.43 Y72.013 E.01574
G1 X101.457 Y72.08 E.00249
; CHANGE_LAYER
; Z_HEIGHT: 4.6
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F5539.304
G1 X101.43 Y72.013 E-.02763
G1 X101.37 Y71.557 E-.17475
G1 X101.393 Y71.182 E-.14275
G1 X101.522 Y70.727 E-.1797
G1 X101.684 Y70.373 E-.1479
G1 X101.813 Y70.183 E-.08727
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 23/27
; update layer progress
M73 L23
M991 S0 P22 ;notify layer change
; OBJECT_ID: 15
M204 S10000
G17
G3 Z4.8 I-1.052 J.611 P1  F42000
G1 X104.013 Y73.972 Z4.8
G1 Z4.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F1200
M204 S6000
G1 X105.542 Y69.957 E.13817
G1 X105.746 Y70.283 E.01237
G3 X104.072 Y73.96 I-2.224 J1.207 E.15042
M204 S250
G1 X103.434 Y74.391 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1200
M204 S5000
G1 X105.389 Y69.259 E.16357
G1 X105.579 Y69.426 E.00755
G3 X103.494 Y74.393 I-2.019 J2.073 E.20617
; WIPE_START
G1 F6364.704
M204 S6000
G1 X104.187 Y72.516 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G17
G3 Z5 I1.217 J0 P1  F42000
;===================== date: 20250206 =====================

; don't support timelapse gcode in spiral_mode and by object sequence for I3 structure printer
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
G92 E0
G1 Z5
G1 X0 Y90.0001 F18000 ; move to safe pos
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
            G0 Z5 F4000
            G39.3 S1
            G0 Z5 F4000
            G392 S0
          
        M623
    
    M623
M623
; SKIPPABLE_END




G1 X104.718 Y73.242 F42000
G1 Z4.6
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.425922
G1 F1200
M204 S6000
G1 X105.216 Y72.79 E.02036
G1 X105.45 Y72.412 E.01344
G1 X105.632 Y71.875 E.01716
G1 X105.668 Y71.464 E.01249
G1 X105.583 Y70.949 E.01577
G2 X104.739 Y73.186 I239.717 J91.74 E.07232
; WIPE_START
G1 F6266.295
G1 X105.445 Y71.315 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X101.58 Y73.045 Z5 F42000
G1 Z4.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F1200
M204 S6000
G3 X103.109 Y69.03 I2.026 J-1.527 E.16478
G1 X101.601 Y72.989 E.13624
M204 S250
G1 X101.734 Y73.743 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1200
M204 S5000
G3 X103.475 Y68.61 I1.828 J-2.242 E.20916
G1 X103.688 Y68.611 E.00634
G1 X101.755 Y73.687 E.16178
; WIPE_START
G1 F6364.704
M204 S6000
G1 X101.544 Y73.576 E-.09077
G1 X101.352 Y73.37 E-.10657
G1 X101.182 Y73.148 E-.10655
G1 X101.034 Y72.91 E-.10653
G1 X100.909 Y72.659 E-.10659
G1 X100.809 Y72.397 E-.10652
G1 X100.736 Y72.126 E-.10656
G1 X100.722 Y72.048 E-.02991
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X101.533 Y72.101 Z5 F42000
G1 Z4.6
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.404519
G1 F1200
M204 S6000
G3 X102.19 Y70.375 I38.532 J13.684 E.05277
G1 X102.435 Y69.732 E.01964
G1 X102.148 Y69.923 E.00984
G1 X101.872 Y70.226 E.01171
G1 X101.614 Y70.729 E.01615
G1 X101.452 Y71.33 E.01777
G1 X101.459 Y71.766 E.01248
G1 X101.52 Y72.042 E.00807
; CHANGE_LAYER
; Z_HEIGHT: 4.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F6637.189
G1 X101.459 Y71.766 E-.10738
G1 X101.452 Y71.33 E-.16603
G1 X101.614 Y70.729 E-.23644
G1 X101.872 Y70.226 E-.21479
G1 X101.935 Y70.157 E-.03536
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 24/27
; update layer progress
M73 L24
M991 S0 P23 ;notify layer change
; OBJECT_ID: 15
M204 S10000
G17
G3 Z5 I-1.054 J.609 P1  F42000
G1 X104.063 Y73.841 Z5
G1 Z4.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F1200
M204 S6000
G1 X105.492 Y70.088 E.12913
G1 X105.648 Y70.337 E.00946
G3 X104.122 Y73.827 I-2.098 J1.161 E.14152
M204 S250
G1 X103.477 Y74.279 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1200
M204 S5000
G1 X105.346 Y69.37 E.15645
G1 X105.501 Y69.507 E.00613
G3 X103.537 Y74.28 I-1.942 J1.992 E.19693
; WIPE_START
G1 F6364.704
M204 S6000
G1 X104.228 Y72.404 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G17
G3 Z5.2 I1.217 J0 P1  F42000
;===================== date: 20250206 =====================

; don't support timelapse gcode in spiral_mode and by object sequence for I3 structure printer
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
G92 E0
G1 Z5.2
G1 X0 Y90.0001 F18000 ; move to safe pos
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
            G0 Z5.2 F4000
            G39.3 S1
            G0 Z5.2 F4000
            G392 S0
          
        M623
    
    M623
M623
; SKIPPABLE_END




G1 X104.724 Y73.146 F42000
G1 Z4.8
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.370528
G1 F1200
M204 S6000
G1 X105.145 Y72.745 E.01506
G1 X105.373 Y72.381 E.0111
G1 X105.55 Y71.858 E.0143
G1 X105.583 Y71.465 E.01021
G1 X105.515 Y71.05 E.01087
G2 X104.746 Y73.09 I213.056 J81.526 E.05642
; WIPE_START
G1 F7325.846
G1 X105.451 Y71.219 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X101.63 Y72.914 Z5.2 F42000
G1 Z4.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F1200
M204 S6000
G3 X101.178 Y71.344 I2.004 J-1.427 E.05357
M73 P96 R0
G3 X103.059 Y69.161 I2.434 J.196 E.09909
G1 X101.651 Y72.858 E.1272
M204 S250
G1 X101.776 Y73.631 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1200
M204 S5000
G3 X103.645 Y68.723 I1.786 J-2.13 E.20482
G1 X101.797 Y73.575 E.15466
; WIPE_START
G1 F6364.704
M204 S6000
G1 X101.438 Y73.298 E-.17252
G1 X101.274 Y73.084 E-.10248
G1 X101.131 Y72.856 E-.10236
G1 X101.012 Y72.614 E-.1025
G1 X100.916 Y72.362 E-.10234
G1 X100.845 Y72.102 E-.10251
G1 X100.812 Y71.907 E-.07529
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X101.681 Y71.37 Z5.2 F42000
G1 Z4.8
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.658845
G1 F1200
M204 S6000
G1 X101.759 Y71.11 E.01324
; LINE_WIDTH: 0.686609
G3 X102.043 Y70.406 I2.548 J.619 E.03872
; CHANGE_LAYER
; Z_HEIGHT: 5
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F3728.511
G1 X101.837 Y70.849 E-.48805
G1 X101.759 Y71.11 E-.27195
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 25/27
; update layer progress
M73 L25
M991 S0 P24 ;notify layer change
; OBJECT_ID: 15
M204 S10000
G17
G3 Z5.2 I-.905 J.814 P1  F42000
G1 X104.109 Y73.721 Z5.2
G1 Z5
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F1200
M204 S6000
G1 X105.451 Y70.196 E.1213
G1 X105.627 Y70.544 E.01255
G3 X104.167 Y73.705 I-2.083 J.956 E.12718
M204 S250
G1 X103.52 Y74.167 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1200
M204 S5000
G1 X105.304 Y69.481 E.14937
G1 X105.418 Y69.583 E.00456
G3 X103.58 Y74.167 I-1.857 J1.916 E.18798
; WIPE_START
G1 F6364.704
M204 S6000
G1 X104.27 Y72.291 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G17
G3 Z5.4 I1.217 J0 P1  F42000
;===================== date: 20250206 =====================

; don't support timelapse gcode in spiral_mode and by object sequence for I3 structure printer
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
G92 E0
G1 Z5.4
G1 X0 Y90.0001 F18000 ; move to safe pos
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
            G0 Z5.4 F4000
            G39.3 S1
            G0 Z5.4 F4000
            G392 S0
          
        M623
    
    M623
M623
; SKIPPABLE_END




G1 X104.948 Y72.723 F42000
G1 Z5
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.476213
G1 F1200
M204 S6000
G1 X104.595 Y73.297 E.02307
M204 S10000
G1 X104.948 Y72.723 F42000
; LINE_WIDTH: 0.515017
G1 F1200
M204 S6000
G1 X105.017 Y72.602 E.00518
; LINE_WIDTH: 0.559289
G1 X105.104 Y72.436 E.00765
; LINE_WIDTH: 0.598098
G2 X105.348 Y71.781 I-3.408 J-1.644 E.03068
; LINE_WIDTH: 0.54968
G1 X105.389 Y71.613 E.00694
; LINE_WIDTH: 0.504016
G1 X105.535 Y70.865 E.02774
; WIPE_START
G1 F5204.993
G1 X105.389 Y71.613 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X101.676 Y72.793 Z5.4 F42000
G1 Z5
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F1200
M204 S6000
G3 X103.013 Y69.281 I1.92 J-1.279 E.14122
G1 X101.697 Y72.737 E.11892
M204 S250
G1 X101.819 Y73.52 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1200
M204 S5000
G3 X103.603 Y68.835 I1.741 J-2.019 E.19427
G1 X101.84 Y73.463 E.14753
; WIPE_START
G1 F6364.704
M204 S6000
G1 X101.525 Y73.228 E-.14927
G1 X101.262 Y72.856 E-.17332
G1 X101.112 Y72.564 E-.12461
G1 X101.02 Y72.318 E-.09996
G1 X100.951 Y72.064 E-.09994
G1 X100.914 Y71.769 E-.11291
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X101.594 Y72.155 Z5.4 F42000
G1 Z5
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.476174
G1 F1200
M204 S6000
G1 X101.713 Y71.491 E.02307
; LINE_WIDTH: 0.514959
G1 X101.741 Y71.355 E.00518
; LINE_WIDTH: 0.559289
G1 X101.787 Y71.173 E.00767
; LINE_WIDTH: 0.599892
G3 X102.018 Y70.567 I3.688 J1.057 E.02856
; LINE_WIDTH: 0.559786
G1 X102.103 Y70.402 E.00758
; LINE_WIDTH: 0.52284
G1 X102.304 Y70.06 E.01505
; LINE_WIDTH: 0.492059
G1 X102.504 Y69.717 E.01409
; CHANGE_LAYER
; Z_HEIGHT: 5.2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F5343.558
G1 X102.304 Y70.06 E-.76
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 26/27
; update layer progress
M73 L26
M991 S0 P25 ;notify layer change
; OBJECT_ID: 15
M204 S10000
G17
G3 Z5.4 I-1.084 J.554 P1  F42000
G1 X104.137 Y73.646 Z5.4
G1 Z5.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F1200
M204 S6000
G1 X105.418 Y70.282 E.11576
G1 X105.579 Y70.631 E.01235
G3 X104.489 Y73.493 I-2.02 J.869 E.10894
G1 X104.192 Y73.623 E.01042
M204 S250
G1 X103.549 Y74.09 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1200
M204 S5000
G1 X105.274 Y69.559 E.1444
G1 X105.356 Y69.634 E.0033
G3 X103.609 Y74.089 I-1.799 J1.865 E.1817
; WIPE_START
G1 F6364.704
M204 S6000
G1 X104.299 Y72.212 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G17
G3 Z5.6 I1.217 J0 P1  F42000
;===================== date: 20250206 =====================

; don't support timelapse gcode in spiral_mode and by object sequence for I3 structure printer
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
G92 E0
G1 Z5.6
G1 X0 Y90.0001 F18000 ; move to safe pos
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
            G0 Z5.6 F4000
            G39.3 S1
            G0 Z5.6 F4000
            G392 S0
          
        M623
    
    M623
M623
; SKIPPABLE_END




G1 X104.95 Y72.64 F42000
G1 Z5.2
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.463882
G1 F1200
M204 S6000
G2 X105.036 Y72.483 I-3.094 J-1.795 E.00595
; LINE_WIDTH: 0.516367
G2 X105.315 Y71.751 I-3.16 J-1.624 E.02939
; LINE_WIDTH: 0.46533
G1 X105.353 Y71.589 E.00552
; LINE_WIDTH: 0.424216
G1 X105.477 Y70.951 E.01959
M204 S10000
G1 X104.95 Y72.64 F42000
; LINE_WIDTH: 0.422584
G1 F1200
M204 S6000
G1 X104.624 Y73.186 E.01906
; WIPE_START
G1 F6321.384
G1 X104.95 Y72.64 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X101.703 Y72.722 Z5.6 F42000
G1 Z5.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F1200
M204 S6000
G3 X101.402 Y71.089 I2.21 J-1.251 E.05441
G3 X102.633 Y69.509 I2.163 J.416 E.06684
G1 X102.985 Y69.355 E.01235
G1 X101.724 Y72.666 E.11391
M204 S250
G1 X101.848 Y73.443 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1200
M204 S5000
G3 X103.573 Y68.912 I1.713 J-1.941 E.18689
G1 X101.869 Y73.387 E.14262
; WIPE_START
G1 F6364.704
M204 S6000
G1 X101.589 Y73.18 E-.13234
G1 X101.362 Y72.869 E-.14642
G1 X101.175 Y72.507 E-.15491
G1 X101.057 Y72.162 E-.13853
G1 X100.987 Y71.783 E-.14646
G1 X100.983 Y71.674 E-.04135
; WIPE_END
M73 P97 R0
G1 E-.04 F1800
M204 S10000
G1 X101.646 Y72.052 Z5.6 F42000
G1 Z5.2
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.422932
G1 F1200
M204 S6000
G1 X101.766 Y71.428 E.01907
; LINE_WIDTH: 0.463846
G3 X101.807 Y71.254 I3.551 J.728 E.00596
; LINE_WIDTH: 0.518497
G3 X102.047 Y70.597 I3.453 J.893 E.0263
; LINE_WIDTH: 0.485408
G3 X102.129 Y70.441 I2.168 J1.037 E.00616
; LINE_WIDTH: 0.450212
G1 X102.174 Y70.359 E.003
; LINE_WIDTH: 0.422098
G1 X102.498 Y69.816 E.01896
; CHANGE_LAYER
; Z_HEIGHT: 5.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F6329.485
G1 X102.174 Y70.359 E-.76
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 27/27
; update layer progress
M73 L27
M991 S0 P26 ;notify layer change
; OBJECT_ID: 15
M204 S10000
G17
G3 Z5.6 I-1.142 J.421 P1  F42000
G1 X103.549 Y74.09 Z5.6
G1 Z5.4
G1 E.8 F1800
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1200
M204 S5000
G1 X105.274 Y69.559 E.14443
G1 X105.356 Y69.634 E.00331
G3 X103.609 Y74.09 I-1.799 J1.865 E.18171
; WIPE_START
G1 F6364.704
M204 S6000
G1 X104.299 Y72.213 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G17
G3 Z5.8 I1.217 J0 P1  F42000
;===================== date: 20250206 =====================

; don't support timelapse gcode in spiral_mode and by object sequence for I3 structure printer
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
G92 E0
G1 Z5.8
G1 X0 Y90.0001 F18000 ; move to safe pos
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
            G0 Z5.8 F4000
            G39.3 S1
            G0 Z5.8 F4000
            G392 S0
          
        M623
    
    M623
M623
; SKIPPABLE_END




G1 X105.873 Y70.944 F42000
G1 Z5.4
G1 E.8 F1800
; FEATURE: Top surface
G1 F1200
M204 S2000
G1 X105.218 Y70.289 E.02757
G1 X105.071 Y70.675
G1 X105.937 Y71.541 E.03648
G1 X105.882 Y72.02
G1 X104.924 Y71.061 E.04036
G1 X104.777 Y71.448
G1 X105.755 Y72.425 E.04118
G1 X105.57 Y72.774
G1 X104.63 Y71.834 E.03959
G1 X104.483 Y72.22
G1 X105.34 Y73.077 E.03611
G1 X105.068 Y73.338
G1 X104.336 Y72.606 E.03084
G1 X104.189 Y72.992
G1 X104.753 Y73.556 E.02375
G1 X104.39 Y73.727
G1 X104.042 Y73.379 E.01467
; WIPE_START
G1 F6364.704
M204 S6000
G1 X104.39 Y73.727 E-.18721
G1 X104.753 Y73.556 E-.15226
G1 X104.189 Y72.992 E-.30297
G1 X104.299 Y72.703 E-.11756
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X105.71 Y70.487 Z5.8 F42000
G1 Z5.4
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.1118
G1 F1200
M204 S6000
G1 X105.62 Y70.358 E.00085
; LINE_WIDTH: 0.152481
G1 X105.514 Y70.229 E.00145
; LINE_WIDTH: 0.191649
G2 X105.376 Y70.071 I-.45 J.255 E.00248
; LINE_WIDTH: 0.200467
G1 X105.307 Y70.128 E.00112
; LINE_WIDTH: 0.162393
G1 X105.238 Y70.185 E.00085
; WIPE_START
G1 F15000
G1 X105.307 Y70.128 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X105.882 Y72.042 Z5.8 F42000
G1 Z5.4
G1 E.8 F1800
; LINE_WIDTH: 0.0893783
G1 F1200
M204 S6000
G1 X105.8 Y72.203 E.00067
; WIPE_START
G1 F15000
G1 X105.882 Y72.042 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X101.848 Y73.443 Z5.8 F42000
G1 Z5.4
G1 E.8 F1800
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1200
M204 S5000
G3 X103.573 Y68.911 I1.714 J-1.942 E.18691
G1 X101.869 Y73.387 E.14264
; WIPE_START
G1 F6364.704
M204 S6000
G1 X101.676 Y73.276 E-.0847
G1 X101.508 Y73.08 E-.09795
G1 X101.296 Y72.758 E-.1467
G1 X101.135 Y72.407 E-.14676
G1 X101.027 Y72.036 E-.14674
G1 X100.979 Y71.678 E-.13715
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X103.045 Y69.716 Z5.8 F42000
G1 Z5.4
G1 E.8 F1800
; FEATURE: Top surface
G1 F1200
M204 S2000
G1 X102.639 Y69.31 E.0171
G1 X102.288 Y69.492
G1 X102.898 Y70.102 E.02571
G1 X102.751 Y70.488
G1 X101.982 Y69.719 E.03238
G1 X101.722 Y69.992
G1 X102.604 Y70.874 E.03716
G1 X102.457 Y71.261
G1 X101.503 Y70.306 E.0402
G1 X101.333 Y70.67
G1 X102.31 Y71.647 E.04114
G1 X102.163 Y72.033
G1 X101.221 Y71.091 E.03967
G1 X101.184 Y71.588
G1 X102.016 Y72.419 E.03503
G1 X101.869 Y72.805
G1 X101.302 Y72.238 E.02388
M204 S10000
G1 X101.869 Y72.854 F42000
; FEATURE: Gap infill
; LINE_WIDTH: 0.144425
G1 F1200
M204 S6000
G1 X101.756 Y72.992 E.00143
G3 X101.689 Y72.945 I.038 J-.125 E.00067
; LINE_WIDTH: 0.102464
G1 X101.586 Y72.818 E.00077
; close powerlost recovery
M1003 S0
; WIPE_START
G1 F15000
G1 X101.689 Y72.945 E-.76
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
G1 Z5.9 F900 ; lower z a little
G1 X0 Y90.0001 F18000 ; move to safe pos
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

    G1 Z105.4 F600
    G1 Z103.4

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

