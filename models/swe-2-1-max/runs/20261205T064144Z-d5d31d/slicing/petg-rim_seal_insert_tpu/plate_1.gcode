; HEADER_BLOCK_START
; BambuStudio 02.05.00.66
; model printing time: 5m 29s; total estimated time: 12m 45s
; total layer number: 7
; total filament length [mm] : 487.68
; total filament volume [cm^3] : 1173.00
; total filament weight [g] : 1.49
; filament_density: 1.27
; filament_diameter: 1.75
; max_z_height: 1.40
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
M73 P0 R12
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
M73 P11 R11
    G1 E50 F200
    M400
    M1002 set_filament_type:PETG
    M104 S270
    G92 E0
    G1 E50 F199.559
    M400
    M106 P1 S178
    G92 E0
M73 P13 R10
    G1 E5 F199.559
    M109 S235 ; drop nozzle temp, make filament shink a bit
    M104 S215
    G92 E0
M73 P15 R10
    G1 E-0.5 F300

M73 P16 R10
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
M73 P50 R6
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
M73 P51 R6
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
    G29 A1 X44.85 Y44.85 I90.3 J90.3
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
    
M73 P52 R6
    G1 X-13.5 F3000
    M400
    M984 A0.1 E1 S1 F3.33333 H0.4
    M106 P1 S178
    M400 S7
    G1 X0 F18000
M73 P53 R5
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
; layer num/total_layer_count: 1/7
; update layer progress
M73 L1
M991 S0 P0 ;notify layer change
M106 S0
; OBJECT_ID: 15
G1 X83.217 Y129.409 F42000
M204 S6000
G1 Z.4
G1 Z.2
M73 P54 R5
G1 E.8 F1800
; FEATURE: Outer wall
; LINE_WIDTH: 0.5
G1 F2766
M204 S500
G1 X82.197 Y129.23 E.0374
G3 X89.476 Y50.003 I7.8 J-39.231 E4.23481
G1 X89.98 Y50 E.01819
M73 P55 R5
G3 X84.088 Y129.559 I.017 J39.999 E4.75184
G1 X83.276 Y129.419 E.02973
; WIPE_START
G1 F3000
M73 P56 R5
G1 X82.197 Y129.23 E-.41637
G1 X81.312 Y129.043 E-.34363
; WIPE_END
G1 E-.04 F1800
M204 S6000
G1 X75.14 Y124.554 Z.6 F42000
G1 X55.232 Y110.073 Z.6
G1 Z.2
G1 E.8 F1800
G1 F2766
M204 S500
G3 X89.65 Y49.852 I34.769 J-20.075 E3.02338
G1 X90.526 Y49.853 E.03163
G3 X55.262 Y110.125 I-.525 J40.145 E6.05089
; WIPE_START
G1 F3000
G1 X54.306 Y108.384 E-.75513
G1 X54.3 Y108.372 E-.00487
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




; CHANGE_LAYER
; Z_HEIGHT: 0.4
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 2/7
; update layer progress
M73 L2
M991 S0 P1 ;notify layer change
; open powerlost recovery
M1003 S1
; OBJECT_ID: 15
M204 S10000
G1 X83.231 Y129.371 F42000
G1 Z.4
G1 E.8 F1800
; LINE_WIDTH: 0.42
G1 F2763
M204 S5000
G1 X82.204 Y129.191 E.03105
G3 X89.477 Y50.043 I7.796 J-39.192 E3.49004
G1 X90.348 Y50.042 E.02594
M73 P57 R5
G3 X84.094 Y129.52 I-.348 J39.958 E3.90551
G1 X83.29 Y129.381 E.02429
; WIPE_START
G1 F6364.704
M204 S6000
G1 X82.204 Y129.191 E-.41896
G1 X81.328 Y128.999 E-.34104
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X84.161 Y121.913 Z.8 F42000
G1 X110.698 Y55.553 Z.8
G1 Z.4
G1 E.8 F1800
G1 F2763
M204 S5000
G1 X111.148 Y55.824 E.01567
G3 X89.649 Y49.812 I-21.148 J34.173 E6.84736
G1 X90.527 Y49.813 E.02614
G3 X110.247 Y55.283 I-.526 J40.183 E.61635
M73 P58 R5
G1 X110.646 Y55.522 E.01388
; WIPE_START
G1 F6364.704
M204 S6000
G1 X111.148 Y55.824 E-.22265
G1 X112.333 Y56.597 E-.53735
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




; CHANGE_LAYER
; Z_HEIGHT: 0.6
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 3/7
; update layer progress
M73 L3
M991 S0 P2 ;notify layer change
; OBJECT_ID: 15
G1 X83.239 Y129.382 F42000
G1 Z.6
G1 E.8 F1800
G1 F2763
M204 S5000
G1 X82.376 Y129.225 E.02614
G3 X89.477 Y50.043 I7.624 J-39.225 E3.49524
G1 X90.348 Y50.042 E.02594
M73 P59 R5
G3 X83.405 Y129.411 I-.348 J39.958 E3.92628
G1 X83.298 Y129.392 E.00324
; WIPE_START
G1 F6364.704
M204 S6000
G1 X82.376 Y129.225 E-.35622
G1 X81.338 Y128.998 E-.40378
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X84.171 Y121.911 Z1 F42000
G1 X110.698 Y55.553 Z1
G1 Z.6
G1 E.8 F1800
G1 F2763
M204 S5000
G1 X111.149 Y55.823 E.01567
M73 P60 R5
G3 X90.016 Y49.81 I-21.146 J34.175 E6.85851
G1 X90.526 Y49.813 E.0152
G3 X110.247 Y55.281 I-.523 J40.185 E.61637
G1 X110.646 Y55.522 E.01388
; WIPE_START
G1 F6364.704
M204 S6000
G1 X111.149 Y55.823 E-.22273
G1 X112.333 Y56.597 E-.53727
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




; CHANGE_LAYER
; Z_HEIGHT: 0.8
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 4/7
; update layer progress
M73 L4
M991 S0 P3 ;notify layer change
M106 S102
; OBJECT_ID: 15
G1 X83.339 Y129.791 F42000
G1 Z.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
M106 S229.5
G1 F2520
M204 S6000
G1 X82.299 Y129.61 E.03393
M106 S102
M106 S229.5
G1 F2640
G1 X81.439 Y129.434 E.02824
M106 S102
M106 S229.5
M73 P60 R4
G1 F2520
G3 X79.385 Y128.931 I11.765 J-52.526 E.06802
M106 S102
M106 S229.5
G1 F2640
G1 X78.511 Y128.682 E.02921
M106 S102
M106 S229.5
G1 F2520
G3 X72.945 Y126.571 I12.337 J-40.918 E.19156
M106 S102
M106 S229.5
G1 F2640
M73 P61 R4
G1 X72.126 Y126.178 E.02923
M106 S102
M106 S229.5
G1 F2520
G3 X69.823 Y124.945 I18.67 J-37.668 E.08401
M106 S102
M106 S229.5
G1 F2640
G1 X69.067 Y124.498 E.02823
M106 S102
M106 S229.5
G1 F2520
G3 X66.854 Y123.054 I21.884 J-35.956 E.08499
M106 S102
M106 S229.5
G1 F2640
G1 X66.14 Y122.542 E.02825
M106 S102
M106 S229.5
G1 F2520
G3 X62.998 Y119.986 I25.117 J-34.088 E.1303
M106 S102
M106 S229.5
G1 F2640
G1 X62.33 Y119.371 E.0292
M106 S102
M106 S229.5
G1 F2520
G3 X60.13 Y117.13 I31.314 J-32.95 E.10101
M106 S102
M106 S229.5
G1 F2640
G1 X59.547 Y116.475 E.02821
M106 S102
M106 S229.5
G1 F2520
G3 X58.862 Y115.666 I30.52 J-26.532 E.03407
M106 S102
M106 S229.5
M73 P62 R4
G1 F2640
G1 X58.312 Y114.983 E.02821
M106 S102
M106 S229.5
G1 F2520
G3 X57.354 Y113.717 I35.777 J-28.077 E.05105
M106 S102
M106 S229.5
G1 F2640
G1 X56.845 Y113.001 E.02824
M106 S102
M106 S229.5
G1 F2520
G3 X54.707 Y109.562 I34.846 J-24.053 E.13028
M106 S102
M106 S229.5
G1 F2640
G1 X54.29 Y108.79 E.02822
M106 S102
M106 S229.5
G1 F2520
G3 X53.578 Y107.371 I40.291 J-21.086 E.05106
M106 S102
M106 S229.5
G1 F2640
G1 X53.209 Y106.575 E.02821
M106 S102
M106 S229.5
G1 F2520
G3 X52.586 Y105.115 I41.432 J-18.556 E.05104
M106 S102
M106 S229.5
G1 F2640
G1 X52.266 Y104.298 E.02822
M106 S102
M106 S229.5
G1 F2520
G3 X51.463 Y101.965 I56.195 J-20.654 E.07935
M106 S102
M106 S229.5
G1 F2640
G1 X51.211 Y101.124 E.02822
M106 S102
M106 S229.5
G1 F2520
G3 X50.261 Y97.006 I41.418 J-11.731 E.13595
M106 S102
M106 S229.5
G1 F2640
G1 X50.113 Y96.109 E.02922
M106 S102
M106 S229.5
G1 F2520
G3 X49.703 Y92.112 I40.588 J-6.182 E.12926
M106 S102
M106 S229.5
G1 F2640
G1 X49.667 Y91.233 E.02828
M106 S102
M106 S229.5
G1 F2520
G3 X49.649 Y89.647 I45.412 J-1.288 E.05101
M106 S102
M106 S229.5
G1 F2640
G1 X49.667 Y88.769 E.02823
M106 S102
M106 S229.5
G1 F2520
G3 X49.787 Y86.657 I53.837 J1.997 E.06802
M106 S102
M106 S229.5
G1 F2640
G1 X49.869 Y85.783 E.02823
M106 S102
M106 S229.5
G1 F2520
G3 X50.494 Y81.781 I40.839 J4.327 E.1303
M106 S102
M106 S229.5
G1 F2640
G1 X50.682 Y80.924 E.02822
M106 S102
M106 S229.5
G1 F2520
G3 X51.211 Y78.876 I52.353 J12.447 E.06802
M106 S102
M106 S229.5
G1 F2640
G1 X51.463 Y78.035 E.02824
M106 S102
M106 S229.5
G1 F2520
G3 X51.963 Y76.529 I43.315 J13.552 E.05103
M106 S102
M106 S229.5
G1 F2640
G1 X52.276 Y75.676 E.02922
M106 S102
M106 S229.5
G1 F2520
G3 X53.655 Y72.468 I44.889 J17.405 E.11231
M106 S102
M106 S229.5
G1 F2640
G1 X54.045 Y71.682 E.02822
M106 S102
M106 S229.5
G1 F2520
G3 X55.055 Y69.823 I47.816 J24.758 E.06803
M106 S102
M106 S229.5
G1 F2640
G1 X55.502 Y69.068 E.02822
M106 S102
M106 S229.5
G1 F2520
G3 X56.928 Y66.879 I35.915 J21.857 E.08401
M106 S102
M106 S229.5
G1 F2640
G1 X57.457 Y66.141 E.02922
M106 S102
M106 S229.5
G1 F2520
G3 X58.095 Y65.295 I32.784 J24.04 E.03406
M106 S102
M106 S229.5
G1 F2640
G1 X58.659 Y64.582 E.02923
M106 S102
M106 S229.5
G1 F2520
G3 X60.369 Y62.608 I32.619 J26.523 E.08401
M106 S102
M106 S229.5
G1 F2640
G1 X60.972 Y61.97 E.02822
M106 S102
M106 S229.5
G1 F2520
G3 X65.158 Y58.201 I29.97 J29.076 E.18126
M106 S102
M106 S229.5
G1 F2640
G1 X65.856 Y57.668 E.02826
M106 S102
M106 S229.5
G1 F2520
G3 X67.876 Y56.253 I29.199 J39.553 E.0793
M106 S102
M106 S229.5
G1 F2640
G1 X68.615 Y55.78 E.02822
M106 S102
M106 S229.5
G1 F2520
G3 X70.438 Y54.707 I28.242 J45.862 E.06803
M106 S102
M106 S229.5
G1 F2640
G1 X71.21 Y54.29 E.02821
M106 S102
M106 S229.5
G1 F2520
G3 X73.108 Y53.354 I24.711 J47.718 E.06805
M106 S102
M106 S229.5
G1 F2640
G1 X73.908 Y52.995 E.02819
M106 S102
M106 S229.5
G1 F2520
G3 X79.557 Y51.023 I16.875 J39.247 E.19257
M106 S102
M106 S229.5
G1 F2640
G1 X80.408 Y50.805 E.02824
M106 S102
M106 S229.5
G1 F2520
G3 X89.473 Y49.651 I9.661 J39.74 E.29447
M106 S102
M106 S229.5
G1 F2640
G1 X90.35 Y49.649 E.02821
M106 S102
M106 S229.5
G1 F2520
G3 X92.465 Y49.723 I-.82 J53.8 E.06805
M106 S102
M106 S229.5
G1 F2640
G1 X93.34 Y49.786 E.02821
M106 S102
M106 S229.5
G1 F2520
G3 X94.394 Y49.888 I-3.35 J40.314 E.03406
M106 S102
M106 S229.5
G1 F2640
G1 X95.265 Y49.993 E.02821
M106 S102
M106 S229.5
G1 F2520
G3 X100.615 Y51.069 I-5.499 J41.169 E.17561
M106 S102
M106 S229.5
G1 F2640
G1 X101.489 Y51.318 E.02921
M106 S102
M106 S229.5
G1 F2520
G3 X103.471 Y51.963 I-15.783 J51.883 E.06702
M106 S102
M106 S229.5
G1 F2640
G1 X104.324 Y52.276 E.02922
M106 S102
M106 S229.5
G1 F2520
G3 X106.735 Y53.282 I-14.973 J39.28 E.08402
M106 S102
M106 S229.5
G1 F2640
G1 X107.53 Y53.654 E.02822
M106 S102
M106 S229.5
G1 F2520
G3 X108.945 Y54.372 I-19.826 J40.879 E.05104
M106 S102
M106 S229.5
G1 F2640
G1 X109.716 Y54.792 E.02821
M106 S102
M106 S229.5
G1 F2520
G3 X111.085 Y55.595 I-22.325 J39.66 E.05106
M106 S102
M106 S229.5
G1 F2640
G1 X111.828 Y56.062 E.02821
M106 S102
M106 S229.5
G1 F2520
G3 X112.711 Y56.646 I-21.866 J33.996 E.03405
M106 S102
M106 S229.5
G1 F2640
G1 X113.431 Y57.148 E.02821
M106 S102
M106 S229.5
G1 F2520
G3 X114.705 Y58.095 I-26.487 J36.964 E.05104
M106 S102
M106 S229.5
G1 F2640
G1 X115.393 Y58.64 E.02823
M106 S102
M106 S229.5
G1 F2520
G3 X121.799 Y65.158 I-25.659 J31.621 E.29449
M106 S102
M106 S229.5
G1 F2640
G1 X122.331 Y65.855 E.02821
M106 S102
M106 S229.5
G1 F2520
G3 X122.954 Y66.712 I-32.375 J24.176 E.03408
M106 S102
M106 S229.5
G1 F2640
G1 X123.452 Y67.434 E.0282
M106 S102
M106 S229.5
G1 F2520
G3 X126.422 Y72.629 I-34.584 J23.213 E.19259
M106 S102
M106 S229.5
G1 F2640
G1 X126.791 Y73.425 E.02821
M106 S102
M106 S229.5
G1 F2520
G3 X127.213 Y74.397 I-36.903 J16.623 E.03406
M106 S102
M106 S229.5
G1 F2640
G1 X127.544 Y75.21 E.02823
M106 S102
M106 S229.5
G1 F2520
G3 X128.267 Y77.197 I-50.29 J19.43 E.068
M106 S102
M106 S229.5
G1 F2640
G1 X128.537 Y78.033 E.02825
M106 S102
M106 S229.5
G1 F2520
G3 X128.838 Y79.048 I-38.766 J12.034 E.03405
M106 S102
M106 S229.5
G1 F2640
G1 X129.066 Y79.895 E.02821
M106 S102
M106 S229.5
G1 F2520
G3 X129.644 Y82.475 I-40.738 J10.479 E.08502
M106 S102
M106 S229.5
G1 F2640
G1 X129.799 Y83.339 E.02823
M106 S102
M106 S229.5
G1 F2520
G3 X130.266 Y87.362 I-41.778 J6.891 E.13028
M106 S102
M106 S229.5
G1 F2640
G1 X130.314 Y88.238 E.02823
M106 S102
M106 S229.5
G1 F2520
G3 X130.314 Y91.761 I-47.955 J1.762 E.11332
M106 S102
M106 S229.5
G1 F2640
G1 X130.266 Y92.638 E.02823
M106 S102
M106 S229.5
G1 F2520
G3 X130.007 Y95.269 I-41.968 J-2.806 E.08501
M106 S102
M106 S229.5
G1 F2640
G1 X129.883 Y96.137 E.02822
M106 S102
M106 S229.5
G1 F2520
G3 X129.506 Y98.219 I-53.189 J-8.544 E.06802
M106 S102
M106 S229.5
G1 F2640
G1 X129.318 Y99.076 E.02822
M106 S102
M106 S229.5
G1 F2520
G3 X128.789 Y101.124 I-52.348 J-12.445 E.06802
M106 S102
M106 S229.5
G1 F2640
G1 X128.537 Y101.965 E.02824
M106 S102
M106 S229.5
G1 F2520
G3 X128.037 Y103.471 I-43.363 J-13.568 E.05103
M106 S102
M106 S229.5
G1 F2640
G1 X127.724 Y104.324 E.02922
M106 S102
M106 S229.5
G1 F2520
G3 X126.571 Y107.054 I-41.28 J-15.825 E.09532
M106 S102
M106 S229.5
G1 F2640
G1 X126.178 Y107.874 E.02923
M106 S102
M106 S229.5
G1 F2520
G3 X124.945 Y110.177 I-37.661 J-18.666 E.08401
M106 S102
M106 S229.5
G1 F2640
G1 X124.498 Y110.932 E.02823
M106 S102
M106 S229.5
G1 F2520
G3 X122.542 Y113.861 I-37.87 J-23.185 E.11328
M106 S102
M106 S229.5
G1 F2640
G1 X122.014 Y114.564 E.02825
M106 S102
M106 S229.5
G1 F2520
G3 X120.337 Y116.607 I-33.329 J-25.642 E.08502
M106 S102
M106 S229.5
G1 F2640
G1 X119.752 Y117.26 E.02821
M106 S102
M106 S229.5
G1 F2520
G3 X117.903 Y119.15 I-30.963 J-28.446 E.08502
M106 S102
M106 S229.5
G1 F2640
G1 X117.263 Y119.75 E.02822
M106 S102
M106 S229.5
G1 F2520
G3 X115.666 Y121.138 I-36.109 J-39.926 E.06803
M106 S102
M106 S229.5
G1 F2640
G1 X114.983 Y121.688 E.02821
M106 S102
M106 S229.5
G1 F2520
G3 X113.717 Y122.646 I-28.095 J-35.8 E.05105
M106 S102
M106 S229.5
G1 F2640
G1 X113.002 Y123.154 E.02821
M106 S102
M106 S229.5
G1 F2520
G3 X109.562 Y125.293 I-24.052 J-34.843 E.1303
M106 S102
M106 S229.5
G1 F2640
G1 X108.79 Y125.711 E.02823
M106 S102
M106 S229.5
G1 F2520
G3 X107.371 Y126.422 I-21.078 J-40.276 E.05104
M106 S102
M106 S229.5
G1 F2640
G1 X106.575 Y126.791 E.02821
M106 S102
M106 S229.5
G1 F2520
G3 X105.603 Y127.213 I-16.585 J-36.814 E.03407
M106 S102
M106 S229.5
G1 F2640
G1 X104.79 Y127.544 E.02823
M106 S102
M106 S229.5
G1 F2520
G3 X102.301 Y128.432 I-15.369 J-39.167 E.085
M106 S102
M106 S229.5
G1 F2640
G1 X101.461 Y128.69 E.02824
M106 S102
M106 S229.5
G1 F2520
G3 X99.419 Y129.237 I-14.93 J-51.635 E.06801
M106 S102
M106 S229.5
G1 F2640
G1 X98.563 Y129.433 E.02821
M106 S102
M106 S229.5
G1 F2520
G3 X92.638 Y130.266 I-8.745 J-40.726 E.19258
M106 S102
M106 S229.5
G1 F2640
G1 X91.762 Y130.314 E.02822
M106 S102
M106 S229.5
G1 F2520
G3 X90.175 Y130.352 I-1.882 J-45.304 E.05104
M106 S102
M106 S229.5
G1 F2640
G1 X89.297 Y130.346 E.02824
M106 S102
M106 S229.5
G1 F2520
G3 X88.238 Y130.314 I.704 J-40.355 E.03405
M106 S102
M106 S229.5
G1 F2640
G1 X87.362 Y130.266 E.02823
M106 S102
M106 S229.5
G1 F2520
G3 X84.731 Y130.007 I2.806 J-41.967 E.08501
M106 S102
M106 S229.5
G1 F2640
G1 X83.863 Y129.883 E.02822
M106 S102
M106 S229.5
G1 F2520
G1 X83.398 Y129.802 E.01517
M106 S102
M204 S250
G1 X83.249 Y129.384 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6364.704
M204 S5000
G1 X82.375 Y129.225 E.02645
G3 X89.477 Y50.043 I7.625 J-39.225 E3.49522
G1 X90.348 Y50.042 E.02594
G3 X83.405 Y129.411 I-.348 J39.958 E3.92628
G1 X83.308 Y129.394 E.00293
; WIPE_START
M204 S6000
G1 X82.375 Y129.225 E-.36026
G1 X81.348 Y129 E-.39974
; WIPE_END
G1 E-.04 F1800
M204 S10000
G17
G3 Z1.2 I-1.185 J.278 P1  F42000
G1 X82.497 Y133.91 Z1.2
G1 Z.8
G1 E.8 F1800
; FEATURE: Overhang wall
; LINE_WIDTH: 0.45
M106 S229.5
G1 F600
M204 S5000
G1 X82.265 Y133.869 E.00758
G3 X90.162 Y45.452 I7.743 J-43.869 E4.25495
G1 X90.583 Y45.456 E.01353
G3 X83.224 Y134.027 I-.575 J44.544 E4.70084
G1 X82.557 Y133.919 E.02173
M106 S102
M204 S250
G1 X82.434 Y134.296 F42000
M106 S229.5
G1 F600
M204 S5000
G1 X82.197 Y134.255 E.00772
G3 X90.163 Y45.06 I7.81 J-44.256 E4.29245
G1 X90.589 Y45.064 E.01369
G3 X83.164 Y134.415 I-.581 J44.936 E4.74212
G1 X82.493 Y134.306 E.02187
M106 S102
; WIPE_START
M204 S6000
G1 X82.197 Y134.255 E-.11401
G1 X81.04 Y134.038 E-.44734
G1 X80.529 Y133.927 E-.19865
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




G1 X126.976 Y114.547 F42000
G1 Z.8
G1 E.8 F1800
; FEATURE: Bridge
; LINE_WIDTH: 0.42072
M106 S229.5
G1 F3000
M204 S6000
M73 P63 R4
G1 X123.823 Y118.476 E.15036
G3 X120.515 Y121.993 I-34.95 J-29.552 E.14415
G1 X127.836 Y112.871 E.34906
G2 X129.008 Y110.808 I-39.764 J-23.945 E.07084
G1 X118.753 Y123.585 E.48896
G3 X117.333 Y124.751 I-33.111 J-38.89 E.05482
G1 X129.842 Y109.165 E.5964
G2 X130.494 Y107.75 I-29.098 J-14.252 E.0465
G1 X116.095 Y125.69 E.68652
G3 X114.971 Y126.486 I-17.161 J-23.025 E.0411
G1 X131.023 Y106.487 E.76531
M73 P64 R4
G2 X131.47 Y105.327 I-21.927 J-9.112 E.03712
G1 X113.932 Y127.178 E.83616
M73 P66 R4
G3 X112.959 Y127.786 I-337.272 J-537.996 E.03425
G1 X131.854 Y104.245 E.90087
G2 X132.184 Y103.23 I-14.35 J-5.226 E.03184
G1 X112.039 Y128.329 E.96047
G1 X111.159 Y128.822 E.0301
M73 P68 R4
G1 X132.747 Y101.924 E1.02931
M106 S102
; WIPE_START
G1 X131.496 Y103.484 E-.76
; WIPE_END
M73 P70 R3
G1 E-.04 F1800
M204 S10000
G17
G3 Z1.2 I.628 J-1.043 P1  F42000
G1 X58.005 Y59.243 Z1.2
G1 Z.8
G1 E.8 F1800
M106 S229.5
G1 F3000
M204 S6000
G1 X54.914 Y63.095 E.1474
G2 X52.172 Y67.115 I36.409 J27.78 E.14529
G1 X59.471 Y58.02 E.34803
G3 X61.235 Y56.427 I29.338 J30.693 E.07094
G1 X50.997 Y69.182 E.48811
G2 X50.167 Y70.82 I38.102 J20.342 E.05481
G1 X62.665 Y55.248 E.5959
G3 X63.895 Y54.319 I19.985 J25.178 E.04602
G1 X49.513 Y72.238 E.68573
G2 X48.976 Y73.511 I63.836 J27.691 E.04123
G1 X65.019 Y53.522 E.76492
G3 X66.062 Y52.826 I15.038 J21.404 E.03743
G1 X48.532 Y74.667 E.8358
G2 X48.148 Y75.75 I20.464 J7.876 E.03429
G1 X67.033 Y52.221 E.90039
G3 X67.957 Y51.673 I10.904 J17.347 E.03205
G1 X47.813 Y76.771 E.96041
G2 X47.524 Y77.735 I19.951 J6.514 E.03004
G1 X68.836 Y51.18 E1.01616
G3 X69.681 Y50.732 I9.771 J17.368 E.02855
G1 X61.302 Y61.171 E.39949
M73 P71 R3
G3 X63.246 Y59.353 I29.887 J30.001 E.07945
G1 X70.492 Y50.325 E.34545
G3 X71.278 Y49.949 I7.584 J14.836 E.02603
G1 X64.702 Y58.142 E.31355
G3 X65.953 Y57.188 I19.273 J23.951 E.04696
G1 X72.045 Y49.597 E.29047
G3 X72.789 Y49.274 I7.112 J15.336 E.02422
G1 X67.07 Y56.399 E.27268
G1 X68.098 Y55.722 E.03674
G1 X73.51 Y48.978 E.25806
G3 X74.218 Y48.701 I6.144 J14.611 E.02268
G1 X69.07 Y55.115 E.24544
G3 X69.98 Y54.585 I10.561 J17.086 E.03142
G1 X74.909 Y48.443 E.23503
G1 X75.586 Y48.203 E.02143
G1 X70.835 Y54.123 E.22653
G1 X71.67 Y53.686 E.02813
G1 X76.248 Y47.982 E.21825
G3 X76.903 Y47.77 I4.839 J13.802 E.02055
G1 X72.467 Y53.296 E.21147
G1 X73.239 Y52.938 E.02538
G1 X77.54 Y47.58 E.20506
G3 X78.167 Y47.402 I4.023 J12.975 E.01946
G1 X73.996 Y52.599 E.19888
G1 X74.72 Y52.301 E.02336
G1 X78.787 Y47.233 E.19394
G3 X79.394 Y47.08 I3.213 J11.503 E.01867
G1 X75.435 Y52.013 E.18878
G3 X76.128 Y51.754 I4.856 J11.899 E.02209
G1 X79.997 Y46.933 E.18448
G3 X80.586 Y46.802 I3.01 J12.171 E.01802
G1 X76.797 Y51.523 E.18067
G3 X77.465 Y51.294 I4.083 J10.835 E.02107
G1 X81.17 Y46.678 E.17665
M73 P72 R3
G1 X81.744 Y46.567 E.01745
G1 X78.11 Y51.094 E.17325
G3 X78.746 Y50.905 I3.925 J12.05 E.0198
G1 X82.314 Y46.46 E.17009
G1 X82.874 Y46.365 E.01697
G1 X79.372 Y50.728 E.16697
G3 X79.978 Y50.578 I2.33 J8.069 E.01862
G1 X83.427 Y46.28 E.16447
G1 X83.976 Y46.2 E.01653
G1 X80.579 Y50.432 E.16193
G1 X81.181 Y50.286 E.01847
G1 X84.517 Y46.129 E.15909
G1 X85.054 Y46.064 E.01612
G1 X81.764 Y50.163 E.15685
G1 X82.339 Y50.05 E.0175
G1 X85.582 Y46.01 E.15459
G1 X86.107 Y45.96 E.01574
G1 X82.914 Y49.937 E.15219
G3 X83.47 Y49.848 I1.475 J7.449 E.0168
G1 X86.625 Y45.917 E.15042
G1 X87.138 Y45.881 E.01535
G1 X84.025 Y49.76 E.14843
G3 X84.573 Y49.681 I1.575 J8.94 E.01653
G1 X87.648 Y45.849 E.14661
G1 X88.151 Y45.826 E.01503
G1 X85.113 Y49.612 E.14487
G3 X85.646 Y49.551 I1.438 J10.183 E.01603
G1 X88.65 Y45.808 E.14322
G1 X89.143 Y45.797 E.01472
G1 X86.173 Y49.498 E.1416
G3 X86.694 Y49.453 I.998 J8.497 E.0156
G1 X89.636 Y45.787 E.14027
G1 X90.12 Y45.788 E.01443
G1 X87.207 Y49.417 E.13886
G1 X87.721 Y49.381 E.01535
G1 X90.603 Y45.79 E.13742
G1 X91.077 Y45.802 E.01416
G1 X88.223 Y49.359 E.1361
G1 X88.72 Y49.343 E.01486
G1 X91.552 Y45.815 E.135
G3 X92.021 Y45.834 I-.165 J9.809 E.01401
G1 X89.218 Y49.326 E.13365
G3 X89.707 Y49.321 I.309 J5.596 E.0146
G1 X92.486 Y45.857 E.13254
G3 X92.948 Y45.886 I-.375 J9.588 E.01379
G1 X90.187 Y49.326 E.13162
G1 X90.667 Y49.331 E.01433
G1 X93.405 Y45.92 E.13052
G1 X93.862 Y45.954 E.01368
G1 X91.147 Y49.336 E.12942
G3 X91.62 Y49.351 I.082 J4.93 E.01412
G1 X94.31 Y46 E.12826
G1 X94.758 Y46.045 E.01344
G1 X92.082 Y49.378 E.12757
G1 X92.545 Y49.406 E.01383
G1 X95.202 Y46.095 E.1267
G1 X95.642 Y46.151 E.01322
G1 X93.008 Y49.433 E.12561
G3 X93.466 Y49.465 I-.102 J4.794 E.01373
G1 X96.082 Y46.207 E.12468
G3 X96.515 Y46.27 I-1.11 J9.022 E.01307
G1 X93.912 Y49.513 E.12407
G1 X94.359 Y49.56 E.01339
G1 X96.947 Y46.336 E.12339
G3 X97.374 Y46.407 I-1.271 J8.919 E.01293
G1 X94.805 Y49.608 E.12249
G1 X95.251 Y49.656 E.01339
G1 X97.798 Y46.482 E.12146
G1 X98.222 Y46.557 E.01286
G1 X95.686 Y49.717 E.12093
G1 X96.12 Y49.78 E.01309
G1 X98.639 Y46.641 E.12012
G1 X99.056 Y46.726 E.01268
G1 X96.55 Y49.848 E.11948
G1 X96.974 Y49.923 E.01286
G1 X99.471 Y46.813 E.11902
G1 X99.879 Y46.907 E.01252
G1 X97.399 Y49.998 E.11827
G3 X97.821 Y50.075 I-.714 J5.118 E.01282
G1 X100.288 Y47.001 E.11761
G3 X100.693 Y47.1 I-1.847 J8.506 E.01245
G1 X98.233 Y50.165 E.11731
G1 X98.645 Y50.256 E.01259
G1 X101.095 Y47.203 E.11683
G3 X101.496 Y47.307 I-1.966 J8.391 E.01236
G1 X99.057 Y50.346 E.1163
G1 X99.469 Y50.436 E.01258
G1 X101.891 Y47.418 E.11549
G1 X102.286 Y47.53 E.01225
G1 X99.874 Y50.536 E.11503
G1 X100.272 Y50.643 E.0123
G1 X102.679 Y47.644 E.11478
G1 X103.067 Y47.764 E.01212
G1 X100.67 Y50.751 E.11429
G1 X101.067 Y50.859 E.0123
G1 X103.455 Y47.885 E.11381
G3 X103.839 Y48.009 I-2.399 J8.098 E.01207
G1 X101.465 Y50.966 E.11318
G3 X101.855 Y51.085 I-1.161 J4.523 E.01215
G1 X104.221 Y48.137 E.11279
G3 X104.601 Y48.266 I-2.498 J8 E.012
G1 X102.241 Y51.208 E.11255
G1 X102.627 Y51.33 E.01209
G1 X104.976 Y48.403 E.11203
G1 X105.351 Y48.539 E.01191
G1 X103.013 Y51.453 E.1115
M73 P73 R3
G3 X103.389 Y51.588 I-1.366 J4.409 E.01193
G1 X105.725 Y48.677 E.11139
G1 X106.094 Y48.821 E.01181
G1 X103.763 Y51.725 E.11111
G1 X104.138 Y51.862 E.0119
G1 X106.462 Y48.966 E.11084
G3 X106.827 Y49.115 I-2.95 J7.683 E.01175
G1 X104.512 Y51.999 E.11036
G1 X104.886 Y52.136 E.0119
G1 X107.189 Y49.267 E.10979
G1 X107.552 Y49.419 E.01173
G1 X105.252 Y52.285 E.10965
G1 X105.616 Y52.434 E.01176
G1 X107.909 Y49.577 E.10932
G1 X108.266 Y49.737 E.01165
G1 X105.979 Y52.585 E.109
G1 X106.337 Y52.743 E.01167
G1 X108.62 Y49.899 E.10883
G1 X108.97 Y50.066 E.01158
G1 X106.695 Y52.9 E.10846
G3 X107.049 Y53.064 I-2.022 J4.839 E.01162
G1 X109.321 Y50.233 E.10832
G3 X109.669 Y50.403 I-3.069 J6.735 E.01156
G1 X107.398 Y53.233 E.10829
G1 X107.746 Y53.402 E.01157
G1 X110.013 Y50.578 E.10806
G1 X110.357 Y50.753 E.01152
G1 X108.095 Y53.571 E.10783
G1 X108.444 Y53.74 E.01157
G1 X110.698 Y50.931 E.10751
G1 X111.036 Y51.113 E.01146
G1 X108.787 Y53.916 E.10726
G1 X109.124 Y54.1 E.01145
G1 X111.374 Y51.296 E.10731
G3 X111.707 Y51.484 I-3.767 J7.047 E.01142
G1 X109.46 Y54.284 E.10713
G1 X109.797 Y54.468 E.01145
G1 X112.04 Y51.674 E.1069
G1 X112.372 Y51.864 E.01142
G1 X110.134 Y54.652 E.10667
G3 X110.467 Y54.841 I-1.803 J3.551 E.01142
G1 X112.699 Y52.059 E.10644
G1 X113.025 Y52.256 E.01138
G1 X110.792 Y55.039 E.10649
G1 X111.117 Y55.238 E.01137
G1 X113.35 Y52.455 E.10647
G1 X113.671 Y52.66 E.01134
G1 X111.442 Y55.436 E.10624
G1 X111.768 Y55.634 E.01137
G1 X113.991 Y52.864 E.10602
G3 X114.31 Y53.07 I-3.771 J6.196 E.01134
G1 X112.09 Y55.836 E.10587
G1 X112.404 Y56.049 E.01131
G1 X114.625 Y53.282 E.10589
G1 X114.939 Y53.494 E.01131
G1 X112.718 Y56.262 E.10592
G1 X113.031 Y56.474 E.01131
G1 X115.252 Y53.707 E.1059
G1 X115.561 Y53.926 E.01129
G1 X113.345 Y56.687 E.10565
G3 X113.658 Y56.901 I-2.306 J3.703 E.01131
G1 X115.87 Y54.145 E.10546
G3 X116.175 Y54.368 I-4.513 J6.482 E.01129
G1 X113.961 Y57.126 E.10554
G1 X114.265 Y57.352 E.01128
G1 X116.478 Y54.595 E.10551
G1 X116.78 Y54.821 E.01128
G1 X114.568 Y57.577 E.10549
G1 X114.871 Y57.803 E.01128
G1 X117.08 Y55.051 E.10531
G1 X117.377 Y55.284 E.01128
G1 X115.167 Y58.038 E.10538
G1 X115.462 Y58.275 E.01127
G1 X117.674 Y55.518 E.1055
G3 X117.965 Y55.759 I-4.128 J5.281 E.01128
G1 X115.756 Y58.511 E.10532
G3 X116.05 Y58.749 I-3.734 J4.918 E.01128
G1 X118.256 Y56 E.10517
G1 X118.546 Y56.242 E.01128
G1 X116.338 Y58.994 E.10531
G1 X116.625 Y59.24 E.01128
G1 X118.837 Y56.484 E.10545
G3 X119.121 Y56.734 I-3.997 J4.828 E.01129
G1 X116.91 Y59.488 E.10541
G1 X117.188 Y59.745 E.0113
G1 X119.404 Y56.984 E.10563
G1 X119.687 Y57.235 E.01129
G1 X117.467 Y60.001 E.10585
G1 X117.746 Y60.258 E.0113
G1 X119.965 Y57.492 E.10582
G1 X120.242 Y57.751 E.01131
G1 X118.024 Y60.514 E.10575
G3 X118.301 Y60.773 I-2.556 J3.015 E.01131
G1 X120.519 Y58.009 E.10575
G3 X120.79 Y58.275 I-3.934 J4.274 E.01133
G1 X118.568 Y61.043 E.10593
G1 X118.836 Y61.314 E.01135
G1 X121.059 Y58.543 E.10603
G1 X121.329 Y58.811 E.01134
G1 X119.103 Y61.585 E.10613
G1 X119.37 Y61.855 E.01135
G1 X121.598 Y59.079 E.10623
G3 X121.865 Y59.35 I-4.012 J4.238 E.01135
G1 X119.637 Y62.126 E.10625
G1 X119.895 Y62.408 E.01141
G1 X122.127 Y59.628 E.1064
G1 X122.388 Y59.906 E.01139
G1 X120.153 Y62.69 E.10655
G3 X120.41 Y62.974 I-5.26 J5.022 E.01142
G1 X122.648 Y60.185 E.10671
G1 X122.903 Y60.471 E.01143
G1 X120.662 Y63.263 E.10686
G1 X120.914 Y63.553 E.01146
G1 X123.158 Y60.757 E.10701
G3 X123.412 Y61.044 I-3.928 J3.717 E.01145
G1 X121.162 Y63.847 E.10726
G1 X121.406 Y64.147 E.01153
G1 X123.658 Y61.341 E.10739
G1 X123.905 Y61.637 E.01151
G1 X121.65 Y64.447 E.10751
G1 X121.894 Y64.747 E.01153
G1 X124.151 Y61.934 E.10764
G1 X124.398 Y62.23 E.01151
G1 X122.134 Y65.051 E.10792
G1 X122.367 Y65.364 E.01165
G1 X124.643 Y62.528 E.10853
G1 X124.881 Y62.835 E.0116
G1 X122.6 Y65.677 E.10876
G1 X122.833 Y65.991 E.01165
G1 X125.119 Y63.142 E.109
G3 X125.356 Y63.451 I-6.438 J5.179 E.01161
G1 X123.066 Y66.304 E.10917
G3 X123.296 Y66.622 I-3.727 J2.937 E.0117
G1 X125.588 Y63.766 E.10928
G1 X125.819 Y64.081 E.01167
G1 X123.518 Y66.948 E.10973
G1 X123.74 Y67.275 E.01179
G1 X126.047 Y64.401 E.10997
G1 X126.272 Y64.723 E.01174
G1 X123.963 Y67.601 E.11013
G3 X124.18 Y67.934 I-5.775 J3.997 E.01187
G1 X126.498 Y65.046 E.11055
G3 X126.719 Y65.374 I-6.752 J4.78 E.01181
G1 X124.394 Y68.27 E.11083
G3 X124.606 Y68.61 I-6.974 J4.584 E.01195
G1 X126.939 Y65.704 E.1112
G3 X127.156 Y66.037 I-6.809 J4.682 E.01186
G1 X124.815 Y68.954 E.11162
G1 X125.023 Y69.297 E.012
G1 X127.369 Y66.375 E.11184
G1 X127.582 Y66.713 E.01192
G1 X125.226 Y69.649 E.11235
G1 X125.427 Y70.001 E.01212
G1 X127.793 Y67.054 E.11277
G1 X127.999 Y67.4 E.01203
G1 X125.627 Y70.356 E.11313
G1 X125.818 Y70.722 E.01231
G1 X128.206 Y67.746 E.11385
G1 X128.406 Y68.101 E.01214
G1 X126.009 Y71.087 E.11429
G1 X126.2 Y71.452 E.01231
G1 X128.606 Y68.455 E.11472
G3 X128.805 Y68.81 I-6.731 J3.992 E.01217
G1 X126.392 Y71.818 E.11508
G3 X126.576 Y72.192 I-3.8 J2.108 E.01244
G1 X128.998 Y69.174 E.11549
M73 P74 R3
G1 X129.191 Y69.537 E.01227
G1 X126.753 Y72.574 E.11624
G1 X126.931 Y72.957 E.01258
G1 X129.381 Y69.903 E.11684
G1 X129.567 Y70.276 E.01241
G1 X127.108 Y73.339 E.11724
G1 X127.286 Y73.722 E.01258
G1 X129.753 Y70.648 E.11764
G3 X129.934 Y71.026 I-7.805 J3.967 E.01251
G1 X127.45 Y74.12 E.1184
G1 X127.613 Y74.52 E.01291
G1 X130.113 Y71.407 E.11916
G3 X130.289 Y71.79 I-7.782 J3.811 E.01261
G1 X127.776 Y74.921 E.1198
G1 X127.939 Y75.322 E.01291
G1 X130.461 Y72.18 E.12022
G1 X130.632 Y72.57 E.01271
G1 X128.097 Y75.728 E.12086
G1 X128.246 Y76.146 E.01324
G1 X130.799 Y72.966 E.1217
G1 X130.962 Y73.366 E.01289
G1 X128.395 Y76.564 E.12239
G1 X128.544 Y76.982 E.01324
G1 X131.126 Y73.766 E.12309
G3 X131.282 Y74.174 I-8.343 J3.429 E.01306
G1 X128.683 Y77.413 E.12396
G1 X128.817 Y77.85 E.01362
G1 X131.438 Y74.583 E.12498
G3 X131.589 Y74.999 I-8.604 J3.359 E.0132
G1 X128.951 Y78.286 E.12577
G1 X129.086 Y78.722 E.01362
G1 X131.737 Y75.418 E.12643
G3 X131.885 Y75.838 I-8.75 J3.304 E.01329
G1 X129.213 Y79.167 E.12737
G1 X129.333 Y79.621 E.01403
G1 X132.025 Y76.267 E.12836
G1 X132.165 Y76.696 E.01346
G1 X129.453 Y80.076 E.12934
G3 X129.567 Y80.536 I-7.483 J2.106 E.01417
G1 X132.298 Y77.134 E.13019
G1 X132.43 Y77.573 E.01368
G1 X129.675 Y81.005 E.13132
G3 X129.78 Y81.478 I-6.332 J1.654 E.01446
G1 X132.558 Y78.017 E.13242
G1 X132.68 Y78.468 E.01394
G1 X129.874 Y81.965 E.13381
G1 X129.967 Y82.452 E.0148
G1 X132.803 Y78.919 E.13521
G3 X132.918 Y79.38 I-9.383 J2.569 E.01418
G1 X130.061 Y82.939 E.1362
G3 X130.149 Y83.433 I-5.611 J1.257 E.01497
G1 X133.032 Y79.841 E.13743
G3 X133.137 Y80.314 I-9.527 J2.372 E.01444
G1 X130.224 Y83.943 E.13887
G1 X130.299 Y84.453 E.01538
G1 X133.242 Y80.787 E.14029
G3 X133.341 Y81.267 I-9.142 J2.136 E.01463
G1 X130.371 Y84.967 E.14158
G1 X130.429 Y85.498 E.01595
G1 X133.435 Y81.753 E.14331
G3 X133.527 Y82.242 I-9.276 J2.001 E.01485
G1 X130.488 Y86.029 E.14493
G3 X130.538 Y86.57 I-8.845 J1.093 E.01622
G1 X133.611 Y82.741 E.14652
G1 X133.694 Y83.24 E.01511
G1 X130.581 Y87.12 E.14844
G3 X130.613 Y87.684 I-7.572 J.708 E.01687
G1 X133.768 Y83.752 E.15046
G3 X133.841 Y84.265 I-10.557 J1.751 E.01547
G1 X130.636 Y88.258 E.15277
G1 X130.66 Y88.832 E.01714
G1 X133.903 Y84.791 E.15461
G1 X133.965 Y85.317 E.01581
G1 X130.678 Y89.413 E.15671
G1 X130.674 Y90.021 E.01816
G1 X134.016 Y85.857 E.15934
G1 X134.066 Y86.399 E.01623
G1 X130.67 Y90.63 E.1619
G1 X130.667 Y91.238 E.01816
G1 X134.107 Y86.952 E.16403
G3 X134.144 Y87.509 I-11.512 J1.052 E.01666
G1 X130.631 Y91.885 E.16749
G1 X130.596 Y92.533 E.01936
G1 X134.169 Y88.081 E.17036
G1 X134.194 Y88.654 E.0171
G1 X130.561 Y93.181 E.17324
G3 X130.498 Y93.862 I-9.173 J-.495 E.02042
G1 X134.204 Y89.244 E.1767
G3 X134.214 Y89.836 I-12.157 J.494 E.01766
G1 X130.427 Y94.555 E.18057
G1 X130.343 Y95.263 E.02128
G1 X134.21 Y90.445 E.18438
G3 X134.199 Y91.062 I-12.89 J.079 E.01843
G1 X130.228 Y96.009 E.18932
G1 X130.111 Y96.758 E.02263
G1 X134.18 Y91.689 E.19398
G3 X134.15 Y92.33 I-12.261 J-.255 E.01916
G1 X129.976 Y97.53 E.19898
G1 X129.809 Y98.342 E.02473
G1 X134.113 Y92.98 E.20518
G3 X134.054 Y93.656 I-9.707 J-.499 E.02027
G1 X129.642 Y99.154 E.21036
G1 X129.43 Y100.022 E.02668
G1 X133.992 Y94.338 E.2175
G3 X133.928 Y95.02 I-9.789 J-.563 E.02045
G1 X129.188 Y100.927 E.22604
G3 X128.897 Y101.893 I-13.144 J-3.428 E.03009
G1 X133.837 Y95.738 E.23553
G3 X133.736 Y96.467 I-13.987 J-1.569 E.02199
G1 X128.588 Y102.882 E.24547
G3 X128.2 Y103.969 I-11.51 J-3.494 E.03444
G1 X133.621 Y97.214 E.25847
G3 X133.485 Y97.987 I-16.157 J-2.443 E.02342
G1 X127.773 Y105.104 E.27233
G1 X127.236 Y106.376 E.04122
G1 X133.329 Y98.785 E.2905
G3 X133.157 Y99.604 I-15.714 J-2.887 E.02497
G1 X126.565 Y107.816 E.31428
G3 X125.726 Y109.465 I-34.743 J-16.64 E.05522
G1 X132.961 Y100.451 E.34496
G3 X132.733 Y101.338 I-17.069 J-3.91 E.02735
G1 X124.376 Y111.751 E.39845
G1 X124.219 Y112.008 E.00901
G3 X118.685 Y118.842 I-34.139 J-21.991 E.26295
G1 X110.314 Y129.271 E.39908
G3 X109.504 Y129.677 I-8.872 J-16.692 E.02706
G1 X116.745 Y120.655 E.34524
G3 X115.307 Y121.843 I-16.721 J-18.772 E.05569
G1 X108.717 Y130.053 E.31416
G3 X107.951 Y130.405 I-7.694 J-15.77 E.02517
G1 X114.057 Y122.796 E.29114
G3 X112.922 Y123.608 I-9.858 J-12.598 E.04167
G1 X107.207 Y130.728 E.27247
G1 X106.486 Y131.023 E.02326
G1 X111.883 Y124.299 E.25732
G3 X110.928 Y124.885 I-8.394 J-12.6 E.03346
G1 X105.778 Y131.301 E.2455
G3 X105.087 Y131.558 I-5.702 J-14.239 E.02202
M73 P75 R3
G1 X110.016 Y125.418 E.23498
G3 X109.161 Y125.879 I-6.64 J-11.277 E.029
G1 X104.41 Y131.798 E.22649
G3 X103.749 Y132.019 I-4.548 J-12.53 E.02082
G1 X108.325 Y126.317 E.21821
G3 X107.529 Y126.706 I-4.45 J-8.102 E.02647
G1 X103.094 Y132.231 E.21144
G1 X102.457 Y132.421 E.01984
G1 X106.757 Y127.063 E.20503
G3 X106.002 Y127.401 I-3.891 J-7.692 E.0247
G1 X101.83 Y132.599 E.19892
G1 X101.209 Y132.768 E.01918
G1 X105.283 Y127.693 E.19421
G1 X104.564 Y127.986 E.02317
G1 X100.602 Y132.922 E.1889
G3 X100.001 Y133.067 I-3.313 J-12.408 E.01845
G1 X103.872 Y128.244 E.18458
G3 X103.195 Y128.484 I-4.918 J-12.798 E.02144
G1 X99.411 Y133.198 E.18039
G3 X98.827 Y133.323 I-2.679 J-11.121 E.01784
G1 X102.533 Y128.705 E.17669
G3 X101.893 Y128.899 I-2.926 J-8.525 E.01995
G1 X98.253 Y133.434 E.17356
G3 X97.684 Y133.54 I-2.302 J-10.813 E.01728
G1 X101.259 Y129.085 E.17048
G1 X100.625 Y129.271 E.01972
G1 X97.124 Y133.633 E.16693
G3 X96.568 Y133.723 I-2.14 J-11.564 E.01681
G1 X100.019 Y129.423 E.16453
G1 X99.417 Y129.569 E.01847
G1 X96.021 Y133.801 E.16194
G3 X95.48 Y133.871 I-1.727 J-11.202 E.01627
G1 X98.816 Y129.715 E.15905
G3 X98.233 Y129.838 I-1.699 J-6.612 E.01779
G1 X94.945 Y133.934 E.15676
G3 X94.415 Y133.991 I-1.359 J-10.102 E.01592
G1 X97.658 Y129.951 E.15463
G1 X97.082 Y130.064 E.0175
G1 X93.892 Y134.04 E.15214
G3 X93.371 Y134.085 I-1.122 J-9.894 E.0156
G1 X96.53 Y130.148 E.15063
G1 X95.978 Y130.232 E.01665
G1 X92.859 Y134.118 E.14871
G1 X92.348 Y134.152 E.01529
G1 X95.427 Y130.316 E.14679
G3 X94.885 Y130.387 I-1.135 J-6.494 E.01632
G1 X91.846 Y134.173 E.14488
G1 X91.345 Y134.194 E.01496
G1 X94.354 Y130.446 E.14344
G1 X93.823 Y130.504 E.01594
G1 X90.854 Y134.203 E.14155
G1 X90.362 Y134.212 E.01467
G1 X93.303 Y130.548 E.1402
G1 X92.786 Y130.588 E.01548
G1 X89.878 Y134.212 E.13866
G1 X89.396 Y134.209 E.01439
G1 X92.281 Y130.614 E.13756
G1 X91.78 Y130.635 E.01497
G1 X88.92 Y134.198 E.13637
G1 X88.447 Y134.184 E.01412
G1 X91.279 Y130.656 E.13502
G1 X90.778 Y130.676 E.01497
G1 X87.976 Y134.167 E.13358
G1 X87.513 Y134.141 E.01385
G1 X90.293 Y130.677 E.13257
G1 X89.811 Y130.673 E.01438
G1 X87.049 Y134.115 E.13168
G3 X86.592 Y134.08 I.428 J-8.723 E.01367
G1 X89.329 Y130.67 E.13049
G1 X88.847 Y130.667 E.01438
G1 X86.138 Y134.042 E.12916
G3 X85.686 Y134.003 I.594 J-9.431 E.01356
G1 X88.38 Y130.646 E.12846
G1 X87.916 Y130.621 E.01387
G1 X85.239 Y133.955 E.1276
G1 X84.794 Y133.907 E.01338
G1 X87.452 Y130.595 E.12673
G1 X86.988 Y130.57 E.01387
G1 X84.355 Y133.85 E.12552
G1 X83.916 Y133.793 E.0132
G1 X86.531 Y130.535 E.12469
G1 X86.08 Y130.493 E.01352
G1 X83.483 Y133.729 E.12382
G1 X83.052 Y133.662 E.01302
G1 X85.631 Y130.449 E.12297
G1 X85.189 Y130.396 E.0133
G1 X82.623 Y133.594 E.12236
M73 P76 R3
G1 X82.199 Y133.518 E.01284
G1 X84.747 Y130.344 E.12147
G3 X84.315 Y130.279 I.66 J-5.841 E.01304
G1 X81.775 Y133.443 E.12107
G3 X81.358 Y133.358 I1.532 J-8.653 E.01269
G1 X83.884 Y130.212 E.12042
G1 X83.454 Y130.144 E.013
G1 X80.942 Y133.274 E.11975
G3 X80.527 Y133.187 I1.45 J-7.953 E.01265
G1 X83.023 Y130.077 E.119
G3 X82.598 Y130.003 I.561 J-4.455 E.01287
G1 X80.119 Y133.092 E.11823
G1 X79.71 Y132.998 E.01252
G1 X82.183 Y129.917 E.11789
G1 X81.767 Y129.832 E.01267
G1 X79.304 Y132.9 E.1174
G1 X78.903 Y132.797 E.01238
G1 X81.351 Y129.746 E.11674
G1 X80.935 Y129.661 E.01267
G1 X78.502 Y132.693 E.11602
G1 X78.107 Y132.581 E.01225
G1 X80.529 Y129.563 E.11551
G1 X80.126 Y129.461 E.0124
G1 X77.712 Y132.47 E.11513
G3 X77.319 Y132.356 I1.986 J-7.558 E.01221
G1 X79.723 Y129.36 E.11464
G1 X79.32 Y129.258 E.0124
G1 X76.931 Y132.235 E.11392
G1 X76.543 Y132.115 E.01212
G1 X78.927 Y129.145 E.11366
G1 X78.535 Y129.03 E.0122
G1 X76.159 Y131.99 E.11327
G1 X75.778 Y131.861 E.012
G1 X78.142 Y128.916 E.11271
G3 X77.753 Y128.796 I1.761 J-6.424 E.01213
G1 X75.397 Y131.732 E.11234
G3 X75.021 Y131.598 I2.631 J-7.964 E.01193
G1 X77.369 Y128.671 E.11197
G1 X76.985 Y128.547 E.01206
G1 X74.646 Y131.461 E.11151
G3 X74.273 Y131.322 I2.644 J-7.706 E.01188
G1 X76.609 Y128.412 E.11138
G1 X76.235 Y128.274 E.0119
G1 X73.905 Y131.177 E.11108
G1 X73.537 Y131.032 E.01181
G1 X75.86 Y128.137 E.11078
G1 X75.486 Y128 E.0119
G1 X73.17 Y130.885 E.11041
G1 X72.808 Y130.733 E.01172
G1 X75.112 Y127.863 E.10982
G3 X74.749 Y127.711 I1.391 J-3.832 E.01174
G1 X72.446 Y130.58 E.10978
G3 X72.089 Y130.421 I3.125 J-7.514 E.01166
G1 X74.387 Y127.558 E.10955
G1 X74.025 Y127.406 E.01172
G1 X71.734 Y130.261 E.10926
G1 X71.378 Y130.101 E.01165
G1 X73.663 Y127.253 E.10897
G1 X73.301 Y127.1 E.01172
G1 X71.027 Y129.934 E.10845
G1 X70.677 Y129.767 E.01158
G1 X72.951 Y126.933 E.10843
G1 X72.601 Y126.765 E.01158
G1 X70.329 Y129.596 E.10833
G1 X69.985 Y129.421 E.01152
G1 X72.252 Y126.598 E.10805
G1 X71.902 Y126.43 E.01158
G1 X69.642 Y129.246 E.10777
G3 X69.3 Y129.068 I3.556 J-7.26 E.0115
G1 X71.552 Y126.262 E.10739
G3 X71.211 Y126.083 I2.243 J-4.702 E.01149
G1 X68.962 Y128.886 E.10723
G1 X68.624 Y128.703 E.01146
G1 X70.87 Y125.904 E.10711
G3 X70.531 Y125.724 I3.266 J-6.552 E.01148
G1 X68.291 Y128.515 E.1068
G1 X67.959 Y128.325 E.01142
G1 X70.197 Y125.537 E.1067
G1 X69.862 Y125.349 E.01143
G1 X67.627 Y128.135 E.1066
G3 X67.299 Y127.939 I3.927 J-6.948 E.01138
G1 X69.532 Y125.158 E.10644
M73 P76 R2
G1 X69.206 Y124.96 E.01137
G1 X66.973 Y127.742 E.10649
G3 X66.648 Y127.543 I3.977 J-6.856 E.01137
G1 X68.881 Y124.761 E.10647
G1 X68.556 Y124.563 E.01137
G1 X66.328 Y127.339 E.10624
G1 X66.007 Y127.135 E.01134
G1 X68.231 Y124.365 E.10602
G3 X67.908 Y124.163 I2.15 J-3.794 E.01136
G1 X65.688 Y126.929 E.10586
G1 X65.374 Y126.717 E.01131
G1 X67.593 Y123.951 E.10583
G1 X67.278 Y123.74 E.01132
G1 X65.059 Y126.505 E.10581
G3 X64.746 Y126.292 I4.208 J-6.521 E.01131
G1 X66.964 Y123.529 E.10574
G3 X66.649 Y123.317 I2.712 J-4.363 E.01132
G1 X64.437 Y126.073 E.10545
G1 X64.129 Y125.854 E.01129
G1 X66.343 Y123.095 E.10557
G1 X66.037 Y122.872 E.01129
G1 X63.823 Y125.631 E.10555
G1 X63.521 Y125.404 E.01128
G1 X65.731 Y122.65 E.1054
G3 X65.427 Y122.425 I3.534 J-5.091 E.01129
G1 X63.218 Y125.178 E.10536
G3 X62.918 Y124.948 I4.727 J-6.445 E.01128
G1 X65.129 Y122.194 E.10538
G1 X64.83 Y121.962 E.01128
G1 X62.621 Y124.714 E.10531
G1 X62.325 Y124.483 E.01121
G1 X64.535 Y121.726 E.10544
G1 X64.245 Y121.484 E.01128
G1 X62.032 Y124.241 E.10551
G1 X61.741 Y124.001 E.01128
G1 X63.955 Y121.241 E.10559
G1 X63.665 Y120.999 E.01128
G1 X61.449 Y123.76 E.10566
G3 X61.163 Y123.513 I4.612 J-5.611 E.01128
G1 X63.375 Y120.757 E.10546
G3 X63.089 Y120.51 I2.424 J-3.105 E.01129
G1 X60.878 Y123.265 E.1054
G1 X60.593 Y123.017 E.01128
G1 X62.81 Y120.254 E.10572
G1 X62.531 Y119.997 E.0113
G1 X60.312 Y122.762 E.1058
G1 X60.033 Y122.507 E.0113
G1 X62.253 Y119.741 E.10585
G1 X61.974 Y119.485 E.0113
G1 X59.755 Y122.25 E.10581
G1 X59.481 Y121.987 E.01132
G1 X61.697 Y119.226 E.10566
G1 X61.427 Y118.959 E.01134
G1 X59.207 Y121.725 E.10585
G3 X58.935 Y121.461 I4.907 J-5.323 E.01133
G1 X61.157 Y118.691 E.10597
G3 X60.89 Y118.421 I5.027 J-5.247 E.01135
G1 X58.667 Y121.191 E.10597
G1 X58.399 Y120.921 E.01135
G1 X60.626 Y118.146 E.10617
G1 X60.363 Y117.871 E.01137
G1 X58.133 Y120.649 E.10631
G1 X57.871 Y120.372 E.01138
G1 X60.104 Y117.589 E.10647
G1 X59.85 Y117.303 E.01144
G1 X57.609 Y120.094 E.10682
G3 X57.351 Y119.812 I5.72 J-5.483 E.01141
G1 X59.595 Y117.017 E.10698
G1 X59.341 Y116.73 E.01144
G1 X57.095 Y119.528 E.10705
G1 X56.839 Y119.243 E.01142
G1 X59.086 Y116.444 E.10713
G3 X58.837 Y116.151 I2.931 J-2.744 E.01149
G1 X56.587 Y118.954 E.10727
G1 X56.337 Y118.662 E.01147
G1 X58.594 Y115.849 E.10763
G1 X58.351 Y115.548 E.01154
M73 P77 R2
G1 X56.087 Y118.369 E.10794
G1 X55.843 Y118.07 E.01153
G1 X58.109 Y115.247 E.10802
G1 X57.866 Y114.946 E.01154
G1 X55.599 Y117.771 E.10809
G3 X55.355 Y117.47 I5.63 J-4.805 E.01154
G1 X57.628 Y114.639 E.10835
G1 X57.397 Y114.323 E.01168
G1 X55.118 Y117.163 E.10869
G1 X54.88 Y116.856 E.0116
G1 X57.167 Y114.007 E.10903
G1 X56.936 Y113.691 E.01168
G1 X54.643 Y116.547 E.10931
G1 X54.411 Y116.232 E.01167
G1 X56.705 Y113.374 E.10937
G3 X56.478 Y113.053 I4.207 J-3.21 E.01173
G1 X54.179 Y115.918 E.10961
G3 X53.952 Y115.597 I6.547 J-4.888 E.01172
G1 X56.257 Y112.725 E.10991
G1 X56.036 Y112.397 E.01181
G1 X53.726 Y115.275 E.11012
G1 X53.501 Y114.953 E.01174
G1 X55.821 Y112.062 E.11061
G1 X55.607 Y111.724 E.01192
G1 X53.28 Y114.624 E.11095
G1 X53.061 Y114.293 E.01184
G1 X55.394 Y111.386 E.11123
G3 X55.183 Y111.046 I4.479 J-3.021 E.01195
G1 X52.842 Y113.962 E.11158
G3 X52.629 Y113.624 I6.339 J-4.227 E.01193
G1 X54.979 Y110.696 E.11204
G1 X54.776 Y110.346 E.01209
G1 X52.417 Y113.285 E.11246
G1 X52.205 Y112.945 E.01194
G1 X54.573 Y109.995 E.11288
G3 X54.372 Y109.642 I3.953 J-2.476 E.01214
G1 X52 Y112.597 E.1131
G1 X51.795 Y112.249 E.01206
G1 X54.181 Y109.276 E.11376
G1 X53.99 Y108.911 E.01231
G1 X51.591 Y111.9 E.11437
G1 X51.396 Y111.54 E.01223
G1 X53.799 Y108.546 E.11457
G1 X53.607 Y108.18 E.01231
G1 X51.2 Y111.18 E.11478
G1 X51.005 Y110.82 E.01223
G1 X53.423 Y107.806 E.11531
G1 X53.246 Y107.424 E.01258
G1 X50.809 Y110.46 E.11617
G3 X50.618 Y110.095 I5.128 J-2.924 E.0123
G1 X53.068 Y107.041 E.11684
G1 X52.891 Y106.659 E.01258
G1 X50.432 Y109.722 E.11724
G1 X50.246 Y109.35 E.01241
G1 X52.714 Y106.276 E.11763
G3 X52.549 Y105.878 I4.066 J-1.917 E.01287
G1 X50.065 Y108.972 E.11839
G1 X49.887 Y108.59 E.01257
G1 X52.386 Y105.477 E.11911
G1 X52.223 Y105.077 E.01291
G1 X49.709 Y108.208 E.11984
G3 X49.538 Y107.819 I8.004 J-3.763 E.01271
G1 X52.06 Y104.676 E.12026
G3 X51.902 Y104.269 I4.165 J-1.845 E.01304
G1 X49.367 Y107.428 E.1209
G3 X49.2 Y107.032 I8.181 J-3.668 E.01283
G1 X51.755 Y103.849 E.12179
G1 X51.607 Y103.429 E.01328
G1 X49.037 Y106.632 E.12256
G1 X48.873 Y106.232 E.01289
G1 X51.46 Y103.01 E.12332
G1 X51.312 Y102.59 E.01328
G1 X48.717 Y105.824 E.12375
G1 X48.561 Y105.415 E.01307
G1 X51.18 Y102.151 E.12489
G1 X51.049 Y101.711 E.0137
G1 X48.41 Y104.998 E.1258
G1 X48.262 Y104.58 E.01326
G1 X50.917 Y101.271 E.12661
G1 X50.786 Y100.831 E.0137
G1 X48.115 Y104.16 E.12737
G1 X47.974 Y103.731 E.01346
G1 X50.664 Y100.38 E.12824
G1 X50.546 Y99.923 E.01407
G1 X47.834 Y103.302 E.12931
G1 X47.702 Y102.863 E.01368
G1 X50.432 Y99.461 E.13019
G1 X50.324 Y98.992 E.01436
G1 X47.57 Y102.424 E.13133
G3 X47.442 Y101.98 I8.412 J-2.661 E.0138
G1 X50.219 Y98.52 E.13241
G1 X50.123 Y98.035 E.01474
G1 X47.319 Y101.53 E.13372
G1 X47.196 Y101.079 E.01394
G1 X50.028 Y97.55 E.13503
G1 X49.933 Y97.066 E.01474
G1 X47.083 Y100.617 E.13589
G1 X46.969 Y100.154 E.01421
G1 X49.853 Y96.562 E.13748
G1 X49.773 Y96.057 E.01523
G1 X46.861 Y99.685 E.13883
G1 X46.757 Y99.211 E.01448
G1 X49.696 Y95.55 E.14012
G1 X49.63 Y95.029 E.01567
G1 X46.659 Y98.731 E.14166
G1 X46.564 Y98.245 E.01477
G1 X49.567 Y94.504 E.14314
G1 X49.516 Y93.964 E.01619
G1 X46.472 Y97.756 E.14512
G1 X46.388 Y97.258 E.01508
G1 X49.465 Y93.424 E.14672
G3 X49.418 Y92.879 I8.902 J-1.043 E.01633
G1 X46.306 Y96.755 E.14835
G1 X46.232 Y96.244 E.01542
G1 X49.382 Y92.319 E.1502
G3 X49.357 Y91.747 I10.082 J-.734 E.01709
G1 X46.159 Y95.732 E.15248
G1 X46.097 Y95.206 E.01581
G1 X49.337 Y91.169 E.15448
G3 X49.322 Y90.584 I7.038 J-.476 E.01746
G1 X46.034 Y94.68 E.15673
G3 X45.982 Y94.141 I11.241 J-1.359 E.01615
G1 X49.326 Y89.976 E.1594
G1 X49.33 Y89.367 E.01816
G1 X45.933 Y93.599 E.16195
G1 X45.894 Y93.044 E.01661
G1 X49.334 Y88.758 E.16399
G1 X49.361 Y88.12 E.01907
G1 X45.856 Y92.488 E.16715
G1 X45.831 Y91.916 E.0171
G1 X49.395 Y87.474 E.16996
G1 X49.442 Y86.813 E.01978
G1 X45.806 Y91.343 E.17335
G1 X45.794 Y90.754 E.01759
G1 X49.508 Y86.126 E.17708
G1 X49.583 Y85.43 E.02091
G1 X45.788 Y90.158 E.18095
G1 X45.791 Y89.551 E.01811
G1 X49.658 Y84.733 E.18439
G3 X49.769 Y83.992 I8.577 J.9 E.02238
G1 X45.801 Y88.935 E.18917
G1 X45.82 Y88.308 E.01873
G1 X49.881 Y83.247 E.19365
G3 X50.019 Y82.472 I12.76 J1.865 E.02349
G1 X45.85 Y87.667 E.19878
G3 X45.887 Y87.017 I13.307 J.441 E.01944
G1 X50.184 Y81.663 E.20486
G3 X50.359 Y80.842 I13.53 J2.451 E.02507
G1 X45.94 Y86.347 E.21069
M73 P78 R2
G3 X46 Y85.669 I14.173 J.917 E.02034
G1 X50.571 Y79.973 E.21794
G3 X50.814 Y79.068 I17.374 J4.166 E.02798
G1 X46.072 Y84.976 E.22608
G1 X46.163 Y84.258 E.02158
G1 X51.105 Y78.102 E.23559
G1 X51.414 Y77.113 E.03093
G1 X46.264 Y83.53 E.24556
G3 X46.38 Y82.781 I15.672 J2.052 E.02261
G1 X51.802 Y76.025 E.25853
G3 X52.23 Y74.889 I12.034 J3.879 E.03624
G1 X46.516 Y82.008 E.2724
G3 X46.672 Y81.211 I15.302 J2.567 E.02423
G1 X52.767 Y73.617 E.2906
G3 X53.439 Y72.175 I15.349 J6.283 E.04749
G1 X46.844 Y80.392 E.31442
G1 X47.04 Y79.545 E.02595
G1 X54.28 Y70.524 E.3452
G3 X55.632 Y68.235 I31.498 J17.068 E.07934
G1 X47.008 Y78.981 E.4112
M106 S102
; CHANGE_LAYER
; Z_HEIGHT: 1
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F3000
G1 X48.26 Y77.421 E-.76
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 5/7
; update layer progress
M73 L5
M991 S0 P4 ;notify layer change
; OBJECT_ID: 15
M204 S10000
G17
G3 Z1.2 I-1.017 J.668 P1  F42000
G1 X83.079 Y130.402 Z1.2
G1 Z1
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F5895.652
M204 S6000
G1 X82 Y130.214 E.03521
G3 X89.463 Y49.001 I7.996 J-40.214 E3.86613
G1 X89.985 Y48.998 E.01679
G3 X83.953 Y130.553 I.012 J41.002 E4.33751
G1 X83.138 Y130.412 E.02658
M204 S250
G1 X83.146 Y130.016 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6364.704
M204 S5000
G1 X82.078 Y129.829 E.03232
G3 X89.468 Y49.393 I7.92 J-39.83 E3.54692
G1 X89.985 Y49.39 E.0154
G3 X84.012 Y130.165 I.013 J40.61 E3.97946
G1 X83.206 Y130.026 E.02437
; WIPE_START
M204 S6000
G1 X82.078 Y129.829 E-.43508
G1 X81.241 Y129.652 E-.32492
; WIPE_END
G1 E-.04 F1800
M204 S10000
G17
G3 Z1.4 I1.215 J.072 P1  F42000
G1 X86.214 Y45.616 Z1.4
G1 Z1
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F5895.652
M204 S6000
G1 X86.698 Y45.576 E.01561
G3 X90.119 Y45.452 I3.313 J44.424 E.1101
G1 X90.583 Y45.456 E.01492
G3 X85.731 Y45.658 I-.572 J44.544 E8.84438
G1 X86.155 Y45.621 E.01366
M204 S250
G1 X86.181 Y45.225 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6364.704
M204 S5000
G1 X86.669 Y45.184 E.01459
G3 X90.119 Y45.06 I3.341 J44.815 E.10286
G1 X90.589 Y45.064 E.01398
G3 X85.693 Y45.268 I-.578 J44.936 E8.26465
G1 X86.121 Y45.23 E.0128
; WIPE_START
M204 S6000
G1 X86.669 Y45.184 E-.20889
G1 X87.844 Y45.112 E-.44732
G1 X88.117 Y45.102 E-.10379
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
M73 P79 R2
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




G1 X134.143 Y89.083 F42000
G1 Z1
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F6364.866
M204 S6000
G2 X125.147 Y116.729 I-44.141 J.923 E7.38043
G2 X134.144 Y89.143 I-35.133 J-26.719 E.88064
M204 S10000
G1 X133.766 Y89.089 F42000
G1 F6364.866
M204 S6000
G2 X125.972 Y114.951 I-43.764 J.917 E7.37434
G2 X133.767 Y89.149 I-36.012 J-24.957 E.81606
M204 S10000
G1 X133.389 Y89.096 F42000
G1 F6364.866
M204 S6000
G2 X125.663 Y114.735 I-43.387 J.91 E7.31088
G2 X133.39 Y89.156 I-35.703 J-24.741 E.809
; WIPE_START
G1 X133.395 Y90.757 E-.6082
G1 X133.383 Y91.156 E-.1518
; WIPE_END
G1 E-.04 F1800
M204 S10000
G17
G3 Z1.4 I.54 J-1.09 P1  F42000
G1 X63.654 Y56.592 Z1.4
G1 Z1
G1 E.8 F1800
; LINE_WIDTH: 0.483207
G1 F5451
M204 S6000
G3 X51.205 Y107.471 I26.347 J33.409 E7.33532
G3 X63.607 Y56.629 I38.783 J-17.473 E1.96042
M204 S10000
G1 X63.907 Y56.915 F42000
; LINE_WIDTH: 0.41999
G1 F6364.866
M204 S6000
M73 P80 R2
G3 X90.259 Y132.137 I26.099 J33.084 E4.77395
G3 X63.86 Y56.952 I-.27 J-42.133 E3.11117
M204 S10000
G1 X64.14 Y57.211 F42000
G1 F6364.866
M204 S6000
G3 X94.371 Y131.531 I25.867 J32.786 E4.60854
G3 X64.093 Y57.249 I-4.375 J-41.529 E3.20584
M204 S10000
G1 X62.85 Y58.768 F42000
G1 F6364.866
M204 S6000
G1 X63.67 Y58.059 E.03229
G1 X65.243 Y56.825 E.05953
G3 X81.212 Y130.447 I24.754 J33.174 E4.92723
G3 X62.805 Y58.808 I8.783 J-40.441 E2.72526
; WIPE_START
G1 X62.165 Y59.362 E-.32186
G1 X61.325 Y60.152 E-.43814
; WIPE_END
G1 E-.04 F1800
M204 S10000
G17
G3 Z1.4 I-1.198 J-.214 P1  F42000
G1 X52.294 Y110.642 Z1.4
G1 Z1
G1 E.8 F1800
; LINE_WIDTH: 0.482549
G1 F5459.153
M204 S6000
G1 X52.677 Y111.336 E.02751
G2 X49.158 Y103.426 I37.318 J-21.338 E9.0787
G2 X52.266 Y110.589 I40.625 J-13.369 E.27155
; CHANGE_LAYER
; Z_HEIGHT: 1.2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F5459.153
G1 X51.775 Y109.674 E-.39465
M73 P81 R2
G1 X51.344 Y108.815 E-.36535
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 6/7
; update layer progress
M73 L6
M991 S0 P5 ;notify layer change
; OBJECT_ID: 15
M204 S10000
G17
G3 Z1.4 I-.684 J1.006 P1  F42000
G1 X83.088 Y130.403 Z1.4
G1 Z1.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F5895.652
M204 S6000
G1 X82.002 Y130.208 E.03545
G3 X89.465 Y49.001 I7.998 J-40.211 E3.86575
G1 X90.356 Y48.999 E.02867
G3 X83.939 Y130.545 I-.356 J40.997 E4.32597
G1 X83.147 Y130.413 E.02583
M204 S250
G1 X83.155 Y130.017 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6364.704
M204 S5000
G1 X82.079 Y129.824 E.03257
M73 P82 R2
G3 X89.469 Y49.393 I7.921 J-39.827 E3.5466
G1 X90.354 Y49.392 E.02636
G3 X83.998 Y130.158 I-.354 J40.605 E3.96877
G1 X83.214 Y130.027 E.02368
; WIPE_START
M204 S6000
G1 X82.079 Y129.824 E-.43826
G1 X81.252 Y129.641 E-.32174
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X81.693 Y122.022 Z1.6 F42000
G1 X86.116 Y45.623 Z1.6
G1 Z1.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F5895.652
M204 S6000
G3 X90.075 Y45.452 I3.894 J44.377 E.12748
G1 X90.584 Y45.456 E.01636
G3 X86.056 Y45.628 I-.574 J44.544 E8.85478
M204 S250
G1 X86.083 Y45.232 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6364.704
M204 S5000
G3 X90.076 Y45.06 I3.927 J44.768 E.11909
G1 X90.589 Y45.064 E.01528
G3 X86.023 Y45.237 I-.579 J44.936 E8.27447
; WIPE_START
M204 S6000
M73 P83 R2
G1 X87.844 Y45.112 E-.69362
G1 X88.018 Y45.106 E-.06638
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




G1 X134.102 Y87.903 F42000
G1 Z1.2
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F6364.866
M204 S6000
G2 X125.148 Y116.727 I-44.101 J2.103 E7.34527
G2 X134.105 Y87.963 I-35.179 J-26.731 E.91571
M204 S10000
G1 X133.726 Y87.921 F42000
G1 F6364.866
M204 S6000
G2 X124.848 Y116.499 I-43.724 J2.085 E7.28258
G2 X133.728 Y87.981 I-34.879 J-26.503 E.90787
M204 S10000
G1 X133.349 Y87.939 F42000
G1 F6364.866
M204 S6000
G2 X125.224 Y115.356 I-43.347 J2.067 E7.25368
G2 X133.352 Y87.999 I-35.211 J-25.346 E.86618
; WIPE_START
G1 X133.398 Y89.439 E-.5474
G1 X133.398 Y89.998 E-.2126
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X127.546 Y85.099 Z1.6 F42000
G1 X84.419 Y48.996 Z1.6
G1 Z1.2
G1 E.8 F1800
G1 F6364.866
M204 S6000
G3 X90.543 Y48.621 I5.464 J39.101 E.18292
G1 X91.442 Y48.631 E.02679
G3 X52.796 Y108.148 I-1.449 J41.365 E5.20674
M73 P84 R2
G1 X52.422 Y107.331 E.02677
G3 X49.97 Y100.539 I37.598 J-17.41 E.21536
G3 X84.36 Y49.004 I40.018 J-10.537 E2.08537
; WIPE_START
G1 X83.342 Y49.145 E-.3907
G1 X82.386 Y49.324 E-.3693
; WIPE_END
M73 P84 R1
G1 E-.04 F1800
M204 S10000
G1 X78.048 Y55.604 Z1.6 F42000
G1 X48.958 Y97.71 Z1.6
G1 Z1.2
G1 E.8 F1800
G1 F6364.866
M204 S6000
G3 X48.4 Y93.645 I34.939 J-6.872 E.12228
G3 X48.306 Y92.537 I18.642 J-2.137 E.03313
G1 X48.232 Y90.555 E.05907
G3 X48.609 Y84.374 I43.149 J-.47 E.1846
G1 X48.754 Y83.471 E.02723
G3 X48.93 Y82.376 I18.875 J2.481 E.03304
G1 X49.339 Y80.433 E.05914
G3 X95.089 Y131.46 I40.657 J9.57 E5.42302
G1 X94.555 Y131.513 E.016
M73 P85 R1
G3 X48.97 Y97.768 I-4.568 J-41.491 E1.85726
M204 S10000
G1 X48.588 Y97.779 F42000
G1 F6364.866
M204 S6000
G3 X48.024 Y93.677 I35.313 J-6.942 E.1234
G3 X47.929 Y92.551 I18.893 J-2.16 E.03367
G1 X47.855 Y90.564 E.05922
G3 X110.775 Y126.672 I42.143 J-.561 E5.28534
G3 X48.599 Y97.838 I-20.766 J-36.674 E2.38376
M204 S10000
G1 X48.184 Y97.855 F42000
; LINE_WIDTH: 0.48265
G1 F5457.893
M204 S6000
G3 X80.7 Y131.526 I41.821 J-7.85 E7.56513
G3 X48.196 Y97.914 I9.325 J-41.541 E1.71939
M204 S10000
G1 X47.946 Y98.902 F42000
; LINE_WIDTH: 0.482941
G1 F5454.294
M204 S6000
G1 X48.154 Y99.857 E.03399
G2 X47.538 Y83.279 I41.843 J-9.857 E8.80809
G2 X47.934 Y98.843 I42.373 J6.707 E.54416
; CHANGE_LAYER
; Z_HEIGHT: 1.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F5454.294
G1 X47.748 Y97.934 E-.35256
G1 X47.565 Y96.911 E-.39501
M73 P86 R1
G1 X47.56 Y96.878 E-.01243
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 7/7
; update layer progress
M73 L7
M991 S0 P6 ;notify layer change
; OBJECT_ID: 15
M204 S10000
G17
G3 Z1.6 I-.829 J.891 P1  F42000
G1 X83.162 Y130.018 Z1.6
G1 Z1.4
G1 E.8 F1800
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6364.704
M204 S5000
G1 X82.251 Y129.863 E.02751
G3 X89.469 Y49.393 I7.749 J-39.863 E3.55209
G1 X90.354 Y49.392 E.02636
G3 X84.173 Y130.189 I-.354 J40.608 E3.96377
G1 X83.221 Y130.028 E.02875
; WIPE_START
M204 S6000
G1 X82.251 Y129.863 E-.37373
G1 X81.258 Y129.646 E-.38627
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X81.694 Y122.026 Z1.8 F42000
G1 X86.083 Y45.232 Z1.8
G1 Z1.4
G1 E.8 F1800
G1 F6364.704
M204 S5000
G3 X90.032 Y45.06 I3.923 J44.768 E.11779
G1 X90.589 Y45.064 E.01658
G3 X86.023 Y45.237 I-.583 J44.936 E8.27448
; WIPE_START
M204 S6000
G1 X87.844 Y45.112 E-.69362
G1 X88.018 Y45.106 E-.06638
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




M73 P87 R1
G1 X116.975 Y54.318 F42000
G1 Z1.4
G1 E.8 F1800
; FEATURE: Top surface
G1 F6364.704
M204 S2000
G1 X125.681 Y63.023 E.36672
; WIPE_START
M204 S6000
G1 X124.267 Y61.609 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X127.029 Y64.904 Z1.8 F42000
G1 Z1.4
G1 E.8 F1800
G1 F6364.704
M204 S2000
G1 X115.103 Y52.978 E.50238
; WIPE_START
M204 S6000
G1 X116.517 Y54.393 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X113.583 Y51.992 Z1.8 F42000
G1 Z1.4
G1 E.8 F1800
G1 F6364.704
M204 S2000
G1 X128.008 Y66.417 E.60765
; WIPE_START
M204 S6000
G1 X126.594 Y65.003 E-.76
; WIPE_END
M73 P88 R1
G1 E-.04 F1800
M204 S10000
G1 X128.796 Y67.739 Z1.8 F42000
G1 Z1.4
G1 E.8 F1800
G1 F6364.704
M204 S2000
G1 X112.261 Y51.204 E.69653
; WIPE_START
M204 S6000
G1 X113.676 Y52.618 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X111.066 Y50.541 Z1.8 F42000
G1 Z1.4
G1 E.8 F1800
G1 F6364.704
M204 S2000
G1 X129.456 Y68.931 E.77468
G1 X130.028 Y70.037
G1 X109.965 Y49.974 E.84513
G1 X108.934 Y49.476
G1 X130.524 Y71.066 E.90945
G1 X130.965 Y72.04
G1 X107.958 Y49.033 E.96916
G1 X107.033 Y48.641
G1 X131.361 Y72.97 E1.02482
G1 X131.706 Y73.847
G1 X106.143 Y48.285 E1.07682
G1 X105.291 Y47.966
G1 X115.289 Y57.964 E.42119
; WIPE_START
M204 S6000
G1 X113.875 Y56.55 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X113.246 Y56.454 Z1.8 F42000
G1 Z1.4
G1 E.8 F1800
G1 F6364.704
M204 S2000
G1 X104.463 Y47.671 E.36998
G1 X103.668 Y47.409
G1 X111.693 Y55.434 E.33804
; WIPE_START
M204 S6000
G1 X110.278 Y54.02 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X110.338 Y54.612 Z1.8 F42000
G1 Z1.4
G1 E.8 F1800
G1 F6364.704
M204 S2000
G1 X102.894 Y47.169 E.31356
G1 X102.143 Y46.951
G1 X109.164 Y53.971 E.29575
G1 X108.056 Y53.397
G1 X101.405 Y46.746 E.28016
G1 X100.694 Y46.568
G1 X107.037 Y52.911 E.2672
G1 X106.093 Y52.501
G1 X99.992 Y46.4 E.25701
G1 X99.305 Y46.246
G1 X105.171 Y52.112 E.2471
G1 X104.311 Y51.785
G1 X98.639 Y46.113 E.23892
G1 X97.979 Y45.987
G1 X103.469 Y51.476 E.23125
G1 X102.658 Y51.198
G1 X97.333 Y45.874 E.22429
G1 X96.702 Y45.776
G1 X101.877 Y50.951 E.21802
G1 X101.12 Y50.727
G1 X96.075 Y45.682 E.21252
G1 X95.465 Y45.605
G1 X100.401 Y50.541 E.20792
M73 P89 R1
G1 X99.684 Y50.357
G1 X94.861 Y45.535 E.20316
G1 X94.268 Y45.475
G1 X98.98 Y50.187 E.19851
G1 X98.309 Y50.049
G1 X93.681 Y45.421 E.19494
G1 X93.105 Y45.379
G1 X97.637 Y49.911 E.19092
G1 X96.984 Y49.79
G1 X92.534 Y45.341 E.18743
G1 X91.973 Y45.313
G1 X96.352 Y49.692 E.18446
G1 X95.72 Y49.593
G1 X91.42 Y45.293 E.18113
G1 X90.872 Y45.279
G1 X95.101 Y49.507 E.17813
G1 X94.504 Y49.443
G1 X90.331 Y45.271 E.17577
G1 X89.796 Y45.269
G1 X93.906 Y49.379 E.17312
G1 X93.312 Y49.319
G1 X89.27 Y45.277 E.17028
G1 X88.748 Y45.288
G1 X92.746 Y49.285 E.16839
G1 X92.179 Y49.252
G1 X88.232 Y45.305 E.16628
G1 X87.723 Y45.329
G1 X91.612 Y49.219 E.16384
G1 X91.064 Y49.204
G1 X87.215 Y45.355 E.16212
G1 X86.719 Y45.392
G1 X90.525 Y49.198 E.16032
G1 X89.986 Y49.192
G1 X86.223 Y45.429 E.15852
G1 X85.735 Y45.474
G1 X89.448 Y49.187 E.15641
G1 X88.931 Y49.204
G1 X85.249 Y45.522 E.1551
G1 X84.772 Y45.577
G1 X88.415 Y49.22 E.15347
G1 X87.899 Y49.237
G1 X84.296 Y45.635 E.15173
G1 X83.825 Y45.697
G1 X87.402 Y49.274 E.15066
G1 X86.906 Y49.312
G1 X83.36 Y45.766 E.14938
G1 X82.897 Y45.836
G1 X86.411 Y49.35 E.14801
G1 X85.916 Y49.388
G1 X82.442 Y45.914 E.14631
G1 X81.987 Y45.993
G1 X85.441 Y49.447 E.1455
G1 X84.967 Y49.506
G1 X81.539 Y46.078 E.14441
G1 X81.094 Y46.166
G1 X84.493 Y49.565 E.14318
G1 X84.019 Y49.624
G1 X80.651 Y46.256 E.14188
G1 X80.215 Y46.354
G1 X83.559 Y49.697 E.14085
G1 X83.101 Y49.772
G1 X79.78 Y46.451 E.1399
G1 X79.352 Y46.557
G1 X82.648 Y49.853 E.13885
G1 X82.2 Y49.938
G1 X78.925 Y46.663 E.13795
G1 X78.501 Y46.772
G1 X81.755 Y50.026 E.1371
G1 X81.321 Y50.126
G1 X78.082 Y46.887 E.13643
G1 X77.664 Y47.002
G1 X80.887 Y50.225 E.13576
G1 X80.453 Y50.324
G1 X77.254 Y47.125 E.13475
G1 X76.844 Y47.249
G1 X80.019 Y50.423 E.13373
G1 X79.598 Y50.535
G1 X76.437 Y47.374 E.13315
G1 X76.035 Y47.506
G1 X79.179 Y50.65 E.13242
G1 X78.76 Y50.764
G1 X75.633 Y47.637 E.1317
G1 X75.239 Y47.777
G1 X78.347 Y50.884 E.1309
G1 X77.938 Y51.009
G1 X74.845 Y47.916 E.13028
G1 X74.453 Y48.057
G1 X77.531 Y51.135 E.12964
G1 X77.135 Y51.272
G1 X74.068 Y48.205 E.1292
G1 X73.682 Y48.353
G1 X76.739 Y51.409 E.12875
G1 X76.343 Y51.546
G1 X73.3 Y48.503 E.12819
G1 X72.923 Y48.66
G1 X75.947 Y51.684 E.12739
G1 X75.556 Y51.826
G1 X72.546 Y48.816 E.12679
G1 X72.172 Y48.975
G1 X75.172 Y51.975 E.12636
G1 X74.788 Y52.124
G1 X71.803 Y49.139 E.12575
G1 X71.433 Y49.303
G1 X74.41 Y52.28 E.12542
G1 X74.035 Y52.438
G1 X71.071 Y49.474 E.12486
G1 X70.708 Y49.645
G1 X73.661 Y52.597 E.12438
G1 X73.297 Y52.766
G1 X70.347 Y49.817 E.12425
G1 X69.992 Y49.995
G1 X72.932 Y52.935 E.12384
G1 X72.568 Y53.104
G1 X69.638 Y50.174 E.12343
G1 X69.285 Y50.354
G1 X72.204 Y53.273 E.12296
G1 X71.843 Y53.446
G1 X68.937 Y50.54 E.12243
M73 P90 R1
G1 X68.589 Y50.725
G1 X71.493 Y53.629 E.12232
G1 X71.143 Y53.813
G1 X68.247 Y50.916 E.12201
G1 X67.906 Y51.109
G1 X70.793 Y53.996 E.12161
G1 X70.443 Y54.179
G1 X67.566 Y51.301 E.12122
G1 X67.23 Y51.499
G1 X70.097 Y54.366 E.12075
G1 X69.757 Y54.56
G1 X66.897 Y51.699 E.12049
G1 X66.564 Y51.9
G1 X69.418 Y54.754 E.12023
G1 X69.083 Y54.952
G1 X66.236 Y52.104 E.11996
G1 X65.909 Y52.311
G1 X68.751 Y55.153 E.11972
G1 X68.42 Y55.355
G1 X65.584 Y52.519 E.11944
G1 X65.264 Y52.733
G1 X68.097 Y55.565 E.1193
G1 X67.775 Y55.777
G1 X64.945 Y52.946 E.11923
G1 X64.626 Y53.161
G1 X67.454 Y55.989 E.1191
G1 X67.132 Y56.2
G1 X64.313 Y53.381 E.11875
G1 X64 Y53.601
G1 X66.811 Y56.412 E.1184
G1 X66.499 Y56.634
G1 X63.691 Y53.825 E.11831
G1 X63.384 Y54.052
G1 X66.191 Y56.859 E.11824
G1 X65.883 Y57.084
G1 X63.078 Y54.279 E.11816
G1 X62.775 Y54.509
G1 X65.574 Y57.309 E.11794
G1 X65.266 Y57.534
G1 X62.475 Y54.743 E.11757
G1 X62.176 Y54.977
G1 X64.966 Y57.767 E.11754
G1 X64.671 Y58.005
G1 X61.879 Y55.214 E.1176
G1 X61.586 Y55.454
G1 X64.376 Y58.243 E.1175
G1 X64.08 Y58.481
G1 X61.293 Y55.694 E.1174
G1 X61.006 Y55.94
G1 X63.785 Y58.719 E.11707
G1 X63.495 Y58.962
G1 X60.72 Y56.187 E.1169
G1 X60.433 Y56.434
G1 X63.209 Y59.21 E.11695
G1 X62.924 Y59.458
G1 X60.152 Y56.686 E.11678
G1 X59.872 Y56.94
G1 X62.643 Y59.71 E.11672
G1 X62.365 Y59.965
G1 X59.593 Y57.193 E.11677
G1 X59.318 Y57.451
G1 X62.087 Y60.22 E.11664
G1 X61.816 Y60.483
G1 X59.045 Y57.712 E.11676
G1 X58.772 Y57.972
G1 X61.548 Y60.748 E.11694
G1 X61.28 Y61.013
G1 X58.505 Y58.239 E.11687
G1 X58.238 Y58.505
G1 X61.011 Y61.278 E.1168
G1 X60.743 Y61.543
G1 X57.972 Y58.772 E.11672
G1 X57.712 Y59.045
G1 X60.482 Y61.815 E.11671
G1 X60.227 Y62.093
G1 X57.451 Y59.318 E.11691
G1 X57.193 Y59.593
G1 X59.971 Y62.371 E.11701
G1 X59.716 Y62.649
G1 X56.939 Y59.872 E.11694
G1 X56.686 Y60.152
G1 X59.46 Y62.926 E.11687
G1 X59.209 Y63.208
G1 X56.434 Y60.433 E.11689
G1 X56.187 Y60.72
G1 X58.963 Y63.496 E.11694
G1 X58.717 Y63.783
G1 X55.94 Y61.006 E.11699
G1 X55.694 Y61.293
G1 X58.477 Y64.076 E.1172
G1 X58.239 Y64.372
G1 X55.454 Y61.586 E.11733
G1 X55.213 Y61.879
G1 X58.002 Y64.667 E.11745
G1 X57.764 Y64.963
G1 X54.977 Y62.176 E.11742
G1 X54.743 Y62.475
G1 X57.536 Y65.269 E.11766
G1 X57.31 Y65.576
G1 X54.509 Y62.775 E.11799
G1 X54.279 Y63.078
G1 X57.084 Y65.883 E.11816
G1 X56.858 Y66.19
G1 X54.052 Y63.384 E.11819
G1 X53.825 Y63.691
G1 X56.632 Y66.497 E.11821
G1 X56.415 Y66.813
G1 X53.601 Y64 E.11851
G1 X53.381 Y64.313
G1 X56.202 Y67.133 E.11881
G1 X55.989 Y67.454
G1 X53.161 Y64.626 E.11911
G1 X52.946 Y64.945
G1 X55.776 Y67.774 E.11918
G1 X55.563 Y68.094
G1 X52.733 Y65.264 E.11921
G1 X52.519 Y65.584
G1 X55.357 Y68.422 E.11954
G1 X55.156 Y68.755
G1 X52.311 Y65.909 E.11985
G1 X52.104 Y66.236
G1 X54.956 Y69.087 E.12011
G1 X54.755 Y69.419
G1 X51.9 Y66.564 E.12028
G1 X51.699 Y66.897
G1 X54.56 Y69.758 E.1205
G1 X54.372 Y70.103
G1 X51.499 Y67.23 E.121
G1 X51.301 Y67.566
G1 X54.184 Y70.448 E.12141
G1 X53.995 Y70.793
G1 X51.109 Y67.906 E.1216
G1 X50.916 Y68.247
G1 X53.807 Y71.138 E.12178
G1 X53.624 Y71.488
G1 X50.725 Y68.59 E.12211
G1 X50.54 Y68.937
G1 X53.447 Y71.844 E.12246
G1 X53.269 Y72.2
G1 X50.354 Y69.285 E.12281
G1 X50.174 Y69.638
G1 X53.098 Y72.562 E.12318
G1 X52.929 Y72.926
G1 X49.995 Y69.992 E.12357
G1 X49.817 Y70.347
M73 P91 R1
G1 X52.761 Y73.291 E.12402
G1 X52.602 Y73.666
G1 X49.645 Y70.708 E.1246
G1 X49.474 Y71.071
G1 X52.444 Y74.041 E.12513
G1 X52.286 Y74.416
G1 X49.303 Y71.433 E.12566
G1 X49.139 Y71.802
G1 X52.128 Y74.791 E.12591
G1 X51.975 Y75.171
G1 X48.975 Y72.172 E.12635
G1 X48.816 Y72.546
G1 X51.832 Y75.562 E.12705
G1 X51.689 Y75.952
G1 X48.66 Y72.923 E.1276
G1 X48.503 Y73.3
G1 X51.546 Y76.342 E.12816
G1 X51.403 Y76.732
G1 X48.353 Y73.682 E.12848
G1 X48.205 Y74.068
G1 X51.267 Y77.13 E.12902
G1 X51.137 Y77.533
G1 X48.057 Y74.453 E.12974
G1 X47.916 Y74.845
G1 X51.007 Y77.936 E.13021
G1 X50.885 Y78.348
G1 X47.775 Y75.238 E.13099
G1 X47.639 Y75.635
G1 X50.763 Y78.759 E.13159
G1 X50.649 Y79.178
G1 X47.507 Y76.036 E.13236
G1 X47.375 Y76.437
G1 X50.54 Y79.603 E.13335
G1 X50.431 Y80.027
G1 X47.249 Y76.844 E.13407
G1 X47.125 Y77.254
G1 X50.323 Y80.452 E.13469
G1 X50.216 Y80.879
G1 X47.002 Y77.665 E.13539
G1 X46.887 Y78.083
G1 X50.125 Y81.321 E.13641
G1 X50.034 Y81.763
G1 X46.772 Y78.501 E.13743
G1 X46.663 Y78.925
G1 X49.943 Y82.205 E.13817
G1 X49.852 Y82.648
G1 X46.557 Y79.352 E.13882
G1 X46.451 Y79.78
G1 X49.776 Y83.105 E.14009
G1 X49.704 Y83.566
G1 X46.353 Y80.215 E.14116
G1 X46.256 Y80.651
G1 X49.632 Y84.028 E.14224
G1 X49.56 Y84.489
G1 X46.166 Y81.095 E.14297
G1 X46.078 Y81.54
G1 X49.498 Y84.96 E.14407
G1 X49.441 Y85.436
G1 X45.993 Y81.987 E.14528
G1 X45.914 Y82.443
G1 X49.389 Y85.917 E.14638
G1 X49.344 Y86.406
G1 X45.836 Y82.898 E.14779
G1 X45.765 Y83.36
G1 X49.303 Y86.898 E.14901
G1 X49.275 Y87.403
G1 X45.697 Y83.825 E.15073
G1 X45.636 Y84.297
G1 X49.248 Y87.909 E.15216
G1 X49.22 Y88.415
G1 X45.577 Y84.772 E.15345
G1 X45.522 Y85.249
G1 X49.2 Y88.928 E.15497
G1 X49.197 Y89.458
G1 X45.474 Y85.735 E.15684
G1 X45.429 Y86.223
G1 X49.194 Y89.988 E.1586
G1 X49.19 Y90.518
G1 X45.392 Y86.719 E.16
G1 X45.355 Y87.216
G1 X49.203 Y91.064 E.16212
G1 X49.226 Y91.62
G1 X45.329 Y87.723 E.16418
G1 X45.305 Y88.232
G1 X49.25 Y92.177 E.16618
G1 X49.276 Y92.737
G1 X45.287 Y88.748 E.16802
G1 X45.275 Y89.269
G1 X49.329 Y93.322 E.17076
G1 X49.381 Y93.908
G1 X45.271 Y89.798 E.17312
G1 X45.271 Y90.332
G1 X49.434 Y94.494 E.17534
G1 X49.506 Y95.099
G1 X45.278 Y90.872 E.1781
G1 X45.291 Y91.418
G1 X49.585 Y95.712 E.18086
G1 X49.685 Y96.345
G1 X45.314 Y91.975 E.18411
G1 X45.341 Y92.535
G1 X49.785 Y96.979 E.1872
G1 X49.911 Y97.637
G1 X45.379 Y93.105 E.19091
G1 X45.421 Y93.681
G1 X50.041 Y98.301 E.19461
G1 X50.19 Y98.983
G1 X45.474 Y94.267 E.19867
G1 X45.532 Y94.859
G1 X50.361 Y99.687 E.2034
G1 X50.531 Y100.391
G1 X45.606 Y95.466 E.20746
G1 X45.682 Y96.075
G1 X50.741 Y101.134 E.21308
G1 X50.963 Y101.889
G1 X45.776 Y96.702 E.21848
G1 X45.874 Y97.334
G1 X51.197 Y102.656 E.2242
G1 X51.465 Y103.458
G1 X45.989 Y97.981 E.23069
G1 X46.116 Y98.642
G1 X51.77 Y104.296 E.23818
G1 X52.123 Y105.183
G1 X46.26 Y99.319 E.24701
G1 X46.404 Y99.996
G1 X52.489 Y106.081 E.25633
G1 X52.929 Y107.055
G1 X46.568 Y100.694 E.26795
G1 X46.746 Y101.405
G1 X53.39 Y108.049 E.27988
; WIPE_START
M204 S6000
G1 X51.976 Y106.635 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X53.975 Y109.167 Z1.8 F42000
G1 Z1.4
G1 E.8 F1800
G1 F6364.704
M204 S2000
G1 X46.95 Y102.142 E.29592
G1 X47.177 Y102.902
M73 P92 R1
G1 X54.617 Y110.342 E.31341
; WIPE_START
M204 S6000
G1 X53.202 Y108.928 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X55.41 Y111.669 Z1.8 F42000
G1 Z1.4
G1 E.8 F1800
G1 F6364.704
M204 S2000
G1 X47.422 Y103.681 E.33649
G1 X47.671 Y104.463
G1 X56.446 Y113.238 E.36968
; WIPE_START
M204 S6000
G1 X55.032 Y111.824 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X57.949 Y115.274 Z1.8 F42000
G1 Z1.4
G1 E.8 F1800
G1 F6364.704
M204 S2000
G1 X47.964 Y105.289 E.42064
; WIPE_START
M204 S6000
G1 X49.378 Y106.703 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X55.983 Y102.879 Z1.8 F42000
G1 X121.99 Y64.665 Z1.8
G1 Z1.4
G1 E.8 F1800
G1 F6364.704
M204 S2000
G1 X132.025 Y74.7 E.4227
G1 X132.326 Y75.534
M73 P92 R0
G1 X123.56 Y66.768 E.36928
; WIPE_START
M204 S6000
G1 X124.974 Y68.182 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X124.589 Y68.33 Z1.8 F42000
G1 Z1.4
G1 E.8 F1800
G1 F6364.704
M204 S2000
G1 X132.594 Y76.335 E.33721
G1 X132.83 Y77.105
G1 X125.384 Y69.658 E.31368
; WIPE_START
M204 S6000
G1 X126.798 Y71.072 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X126.025 Y70.833 Z1.8 F42000
G1 Z1.4
G1 E.8 F1800
G1 F6364.704
M204 S2000
G1 X133.05 Y77.857 E.2959
G1 X133.254 Y78.595
G1 X126.61 Y71.951 E.27988
G1 X127.071 Y72.945
G1 X133.432 Y79.306 E.26795
G1 X133.596 Y80.004
G1 X127.513 Y73.921 E.25626
G1 X127.886 Y74.827
G1 X133.74 Y80.681 E.24661
G1 X133.884 Y81.358
G1 X128.218 Y75.692 E.2387
G1 X128.52 Y76.527
G1 X134.012 Y82.019 E.23134
G1 X134.126 Y82.666
G1 X128.797 Y77.338 E.22445
G1 X129.035 Y78.109
G1 X134.224 Y83.298 E.21859
G1 X134.318 Y83.925
G1 X129.272 Y78.88 E.21255
G1 X129.47 Y79.61
G1 X134.395 Y84.535 E.20747
G1 X134.466 Y85.139
G1 X129.651 Y80.324 E.20282
G1 X129.818 Y81.025
G1 X134.525 Y85.732 E.19831
G1 X134.579 Y86.319
G1 X129.952 Y81.692 E.1949
G1 X130.086 Y82.36
G1 X134.621 Y86.895 E.19104
G1 X134.659 Y87.466
G1 X130.215 Y83.022 E.18718
G1 X130.321 Y83.661
G1 X134.687 Y88.027 E.18393
G1 X134.707 Y88.58
G1 X130.409 Y84.283 E.18104
G1 X130.493 Y84.9
G1 X134.721 Y89.128 E.1781
G1 X134.729 Y89.669
G1 X130.566 Y85.506 E.17534
G1 X130.629 Y86.102
G1 X134.729 Y90.202 E.1727
G1 X134.725 Y90.732
G1 X130.679 Y86.686 E.17044
G1 X130.725 Y87.264
G1 X134.713 Y91.252 E.16799
G1 X134.695 Y91.768
G1 X130.75 Y87.823 E.16618
G1 X130.774 Y88.38
G1 X134.671 Y92.277 E.16418
G1 X134.645 Y92.785
G1 X130.797 Y88.936 E.16212
G1 X130.812 Y89.485
G1 X134.609 Y93.282 E.15996
G1 X134.572 Y93.778
G1 X130.814 Y90.02 E.15828
G1 X130.812 Y90.551
G1 X134.525 Y94.264 E.15643
G1 X134.478 Y94.751
G1 X130.8 Y91.073 E.15494
G1 X130.783 Y91.589
G1 X134.423 Y95.228 E.15333
G1 X134.364 Y95.703
G1 X130.753 Y92.092 E.15212
G1 X130.724 Y92.596
G1 X134.303 Y96.175 E.15078
G1 X134.235 Y96.64
G1 X130.694 Y93.099 E.14915
G1 X130.655 Y93.594
G1 X134.164 Y97.103 E.1478
G1 X134.086 Y97.558
G1 X130.605 Y94.077 E.1466
G1 X130.556 Y94.561
G1 X134.007 Y98.013 E.1454
G1 X133.923 Y98.461
G1 X130.504 Y95.042 E.14401
G1 X130.441 Y95.513
G1 X133.835 Y98.907 E.14296
G1 X133.743 Y99.348
G1 X130.375 Y95.98 E.14186
G1 X130.3 Y96.439
G1 X133.646 Y99.784 E.14093
M73 P93 R0
G1 X133.549 Y100.22
G1 X130.226 Y96.897 E.13999
G1 X130.148 Y97.352
G1 X133.443 Y100.648 E.13882
G1 X133.337 Y101.075
G1 X130.057 Y97.795 E.13817
G1 X129.966 Y98.237
G1 X133.228 Y101.499 E.13743
G1 X133.113 Y101.918
G1 X129.875 Y98.679 E.13642
G1 X129.784 Y99.121
G1 X132.998 Y102.336 E.1354
G1 X132.875 Y102.746
G1 X129.677 Y99.548 E.13468
G1 X129.569 Y99.973
G1 X132.751 Y103.156 E.13407
G1 X132.625 Y103.563
G1 X129.46 Y100.397 E.13335
G1 X129.351 Y100.822
G1 X132.493 Y103.964 E.13236
G1 X132.361 Y104.365
G1 X129.237 Y101.241 E.13159
G1 X129.115 Y101.653
G1 X132.225 Y104.762 E.13099
G1 X132.085 Y105.155
G1 X128.993 Y102.064 E.13022
G1 X128.863 Y102.467
G1 X131.943 Y105.547 E.12973
G1 X131.795 Y105.932
G1 X128.733 Y102.87 E.12901
G1 X128.597 Y103.268
G1 X131.647 Y106.318 E.12848
G1 X131.497 Y106.7
G1 X128.454 Y103.658 E.12816
G1 X128.311 Y104.048
G1 X131.34 Y107.077 E.1276
G1 X131.184 Y107.454
G1 X128.168 Y104.438 E.12705
G1 X128.025 Y104.829
G1 X131.025 Y107.828 E.12635
G1 X130.861 Y108.198
G1 X127.872 Y105.209 E.1259
G1 X127.714 Y105.584
G1 X130.697 Y108.567 E.12566
G1 X130.526 Y108.929
G1 X127.556 Y105.959 E.12513
G1 X127.397 Y106.334
G1 X130.355 Y109.292 E.1246
G1 X130.184 Y109.653
G1 X127.239 Y106.709 E.12403
G1 X127.071 Y107.074
G1 X130.005 Y110.008 E.1236
G1 X129.827 Y110.364
G1 X126.902 Y107.438 E.12324
G1 X126.731 Y107.8
G1 X129.645 Y110.714 E.12275
G1 X129.46 Y111.062
G1 X126.553 Y108.156 E.12242
G1 X126.376 Y108.512
G1 X129.274 Y111.41 E.1221
G1 X129.084 Y111.753
G1 X126.193 Y108.862 E.12178
G1 X126.005 Y109.207
G1 X128.891 Y112.094 E.1216
G1 X128.699 Y112.434
G1 X125.816 Y109.552 E.12141
G1 X125.628 Y109.897
G1 X128.501 Y112.77 E.12102
G1 X128.302 Y113.104
G1 X125.44 Y110.242 E.12055
G1 X125.245 Y110.581
G1 X128.101 Y113.436 E.12029
G1 X127.894 Y113.763
G1 X125.044 Y110.913 E.12006
G1 X124.844 Y111.246
G1 X127.688 Y114.09 E.11983
G1 X127.481 Y114.416
G1 X124.643 Y111.578 E.11954
G1 X124.437 Y111.906
G1 X127.267 Y114.736 E.11921
G1 X127.054 Y115.055
G1 X124.224 Y112.226 E.11918
G1 X124.011 Y112.546
G1 X126.839 Y115.374 E.11911
G1 X126.619 Y115.687
G1 X123.798 Y112.867 E.11881
G1 X123.585 Y113.187
G1 X126.399 Y116 E.11851
G1 X126.175 Y116.31
G1 X123.369 Y113.504 E.11817
G1 X123.147 Y113.815
G1 X125.948 Y116.616 E.11799
G1 X125.721 Y116.922
G1 X122.924 Y114.126 E.11782
G1 X122.694 Y114.429
G1 X125.491 Y117.225 E.11781
G1 X125.257 Y117.525
G1 X122.464 Y114.732 E.11766
G1 X122.234 Y115.035
G1 X125.023 Y117.824 E.11751
G1 X124.786 Y118.121
G1 X122.001 Y115.336 E.11731
G1 X121.763 Y115.63
G1 X124.545 Y118.413 E.11722
G1 X124.304 Y118.705
G1 X121.524 Y115.925 E.11712
G1 X121.283 Y116.217
G1 X124.061 Y118.995 E.11704
G1 X123.813 Y119.28
G1 X121.037 Y116.504 E.11694
G1 X120.791 Y116.792
G1 X123.565 Y119.566 E.11684
G1 X123.316 Y119.85
G1 X120.54 Y117.074 E.11692
G1 X120.284 Y117.352
G1 X123.061 Y120.128 E.11697
G1 X122.807 Y120.407
G1 X120.029 Y117.629 E.11702
G1 X119.773 Y117.907
G1 X122.548 Y120.682 E.1169
G1 X122.288 Y120.954
G1 X119.518 Y118.185 E.11668
G1 X119.258 Y118.458
G1 X122.027 Y121.227 E.11665
G1 X121.763 Y121.496
G1 X118.99 Y118.724 E.11678
G1 X118.723 Y118.99
G1 X121.495 Y121.762 E.11678
G1 X121.228 Y122.028
G1 X118.456 Y119.256 E.11678
G1 X118.187 Y119.52
G1 X120.955 Y122.288 E.11659
G1 X120.681 Y122.548
G1 X117.908 Y119.775 E.11681
G1 X117.629 Y120.029
G1 X120.408 Y122.807 E.11703
G1 X120.129 Y123.062
G1 X117.351 Y120.284 E.11702
M73 P94 R0
G1 X117.072 Y120.538
G1 X119.849 Y123.315 E.11697
G1 X119.567 Y123.566
G1 X116.793 Y120.792 E.11685
G1 X116.502 Y121.035
G1 X119.28 Y123.813 E.11705
G1 X118.994 Y124.06
G1 X116.21 Y121.276 E.11727
G1 X115.918 Y121.518
G1 X118.706 Y124.306 E.11745
G1 X118.413 Y124.545
G1 X115.627 Y121.759 E.11737
G1 X115.335 Y122.001
G1 X118.119 Y124.785 E.1173
G1 X117.826 Y125.025
G1 X115.035 Y122.234 E.11753
G1 X114.734 Y122.466
G1 X117.525 Y125.258 E.1176
G1 X117.225 Y125.491
G1 X114.432 Y122.698 E.11767
G1 X114.123 Y122.922
G1 X116.923 Y125.721 E.11792
G1 X116.616 Y125.948
G1 X113.814 Y123.147 E.11802
G1 X113.504 Y123.37
G1 X116.31 Y126.175 E.11818
G1 X116 Y126.398
G1 X113.187 Y123.586 E.11849
G1 X112.87 Y123.802
G1 X115.687 Y126.619 E.11868
G1 X115.374 Y126.839
G1 X112.552 Y124.018 E.11886
G1 X112.232 Y124.23
G1 X115.055 Y127.054 E.11894
G1 X114.735 Y127.267
G1 X111.906 Y124.438 E.11917
G1 X111.58 Y124.645
G1 X114.416 Y127.481 E.11944
G1 X114.09 Y127.688
G1 X111.248 Y124.847 E.1197
G1 X110.917 Y125.048
G1 X113.763 Y127.894 E.11991
G1 X113.436 Y128.101
G1 X110.582 Y125.246 E.12024
G1 X110.242 Y125.44
G1 X113.104 Y128.302 E.12053
G1 X112.77 Y128.501
G1 X109.903 Y125.634 E.12077
G1 X109.557 Y125.821
G1 X112.434 Y128.699 E.12121
G1 X112.094 Y128.891
G1 X109.207 Y126.004 E.12161
G1 X108.857 Y126.188
G1 X111.753 Y129.084 E.12201
G1 X111.41 Y129.274
G1 X108.507 Y126.371 E.12232
G1 X108.156 Y126.554
G1 X111.062 Y129.46 E.1224
G1 X110.714 Y129.645
G1 X107.796 Y126.727 E.1229
G1 X107.432 Y126.896
G1 X110.363 Y129.827 E.12348
G1 X110.008 Y130.005
G1 X107.068 Y127.065 E.12387
G1 X106.703 Y127.234
G1 X109.653 Y130.184 E.12425
G1 X109.292 Y130.355
G1 X106.339 Y127.403 E.12437
G1 X105.964 Y127.561
G1 X108.929 Y130.526 E.12493
G1 X108.567 Y130.697
G1 X105.586 Y127.716 E.12558
G1 X105.208 Y127.872
G1 X108.198 Y130.861 E.12593
G1 X107.828 Y131.025
G1 X104.83 Y128.027 E.12627
G1 X104.444 Y128.174
G1 X107.454 Y131.184 E.12681
G1 X107.077 Y131.34
G1 X104.056 Y128.32 E.12725
G1 X103.662 Y128.459
G1 X106.7 Y131.497 E.12798
G1 X106.317 Y131.647
G1 X103.265 Y128.595 E.12857
G1 X102.869 Y128.732
G1 X105.932 Y131.795 E.12905
G1 X105.547 Y131.943
G1 X102.468 Y128.865 E.12968
G1 X102.061 Y128.991
G1 X105.155 Y132.084 E.13031
G1 X104.762 Y132.225
G1 X101.655 Y129.117 E.13089
G1 X101.24 Y129.236
G1 X104.365 Y132.361 E.13165
G1 X103.964 Y132.493
G1 X100.824 Y129.353 E.13227
G1 X100.403 Y129.466
G1 X103.563 Y132.625 E.13311
G1 X103.155 Y132.751
G1 X99.974 Y129.57 E.13402
G1 X99.545 Y129.674
G1 X102.746 Y132.875 E.13484
G1 X102.336 Y132.998
G1 X99.115 Y129.778 E.13565
G1 X98.686 Y129.882
G1 X101.918 Y133.113 E.13612
G1 X101.499 Y133.228
G1 X98.24 Y129.969 E.1373
G1 X97.793 Y130.055
G1 X101.075 Y133.337 E.13825
G1 X100.648 Y133.443
G1 X97.345 Y130.141 E.13912
G1 X96.898 Y130.227
G1 X100.22 Y133.549 E.13995
G1 X99.784 Y133.646
G1 X96.441 Y130.303 E.14081
G1 X95.979 Y130.374
G1 X99.347 Y133.743 E.14189
G1 X98.907 Y133.835
G1 X95.513 Y130.441 E.14296
G1 X95.04 Y130.502
G1 X98.461 Y133.923 E.14411
G1 X98.013 Y134.008
G1 X94.565 Y130.56 E.14522
G1 X94.076 Y130.604
G1 X97.557 Y134.086 E.14667
G1 X97.102 Y134.164
G1 X93.586 Y130.648 E.14811
G1 X93.097 Y130.692
G1 X96.64 Y134.235 E.14924
G1 X96.175 Y134.303
G1 X92.605 Y130.733 E.1504
G1 X92.093 Y130.754
G1 X95.703 Y134.364 E.15209
G1 X95.228 Y134.423
G1 X91.581 Y130.775 E.15365
G1 X91.069 Y130.796
G1 X94.75 Y134.478 E.15509
G1 X94.264 Y134.525
G1 X90.551 Y130.812 E.15642
G1 X90.02 Y130.814
G1 X93.778 Y134.572 E.15829
G1 X93.282 Y134.609
G1 X89.484 Y130.812 E.15998
M73 P95 R0
G1 X88.937 Y130.797
G1 X92.785 Y134.645 E.16209
G1 X92.277 Y134.671
G1 X88.389 Y130.783 E.16378
G1 X87.826 Y130.754
G1 X91.768 Y134.695 E.16605
G1 X91.252 Y134.713
G1 X87.257 Y130.718 E.1683
G1 X86.688 Y130.682
G1 X90.731 Y134.725 E.17034
G1 X90.202 Y134.729
G1 X86.094 Y130.621 E.17305
G1 X85.496 Y130.557
G1 X89.668 Y134.729 E.17575
G1 X89.128 Y134.722
G1 X84.899 Y130.493 E.17816
G1 X84.28 Y130.407
G1 X88.582 Y134.709 E.18121
G1 X88.025 Y134.686
G1 X83.648 Y130.308 E.18439
G1 X83.016 Y130.21
G1 X87.465 Y134.659 E.18741
G1 X86.895 Y134.621
G1 X82.364 Y130.091 E.19083
G1 X81.697 Y129.957
G1 X86.319 Y134.579 E.19469
G1 X85.733 Y134.526
G1 X81.024 Y129.817 E.19838
G1 X80.328 Y129.655
G1 X85.141 Y134.468 E.20275
G1 X84.534 Y134.394
G1 X79.606 Y129.465 E.2076
G1 X78.88 Y129.273
G1 X83.925 Y134.318 E.21251
G1 X83.299 Y134.226
G1 X78.122 Y129.049 E.21808
G1 X77.342 Y128.801
G1 X82.664 Y134.124 E.2242
G1 X82.021 Y134.013
G1 X76.531 Y128.523 E.23125
G1 X75.689 Y128.215
G1 X81.362 Y133.888 E.23896
G1 X80.692 Y133.752
G1 X74.829 Y127.888 E.247
G1 X73.906 Y127.499
G1 X80.007 Y133.599 E.25699
G1 X79.306 Y133.432
G1 X72.963 Y127.089 E.2672
G1 X71.944 Y126.603
G1 X78.595 Y133.254 E.28017
G1 X77.86 Y133.052
G1 X70.836 Y126.028 E.29586
; WIPE_START
M204 S6000
G1 X72.25 Y127.443 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X69.662 Y125.388 Z1.8 F42000
G1 Z1.4
G1 E.8 F1800
G1 F6364.704
M204 S2000
G1 X77.104 Y132.829 E.31348
G1 X76.332 Y132.591
G1 X68.326 Y124.585 E.33724
; WIPE_START
M204 S6000
G1 X69.741 Y125.999 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X66.754 Y123.546 Z1.8 F42000
G1 Z1.4
G1 E.8 F1800
G1 F6364.704
M204 S2000
G1 X75.537 Y132.329 E.36998
G1 X74.712 Y132.037
G1 X64.715 Y122.041 E.42109
; WIPE_START
M204 S6000
G1 X66.13 Y123.455 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X71.344 Y129.029 Z1.8 F42000
G1 X73.855 Y131.714 Z1.8
G1 Z1.4
G1 E.8 F1800
G1 F6364.704
M204 S2000
G1 X48.286 Y106.145 E1.07706
G1 X48.641 Y107.033
G1 X72.967 Y131.359 E1.02471
G1 X72.042 Y130.967
G1 X49.033 Y107.958 E.96926
G1 X49.476 Y108.935
G1 X71.065 Y130.524 E.90944
G1 X70.036 Y130.028
G1 X49.974 Y109.966 E.84511
G1 X50.541 Y111.066
G1 X68.931 Y129.456 E.77467
; WIPE_START
M204 S6000
G1 X67.517 Y128.042 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X67.738 Y128.796 Z1.8 F42000
G1 Z1.4
G1 E.8 F1800
G1 F6364.704
M204 S2000
G1 X51.204 Y112.262 E.69651
; WIPE_START
M204 S6000
G1 X52.618 Y113.676 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X51.986 Y113.577 Z1.8 F42000
G1 Z1.4
G1 E.8 F1800
G1 F6364.704
M204 S2000
G1 X66.417 Y128.008 E.6079
; WIPE_START
M204 S6000
G1 X65.002 Y126.594 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X64.904 Y127.029 Z1.8 F42000
G1 Z1.4
G1 E.8 F1800
G1 F6364.704
M204 S2000
G1 X52.973 Y115.097 E.50259
; WIPE_START
M204 S6000
G1 X54.387 Y116.512 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X54.319 Y116.977 Z1.8 F42000
G1 Z1.4
G1 E.8 F1800
G1 F6364.704
M204 S2000
G1 X63.023 Y125.681 E.36663
; WIPE_START
M204 S6000
G1 X61.609 Y124.266 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X61.594 Y124.549 Z1.8 F42000
G1 Z1.4
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.108985
G1 F15000
M204 S6000
M73 P96 R0
G1 X61.262 Y124.248 E.00233
; LINE_WIDTH: 0.151535
G1 X60.833 Y123.85 E.00502
; LINE_WIDTH: 0.194948
G1 X60.404 Y123.452 E.00703
; LINE_WIDTH: 0.230704
G1 F12780.663
G1 X59.981 Y123.048 E.00868
; LINE_WIDTH: 0.258775
G1 F11118.597
G1 X59.557 Y122.644 E.00998
; LINE_WIDTH: 0.288835
G1 F9759.49
G3 X57.355 Y120.442 I72.433 J-74.634 E.0605
; LINE_WIDTH: 0.258734
G1 F11120.713
G1 X56.952 Y120.019 E.00997
; LINE_WIDTH: 0.230675
G1 F12782.669
G1 X56.548 Y119.596 E.00867
; LINE_WIDTH: 0.194961
G1 F15000
G1 X56.15 Y119.167 E.00703
; LINE_WIDTH: 0.151546
G1 X55.752 Y118.738 E.00502
; LINE_WIDTH: 0.108998
G1 X55.458 Y118.413 E.00229
; WIPE_START
G1 X55.752 Y118.738 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X61.339 Y123.938 Z1.8 F42000
G1 X63.919 Y126.339 Z1.8
G1 Z1.4
G1 E.8 F1800
; LINE_WIDTH: 0.0917676
G1 F15000
M204 S6000
G1 X63.87 Y126.298 E.00025
; LINE_WIDTH: 0.118652
G1 X63.607 Y126.072 E.00207
; LINE_WIDTH: 0.165185
G1 X63.345 Y125.846 E.00334
; LINE_WIDTH: 0.211718
G1 F14218.19
G1 X63.083 Y125.62 E.00461
; WIPE_START
G1 X63.345 Y125.846 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X65.608 Y127.495 Z1.8 F42000
G1 Z1.4
G1 E.8 F1800
; LINE_WIDTH: 0.111785
G1 F15000
M204 S6000
G1 X65.393 Y127.319 E.00151
; LINE_WIDTH: 0.159028
G1 X65.179 Y127.144 E.00254
; LINE_WIDTH: 0.206271
G1 F14692.359
G1 X64.965 Y126.968 E.00358
; WIPE_START
G1 X65.179 Y127.144 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X67.024 Y128.377 Z1.8 F42000
G1 Z1.4
G1 E.8 F1800
; LINE_WIDTH: 0.106269
G1 F15000
M204 S6000
G1 X66.902 Y128.282 E.00077
; LINE_WIDTH: 0.142465
G1 X66.78 Y128.187 E.00122
; LINE_WIDTH: 0.178661
G1 X66.658 Y128.091 E.00166
; LINE_WIDTH: 0.21211
G1 F14185.259
G1 X66.477 Y127.947 E.00309
; WIPE_START
G1 X66.658 Y128.091 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X68.286 Y129.105 Z1.8 F42000
G1 Z1.4
G1 E.8 F1800
; LINE_WIDTH: 0.110577
G1 F15000
M204 S6000
G1 X68.124 Y128.982 E.00109
; LINE_WIDTH: 0.155385
G1 X67.962 Y128.859 E.00181
; LINE_WIDTH: 0.200192
G1 X67.799 Y128.735 E.00253
; WIPE_START
G1 X67.962 Y128.859 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X69.441 Y129.727 Z1.8 F42000
G1 Z1.4
G1 E.8 F1800
; LINE_WIDTH: 0.110136
G1 F15000
M204 S6000
G1 X69.292 Y129.616 E.00099
; LINE_WIDTH: 0.154061
G1 X69.142 Y129.505 E.00163
; LINE_WIDTH: 0.197987
G1 X68.993 Y129.395 E.00228
; WIPE_START
G1 X69.142 Y129.505 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X71.517 Y130.735 Z1.8 F42000
G1 Z1.4
G1 E.8 F1800
; LINE_WIDTH: 0.0979188
G1 F15000
M204 S6000
G1 X71.455 Y130.692 E.00033
; LINE_WIDTH: 0.125578
G1 X71.346 Y130.616 E.00087
; LINE_WIDTH: 0.161381
G1 X71.236 Y130.539 E.00125
; LINE_WIDTH: 0.197185
G1 X71.127 Y130.462 E.00163
; WIPE_START
G1 X71.236 Y130.539 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X73.379 Y131.53 Z1.8 F42000
G1 Z1.4
G1 E.8 F1800
; LINE_WIDTH: 0.108512
G1 F15000
M204 S6000
G1 X73.263 Y131.452 E.00073
; LINE_WIDTH: 0.149196
G1 X73.146 Y131.374 E.00118
; LINE_WIDTH: 0.18988
G1 X73.029 Y131.296 E.00163
; WIPE_START
G1 X73.146 Y131.374 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X80.768 Y130.976 Z1.8 F42000
G1 X86.704 Y130.665 Z1.8
G1 Z1.4
G1 E.8 F1800
; LINE_WIDTH: 0.120496
G1 F15000
M204 S6000
G1 X86.485 Y130.746 E.00143
; WIPE_START
G1 X86.704 Y130.665 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X80.344 Y129.639 Z1.8 F42000
G1 Z1.4
G1 E.8 F1800
; LINE_WIDTH: 0.0903756
G1 F15000
M204 S6000
G1 X80.112 Y129.705 E.0009
; WIPE_START
G1 X80.344 Y129.639 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X73.844 Y127.561 Z1.8 F42000
G1 Z1.4
G1 E.8 F1800
; LINE_WIDTH: 0.192795
G1 F15000
M204 S6000
G1 X73.73 Y127.485 E.00162
; LINE_WIDTH: 0.156621
G1 X73.617 Y127.408 E.00123
; LINE_WIDTH: 0.125942
G1 X73.553 Y127.365 E.0005
; LINE_WIDTH: 0.100762
G1 X73.489 Y127.322 E.00035
; WIPE_START
G1 X73.553 Y127.365 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X71.883 Y126.665 Z1.8 F42000
G1 Z1.4
G1 E.8 F1800
; LINE_WIDTH: 0.19577
G1 F15000
M204 S6000
G1 X71.744 Y126.565 E.00206
; LINE_WIDTH: 0.152729
G1 X71.605 Y126.465 E.00148
; LINE_WIDTH: 0.109689
G1 X71.467 Y126.365 E.0009
M204 S10000
G1 X70.775 Y126.09 F42000
; LINE_WIDTH: 0.198918
G1 F15000
M204 S6000
G1 X70.62 Y125.974 E.00238
; LINE_WIDTH: 0.154618
G1 X70.466 Y125.858 E.0017
; LINE_WIDTH: 0.110317
G1 X70.311 Y125.743 E.00103
M204 S10000
G1 X69.675 Y125.375 F42000
; LINE_WIDTH: 0.173199
G1 F15000
M204 S6000
G1 X69.567 Y125.389 E.00112
; LINE_WIDTH: 0.198836
G1 X69.529 Y125.394 E.00047
; LINE_WIDTH: 0.199957
G1 X69.377 Y125.275 E.00239
; LINE_WIDTH: 0.155244
G1 X69.226 Y125.156 E.00171
; LINE_WIDTH: 0.110532
G1 X69.074 Y125.038 E.00103
M204 S10000
G1 X68.266 Y124.646 F42000
; LINE_WIDTH: 0.223703
G1 F13275.588
M204 S6000
G1 X68.179 Y124.578 E.00157
; LINE_WIDTH: 0.199046
G1 F15000
G1 X68 Y124.432 E.00285
; LINE_WIDTH: 0.154693
G1 X67.821 Y124.285 E.00204
; LINE_WIDTH: 0.11034
G1 X67.642 Y124.139 E.00123
; WIPE_START
G1 X67.821 Y124.285 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X66.694 Y123.607 Z1.8 F42000
G1 Z1.4
G1 E.8 F1800
; LINE_WIDTH: 0.220925
G1 F13482.784
M204 S6000
G1 X66.549 Y123.489 E.00262
; LINE_WIDTH: 0.191083
G1 F15000
G1 X66.344 Y123.313 E.00316
; LINE_WIDTH: 0.14992
G1 X66.139 Y123.138 E.00228
; LINE_WIDTH: 0.108757
G1 X65.934 Y122.963 E.0014
; WIPE_START
G1 X66.139 Y123.138 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X64.655 Y122.101 Z1.8 F42000
G1 Z1.4
G1 E.8 F1800
; LINE_WIDTH: 0.233875
G1 F12568.462
M204 S6000
G1 X64.541 Y122 E.0023
; LINE_WIDTH: 0.206636
G1 F14659.572
G1 X64.144 Y121.638 E.00695
; LINE_WIDTH: 0.159246
G1 F15000
G1 X63.748 Y121.275 E.00494
; LINE_WIDTH: 0.111857
G1 X63.351 Y120.912 E.00293
; WIPE_START
G1 X63.748 Y121.275 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X59.065 Y116.626 Z1.8 F42000
G1 Z1.4
G1 E.8 F1800
; LINE_WIDTH: 0.107206
G1 F15000
M204 S6000
G1 X58.771 Y116.303 E.00222
; LINE_WIDTH: 0.145297
G1 X58.477 Y115.98 E.00353
; LINE_WIDTH: 0.183387
G1 X58.183 Y115.657 E.00484
; LINE_WIDTH: 0.221477
G1 F13441.097
G1 X57.889 Y115.335 E.00616
; WIPE_START
G1 X58.183 Y115.657 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X57.025 Y114.054 Z1.8 F42000
G1 Z1.4
G1 E.8 F1800
; LINE_WIDTH: 0.111387
G1 F15000
M204 S6000
G1 X56.826 Y113.82 E.00166
; LINE_WIDTH: 0.157936
G1 X56.625 Y113.586 E.00281
; LINE_WIDTH: 0.193887
G1 X56.505 Y113.442 E.00223
; LINE_WIDTH: 0.219069
G1 F13624.89
G1 X56.386 Y113.299 E.0026
; WIPE_START
G1 X56.505 Y113.442 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X55.846 Y112.342 Z1.8 F42000
G1 Z1.4
G1 E.8 F1800
; LINE_WIDTH: 0.111601
G1 F15000
M204 S6000
G1 X55.681 Y112.138 E.00143
; LINE_WIDTH: 0.158479
G1 X55.515 Y111.934 E.0024
; LINE_WIDTH: 0.205358
G1 F14774.903
G1 X55.35 Y111.73 E.00337
M204 S10000
G1 X54.948 Y110.911 F42000
; LINE_WIDTH: 0.113023
G1 F15000
M204 S6000
G1 X54.805 Y110.73 E.00128
; LINE_WIDTH: 0.158808
G1 X54.71 Y110.605 E.00144
; LINE_WIDTH: 0.201363
G1 X54.556 Y110.403 E.00318
M204 S10000
G1 X54.237 Y109.668 F42000
; LINE_WIDTH: 0.110026
G1 F15000
M204 S6000
G1 X54.129 Y109.522 E.00096
; LINE_WIDTH: 0.153727
G1 X54.021 Y109.375 E.00159
; LINE_WIDTH: 0.197428
G1 X53.914 Y109.229 E.00222
M204 S10000
G1 X53.651 Y108.55 F42000
; LINE_WIDTH: 0.109995
G1 F15000
M204 S6000
G1 X53.544 Y108.403 E.00096
; LINE_WIDTH: 0.153636
G1 X53.436 Y108.257 E.00159
; LINE_WIDTH: 0.197276
G1 X53.329 Y108.11 E.00222
M204 S10000
G1 X53.137 Y107.503 F42000
; LINE_WIDTH: 0.109215
G1 F15000
M204 S6000
G1 X53.047 Y107.374 E.00082
; LINE_WIDTH: 0.151295
G1 X52.957 Y107.245 E.00134
; LINE_WIDTH: 0.193375
G1 X52.867 Y107.117 E.00187
; WIPE_START
G1 X52.957 Y107.245 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X50.961 Y102.153 Z1.8 F42000
G1 Z1.4
G1 E.8 F1800
; LINE_WIDTH: 0.113628
G1 F15000
M204 S6000
G1 X50.961 Y101.891 E.00147
; WIPE_START
G1 X50.961 Y102.153 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X50.621 Y100.725 Z1.8 F42000
G1 Z1.4
G1 E.8 F1800
; LINE_WIDTH: 0.162884
G1 F15000
M204 S6000
G1 X50.466 Y100.457 E.00294
; WIPE_START
G1 X50.621 Y100.725 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X49.502 Y93.175 Z1.8 F42000
G1 X49.118 Y90.589 Z1.8
G1 Z1.4
G1 E.8 F1800
; LINE_WIDTH: 0.116649
G1 F15000
M204 S6000
G1 X49.21 Y90.803 E.00136
; WIPE_START
G1 X49.118 Y90.589 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X49.484 Y84.565 Z1.8 F42000
G1 Z1.4
G1 E.8 F1800
; LINE_WIDTH: 0.106841
G1 F15000
M204 S6000
G1 X49.542 Y84.737 E.00092
; WIPE_START
G1 X49.484 Y84.565 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X49.849 Y82.673 Z1.8 F42000
G1 Z1.4
G1 E.8 F1800
; LINE_WIDTH: 0.115027
G1 F15000
M204 S6000
G1 X49.767 Y82.829 E.00101
; WIPE_START
G1 X49.849 Y82.673 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X49.621 Y90.302 Z1.8 F42000
G1 X49.095 Y107.896 Z1.8
G1 Z1.4
G1 E.8 F1800
; LINE_WIDTH: 0.192933
G1 F15000
M204 S6000
G1 X48.97 Y107.714 E.00261
; LINE_WIDTH: 0.1535
G1 X48.846 Y107.532 E.00193
; WIPE_START
G1 X48.97 Y107.714 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X50.036 Y109.904 Z1.8 F42000
G1 Z1.4
G1 E.8 F1800
; LINE_WIDTH: 0.194875
G1 F15000
M204 S6000
G1 X49.925 Y109.751 E.00226
; LINE_WIDTH: 0.149118
G1 X49.815 Y109.599 E.00158
; LINE_WIDTH: 0.107193
G1 X49.738 Y109.489 E.00068
; WIPE_START
G1 X49.815 Y109.599 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X51.265 Y112.201 Z1.8 F42000
G1 Z1.4
G1 E.8 F1800
; LINE_WIDTH: 0.200185
G1 F15000
M204 S6000
G1 X51.141 Y112.038 E.00253
; LINE_WIDTH: 0.155381
G1 X51.018 Y111.876 E.00181
; LINE_WIDTH: 0.110577
G1 X50.895 Y111.714 E.00109
; WIPE_START
G1 X51.018 Y111.876 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X52.046 Y113.516 Z1.8 F42000
G1 Z1.4
G1 E.8 F1800
; LINE_WIDTH: 0.202457
G1 F15000
M204 S6000
G1 X51.907 Y113.337 E.00286
; LINE_WIDTH: 0.156728
G1 X51.767 Y113.158 E.00204
; LINE_WIDTH: 0.110998
G1 X51.627 Y112.98 E.00122
; WIPE_START
G1 X51.767 Y113.158 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X53.033 Y115.037 Z1.8 F42000
G1 Z1.4
G1 E.8 F1800
; LINE_WIDTH: 0.206307
G1 F14689.091
M204 S6000
G1 X52.857 Y114.822 E.00358
; LINE_WIDTH: 0.159049
G1 F15000
G1 X52.681 Y114.607 E.00255
; LINE_WIDTH: 0.111791
G1 X52.505 Y114.392 E.00151
; WIPE_START
G1 X52.681 Y114.607 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X54.38 Y116.917 Z1.8 F42000
G1 Z1.4
G1 E.8 F1800
; LINE_WIDTH: 0.211691
G1 F14220.514
M204 S6000
G1 X54.154 Y116.655 E.00462
; LINE_WIDTH: 0.165136
G1 F15000
G1 X53.928 Y116.392 E.00334
; LINE_WIDTH: 0.11858
G1 X53.702 Y116.13 E.00207
; LINE_WIDTH: 0.0917445
G1 X53.661 Y116.081 E.00025
; WIPE_START
G1 X53.702 Y116.13 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X57.502 Y109.511 Z1.8 F42000
G1 X94.272 Y45.471 Z1.8
G1 Z1.4
G1 E.8 F1800
; LINE_WIDTH: 0.116273
G1 F15000
M204 S6000
G1 X93.997 Y45.471 E.00159
; WIPE_START
G1 X94.272 Y45.471 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X101.624 Y47.519 Z1.8 F42000
G1 X108.873 Y49.538 Z1.8
G1 Z1.4
G1 E.8 F1800
; LINE_WIDTH: 0.197185
G1 F15000
M204 S6000
G1 X108.763 Y49.461 E.00163
; LINE_WIDTH: 0.161381
G1 X108.654 Y49.384 E.00125
; LINE_WIDTH: 0.125578
G1 X108.545 Y49.307 E.00087
; LINE_WIDTH: 0.0979338
G1 X108.482 Y49.265 E.00033
; WIPE_START
G1 X108.545 Y49.307 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X111.005 Y50.602 Z1.8 F42000
G1 Z1.4
G1 E.8 F1800
; LINE_WIDTH: 0.202813
G1 F15000
M204 S6000
G1 X110.886 Y50.514 E.00187
; LINE_WIDTH: 0.168087
G1 X110.766 Y50.426 E.00147
; LINE_WIDTH: 0.133361
G1 X110.647 Y50.338 E.00106
; LINE_WIDTH: 0.102084
G1 X110.558 Y50.273 E.00052
; WIPE_START
G1 X110.647 Y50.338 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X112.2 Y51.265 Z1.8 F42000
G1 Z1.4
G1 E.8 F1800
; LINE_WIDTH: 0.200204
G1 F15000
M204 S6000
G1 X112.038 Y51.141 E.00253
; LINE_WIDTH: 0.155392
G1 X111.876 Y51.018 E.00181
; LINE_WIDTH: 0.11058
G1 X111.713 Y50.894 E.00109
; WIPE_START
G1 X111.876 Y51.018 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X113.522 Y52.053 Z1.8 F42000
G1 Z1.4
G1 E.8 F1800
; LINE_WIDTH: 0.212168
G1 F14180.371
M204 S6000
G1 X113.342 Y51.909 E.00308
; LINE_WIDTH: 0.178767
G1 F15000
M73 P97 R0
G1 X113.22 Y51.813 E.00166
; LINE_WIDTH: 0.142529
G1 X113.098 Y51.718 E.00122
; LINE_WIDTH: 0.106291
G1 X112.976 Y51.623 E.00078
; WIPE_START
G1 X113.098 Y51.718 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X115.042 Y53.039 Z1.8 F42000
G1 Z1.4
G1 E.8 F1800
; LINE_WIDTH: 0.206462
G1 F14675.183
M204 S6000
G1 X114.826 Y52.861 E.00362
; LINE_WIDTH: 0.159142
G1 F15000
G1 X114.609 Y52.683 E.00257
; LINE_WIDTH: 0.111823
G1 X114.392 Y52.505 E.00153
; WIPE_START
G1 X114.609 Y52.683 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X116.915 Y54.378 Z1.8 F42000
G1 Z1.4
G1 E.8 F1800
; LINE_WIDTH: 0.217143
G1 F13775.467
M204 S6000
G1 X116.703 Y54.195 E.00385
; LINE_WIDTH: 0.180979
G1 F15000
G1 X116.492 Y54.012 E.00305
; LINE_WIDTH: 0.144815
G1 X116.28 Y53.829 E.00225
; LINE_WIDTH: 0.107457
G1 X116.089 Y53.669 E.00127
; WIPE_START
G1 X116.28 Y53.829 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X121.844 Y59.054 Z1.8 F42000
G1 X124.549 Y61.594 Z1.8
G1 Z1.4
G1 E.8 F1800
; LINE_WIDTH: 0.109044
G1 F15000
M204 S6000
G1 X124.248 Y61.262 E.00234
; LINE_WIDTH: 0.15162
G1 X123.85 Y60.833 E.00503
; LINE_WIDTH: 0.195042
G1 X123.452 Y60.404 E.00704
; LINE_WIDTH: 0.230784
G1 F12775.211
G1 X123.048 Y59.981 E.00868
; LINE_WIDTH: 0.258865
G1 F11113.981
G1 X122.644 Y59.557 E.00998
; LINE_WIDTH: 0.288933
G1 F9755.59
G2 X120.442 Y57.355 I-74.586 J72.385 E.06051
; LINE_WIDTH: 0.25056
G1 F11558.511
G1 X119.737 Y56.682 E.01599
; LINE_WIDTH: 0.207807
G1 F14555.471
G1 X119.309 Y56.283 E.00762
; LINE_WIDTH: 0.166949
G1 F15000
G1 X118.882 Y55.884 E.00573
; LINE_WIDTH: 0.131944
G1 X118.648 Y55.672 E.00222
; LINE_WIDTH: 0.102756
G1 X118.415 Y55.46 E.00149
; WIPE_START
G1 X118.648 Y55.672 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X116.648 Y59.087 Z1.8 F42000
G1 Z1.4
G1 E.8 F1800
; LINE_WIDTH: 0.11185
G1 F15000
M204 S6000
G1 X116.252 Y58.725 E.00293
; LINE_WIDTH: 0.159226
G1 X115.855 Y58.362 E.00494
; LINE_WIDTH: 0.206782
G1 F14646.471
G1 X115.455 Y57.997 E.00701
; LINE_WIDTH: 0.233644
G1 F12583.652
G1 X115.35 Y57.904 E.00212
; WIPE_START
G1 X115.455 Y57.997 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X114.047 Y57.018 Z1.8 F42000
G1 Z1.4
G1 E.8 F1800
; LINE_WIDTH: 0.112269
G1 F15000
M204 S6000
G1 X113.8 Y56.81 E.00177
; LINE_WIDTH: 0.160462
G1 X113.554 Y56.602 E.003
; LINE_WIDTH: 0.208654
G1 F14481.066
G1 X113.307 Y56.394 E.00423
; WIPE_START
G1 X113.554 Y56.602 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X112.33 Y55.834 Z1.8 F42000
G1 Z1.4
G1 E.8 F1800
; LINE_WIDTH: 0.102095
G1 F15000
M204 S6000
G1 X112.214 Y55.739 E.0007
; LINE_WIDTH: 0.130109
G1 X112.096 Y55.643 E.00105
; LINE_WIDTH: 0.164673
G1 X111.925 Y55.508 E.0021
; LINE_WIDTH: 0.205504
G1 F14761.614
G1 X111.753 Y55.373 E.0028
M204 S10000
G1 X110.933 Y54.97 F42000
; LINE_WIDTH: 0.110534
G1 F15000
M204 S6000
G1 X110.779 Y54.848 E.00105
; LINE_WIDTH: 0.155274
G1 X110.625 Y54.727 E.00174
; LINE_WIDTH: 0.199951
G1 X110.471 Y54.606 E.00243
G1 X110.434 Y54.61 E.00046
; LINE_WIDTH: 0.174432
G1 X110.325 Y54.624 E.00114
M204 S10000
G1 X109.688 Y54.257 F42000
; LINE_WIDTH: 0.110314
G1 F15000
M204 S6000
G1 X109.534 Y54.142 E.00103
; LINE_WIDTH: 0.154611
G1 X109.379 Y54.026 E.0017
; LINE_WIDTH: 0.198907
G1 X109.225 Y53.91 E.00238
; WIPE_START
G1 X109.379 Y54.026 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X107.487 Y53.121 Z1.8 F42000
G1 Z1.4
G1 E.8 F1800
; LINE_WIDTH: 0.109255
G1 F15000
M204 S6000
G1 X107.357 Y53.031 E.00083
; LINE_WIDTH: 0.151411
G1 X107.228 Y52.94 E.00135
; LINE_WIDTH: 0.193567
G1 X107.099 Y52.849 E.00188
; WIPE_START
G1 X107.228 Y52.94 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X105.588 Y52.289 Z1.8 F42000
G1 Z1.4
G1 E.8 F1800
; LINE_WIDTH: 0.108627
G1 F15000
M204 S6000
G1 X105.47 Y52.209 E.00074
; LINE_WIDTH: 0.149529
G1 X105.352 Y52.129 E.0012
; LINE_WIDTH: 0.190432
G1 X105.233 Y52.05 E.00166
; WIPE_START
G1 X105.352 Y52.129 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X102.229 Y51.06 Z1.8 F42000
G1 Z1.4
G1 E.8 F1800
; LINE_WIDTH: 0.141081
G1 F15000
M204 S6000
G1 X101.942 Y50.887 E.0026
; WIPE_START
G1 X102.229 Y51.06 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X99.297 Y50.259 Z1.8 F42000
G1 Z1.4
G1 E.8 F1800
; LINE_WIDTH: 0.141557
G1 F15000
M204 S6000
G1 X99.047 Y50.121 E.00223
; WIPE_START
G1 X99.297 Y50.259 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X95.381 Y49.543 Z1.8 F42000
G1 Z1.4
G1 E.8 F1800
; LINE_WIDTH: 0.107504
G1 F15000
M204 S6000
G2 X95.17 Y49.439 I-3.67 J7.154 E.00121
; WIPE_START
G1 X95.381 Y49.543 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X102.027 Y53.297 Z1.8 F42000
G1 X122.05 Y64.605 Z1.8
G1 Z1.4
G1 E.8 F1800
; LINE_WIDTH: 0.217374
G1 F13757.201
M204 S6000
G1 X121.755 Y64.276 E.00608
; LINE_WIDTH: 0.173699
G1 F15000
G1 X121.46 Y63.948 E.00456
; LINE_WIDTH: 0.129964
G1 X121.164 Y63.619 E.00304
; LINE_WIDTH: 0.0981261
G1 X120.954 Y63.393 E.00134
; WIPE_START
G1 X121.164 Y63.619 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X123.621 Y66.707 Z1.8 F42000
G1 Z1.4
G1 E.8 F1800
; LINE_WIDTH: 0.208447
G1 F14499.163
M204 S6000
G1 X123.393 Y66.441 E.00458
; LINE_WIDTH: 0.160333
G1 F15000
G1 X123.165 Y66.175 E.00325
; LINE_WIDTH: 0.112219
G1 X122.938 Y65.909 E.00192
; WIPE_START
G1 X123.165 Y66.175 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X124.65 Y68.27 Z1.8 F42000
G1 Z1.4
G1 E.8 F1800
; LINE_WIDTH: 0.205909
G1 F14724.953
M204 S6000
G1 X124.478 Y68.06 E.00349
; LINE_WIDTH: 0.158815
G1 F15000
G1 X124.307 Y67.849 E.00248
; LINE_WIDTH: 0.111722
G1 X124.135 Y67.639 E.00147
; WIPE_START
G1 X124.307 Y67.849 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X125.445 Y69.597 Z1.8 F42000
G1 Z1.4
G1 E.8 F1800
; LINE_WIDTH: 0.201728
G1 F15000
M204 S6000
G1 X125.32 Y69.433 E.00259
; LINE_WIDTH: 0.158964
G1 X125.194 Y69.269 E.0019
; LINE_WIDTH: 0.112808
G1 X125.053 Y69.089 E.00126
; WIPE_START
G1 X125.194 Y69.269 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X126.086 Y70.772 Z1.8 F42000
G1 Z1.4
G1 E.8 F1800
; LINE_WIDTH: 0.197435
G1 F15000
M204 S6000
G1 X125.979 Y70.625 E.00222
; LINE_WIDTH: 0.153731
G1 X125.871 Y70.478 E.00159
; LINE_WIDTH: 0.110027
G1 X125.763 Y70.332 E.00096
; WIPE_START
G1 X125.871 Y70.478 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X126.672 Y71.89 Z1.8 F42000
G1 Z1.4
G1 E.8 F1800
; LINE_WIDTH: 0.197267
G1 F15000
M204 S6000
G1 X126.564 Y71.743 E.00222
; LINE_WIDTH: 0.153631
G1 X126.456 Y71.597 E.00159
; LINE_WIDTH: 0.109994
G1 X126.349 Y71.451 E.00096
; WIPE_START
G1 X126.456 Y71.597 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X127.577 Y73.857 Z1.8 F42000
G1 Z1.4
G1 E.8 F1800
; LINE_WIDTH: 0.171283
G1 F15000
M204 S6000
G1 X127.472 Y73.704 E.00188
; LINE_WIDTH: 0.150109
G1 X127.398 Y73.598 E.0011
; LINE_WIDTH: 0.108819
G1 X127.324 Y73.492 E.00067
; WIPE_START
G1 X127.398 Y73.598 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X128.863 Y77.272 Z1.8 F42000
G1 Z1.4
G1 E.8 F1800
; LINE_WIDTH: 0.110221
G1 F15000
M204 S6000
G1 X128.684 Y76.982 E.00182
; WIPE_START
G1 X128.863 Y77.272 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X131.154 Y72.47 Z1.8 F42000
G1 Z1.4
G1 E.8 F1800
; LINE_WIDTH: 0.108874
G1 F15000
M204 S6000
G1 X131.07 Y72.347 E.00077
; LINE_WIDTH: 0.150298
G1 X130.986 Y72.224 E.00126
; LINE_WIDTH: 0.191722
G1 X130.902 Y72.102 E.00175
; WIPE_START
G1 X130.986 Y72.224 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X130.262 Y70.511 Z1.8 F42000
G1 Z1.4
G1 E.8 F1800
; LINE_WIDTH: 0.107359
G1 F15000
M204 S6000
G1 X130.185 Y70.401 E.00068
; LINE_WIDTH: 0.149307
G1 X130.076 Y70.249 E.00157
; LINE_WIDTH: 0.194779
G1 X129.966 Y70.098 E.00224
; WIPE_START
G1 X130.076 Y70.249 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X129.106 Y68.287 Z1.8 F42000
G1 Z1.4
G1 E.8 F1800
; LINE_WIDTH: 0.110581
G1 F15000
M204 S6000
G1 X128.982 Y68.124 E.00109
; LINE_WIDTH: 0.155393
G1 X128.859 Y67.962 E.00181
; LINE_WIDTH: 0.200206
G1 X128.735 Y67.8 E.00253
M204 S10000
G1 X128.377 Y67.024 F42000
; LINE_WIDTH: 0.107096
G1 F15000
M204 S6000
G1 X128.277 Y66.896 E.00082
; LINE_WIDTH: 0.144995
G1 X128.177 Y66.768 E.00131
; LINE_WIDTH: 0.182894
G1 X128.077 Y66.64 E.0018
; LINE_WIDTH: 0.214655
G1 F13975.065
G1 X127.947 Y66.478 E.00282
M204 S10000
G1 X127.495 Y65.608 F42000
; LINE_WIDTH: 0.111782
G1 F15000
M204 S6000
G1 X127.319 Y65.394 E.00151
; LINE_WIDTH: 0.159024
G1 X127.144 Y65.179 E.00254
; LINE_WIDTH: 0.206266
G1 F14692.747
G1 X126.968 Y64.965 E.00358
; WIPE_START
G1 X127.144 Y65.179 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X126.339 Y63.919 Z1.8 F42000
G1 Z1.4
G1 E.8 F1800
; LINE_WIDTH: 0.0918386
G1 F15000
M204 S6000
G1 X126.298 Y63.87 E.00025
; LINE_WIDTH: 0.118745
G1 X126.072 Y63.608 E.00207
; LINE_WIDTH: 0.165234
G1 X125.846 Y63.346 E.00334
; LINE_WIDTH: 0.211723
G1 F14217.802
G1 X125.621 Y63.084 E.00461
; close powerlost recovery
M1003 S0
; WIPE_START
G1 F14217.802
G1 X125.846 Y63.346 E-.76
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
G1 Z1.9 F900 ; lower z a little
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

    G1 Z101.4 F600
    G1 Z99.4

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

