; HEADER_BLOCK_START
; BambuStudio 02.05.00.66
; model printing time: 27m 56s; total estimated time: 35m 12s
; total layer number: 42
; total filament length [mm] : 3777.27
; total filament volume [cm^3] : 9085.40
; total filament weight [g] : 11.54
; filament_density: 1.27
; filament_diameter: 1.75
; max_z_height: 8.40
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
M73 P0 R35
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
M73 P4 R33
    G1 E50 F200
    M400
    M1002 set_filament_type:PETG
    M104 S270
    G92 E0
    G1 E50 F199.559
    M400
    M106 P1 S178
    G92 E0
M73 P5 R33
    G1 E5 F199.559
    M109 S235 ; drop nozzle temp, make filament shink a bit
    M104 S215
    G92 E0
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
M73 P18 R28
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
    G29 A1 X53 Y51 I74 J78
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
    
M73 P19 R28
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
; layer num/total_layer_count: 1/42
; update layer progress
M73 L1
M991 S0 P0 ;notify layer change
M106 S0
; OBJECT_ID: 15
G1 X68.707 Y96.707 F42000
M204 S6000
G1 Z.4
G1 Z.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.5
G1 F3000
M204 S500
G1 X61.293 Y96.707 E.26769
G1 X61.293 Y87.293 E.33991
G1 X68.707 Y87.293 E.26769
G1 X68.707 Y96.647 E.33774
M204 S6000
M73 P20 R28
G1 X68.25 Y96.25 F42000
; FEATURE: Outer wall
G1 F3000
M204 S500
G1 X61.75 Y96.25 E.23469
G1 X61.75 Y87.75 E.3069
G1 X68.25 Y87.75 E.23469
G1 X68.25 Y96.19 E.30473
; WIPE_START
G1 X66.25 Y96.208 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S6000
G1 X73.6 Y94.15 Z.6 F42000
G1 X108.793 Y84.293 Z.6
G1 Z.2
G1 E.8 F1800
; FEATURE: Inner wall
G1 F3000
M204 S500
G1 X108.793 Y99.707 E.55654
M73 P20 R27
G1 X125.464 Y99.707 E.60194
G3 X86.917 Y55.838 I-35.463 J-7.709 E5.7829
G1 X88.207 Y55.74 E.04671
G1 X88.207 Y51.707 E.1456
G1 X91.793 Y51.707 E.12947
G1 X91.793 Y55.74 E.1456
G3 X125.465 Y84.293 I-1.84 J36.301 E1.71308
G1 X108.853 Y84.293 E.59979
M204 S6000
G1 X109.25 Y84.75 F42000
; FEATURE: Outer wall
G1 F3000
M204 S500
G1 X109.25 Y99.25 E.52354
G1 X126.026 Y99.25 E.6057
G3 X87.75 Y55.316 I-36.026 J-7.254 E5.90776
G1 X87.75 Y51.25 E.14681
G1 X92.25 Y51.25 E.16248
G1 X92.25 Y55.316 E.14681
G3 X126.026 Y84.75 I-2.261 J36.69 E1.73942
G1 X109.31 Y84.75 E.60354
; WIPE_START
G1 X109.302 Y86.75 E-.76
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




G1 X125.136 Y100.295 F42000
G1 Z.2
G1 E.8 F1800
; FEATURE: Bottom surface
; LINE_WIDTH: 0.50028
G1 F5247.507
M204 S500
G1 X124.937 Y100.096 E.01017
G1 X124.29 Y100.096 E.02337
G1 X124.841 Y100.646 E.02812
G3 X124.713 Y101.165 I-5.778 J-1.147 E.01932
G1 X123.644 Y100.096 E.05464
G1 X122.997 Y100.096 E.02337
G1 X124.569 Y101.667 E.08031
G1 X124.424 Y102.17 E.01889
G1 X122.35 Y100.096 E.10598
G1 X121.703 Y100.096 E.02337
M73 P21 R27
G1 X124.28 Y102.672 E.13165
G3 X124.118 Y103.158 I-5.146 J-1.441 E.01849
G1 X121.056 Y100.096 E.15645
G1 X120.409 Y100.096 E.02337
G1 X123.954 Y103.64 E.18111
G1 X123.79 Y104.123 E.01842
G1 X119.763 Y100.096 E.20577
G1 X119.116 Y100.096 E.02337
G1 X123.617 Y104.597 E.22998
G1 X123.435 Y105.062 E.01803
G1 X118.469 Y100.096 E.25372
G1 X117.822 Y100.096 E.02337
G1 X123.253 Y105.526 E.27747
G3 X123.065 Y105.985 I-5.345 J-1.919 E.01792
G1 X117.175 Y100.096 E.30091
G1 X116.529 Y100.096 E.02337
G1 X122.866 Y106.433 E.32381
G1 X122.668 Y106.881 E.01771
G1 X115.882 Y100.096 E.34671
G1 X115.235 Y100.096 E.02337
G1 X122.467 Y107.327 E.36948
G1 X122.252 Y107.759 E.01743
G1 X114.588 Y100.096 E.39157
G1 X113.941 Y100.096 E.02337
G1 X122.037 Y108.192 E.41365
G1 X121.823 Y108.624 E.01743
G1 X113.295 Y100.096 E.43574
G1 X112.648 Y100.096 E.02337
G1 X121.594 Y109.041 E.45706
G1 X121.363 Y109.457 E.01719
G1 X112.001 Y100.096 E.47832
G1 X111.354 Y100.096 E.02337
G1 X121.132 Y109.873 E.49957
G3 X120.896 Y110.285 I-4.59 J-2.354 E.01713
G1 X110.707 Y100.096 E.52059
G1 X110.061 Y100.096 E.02337
G1 X120.65 Y110.685 E.54103
G1 X120.403 Y111.085 E.01698
G1 X109.208 Y99.89 E.57199
; WIPE_START
G1 X110.622 Y101.304 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S6000
G1 X111.041 Y93.683 Z.6 F42000
G1 X112.676 Y63.903 Z.6
G1 Z.2
G1 E.8 F1800
G1 F5247.507
M204 S500
G1 X115.661 Y66.887 E.15249
G3 X119.09 Y70.964 I-26.426 J25.713 E.19262
G1 X111.033 Y62.906 E.41169
G2 X109.055 Y61.575 I-22.17 J30.807 E.08615
G1 X120.437 Y72.957 E.58156
G3 X121.359 Y74.526 I-22.025 J14.001 E.06577
G1 X107.467 Y60.634 E.70981
G2 X106.097 Y59.91 I-10.428 J18.093 E.05599
G1 X122.089 Y75.903 E.81712
G3 X122.684 Y77.145 I-17.501 J9.147 E.04975
G1 X104.86 Y59.32 E.91071
G2 X103.717 Y58.824 I-7.673 J16.116 E.04501
G1 X123.162 Y78.27 E.99351
G3 X123.596 Y79.351 I-11.041 J5.063 E.0421
G1 X102.647 Y58.401 E1.07037
G2 X101.634 Y58.035 I-5.756 J14.341 E.03892
G1 X123.963 Y80.364 E1.14088
G3 X124.269 Y81.317 I-10.76 J3.982 E.03617
G1 X100.672 Y57.72 E1.20564
G2 X99.76 Y57.455 I-4.044 J12.186 E.03435
G1 X124.549 Y82.243 E1.26653
G1 X124.783 Y83.125 E.03295
G1 X98.872 Y57.214 E1.32387
G1 X98.013 Y57.001 E.03196
G1 X124.916 Y83.904 E1.37455
G1 X124.269 Y83.904 E.02337
G1 X97.194 Y56.829 E1.38338
G2 X96.392 Y56.674 I-2.61 J11.371 E.0295
G1 X123.622 Y83.904 E1.39128
G1 X122.976 Y83.904 E.02337
G1 X95.609 Y56.538 E1.39825
G2 X94.855 Y56.431 I-1.908 J10.758 E.0275
G1 X122.329 Y83.904 E1.4037
G1 X121.682 Y83.904 E.02337
G1 X94.112 Y56.335 E1.40862
G1 X93.391 Y56.261 E.02618
G1 X121.035 Y83.904 E1.41241
G1 X120.388 Y83.904 E.02337
G1 X92.458 Y55.974 E1.42705
; WIPE_START
G1 X93.872 Y57.388 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S6000
G1 X91.61 Y52.539 Z.6 F42000
G1 Z.2
G1 E.8 F1800
G1 F5247.507
M204 S500
G1 X91.167 Y52.096 E.02265
G1 X90.52 Y52.096 E.02337
G1 X91.404 Y52.98 E.04519
G1 X91.404 Y53.627 E.02337
G1 X89.873 Y52.096 E.07823
G1 X89.226 Y52.096 E.02337
G1 X91.404 Y54.274 E.11128
G1 X91.404 Y54.92 E.02337
G1 X88.596 Y52.112 E.14351
G1 X88.596 Y52.758 E.02337
G1 X91.404 Y55.567 E.14351
G1 X91.404 Y56.1 E.01923
G1 X91.981 Y56.144 E.02089
G1 X119.742 Y83.904 E1.41838
G1 X119.095 Y83.904 E.02337
M73 P22 R27
G1 X88.596 Y53.405 E1.5583
G1 X88.596 Y54.052 E.02337
G1 X118.448 Y83.904 E1.52525
G1 X117.801 Y83.904 E.02337
G1 X88.596 Y54.699 E1.4922
G1 X88.596 Y55.346 E.02337
G1 X117.154 Y83.904 E1.45916
G1 X116.508 Y83.904 E.02337
G1 X88.596 Y55.992 E1.42611
G1 X88.596 Y56.097 E.00378
G1 X88.095 Y56.139 E.01814
G1 X115.861 Y83.904 E1.41862
G1 X115.214 Y83.904 E.02337
G1 X87.499 Y56.189 E1.41606
G1 X86.902 Y56.239 E.02163
G1 X114.567 Y83.904 E1.4135
G1 X113.92 Y83.904 E.02337
G1 X86.305 Y56.289 E1.41094
G2 X85.726 Y56.357 I.502 J6.801 E.02107
G1 X113.274 Y83.904 E1.40748
G1 X112.627 Y83.904 E.02337
G1 X85.152 Y56.43 E1.40375
G2 X84.585 Y56.51 I.73 J7.264 E.0207
G1 X111.98 Y83.904 E1.39968
G1 X111.333 Y83.904 E.02337
G1 X84.031 Y56.602 E1.39495
G1 X83.477 Y56.695 E.0203
G1 X110.686 Y83.904 E1.39021
G1 X110.04 Y83.904 E.02337
G1 X82.939 Y56.804 E1.38464
G1 X82.405 Y56.916 E.01973
G1 X109.393 Y83.904 E1.3789
G1 X108.746 Y83.904 E.02337
G1 X81.87 Y57.029 E1.37315
G2 X81.354 Y57.159 I1.309 J6.289 E.01926
G1 X108.404 Y84.21 E1.3821
G1 X108.404 Y84.856 E.02337
G1 X80.838 Y57.29 E1.40846
G2 X80.327 Y57.426 I1.391 J6.228 E.01909
G1 X108.404 Y85.503 E1.43453
G1 X108.404 Y86.15 E.02337
G1 X79.829 Y57.575 E1.45998
G1 X79.331 Y57.724 E.01878
G1 X108.404 Y86.797 E1.48543
G1 X108.404 Y87.444 E.02337
G1 X78.838 Y57.878 E1.51062
G1 X78.357 Y58.043 E.01838
G1 X108.404 Y88.091 E1.53521
G1 X108.404 Y88.737 E.02337
G1 X77.876 Y58.209 E1.55979
G2 X77.403 Y58.383 I1.862 J5.78 E.0182
G1 X108.404 Y89.384 E1.58394
G1 X108.404 Y90.031 E.02337
G1 X76.938 Y58.565 E1.60769
G1 X76.474 Y58.747 E.01804
G1 X108.404 Y90.678 E1.63144
G1 X108.404 Y91.325 E.02337
G1 X76.015 Y58.935 E1.65488
G1 X75.566 Y59.133 E.01773
G1 X108.404 Y91.971 E1.67783
G1 X108.404 Y92.618 E.02337
G1 X75.116 Y59.33 E1.70078
G2 X74.675 Y59.536 I2.259 J5.43 E.01759
G1 X108.404 Y93.265 E1.72333
G1 X108.404 Y93.912 E.02337
G1 X74.241 Y59.748 E1.74551
G1 X73.807 Y59.961 E.01746
G1 X108.404 Y94.559 E1.76768
G1 X108.404 Y95.205 E.02337
G1 X73.377 Y60.178 E1.78965
G1 X72.958 Y60.406 E.01723
G1 X108.404 Y95.852 E1.81107
G1 X108.404 Y96.499 E.02337
G1 X72.539 Y60.633 E1.83248
G2 X72.124 Y60.865 I2.74 J5.387 E.01718
G1 X108.404 Y97.146 E1.85368
G1 X108.404 Y97.793 E.02337
G1 X71.718 Y61.106 E1.8744
G1 X71.313 Y61.348 E.01705
G1 X108.404 Y98.439 E1.89512
G1 X108.404 Y99.086 E.02337
M73 P23 R27
G1 X70.912 Y61.594 E1.91561
G1 X70.52 Y61.849 E.01688
G1 X120.156 Y111.485 E2.53605
G3 X119.895 Y111.871 I-4.34 J-2.661 E.01683
G1 X70.129 Y62.104 E2.5427
G1 X69.738 Y62.36 E.01689
G1 X119.633 Y112.255 E2.5493
G1 X119.371 Y112.64 E.01682
G1 X69.36 Y62.629 E2.55521
G1 X68.982 Y62.898 E.01675
G1 X119.105 Y113.021 E2.56092
G1 X118.829 Y113.392 E.0167
G1 X68.605 Y63.167 E2.56612
G2 X68.236 Y63.445 I4.727 J6.652 E.01669
G1 X118.553 Y113.763 E2.57086
G3 X118.271 Y114.127 I-5.373 J-3.867 E.01666
G1 X67.873 Y63.729 E2.57497
G1 X67.514 Y64.017 E.01662
G1 X117.984 Y114.487 E2.57862
G1 X117.696 Y114.846 E.01663
M73 P23 R26
G1 X67.156 Y64.305 E2.58227
G2 X66.804 Y64.6 I3.376 J4.384 E.01659
G1 X117.398 Y115.195 E2.58502
G1 X117.098 Y115.541 E.01657
G1 X66.458 Y64.902 E2.58732
G1 X66.113 Y65.203 E.01656
G1 X116.798 Y115.888 E2.58963
G3 X116.492 Y116.229 I-4.059 J-3.333 E.01655
G1 X65.769 Y65.506 E2.59159
G1 X65.435 Y65.819 E.01653
G1 X116.178 Y116.561 E2.5926
G1 X115.863 Y116.894 E.01653
G1 X65.101 Y66.132 E2.59358
G1 X64.776 Y66.453 E.01652
G1 X115.549 Y117.226 E2.59415
G3 X115.221 Y117.545 I-3.839 J-3.627 E.01653
G1 X64.45 Y66.774 E2.59401
G1 X64.137 Y67.108 E.01653
G1 X114.892 Y117.863 E2.59324
G1 X114.564 Y118.181 E.01653
G1 X63.823 Y67.441 E2.59248
G1 X63.51 Y67.774 E.01653
G1 X114.227 Y118.492 E2.5913
G1 X113.884 Y118.795 E.01656
G1 X63.199 Y68.11 E2.58964
G1 X62.897 Y68.455 E.01656
G1 X113.54 Y119.099 E2.58751
G1 X113.197 Y119.402 E.01656
G1 X62.597 Y68.802 E2.58529
G1 X62.304 Y69.156 E.0166
M73 P24 R26
G1 X112.842 Y119.694 E2.58211
G1 X112.483 Y119.982 E.01662
G1 X62.013 Y69.512 E2.57869
G1 X61.732 Y69.877 E.01667
G1 X112.125 Y120.271 E2.57474
G3 X111.761 Y120.554 I-3.42 J-4.02 E.01666
G1 X61.451 Y70.243 E2.5705
G1 X61.17 Y70.609 E.01667
G1 X111.389 Y120.828 E2.56581
G1 X111.016 Y121.102 E.01671
G1 X60.894 Y70.98 E2.56088
G1 X60.626 Y71.358 E.01676
G1 X110.643 Y121.376 E2.55556
G1 X110.256 Y121.635 E.01685
G1 X60.36 Y71.74 E2.5493
G1 X60.1 Y72.127 E.01684
G1 X109.868 Y121.894 E2.54276
G1 X109.48 Y122.153 E.01685
G1 X59.845 Y72.518 E2.53599
G1 X59.598 Y72.918 E.01697
G1 X109.087 Y122.407 E2.52855
G1 X108.684 Y122.65 E.01702
G1 X59.35 Y73.317 E2.52058
G1 X59.103 Y73.717 E.01697
G1 X108.28 Y122.894 E2.5126
G1 X107.877 Y123.137 E.01702
G1 X58.867 Y74.128 E2.50404
G1 X58.637 Y74.544 E.01719
G1 X107.458 Y123.366 E2.49445
G1 X107.04 Y123.594 E.01722
G1 X58.406 Y74.96 E2.48485
G2 X58.176 Y75.377 I4.41 J2.698 E.01721
G1 X106.621 Y123.822 E2.47519
G3 X106.191 Y124.039 I-2.579 J-4.578 E.0174
G1 X57.962 Y75.809 E2.46418
G1 X57.747 Y76.242 E.01744
G1 X68.41 Y86.904 E.54478
G1 X67.763 Y86.904 E.02337
G1 X57.533 Y76.674 E.52269
G2 X57.329 Y77.117 I6.226 J3.139 E.01761
G1 X67.116 Y86.904 E.50008
G1 X66.47 Y86.904 E.02337
M73 P25 R26
G1 X57.127 Y77.562 E.47733
G2 X56.934 Y78.016 I8.573 J3.912 E.01782
G1 X65.823 Y86.904 E.45414
G1 X65.176 Y86.904 E.02337
G1 X56.742 Y78.471 E.4309
G1 X56.565 Y78.94 E.01812
G1 X64.529 Y86.904 E.40694
G1 X63.882 Y86.904 E.02337
G1 X56.387 Y79.409 E.38298
G1 X56.209 Y79.878 E.01812
G1 X63.236 Y86.904 E.35901
G1 X62.589 Y86.904 E.02337
G1 X56.042 Y80.357 E.3345
G1 X55.883 Y80.846 E.01854
G1 X61.942 Y86.904 E.30956
G1 X61.295 Y86.904 E.02337
G1 X55.724 Y81.334 E.28462
G2 X55.569 Y81.825 I5.566 J2.025 E.01863
G1 X60.904 Y87.16 E.27258
G1 X60.904 Y87.807 E.02337
G1 X55.429 Y82.332 E.27976
G1 X55.288 Y82.838 E.01898
G1 X60.904 Y88.454 E.28694
G1 X60.904 Y89.101 E.02337
G1 X55.158 Y83.354 E.2936
G1 X55.037 Y83.88 E.01948
G1 X60.904 Y89.748 E.2998
G1 X60.904 Y90.394 E.02337
G1 X54.915 Y84.405 E.30601
G2 X54.801 Y84.938 I5.484 J1.454 E.01969
G1 X60.904 Y91.041 E.31184
G1 X60.904 Y91.688 E.02337
G1 X54.702 Y85.486 E.3169
G1 X54.603 Y86.033 E.02011
G1 X60.904 Y92.335 E.32197
G1 X60.904 Y92.982 E.02337
G1 X54.508 Y86.585 E.32682
G1 X54.427 Y87.151 E.02065
G1 X60.904 Y93.629 E.33096
G1 X60.904 Y94.275 E.02337
G1 X54.354 Y87.725 E.33468
G1 X54.287 Y88.304 E.02107
G1 X60.904 Y94.922 E.33813
G1 X60.904 Y95.569 E.02337
G1 X54.239 Y88.903 E.34056
G1 X54.192 Y89.503 E.02173
G1 X61.11 Y96.421 E.35349
; WIPE_START
G1 X59.696 Y95.007 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S6000
G1 X65.571 Y90.136 Z.6 F42000
G1 X68.89 Y87.384 Z.6
G1 Z.2
G1 E.8 F1800
G1 F5247.507
M204 S500
G1 X105.756 Y124.251 E1.88362
G1 X105.321 Y124.463 E.01748
G1 X69.096 Y88.237 E1.85089
G1 X69.096 Y88.884 E.02337
G1 X104.884 Y124.672 E1.82855
G1 X104.432 Y124.867 E.01778
G1 X69.096 Y89.53 E1.80547
G1 X69.096 Y90.177 E.02337
G1 X103.981 Y125.062 E1.78238
G1 X103.529 Y125.257 E.01778
G1 X69.096 Y90.824 E1.7593
G1 X69.096 Y91.471 E.02337
G1 X103.061 Y125.436 E1.73541
G1 X102.593 Y125.615 E.01811
G1 X69.096 Y92.118 E1.71148
G1 X69.096 Y92.764 E.02337
G1 X102.124 Y125.793 E1.68754
G3 X101.641 Y125.957 I-2.027 J-5.201 E.01844
G1 X69.096 Y93.411 E1.66284
G1 X69.096 Y94.058 E.02337
G1 X101.154 Y126.117 E1.63798
G1 X100.668 Y126.277 E.01851
G1 X69.096 Y94.705 E1.61312
G1 X69.096 Y95.352 E.02337
G1 X100.172 Y126.428 E1.5878
G1 X99.667 Y126.57 E.01897
G1 X69.096 Y95.998 E1.56197
G1 X69.096 Y96.645 E.02337
G1 X99.161 Y126.711 E1.53614
G3 X98.646 Y126.843 I-1.766 J-5.814 E.01921
G1 X68.899 Y97.096 E1.51987
G1 X68.252 Y97.096 E.02337
G1 X98.122 Y126.965 E1.52611
G1 X97.597 Y127.087 E.01946
M73 P26 R26
G1 X67.606 Y97.096 E1.53235
G1 X66.959 Y97.096 E.02337
G1 X97.06 Y127.197 E1.53797
G1 X96.514 Y127.298 E.02006
G1 X66.312 Y97.096 E1.54313
G1 X65.665 Y97.096 E.02337
G1 X95.968 Y127.399 E1.54828
G3 X95.412 Y127.489 I-1.263 J-6.02 E.02038
G1 X65.018 Y97.096 E1.5529
M73 P26 R25
G1 X64.371 Y97.096 E.02337
G1 X94.843 Y127.568 E1.5569
G1 X94.275 Y127.646 E.02073
G1 X63.725 Y97.096 E1.56091
G1 X63.078 Y97.096 E.02337
G1 X93.69 Y127.707 E1.56404
G1 X93.098 Y127.763 E.02146
G1 X62.431 Y97.096 E1.56687
G1 X61.784 Y97.096 E.02337
G1 X92.504 Y127.815 E1.56957
G1 X91.887 Y127.845 E.02233
G1 X54.146 Y90.105 E1.92826
G1 X54.121 Y90.726 E.02245
G1 X91.269 Y127.874 E1.89804
G3 X90.643 Y127.895 I-.535 J-6.82 E.02265
G1 X54.106 Y91.358 E1.86678
G1 X54.099 Y91.998 E.02312
G1 X89.997 Y127.896 E1.83415
G1 X89.352 Y127.897 E.02333
G1 X54.107 Y92.653 E1.80073
G1 X54.125 Y93.317 E.024
G1 X88.683 Y127.875 E1.76566
G3 X88.01 Y127.849 I-.021 J-8.122 E.02434
G1 X54.158 Y93.997 E1.72958
G1 X54.207 Y94.692 E.02518
G1 X87.307 Y127.793 E1.69121
G1 X86.605 Y127.738 E.02545
G1 X54.257 Y95.389 E1.65276
G1 X54.343 Y96.123 E.02668
G1 X85.885 Y127.665 E1.61157
G3 X85.146 Y127.572 I1.391 J-14.146 E.02691
G1 X54.43 Y96.856 E1.56938
G2 X54.543 Y97.616 I9.196 J-.979 E.02776
G1 X84.389 Y127.462 E1.5249
G1 X83.599 Y127.319 E.029
G1 X54.67 Y98.389 E1.47807
G1 X54.823 Y99.19 E.02944
G1 X82.809 Y127.176 E1.42987
G3 X81.971 Y126.985 I1.578 J-8.855 E.03106
G1 X55.016 Y100.029 E1.37724
G1 X55.21 Y100.87 E.03117
G1 X81.13 Y126.79 E1.32435
G3 X80.232 Y126.539 I2.162 J-9.476 E.03368
G1 X55.447 Y101.754 E1.26638
G2 X55.719 Y102.673 I17.801 J-4.777 E.03465
G1 X79.325 Y126.279 E1.20609
G1 X78.359 Y125.96 E.03673
G1 X56.045 Y103.646 E1.14009
G2 X56.4 Y104.648 I14.499 J-4.572 E.0384
M73 P27 R25
G1 X77.34 Y125.587 E1.06986
G3 X76.285 Y125.18 I4.966 J-14.416 E.04085
G1 X56.821 Y105.715 E.9945
G2 X57.332 Y106.873 I15.849 J-6.305 E.04575
G1 X75.141 Y124.682 E.9099
G3 X73.886 Y124.074 I7.56 J-17.195 E.05041
G1 X57.925 Y108.113 E.81547
G2 X58.651 Y109.485 I14.666 J-6.876 E.05611
G1 X72.51 Y123.344 E.70809
G3 X70.924 Y122.405 I8.987 J-16.985 E.06662
G1 X59.571 Y111.053 E.58004
G2 X60.934 Y113.062 I27.39 J-17.108 E.08776
G1 X68.963 Y121.091 E.41021
G3 X64.778 Y117.553 I21.094 J-29.194 E.19819
G1 X61.903 Y114.678 E.14686
; CHANGE_LAYER
; Z_HEIGHT: 0.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F5247.507
G1 X63.317 Y116.092 E-.76
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 2/42
; update layer progress
M73 L2
M991 S0 P1 ;notify layer change
; open powerlost recovery
M1003 S1
; OBJECT_ID: 15
M204 S10000
G17
G3 Z.6 I1.175 J.318 P1  F42000
G1 X68.602 Y96.602 Z.6
G1 Z.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F5895.652
M204 S6000
G1 X61.398 Y96.602 E.23166
G1 X61.398 Y87.398 E.29597
G1 X68.602 Y87.398 E.23166
G1 X68.602 Y96.542 E.29404
M204 S250
G1 X68.21 Y96.21 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6364.704
M204 S5000
G1 X61.79 Y96.21 E.19123
G1 X61.79 Y87.79 E.2508
G1 X68.21 Y87.79 E.19123
G1 X68.21 Y96.15 E.24902
; WIPE_START
M204 S6000
G1 X66.21 Y96.169 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X73.568 Y94.14 Z.8 F42000
G1 X108.898 Y84.398 Z.8
G1 Z.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F5895.652
M204 S6000
G1 X108.898 Y99.602 E.48891
G1 X125.596 Y99.602 E.53695
G3 X86.748 Y55.748 I-35.594 J-7.603 E5.16427
G1 X88.102 Y55.641 E.04368
G1 X88.102 Y51.602 E.12988
G1 X91.898 Y51.602 E.12206
G1 X91.898 Y55.642 E.12992
G3 X125.596 Y84.398 I-1.936 J36.391 E1.53111
G1 X108.958 Y84.398 E.53501
M204 S250
G1 X109.29 Y84.79 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6364.704
M204 S5000
G1 X109.29 Y99.21 E.42952
G1 X126.075 Y99.21 E.49996
G3 X87.71 Y55.279 I-36.075 J-7.214 E4.8794
G1 X87.71 Y51.21 E.12119
G1 X92.29 Y51.21 E.13642
G1 X92.29 Y55.279 E.1212
G3 X126.075 Y84.79 I-2.298 J36.724 E1.4369
G1 X109.35 Y84.79 E.49817
; WIPE_START
M204 S6000
G1 X109.342 Y86.79 E-.76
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




G1 X108.734 Y84.749 F42000
G1 Z.4
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.42054
G1 F6355.595
M204 S6000
G1 X70.902 Y122.581 E1.59594
G1 X71.231 Y122.786 E.01156
G1 X108.565 Y85.452 E1.57492
G1 X108.565 Y85.986 E.01593
G1 X71.56 Y122.991 E1.56106
G2 X71.899 Y123.186 I2.191 J-3.432 E.01168
G1 X108.565 Y86.52 E1.54674
G1 X108.565 Y87.054 E.01593
G1 X72.241 Y123.378 E1.5323
G1 X72.584 Y123.569 E.0117
G1 X108.565 Y87.588 E1.51786
G1 X108.565 Y88.123 E.01593
G1 X72.926 Y123.761 E1.50342
G2 X73.274 Y123.947 I2.111 J-3.523 E.01177
G1 X108.565 Y88.657 E1.48875
G1 X108.565 Y89.191 E.01593
G1 X73.63 Y124.125 E1.47372
G1 X73.986 Y124.303 E.01188
G1 X108.565 Y89.725 E1.45868
G1 X108.565 Y90.259 E.01593
G1 X74.343 Y124.481 E1.44365
G2 X74.699 Y124.658 I2.564 J-4.711 E.01189
G1 X108.565 Y90.793 E1.4286
G1 X108.565 Y91.327 E.01593
G1 X75.067 Y124.824 E1.4131
G1 X75.434 Y124.991 E.01203
M73 P28 R25
G1 X108.565 Y91.861 E1.3976
G1 X108.565 Y92.395 E.01593
G1 X75.808 Y125.152 E1.38185
G1 X76.183 Y125.31 E.01216
G1 X108.565 Y92.929 E1.36602
G1 X108.565 Y93.463 E.01593
G1 X76.563 Y125.464 E1.34997
G1 X76.951 Y125.611 E.01235
G1 X108.565 Y93.997 E1.33364
G1 X108.565 Y94.531 E.01593
G1 X77.338 Y125.758 E1.31731
G1 X77.725 Y125.905 E.01235
G1 X108.565 Y95.065 E1.30097
G1 X108.565 Y95.599 E.01593
G1 X78.116 Y126.048 E1.28448
G1 X78.519 Y126.179 E.01264
G1 X108.565 Y96.133 E1.26748
G1 X108.565 Y96.667 E.01593
G1 X78.922 Y126.31 E1.25048
G1 X79.325 Y126.441 E.01264
G1 X108.565 Y97.201 E1.23348
G1 X108.565 Y97.735 E.01593
G1 X79.73 Y126.57 E1.21641
G1 X80.148 Y126.686 E.01294
G1 X108.565 Y98.269 E1.19877
G1 X108.565 Y98.803 E.01593
G1 X80.566 Y126.802 E1.18114
G1 X80.984 Y126.918 E.01294
G1 X108.565 Y99.337 E1.16351
G1 X108.565 Y99.871 E.01593
G1 X81.413 Y127.023 E1.14538
G1 X81.845 Y127.125 E.01323
G1 X109.035 Y99.935 E1.14701
G1 X109.569 Y99.935 E.01593
G1 X82.276 Y127.228 E1.15133
G1 X82.719 Y127.319 E.01349
G1 X110.103 Y99.935 E1.15518
G1 X110.637 Y99.935 E.01593
G1 X83.162 Y127.41 E1.15902
G2 X83.619 Y127.488 I1.267 J-6.084 E.01382
G1 X111.171 Y99.935 E1.16229
G1 X111.705 Y99.935 E.01593
G1 X84.076 Y127.564 E1.16552
G1 X84.533 Y127.641 E.01383
G1 X112.239 Y99.935 E1.16875
G1 X112.773 Y99.935 E.01593
G1 X84.994 Y127.714 E1.17183
G1 X85.47 Y127.772 E.01429
G1 X113.307 Y99.935 E1.1743
G1 X113.841 Y99.935 E.01593
G1 X85.945 Y127.831 E1.17677
G2 X86.426 Y127.884 I.85 J-5.481 E.01443
G1 X114.375 Y99.935 E1.17902
G1 X114.909 Y99.935 E.01593
G1 X86.921 Y127.923 E1.18067
G1 X87.416 Y127.962 E.01481
G1 X115.443 Y99.935 E1.18232
G1 X115.977 Y99.935 E.01593
G1 X87.911 Y128.001 E1.18397
G2 X88.421 Y128.025 I.545 J-6.144 E.01524
G1 X116.511 Y99.935 E1.18498
G1 X117.045 Y99.935 E.01593
G1 X88.936 Y128.045 E1.18579
G2 X89.458 Y128.057 I.417 J-6.638 E.01557
G1 X117.579 Y99.935 E1.18631
G1 X118.113 Y99.935 E.01593
G1 X89.993 Y128.056 E1.18627
G1 X90.528 Y128.055 E.01596
G1 X118.647 Y99.935 E1.18623
G1 X119.181 Y99.935 E.01593
G1 X91.073 Y128.044 E1.18577
G1 X91.633 Y128.017 E.01675
G1 X119.715 Y99.935 E1.18464
G1 X120.249 Y99.935 E.01593
G1 X92.194 Y127.991 E1.18351
G2 X92.764 Y127.955 I-.107 J-6.252 E.01704
G1 X120.783 Y99.935 E1.182
G1 X121.317 Y99.935 E.01593
G1 X93.353 Y127.9 E1.17968
G1 X93.942 Y127.845 E.01765
G1 X121.852 Y99.935 E1.17735
G1 X122.386 Y99.935 E.01593
G1 X94.551 Y127.769 E1.17418
G1 X95.171 Y127.684 E.01865
G1 X122.92 Y99.935 E1.17057
G1 X123.454 Y99.935 E.01593
G1 X95.795 Y127.594 E1.16678
G1 X96.45 Y127.473 E.01988
G1 X123.988 Y99.935 E1.16167
G1 X124.522 Y99.935 E.01593
G1 X97.105 Y127.352 E1.15656
G2 X97.783 Y127.208 I-1.228 J-7.467 E.02067
G1 X125.056 Y99.935 E1.1505
G1 X125.173 Y99.935 E.0035
G1 X125.042 Y100.484 E.01682
G1 X98.479 Y127.046 E1.12054
G2 X99.19 Y126.869 I-1.661 J-8.193 E.02186
G1 X124.873 Y101.186 E1.08344
M73 P29 R25
G3 X124.661 Y101.932 I-8.173 J-1.918 E.02313
G1 X99.931 Y126.662 E1.04324
M73 P29 R24
G2 X100.688 Y126.439 I-2.064 J-8.409 E.02354
G1 X124.444 Y102.684 E1.00213
G3 X124.179 Y103.483 I-9.229 J-2.617 E.02512
G1 X101.484 Y126.177 E.95737
G2 X102.296 Y125.899 I-2.62 J-8.981 E.0256
G1 X123.906 Y104.289 E.91163
G1 X123.576 Y105.153 E.02759
G1 X103.159 Y125.571 E.86132
G2 X104.063 Y125.2 I-3.589 J-10.05 E.02917
G1 X123.206 Y106.057 E.80755
G3 X122.783 Y107.015 I-12.414 J-4.919 E.03124
G1 X105.007 Y124.79 E.74985
G2 X106.038 Y124.293 I-4.925 J-11.537 E.03415
G1 X122.31 Y108.021 E.68644
G1 X121.724 Y109.142 E.03773
G1 X107.148 Y123.717 E.61486
G2 X108.377 Y123.023 I-7.303 J-14.355 E.0421
G1 X121.017 Y110.383 E.53324
G3 X120.134 Y111.799 I-15.906 J-8.927 E.0498
G1 X109.804 Y122.129 E.43578
G2 X111.586 Y120.881 I-12.726 J-20.068 E.06491
G1 X118.907 Y113.56 E.30883
G3 X115.667 Y117.335 I-28.582 J-21.26 E.14851
G1 X113.078 Y119.924 E.10922
; WIPE_START
G1 X114.492 Y118.51 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X113.338 Y110.965 Z.8 F42000
G1 X109.249 Y84.234 Z.8
G1 Z.4
G1 E.8 F1800
G1 F6355.595
M204 S6000
G1 X120.585 Y72.898 E.47822
G3 X120.792 Y73.225 I-4.658 J3.175 E.01155
G1 X109.952 Y84.065 E.45727
G1 X110.486 Y84.065 E.01593
G1 X120.989 Y73.562 E.44306
G1 X121.187 Y73.898 E.01164
G1 X111.02 Y84.065 E.42886
G1 X111.554 Y84.065 E.01593
G1 X121.384 Y74.235 E.41466
G3 X121.573 Y74.58 I-4.543 J2.712 E.01174
G1 X112.088 Y84.065 E.40011
G1 X112.623 Y84.065 E.01593
G1 X121.76 Y74.927 E.38546
G1 X121.947 Y75.275 E.01176
G1 X113.157 Y84.065 E.37081
G1 X113.691 Y84.065 E.01593
G1 X122.131 Y75.624 E.35605
G1 X122.307 Y75.983 E.0119
G1 X114.225 Y84.065 E.34094
G1 X114.759 Y84.065 E.01593
G1 X122.483 Y76.341 E.32583
G3 X122.658 Y76.7 I-5.092 J2.705 E.01192
G1 X115.293 Y84.065 E.31069
G1 X115.827 Y84.065 E.01593
G1 X122.823 Y77.068 E.29514
G1 X122.988 Y77.437 E.01205
G1 X116.361 Y84.065 E.27958
G1 X116.895 Y84.065 E.01593
G1 X123.154 Y77.806 E.26403
G3 X123.309 Y78.185 I-5.372 J2.417 E.01222
G1 X117.429 Y84.065 E.24804
G1 X117.963 Y84.065 E.01593
G1 X123.463 Y78.564 E.23203
G1 X123.618 Y78.944 E.01222
G1 X118.497 Y84.065 E.21602
G1 X119.031 Y84.065 E.01593
G1 X123.761 Y79.335 E.19953
G1 X123.903 Y79.727 E.01244
G1 X119.565 Y84.065 E.18299
G1 X120.099 Y84.065 E.01593
G1 X124.045 Y80.119 E.16645
G3 X124.185 Y80.513 I-4.443 J1.804 E.01247
G1 X120.633 Y84.065 E.14984
G1 X121.167 Y84.065 E.01593
G1 X124.313 Y80.919 E.13269
G1 X124.44 Y81.326 E.01271
G1 X121.701 Y84.065 E.11554
G1 X122.235 Y84.065 E.01593
G1 X124.567 Y81.732 E.09839
G3 X124.688 Y82.146 I-4.649 J1.585 E.01284
G1 X122.769 Y84.065 E.08096
G1 X123.303 Y84.065 E.01593
G1 X124.801 Y82.567 E.06316
G1 X124.913 Y82.989 E.01302
G1 X123.837 Y84.065 E.04537
G1 X124.371 Y84.065 E.01593
G1 X125.025 Y83.411 E.02757
G3 X125.127 Y83.843 I-6.066 J1.661 E.01324
G1 X124.736 Y84.234 E.01651
; WIPE_START
G1 X125.127 Y83.843 E-.21031
G1 X125.025 Y83.411 E-.16867
G1 X124.371 Y84.065 E-.35127
G1 X124.293 Y84.065 E-.02975
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X118.651 Y78.924 Z.8 F42000
G1 X88.848 Y51.766 Z.8
G1 Z.4
G1 E.8 F1800
G1 F6355.595
M204 S6000
G1 X88.435 Y52.178 E.0174
G1 X88.435 Y52.712 E.01593
G1 X89.212 Y51.935 E.03277
G1 X89.746 Y51.935 E.01593
G1 X88.435 Y53.246 E.0553
G1 X88.435 Y53.78 E.01593
G1 X90.28 Y51.935 E.07783
G1 X90.814 Y51.935 E.01593
G1 X88.435 Y54.314 E.10036
G1 X88.435 Y54.848 E.01593
G1 X91.348 Y51.935 E.12289
G1 X91.565 Y51.935 E.00645
G1 X91.565 Y52.253 E.00948
G1 X88.266 Y55.552 E.13917
; WIPE_START
G1 X89.68 Y54.138 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X82.683 Y57.188 Z.8 F42000
G1 X66.956 Y64.045 Z.8
G1 Z.4
G1 E.8 F1800
G1 F6355.595
M204 S6000
G1 X64.292 Y66.709 E.11239
G2 X61.097 Y70.438 I28.32 J27.498 E.14658
G1 X68.42 Y63.115 E.30891
G3 X70.22 Y61.849 I15.448 J20.05 E.06567
G1 X59.841 Y72.228 E.43785
G1 X58.954 Y73.648 E.04993
G1 X71.649 Y60.954 E.53552
G1 X72.871 Y60.266 E.04181
G1 X58.275 Y74.862 E.61572
G2 X57.71 Y75.961 I11.129 J6.417 E.03688
G1 X73.973 Y59.698 E.68609
G3 X74.997 Y59.208 I10.007 J19.609 E.03385
G1 X57.207 Y76.999 E.75049
G2 X56.787 Y77.952 I18.128 J8.541 E.03107
G1 X75.946 Y58.793 E.80823
G3 X76.846 Y58.427 I4.856 J10.666 E.02896
G1 X56.43 Y78.844 E.86125
G1 X56.104 Y79.704 E.02744
G1 X77.711 Y58.096 E.91151
G1 X78.525 Y57.816 E.02569
G1 X55.82 Y80.521 E.95781
G1 X55.563 Y81.312 E.02481
G1 X79.315 Y57.561 E1.00195
G1 X80.079 Y57.331 E.0238
G1 X55.336 Y82.073 E1.04375
G1 X55.136 Y82.807 E.02269
G1 X80.809 Y57.134 E1.08301
G1 X81.527 Y56.95 E.02211
G1 X54.946 Y83.532 E1.12134
G1 X54.783 Y84.228 E.02133
G1 X82.22 Y56.791 E1.15742
G1 X82.896 Y56.649 E.02061
G1 X54.643 Y84.902 E1.19184
G2 X54.523 Y85.557 I8.771 J1.955 E.01986
G1 X83.561 Y56.519 E1.22497
G1 X84.202 Y56.411 E.0194
G1 X54.415 Y86.198 E1.25656
G1 X54.308 Y86.84 E.0194
G1 X84.839 Y56.308 E1.28797
G1 X85.451 Y56.23 E.0184
G1 X54.233 Y87.449 E1.31693
G1 X54.161 Y88.054 E.01819
G1 X86.063 Y56.153 E1.34577
G3 X86.651 Y56.099 I.939 J7.025 E.01761
G1 X54.091 Y88.658 E1.37352
G1 X54.048 Y89.235 E.01726
G1 X87.234 Y56.049 E1.39995
G1 X87.818 Y56 E.01747
G1 X54.005 Y89.812 E1.42639
G2 X53.976 Y90.375 I7.594 J.672 E.01682
G1 X91.565 Y52.787 E1.58566
G1 X91.565 Y53.321 E.01593
G1 X53.956 Y90.93 E1.58653
G2 X53.941 Y91.479 I8.981 J.513 E.01637
G1 X91.565 Y53.855 E1.58715
G1 X91.565 Y54.389 E.01593
G1 X53.937 Y92.016 E1.5873
G2 X53.946 Y92.542 I7.096 J.152 E.01569
G1 X91.565 Y54.923 E1.58695
G1 X91.565 Y55.457 E.01593
G1 X53.961 Y93.06 E1.58629
G1 X53.977 Y93.579 E.01547
G1 X91.602 Y55.954 E1.58721
G1 X92.098 Y55.992 E.01484
G1 X53.999 Y94.091 E1.6072
G1 X54.038 Y94.586 E.01481
G1 X61.065 Y87.559 E.29642
G1 X61.065 Y88.093 E.01593
G1 X54.077 Y95.081 E.29478
G1 X54.116 Y95.576 E.01481
G1 X61.065 Y88.627 E.29313
G1 X61.065 Y89.161 E.01593
G1 X54.171 Y96.055 E.29081
G1 X54.231 Y96.529 E.01425
G1 X61.065 Y89.695 E.28826
G1 X61.065 Y90.23 E.01593
M73 P30 R24
G1 X54.292 Y97.002 E.28572
G2 X54.355 Y97.474 I4.948 J-.422 E.01418
G1 X61.065 Y90.764 E.28306
G1 X61.065 Y91.298 E.01593
G1 X54.435 Y97.927 E.27968
G1 X54.515 Y98.381 E.01375
G1 X61.065 Y91.832 E.2763
G1 X61.065 Y92.366 E.01593
G1 X54.595 Y98.835 E.27292
G2 X54.68 Y99.284 I6.123 J-.935 E.01362
G1 X61.065 Y92.9 E.26932
G1 X61.065 Y93.434 E.01593
G1 X54.775 Y99.724 E.26534
G2 X54.872 Y100.16 I8.428 J-1.651 E.01335
G1 X61.065 Y93.968 E.26123
G1 X61.065 Y94.502 E.01593
G1 X54.976 Y100.59 E.25684
G2 X55.083 Y101.018 I5.824 J-1.225 E.01314
G1 X61.065 Y95.036 E.25234
G1 X61.065 Y95.57 E.01593
G1 X55.2 Y101.434 E.24739
G1 X55.318 Y101.851 E.01291
G1 X61.065 Y96.104 E.24244
G1 X61.065 Y96.638 E.01593
G1 X55.435 Y102.268 E.23749
G2 X55.555 Y102.681 I4.351 J-1.041 E.01286
G1 X61.301 Y96.935 E.24239
G1 X61.835 Y96.935 E.01593
G1 X55.689 Y103.081 E.25928
G1 X55.823 Y103.482 E.01259
G1 X62.369 Y96.935 E.27616
G1 X62.903 Y96.935 E.01593
G1 X55.957 Y103.882 E.29304
G2 X56.091 Y104.282 I5.447 J-1.609 E.01258
G1 X63.437 Y96.935 E.3099
G1 X63.971 Y96.935 E.01593
G1 X56.237 Y104.67 E.32627
G1 X56.383 Y105.058 E.01237
G1 X64.506 Y96.935 E.34264
G1 X65.04 Y96.935 E.01593
G1 X56.536 Y105.439 E.35873
G1 X56.69 Y105.819 E.01223
G1 X65.574 Y96.935 E.37475
G1 X66.108 Y96.935 E.01593
G1 X56.85 Y106.193 E.39052
G1 X57.016 Y106.561 E.01205
G1 X66.642 Y96.935 E.40606
G1 X67.176 Y96.935 E.01593
G1 X57.182 Y106.929 E.4216
G1 X57.347 Y107.298 E.01205
G1 X67.71 Y96.935 E.43713
G1 X68.244 Y96.935 E.01593
G1 X57.516 Y107.663 E.45254
G1 X57.697 Y108.017 E.01184
G1 X106.021 Y59.692 E2.03857
G1 X106.374 Y59.873 E.01184
G1 X57.877 Y108.37 E2.04586
G1 X58.057 Y108.724 E.01184
G1 X106.727 Y60.054 E2.05316
G3 X107.078 Y60.237 I-2.453 J5.121 E.01181
G1 X58.237 Y109.078 E2.06035
G2 X58.429 Y109.42 I3.652 J-1.822 E.01171
G1 X107.421 Y60.428 E2.06673
G1 X107.764 Y60.619 E.01171
G1 X58.623 Y109.76 E2.07301
G1 X58.817 Y110.1 E.01168
G1 X108.107 Y60.811 E2.07927
G1 X108.44 Y61.012 E.0116
G1 X59.012 Y110.44 E2.08512
G2 X59.21 Y110.775 I4.645 J-2.519 E.01163
G1 X108.773 Y61.213 E2.0908
G1 X109.106 Y61.414 E.0116
G1 X59.415 Y111.105 E2.09621
G1 X59.619 Y111.434 E.01157
G1 X109.431 Y61.623 E2.10128
G1 X109.753 Y61.834 E.01151
G1 X59.831 Y111.756 E2.10595
G1 X60.043 Y112.078 E.0115
G1 X110.076 Y62.046 E2.11061
G3 X110.397 Y62.259 I-2.713 J4.444 E.0115
G1 X60.261 Y112.394 E2.11498
G1 X60.483 Y112.706 E.01142
G1 X110.709 Y62.48 E2.11878
G1 X111.022 Y62.702 E.01143
G1 X60.706 Y113.018 E2.12258
G1 X60.928 Y113.33 E.01142
G1 X111.334 Y62.924 E2.12639
G3 X111.638 Y63.153 I-3.139 J4.473 E.01138
G1 X61.151 Y113.641 E2.12983
G1 X61.386 Y113.94 E.01134
G1 X111.941 Y63.385 E2.13268
G1 X112.244 Y63.616 E.01136
G1 X61.621 Y114.239 E2.13552
G1 X61.857 Y114.537 E.01134
G1 X112.542 Y63.852 E2.13815
G1 X112.835 Y64.093 E.01132
G1 X62.092 Y114.836 E2.1406
G2 X62.333 Y115.129 I3.164 J-2.36 E.01132
G1 X113.129 Y64.333 E2.1428
G3 X113.42 Y64.576 I-3.323 J4.282 E.01131
G1 X62.582 Y115.414 E2.14461
G1 X62.83 Y115.7 E.01129
G1 X113.704 Y64.826 E2.14611
G1 X113.988 Y65.076 E.01129
G1 X63.078 Y115.986 E2.14762
G1 X63.327 Y116.271 E.01129
G1 X114.272 Y65.326 E2.14912
G3 X114.547 Y65.585 I-3.571 J4.082 E.01127
G1 X63.586 Y116.546 E2.14979
G1 X63.847 Y116.819 E.01127
G1 X114.822 Y65.844 E2.15036
G1 X115.097 Y66.104 E.01127
G1 X64.109 Y117.092 E2.15093
G1 X64.37 Y117.364 E.01127
G1 X115.366 Y66.368 E2.15127
G1 X115.631 Y66.638 E.01126
G1 X64.634 Y117.634 E2.15129
G1 X64.905 Y117.897 E.01127
M73 P31 R24
G1 X115.895 Y66.907 E2.15103
G1 X116.16 Y67.176 E.01126
G1 X65.176 Y118.16 E2.15076
G2 X65.453 Y118.418 I5.072 J-5.174 E.01127
G1 X116.417 Y67.454 E2.14991
G1 X116.672 Y67.733 E.01128
G1 X65.731 Y118.674 E2.14894
G2 X66.012 Y118.926 I3.541 J-3.661 E.01128
G1 X116.926 Y68.012 E2.14782
G3 X117.177 Y68.296 I-3.938 J3.723 E.01129
G1 X66.3 Y119.172 E2.14623
G1 X66.588 Y119.418 E.0113
G1 X117.422 Y68.584 E2.14443
G1 X117.668 Y68.873 E.0113
G1 X66.876 Y119.665 E2.14264
G1 X67.164 Y119.911 E.0113
G1 X117.911 Y69.163 E2.14078
G1 X118.148 Y69.461 E.01134
G1 X67.461 Y120.147 E2.13819
G1 X67.762 Y120.38 E.01135
G1 X118.384 Y69.759 E2.13546
G1 X118.62 Y70.057 E.01134
G1 X68.063 Y120.613 E2.13272
G1 X68.364 Y120.846 E.01135
G1 X118.848 Y70.363 E2.12964
G1 X119.074 Y70.67 E.01139
G1 X68.667 Y121.078 E2.12642
G1 X68.978 Y121.301 E.01142
G1 X119.301 Y70.978 E2.12286
G3 X119.522 Y71.291 I-4.366 J3.321 E.01143
G1 X69.289 Y121.524 E2.11907
G2 X69.606 Y121.741 I4.351 J-5.987 E.01146
G1 X119.739 Y71.608 E2.11488
G1 X119.956 Y71.925 E.01146
G1 X69.924 Y121.957 E2.11061
G2 X70.245 Y122.17 I3.009 J-4.198 E.0115
G1 X120.17 Y72.245 E2.10609
G1 X120.378 Y72.571 E.01154
G1 X70.451 Y122.498 E2.10617
M204 S10000
G1 X68.766 Y96.413 F42000
G1 F6355.595
M204 S6000
G1 X105.662 Y59.517 E1.55646
G1 X105.298 Y59.347 E.01198
G1 X68.935 Y95.71 E1.53397
G1 X68.935 Y95.176 E.01593
G1 X104.935 Y59.176 E1.51863
G2 X104.566 Y59.011 I-2.556 J5.194 E.01205
G1 X68.935 Y94.642 E1.50309
G1 X68.935 Y94.108 E.01593
G1 X104.192 Y58.851 E1.4873
M73 P31 R23
G1 X103.818 Y58.691 E.01214
G1 X68.935 Y93.574 E1.47151
G1 X68.935 Y93.04 E.01593
G1 X103.439 Y58.536 E1.45555
G1 X103.054 Y58.387 E.01232
G1 X68.935 Y92.506 E1.4393
G1 X68.935 Y91.971 E.01593
G1 X102.669 Y58.238 E1.42305
G2 X102.28 Y58.093 I-2.271 J5.485 E.01238
G1 X68.935 Y91.437 E1.40665
M73 P32 R23
G1 X68.935 Y90.903 E.01593
G1 X101.884 Y57.955 E1.38992
G1 X101.487 Y57.818 E.01252
G1 X68.935 Y90.369 E1.37319
G1 X68.935 Y89.835 E.01593
G1 X101.087 Y57.684 E1.35631
G1 X100.678 Y57.558 E.01274
G1 X68.935 Y89.301 E1.33908
G1 X68.935 Y88.767 E.01593
G1 X100.27 Y57.432 E1.32186
G2 X99.857 Y57.311 I-1.946 J5.859 E.01284
G1 X68.935 Y88.233 E1.30445
G1 X68.935 Y87.699 E.01593
G1 X99.437 Y57.198 E1.28671
G1 X99.016 Y57.084 E.01299
G1 X68.935 Y87.165 E1.26897
G1 X68.935 Y87.065 E.003
G1 X68.502 Y87.065 E.01293
G1 X98.588 Y56.978 E1.2692
G1 X98.152 Y56.88 E.01334
G1 X67.968 Y87.065 E1.27332
G1 X67.434 Y87.065 E.01593
G1 X97.716 Y56.783 E1.27744
G1 X97.279 Y56.685 E.01334
G1 X66.9 Y87.065 E1.28156
G1 X66.366 Y87.065 E.01593
G1 X96.838 Y56.592 E1.28549
G1 X96.384 Y56.512 E.01375
G1 X65.832 Y87.065 E1.28887
G1 X65.298 Y87.065 E.01593
G1 X95.931 Y56.432 E1.29225
G2 X95.473 Y56.355 I-1.266 J6.132 E.01383
G1 X64.764 Y87.065 E1.29549
G1 X64.23 Y87.065 E.01593
G1 X95.004 Y56.29 E1.29823
G1 X94.535 Y56.225 E.01413
G1 X63.695 Y87.065 E1.30097
G1 X63.161 Y87.065 E.01593
G1 X94.058 Y56.168 E1.30337
G1 X93.574 Y56.118 E.01452
G1 X62.627 Y87.065 E1.30547
G1 X62.093 Y87.065 E.01593
G1 X93.09 Y56.068 E1.30758
G2 X92.594 Y56.03 I-.988 J9.485 E.01482
G1 X61.39 Y87.234 E1.31636
; CHANGE_LAYER
; Z_HEIGHT: 0.6
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F6355.595
G1 X62.804 Y85.82 E-.76
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 3/42
; update layer progress
M73 L3
M991 S0 P2 ;notify layer change
; OBJECT_ID: 15
M204 S10000
G17
G3 Z.8 I-1.072 J.576 P1  F42000
G1 X68.602 Y96.602 Z.8
G1 Z.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F5895.652
M204 S6000
G1 X61.398 Y96.602 E.23166
G1 X61.398 Y87.398 E.29597
G1 X68.602 Y87.398 E.23166
G1 X68.602 Y96.542 E.29404
M204 S250
G1 X68.21 Y96.21 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6364.704
M204 S5000
G1 X61.79 Y96.21 E.19123
G1 X61.79 Y87.79 E.2508
G1 X68.21 Y87.79 E.19123
G1 X68.21 Y96.15 E.24902
; WIPE_START
M204 S6000
G1 X66.21 Y96.169 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X73.568 Y94.14 Z1 F42000
G1 X108.898 Y84.398 Z1
G1 Z.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F5895.652
M204 S6000
G1 X108.898 Y99.602 E.48891
G1 X125.596 Y99.602 E.53694
G3 X86.748 Y55.748 I-35.594 J-7.603 E5.16427
G1 X88.102 Y55.641 E.04368
G1 X88.102 Y51.602 E.12988
G1 X91.898 Y51.602 E.12206
G1 X91.898 Y55.642 E.12992
G3 X125.596 Y84.398 I-1.936 J36.392 E1.53111
G1 X108.958 Y84.398 E.53502
M204 S250
G1 X109.29 Y84.79 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6364.704
M204 S5000
G1 X109.29 Y99.21 E.42952
G1 X126.075 Y99.21 E.49996
G3 X87.71 Y55.279 I-36.075 J-7.214 E4.8794
G1 X87.71 Y51.21 E.12119
G1 X92.29 Y51.21 E.13642
G1 X92.29 Y55.279 E.12121
G3 X126.075 Y84.79 I-2.298 J36.724 E1.4369
G1 X109.35 Y84.79 E.49817
; WIPE_START
M204 S6000
G1 X109.342 Y86.79 E-.76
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




G1 X117.979 Y68.979 F42000
G1 Z.6
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.42054
G1 F6355.595
M204 S6000
G1 X115.205 Y66.206 E.11699
G2 X111.555 Y63.09 I-24.833 J25.392 E.14329
G1 X118.902 Y70.436 E.30993
G3 X120.161 Y72.229 I-35.858 J26.515 E.06535
M73 P33 R23
G1 X109.784 Y61.853 E.43773
G2 X108.357 Y60.959 I-13.509 J19.995 E.05025
G1 X121.032 Y73.635 E.53471
G3 X121.724 Y74.861 I-16.208 J9.957 E.04201
G1 X107.128 Y60.265 E.61572
G2 X106.022 Y59.692 I-8.282 J14.648 E.03718
G1 X122.302 Y75.972 E.68677
G3 X122.79 Y76.995 I-14.42 J7.514 E.0338
G1 X105.004 Y59.209 E.75028
G2 X104.053 Y58.792 I-6.452 J13.414 E.031
G1 X123.214 Y77.953 E.80831
G1 X123.581 Y78.854 E.02901
G1 X103.151 Y58.424 E.86182
G2 X102.289 Y58.096 I-5.133 J12.18 E.02754
G1 X123.893 Y79.7 E.91138
G3 X124.191 Y80.532 I-9.33 J3.81 E.02637
G1 X101.471 Y57.812 E.95843
G2 X100.685 Y57.56 I-4.004 J11.137 E.02463
G1 X124.435 Y81.31 E1.00186
G3 X124.673 Y82.082 I-10.951 J3.8 E.02411
G1 X99.919 Y57.328 E1.04424
G1 X99.187 Y57.13 E.02261
G1 X124.876 Y82.819 E1.08367
G3 X125.045 Y83.522 I-9.964 J2.771 E.02159
G1 X98.473 Y56.95 E1.12095
G1 X97.778 Y56.789 E.02126
G1 X125.054 Y84.065 E1.1506
G1 X124.52 Y84.065 E.01593
G1 X97.101 Y56.646 E1.15666
G1 X96.439 Y56.519 E.02009
G1 X123.985 Y84.065 E1.16203
G1 X123.451 Y84.065 E.01593
G1 X95.796 Y56.409 E1.16666
G1 X95.163 Y56.31 E.01911
G1 X122.917 Y84.065 E1.17082
G1 X122.383 Y84.065 E.01593
G1 X94.547 Y56.228 E1.17429
G1 X93.939 Y56.155 E.01824
G1 X121.849 Y84.065 E1.17738
G1 X121.315 Y84.065 E.01593
G1 X93.347 Y56.096 E1.17984
G1 X92.765 Y56.048 E.01742
G1 X120.781 Y84.065 E1.18187
G1 X120.247 Y84.065 E.01593
G1 X91.997 Y55.815 E1.19172
; WIPE_START
G1 X93.411 Y57.229 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X91.734 Y52.348 Z1 F42000
G1 Z.6
G1 E.8 F1800
G1 F6355.595
M204 S6000
G1 X91.322 Y51.935 E.01739
G1 X90.788 Y51.935 E.01593
G1 X91.565 Y52.712 E.03276
G1 X91.565 Y53.246 E.01593
G1 X90.254 Y51.935 E.05529
G1 X89.72 Y51.935 E.01593
G1 X91.565 Y53.78 E.07782
G1 X91.565 Y54.314 E.01593
G1 X89.186 Y51.935 E.10035
G1 X88.652 Y51.935 E.01593
G1 X91.565 Y54.848 E.12288
G1 X91.565 Y55.382 E.01593
G1 X88.435 Y52.253 E.13201
G1 X88.435 Y52.787 E.01593
G1 X119.713 Y84.065 E1.31946
G1 X119.179 Y84.065 E.01593
G1 X88.435 Y53.321 E1.29693
G1 X88.435 Y53.855 E.01593
G1 X118.645 Y84.065 E1.2744
G1 X118.111 Y84.065 E.01593
G1 X88.435 Y54.389 E1.25187
G1 X88.435 Y54.923 E.01593
G1 X117.577 Y84.065 E1.22934
G1 X117.043 Y84.065 E.01593
G1 X88.435 Y55.457 E1.20681
G1 X88.435 Y55.947 E.01463
G1 X88.395 Y55.951 E.00121
G1 X116.509 Y84.065 E1.18599
G1 X115.975 Y84.065 E.01593
G1 X87.903 Y55.993 E1.18422
G1 X87.411 Y56.034 E.01474
G1 X115.441 Y84.065 E1.18246
G1 X114.907 Y84.065 E.01593
G1 X86.918 Y56.076 E1.18069
G1 X86.426 Y56.118 E.01474
G1 X114.373 Y84.065 E1.17893
G1 X113.839 Y84.065 E.01593
G1 X85.942 Y56.168 E1.17682
G1 X85.468 Y56.228 E.01425
G1 X113.305 Y84.065 E1.17428
G1 X112.771 Y84.065 E.01593
G1 X84.995 Y56.289 E1.17174
G2 X84.529 Y56.357 I.629 J5.928 E.01405
G1 X112.237 Y84.065 E1.16886
G1 X111.703 Y84.065 E.01593
G1 X84.071 Y56.433 E1.16563
G1 X83.614 Y56.51 E.01383
G1 X111.169 Y84.065 E1.16239
G1 X110.635 Y84.065 E.01593
G1 X83.163 Y56.593 E1.1589
G1 X82.722 Y56.686 E.01345
G1 X110.101 Y84.065 E1.15498
G1 X109.567 Y84.065 E.01593
G1 X82.28 Y56.779 E1.15106
G1 X81.839 Y56.871 E.01345
G1 X109.032 Y84.065 E1.14714
G1 X108.565 Y84.065 E.01395
G1 X108.565 Y84.131 E.00198
G1 X81.413 Y56.979 E1.14541
G1 X80.987 Y57.087 E.01311
G1 X108.565 Y84.665 E1.16337
G1 X108.565 Y85.199 E.01593
G1 X80.561 Y57.195 E1.18134
G2 X80.145 Y57.313 I1.214 J5.064 E.0129
G1 X108.565 Y85.733 E1.19888
G1 X108.565 Y86.267 E.01593
G1 X79.734 Y57.436 E1.21623
G1 X79.323 Y57.559 E.0128
G1 X108.565 Y86.801 E1.23357
G1 X108.565 Y87.335 E.01593
G1 X78.912 Y57.683 E1.25089
G1 X78.515 Y57.819 E.01253
G1 X108.565 Y87.869 E1.26765
G1 X108.565 Y88.403 E.01593
G1 X78.118 Y57.956 E1.28441
G1 X77.72 Y58.093 E.01253
M73 P34 R23
G1 X108.565 Y88.937 E1.30117
G1 X108.565 Y89.471 E.01593
G1 X77.332 Y58.238 E1.31756
G1 X76.947 Y58.388 E.01231
G1 X108.565 Y90.005 E1.33377
G1 X108.565 Y90.539 E.01593
G1 X76.563 Y58.538 E1.34999
G2 X76.181 Y58.69 I1.644 J4.677 E.01226
G1 X108.565 Y91.073 E1.3661
G1 X108.565 Y91.607 E.01593
G1 X75.81 Y58.852 E1.38177
G1 X75.438 Y59.015 E.0121
G1 X108.565 Y92.141 E1.39744
G1 X108.565 Y92.675 E.01593
G1 X75.067 Y59.177 E1.41311
G2 X74.7 Y59.345 I1.841 J4.526 E.01203
G1 X108.565 Y93.209 E1.42859
G1 X108.565 Y93.744 E.01593
G1 X74.341 Y59.52 E1.44373
G1 X73.982 Y59.695 E.01191
G1 X108.565 Y94.278 E1.45887
G1 X108.565 Y94.812 E.01593
G1 X73.623 Y59.87 E1.47402
G2 X73.274 Y60.055 I2.053 J4.29 E.01179
G1 X108.565 Y95.346 E1.48874
G1 X108.565 Y95.88 E.01593
G1 X72.927 Y60.242 E1.50337
G1 X72.58 Y60.429 E.01176
G1 X108.565 Y96.414 E1.51799
G1 X108.565 Y96.948 E.01593
G1 X72.234 Y60.617 E1.53262
G2 X71.897 Y60.814 I2.209 J4.161 E.01165
G1 X108.565 Y97.482 E1.54683
G1 X108.565 Y98.016 E.01593
G1 X71.562 Y61.013 E1.56096
G1 X71.227 Y61.212 E.01162
G1 X108.565 Y98.55 E1.57509
G1 X108.565 Y99.084 E.01593
G1 X70.894 Y61.414 E1.58912
G1 X70.571 Y61.624 E.01152
G1 X120.375 Y111.428 E2.10097
G1 X120.165 Y111.752 E.01152
G1 X70.247 Y61.834 E2.10578
G1 X69.923 Y62.045 E.01152
G1 X119.955 Y112.076 E2.11059
G3 X119.74 Y112.395 I-3.585 J-2.192 E.01148
G1 X69.605 Y62.26 E2.11492
G1 X69.293 Y62.482 E.01142
G1 X119.517 Y112.706 E2.11871
G1 X119.295 Y113.018 E.01142
G1 X68.981 Y62.704 E2.1225
G1 X68.668 Y62.926 E.01142
G1 X119.072 Y113.33 E2.12628
G1 X118.85 Y113.641 E.01142
G1 X68.361 Y63.152 E2.12987
G1 X68.06 Y63.385 E.01135
G1 X118.615 Y113.941 E2.13267
G1 X118.38 Y114.24 E.01135
G1 X67.759 Y63.618 E2.13546
G1 X67.458 Y63.851 E.01135
G1 X118.145 Y114.539 E2.13825
G1 X117.91 Y114.838 E.01135
G1 X67.162 Y64.09 E2.14081
G1 X66.869 Y64.33 E.01132
G1 X117.665 Y115.127 E2.14286
G1 X117.419 Y115.414 E.0113
G1 X66.584 Y64.58 E2.14447
M73 P34 R22
G1 X66.299 Y64.829 E.01129
G1 X117.172 Y115.702 E2.14608
G1 X116.925 Y115.989 E.0113
G1 X66.014 Y65.078 E2.1477
G1 X65.729 Y65.327 E.01129
G1 X116.671 Y116.269 E2.149
G1 X116.413 Y116.544 E.01127
G1 X65.452 Y65.583 E2.14979
G1 X65.176 Y65.842 E.01127
G1 X116.154 Y116.82 E2.15052
G1 X115.896 Y117.096 E.01127
G1 X64.903 Y66.103 E2.15113
G1 X64.634 Y66.368 E.01126
G1 X115.631 Y117.365 E2.15133
G1 X115.361 Y117.629 E.01127
G1 X64.365 Y66.633 E2.15125
G2 X64.105 Y66.907 I3.553 J3.629 E.01127
G1 X115.09 Y117.892 E2.1508
G1 X114.82 Y118.156 E.01127
G1 X63.846 Y67.182 E2.1503
M73 P35 R22
G1 X63.587 Y67.458 E.01127
G1 X114.549 Y118.419 E2.14981
G3 X114.267 Y118.671 I-2.877 J-2.939 E.01129
G1 X63.329 Y67.733 E2.14883
G2 X63.073 Y68.011 I3.623 J3.59 E.01128
G1 X113.984 Y118.922 E2.14769
G1 X113.701 Y119.173 E.01128
G1 X62.824 Y68.296 E2.14626
G1 X62.575 Y68.581 E.01129
G1 X113.418 Y119.424 E2.14483
G3 X113.126 Y119.666 I-2.788 J-3.064 E.01132
G1 X62.331 Y68.872 E2.14277
G1 X62.09 Y69.164 E.01131
G1 X112.831 Y119.905 E2.14053
G1 X112.536 Y120.144 E.01133
G1 X61.851 Y69.459 E2.13815
G1 X61.618 Y69.761 E.01136
G1 X112.241 Y120.383 E2.1355
G3 X111.943 Y120.619 I-2.728 J-3.138 E.01134
G1 X61.386 Y70.062 E2.13274
G1 X61.153 Y70.364 E.01136
G1 X111.635 Y120.845 E2.12957
G1 X111.327 Y121.072 E.01139
G1 X60.923 Y70.667 E2.12632
G1 X60.7 Y70.978 E.01142
G1 X111.02 Y121.298 E2.12275
G3 X110.711 Y121.524 I-2.59 J-3.214 E.0114
G1 X60.477 Y71.289 E2.11915
G2 X60.259 Y71.605 I5.947 J4.327 E.01146
G1 X110.391 Y121.738 E2.11482
G1 X110.071 Y121.951 E.01149
G1 X60.043 Y71.924 E2.11042
G2 X59.83 Y72.245 I4.227 J3.032 E.0115
G1 X109.751 Y122.165 E2.10589
G1 X109.43 Y122.379 E.01149
G1 X59.625 Y72.574 E2.10104
G1 X59.419 Y72.902 E.01156
G1 X109.102 Y122.585 E2.09587
G1 X108.769 Y122.786 E.0116
G1 X59.214 Y73.231 E2.09048
G1 X59.009 Y73.559 E.01156
G1 X108.436 Y122.987 E2.08509
G1 X108.103 Y123.188 E.0116
G1 X58.814 Y73.899 E2.07924
G1 X58.623 Y74.241 E.0117
G1 X107.763 Y123.382 E2.073
G1 X107.418 Y123.57 E.01174
G1 X58.431 Y74.584 E2.0665
G1 X58.239 Y74.926 E.0117
G1 X107.072 Y123.759 E2.06001
G1 X106.726 Y123.947 E.01174
G1 X58.051 Y75.272 E2.05336
G1 X57.87 Y75.625 E.01184
G1 X106.374 Y124.129 E2.04612
G1 X106.015 Y124.304 E.01191
G1 X57.69 Y75.979 E2.03862
G1 X57.516 Y76.339 E.01194
G1 X68.242 Y87.065 E.45244
G1 X67.708 Y87.065 E.01593
G1 X57.343 Y76.7 E.43722
M73 P36 R22
G2 X57.178 Y77.069 I4.891 J2.421 E.01205
G1 X67.174 Y87.065 E.42168
G1 X66.639 Y87.065 E.01593
G1 X57.016 Y77.441 E.40598
G1 X56.854 Y77.813 E.01211
G1 X66.105 Y87.065 E.39028
G1 X65.571 Y87.065 E.01593
G1 X56.692 Y78.185 E.37459
G2 X56.536 Y78.563 I3.86 J1.812 E.01221
G1 X65.037 Y87.065 E.35863
G1 X64.503 Y87.065 E.01593
G1 X56.389 Y78.95 E.3423
G1 X56.242 Y79.338 E.01235
G1 X63.969 Y87.065 E.32596
G1 X63.435 Y87.065 E.01593
G1 X56.095 Y79.725 E.30963
G2 X55.952 Y80.116 I3.972 J1.679 E.01242
G1 X62.901 Y87.065 E.29315
G1 X62.367 Y87.065 E.01593
G1 X55.821 Y80.519 E.27615
G1 X55.69 Y80.922 E.01264
G1 X61.833 Y87.065 E.25914
G1 X61.299 Y87.065 E.01593
G1 X55.559 Y81.325 E.24214
G2 X55.43 Y81.729 I4.134 J1.546 E.01268
G1 X61.065 Y87.364 E.23771
G1 X61.065 Y87.898 E.01593
G1 X55.315 Y82.149 E.24253
G1 X55.201 Y82.569 E.01298
G1 X61.065 Y88.432 E.24735
G1 X61.065 Y88.966 E.01593
G1 X55.087 Y82.989 E.25217
G2 X54.974 Y83.41 I5.67 J1.746 E.01301
G1 X61.065 Y89.5 E.25693
G1 X61.065 Y90.034 E.01593
G1 X54.873 Y83.843 E.26119
G2 X54.772 Y84.276 I8.244 J2.143 E.01327
G1 X61.065 Y90.568 E.26544
G1 X61.065 Y91.102 E.01593
G1 X54.681 Y84.719 E.26929
G1 X54.59 Y85.162 E.01349
G1 X61.065 Y91.637 E.27314
G1 X61.065 Y92.171 E.01593
G1 X54.513 Y85.618 E.2764
G1 X54.436 Y86.076 E.01383
G1 X61.065 Y92.705 E.27964
G1 X61.065 Y93.239 E.01593
G1 X54.359 Y86.533 E.28287
G2 X54.287 Y86.995 I4.736 J.979 E.01394
G1 X61.065 Y93.773 E.28592
G1 X61.065 Y94.307 E.01593
G1 X54.23 Y87.472 E.28831
G1 X54.174 Y87.95 E.01434
G1 X61.065 Y94.841 E.29069
G1 X61.065 Y95.375 E.01593
G1 X54.117 Y88.427 E.29308
G2 X54.073 Y88.917 I5.048 J.701 E.01468
G1 X61.065 Y95.909 E.29494
G1 X61.065 Y96.443 E.01593
G1 X54.038 Y89.417 E.2964
G1 X54.004 Y89.916 E.01493
G1 X92.086 Y127.998 E1.6065
G2 X92.59 Y127.968 I-.076 J-5.513 E.01507
G1 X61.557 Y96.935 E1.30912
G1 X62.091 Y96.935 E.01593
G1 X93.079 Y127.923 E1.30723
G1 X93.568 Y127.878 E.01465
G1 X62.625 Y96.935 E1.30534
G1 X63.159 Y96.935 E.01593
G1 X94.058 Y127.834 E1.30344
G2 X94.53 Y127.772 I-.437 J-5.221 E.01422
G1 X63.693 Y96.935 E1.30086
G1 X64.227 Y96.935 E.01593
G1 X95 Y127.708 E1.29813
G1 X95.469 Y127.643 E.01413
G1 X64.761 Y96.935 E1.2954
G1 X65.295 Y96.935 E.01593
G1 X95.929 Y127.569 E1.29229
G1 X96.381 Y127.487 E.01369
G1 X65.829 Y96.935 E1.28881
G1 X66.363 Y96.935 E.01593
G1 X96.832 Y127.404 E1.28533
G2 X97.283 Y127.321 I-.686 J-4.978 E.01368
G1 X66.898 Y96.935 E1.28182
G1 X67.432 Y96.935 E.01593
G1 X97.717 Y127.221 E1.2776
G1 X98.151 Y127.121 E.01329
G1 X67.966 Y96.935 E1.27338
G1 X68.5 Y96.935 E.01593
G1 X98.585 Y127.021 E1.26916
G2 X99.016 Y126.918 I-.913 J-4.754 E.01322
G1 X68.935 Y96.837 E1.26895
G1 X68.935 Y96.303 E.01593
G1 X99.433 Y126.801 E1.28656
G1 X99.851 Y126.684 E.01293
G1 X68.935 Y95.769 E1.30417
G1 X68.935 Y95.235 E.01593
G1 X100.268 Y126.568 E1.32178
G2 X100.677 Y126.443 I-1.158 J-4.525 E.01277
G1 X68.935 Y94.701 E1.33904
G1 X68.935 Y94.167 E.01593
G1 X101.079 Y126.311 E1.35598
G1 X101.481 Y126.178 E.01262
G1 X68.935 Y93.633 E1.37293
G1 X68.935 Y93.099 E.01593
G1 X101.883 Y126.046 E1.38988
G2 X102.277 Y125.906 I-1.323 J-4.368 E.01249
G1 X68.935 Y92.565 E1.40652
G1 X68.935 Y92.031 E.01593
G1 X102.664 Y125.759 E1.42283
G1 X103.051 Y125.612 E.01234
G1 X68.935 Y91.497 E1.43915
G1 X68.935 Y90.963 E.01593
G1 X103.437 Y125.465 E1.45546
G2 X103.815 Y125.308 I-1.518 J-4.198 E.0122
G1 X68.935 Y90.429 E1.47139
G1 X68.935 Y89.895 E.01593
G1 X104.187 Y125.146 E1.4871
G1 X104.559 Y124.985 E.01211
G1 X68.935 Y89.361 E1.5028
G1 X68.935 Y88.826 E.01593
G1 X104.932 Y124.823 E1.51851
G2 X105.298 Y124.655 I-1.659 J-4.115 E.01203
G1 X68.935 Y88.292 E1.53397
M73 P37 R22
G1 X68.935 Y87.758 E.01593
G1 X105.784 Y124.607 E1.55445
M204 S10000
G1 X91.738 Y128.184 F42000
G1 F6355.595
M204 S6000
G1 X53.971 Y90.417 E1.59319
G1 X53.954 Y90.934 E.01543
G1 X91.064 Y128.045 E1.5655
G3 X90.541 Y128.055 I-.381 J-5.949 E.01562
G1 X53.941 Y91.456 E1.54395
G1 X53.938 Y91.986 E.01582
G1 X90.008 Y128.056 E1.52161
G1 X89.474 Y128.057 E.0159
G1 X53.945 Y92.528 E1.4988
G1 X53.962 Y93.078 E.01643
G1 X88.928 Y128.044 E1.47504
G1 X88.373 Y128.023 E.01656
G1 X53.979 Y93.629 E1.45092
G2 X54.007 Y94.192 I5.837 J-.013 E.01681
G1 X87.811 Y127.995 E1.426
G1 X87.235 Y127.953 E.01722
G1 X54.053 Y94.771 E1.39978
G1 X54.098 Y95.351 E.01734
G1 X86.655 Y127.908 E1.37342
G1 X86.06 Y127.846 E.01786
G1 X54.157 Y95.943 E1.34583
G1 X54.235 Y96.555 E.0184
G1 X85.448 Y127.769 E1.31675
G1 X84.827 Y127.681 E.01873
G1 X54.313 Y97.167 E1.28723
G2 X54.407 Y97.796 I8.589 J-.967 E.01895
G1 X84.205 Y127.594 E1.25702
G3 X83.554 Y127.477 I1.008 J-7.506 E.01972
G1 X54.516 Y98.439 E1.22498
G1 X54.643 Y99.1 E.02007
G1 X82.898 Y127.355 E1.19196
G3 X82.214 Y127.205 I1.375 J-7.911 E.02089
G1 X54.795 Y99.786 E1.15669
G1 X54.955 Y100.48 E.02125
G1 X81.52 Y127.044 E1.12063
G3 X80.812 Y126.871 I1.649 J-8.246 E.02175
G1 X55.132 Y101.191 E1.08332
G1 X55.341 Y101.934 E.02305
G1 X80.073 Y126.666 E1.04329
G3 X79.309 Y126.436 I2.249 J-8.859 E.0238
G1 X55.555 Y102.682 E1.00204
M73 P37 R21
G1 X55.824 Y103.485 E.02525
G1 X78.517 Y126.178 E.95732
G3 X77.7 Y125.895 I2.519 J-8.597 E.0258
G1 X56.094 Y104.289 E.91146
G2 X56.417 Y105.146 I16.612 J-5.769 E.02731
G1 X76.84 Y125.569 E.86154
G3 X75.948 Y125.211 I4.379 J-12.206 E.02867
G1 X56.785 Y106.048 E.80838
G1 X57.222 Y107.019 E.03176
G1 X74.995 Y124.792 E.74973
G3 X73.957 Y124.288 I6.319 J-14.341 E.03441
G1 X57.708 Y108.039 E.68545
G1 X58.263 Y109.128 E.03644
G1 X72.857 Y123.723 E.61567
G1 X71.643 Y123.042 E.04153
G1 X58.973 Y110.373 E.53446
G2 X59.848 Y111.781 I26.203 J-15.294 E.04947
G1 X70.222 Y122.155 E.4376
G3 X68.429 Y120.896 I11.147 J-17.781 E.06538
G1 X61.09 Y113.557 E.30958
G1 X61.141 Y113.629 E.00264
G2 X64.597 Y117.599 I28.768 J-21.559 E.15712
G1 X66.946 Y119.947 E.09909
M204 S10000
G1 X120.707 Y111.226 F42000
G1 F6355.595
M204 S6000
G1 X109.416 Y99.935 E.47631
G1 X109.95 Y99.935 E.01593
G1 X120.789 Y110.774 E.45722
G1 X120.985 Y110.437 E.01165
G1 X110.484 Y99.935 E.443
G1 X111.018 Y99.935 E.01593
G1 X121.182 Y110.099 E.42877
G1 X121.379 Y109.762 E.01165
G1 X111.552 Y99.935 E.41455
G1 X112.086 Y99.935 E.01593
G1 X121.575 Y109.424 E.4003
G1 X121.759 Y109.074 E.0118
G1 X112.62 Y99.935 E.38552
G1 X113.154 Y99.935 E.01593
G1 X121.943 Y108.724 E.37074
G1 X122.126 Y108.373 E.0118
G1 X113.688 Y99.935 E.35595
G1 X114.222 Y99.935 E.01593
G1 X122.31 Y108.023 E.34116
G1 X122.48 Y107.659 E.01198
G1 X114.756 Y99.935 E.32583
G1 X115.291 Y99.935 E.01593
G1 X122.651 Y107.296 E.3105
G1 X122.821 Y106.932 E.01198
G1 X115.825 Y99.935 E.29516
G1 X116.359 Y99.935 E.01593
G1 X122.991 Y106.568 E.27978
G1 X123.149 Y106.192 E.01216
G1 X116.893 Y99.935 E.26394
M73 P38 R21
G1 X117.427 Y99.935 E.01593
G1 X123.308 Y105.817 E.2481
G1 X123.466 Y105.441 E.01216
G1 X117.961 Y99.935 E.23225
G1 X118.495 Y99.935 E.01593
G1 X123.614 Y105.054 E.21595
G1 X123.761 Y104.668 E.01234
G1 X119.029 Y99.935 E.19964
G1 X119.563 Y99.935 E.01593
G1 X123.909 Y104.281 E.18334
G2 X124.044 Y103.882 I-5.093 J-1.946 E.01257
G1 X120.097 Y99.935 E.16651
G1 X120.631 Y99.935 E.01593
G1 X124.179 Y103.483 E.14966
G1 X124.313 Y103.084 E.01257
G1 X121.165 Y99.935 E.13281
G1 X121.699 Y99.935 E.01593
G1 X124.444 Y102.681 E.11582
G1 X124.564 Y102.267 E.01286
G1 X122.233 Y99.935 E.09835
G1 X122.767 Y99.935 E.01593
G1 X124.684 Y101.853 E.08088
G1 X124.804 Y101.438 E.01286
G1 X123.301 Y99.935 E.06341
G1 X123.835 Y99.935 E.01593
G1 X124.914 Y101.014 E.04552
G1 X125.018 Y100.584 E.01321
G1 X124.369 Y99.935 E.02735
G1 X124.903 Y99.935 E.01593
G1 X125.262 Y100.294 E.01512
; CHANGE_LAYER
; Z_HEIGHT: 0.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F6355.595
G1 X124.903 Y99.935 E-.19265
G1 X124.369 Y99.935 E-.20294
G1 X125.018 Y100.584 E-.34848
G1 X125.008 Y100.625 E-.01594
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 4/42
; update layer progress
M73 L4
M991 S0 P3 ;notify layer change
M106 S153
; OBJECT_ID: 15
M204 S10000
G17
G3 Z1 I.087 J-1.214 P1  F42000
G1 X68.602 Y96.602 Z1
G1 Z.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F5895.652
M204 S6000
G1 X61.398 Y96.602 E.23166
G1 X61.398 Y87.398 E.29597
G1 X68.602 Y87.398 E.23166
G1 X68.602 Y96.542 E.29404
M204 S250
G1 X68.21 Y96.21 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6364.704
M204 S5000
G1 X61.79 Y96.21 E.19123
G1 X61.79 Y87.79 E.2508
G1 X68.21 Y87.79 E.19123
G1 X68.21 Y96.15 E.24902
; WIPE_START
M204 S6000
G1 X66.21 Y96.169 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X73.568 Y94.14 Z1.2 F42000
G1 X108.898 Y84.398 Z1.2
G1 Z.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F5895.652
M204 S6000
G1 X108.898 Y99.602 E.48891
G1 X125.596 Y99.602 E.53694
G3 X86.748 Y55.748 I-35.594 J-7.603 E5.16427
G1 X88.102 Y55.641 E.04369
G1 X88.102 Y51.602 E.12988
G1 X91.898 Y51.602 E.12206
G1 X91.898 Y55.642 E.12992
G3 X125.596 Y84.398 I-1.937 J36.392 E1.53111
G1 X108.958 Y84.398 E.53502
M204 S250
G1 X109.29 Y84.79 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6364.704
M204 S5000
G1 X109.29 Y99.21 E.42952
G1 X126.075 Y99.21 E.49996
G3 X87.71 Y55.279 I-36.075 J-7.214 E4.8794
G1 X87.71 Y51.21 E.12119
G1 X92.29 Y51.21 E.13642
G1 X92.29 Y55.279 E.1212
G3 X126.075 Y84.79 I-2.298 J36.724 E1.4369
G1 X109.35 Y84.79 E.49817
; WIPE_START
M204 S6000
G1 X109.342 Y86.79 E-.76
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




G1 X121.35 Y99.95 F42000
G1 Z.8
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5895.652
M204 S6000
G1 X122.978 Y99.95 E.05236
G1 X124.716 Y101.688 E.07903
G2 X124.854 Y101.202 I-5.191 J-1.734 E.01626
G1 X99.207 Y126.849 E1.16633
G3 X96.706 Y127.41 I-9.928 J-38.381 E.08241
G1 X66.247 Y96.95 E1.3852
G1 X67.698 Y96.95 E.04667
G1 X57.36 Y107.288 E.47013
G2 X60.135 Y112.189 I34.893 J-16.52 E.18127
G1 X110.188 Y62.136 E2.27621
G3 X114.469 Y65.531 I-25.141 J36.102 E.17581
G1 X63.53 Y116.47 E2.31648
G2 X67.51 Y120.166 I28.09 J-26.254 E.1748
G1 X118.167 Y69.509 E2.30366
G3 X121.274 Y74.078 I-28.399 J22.658 E.17784
G1 X111.302 Y84.05 E.45348
G1 X114.753 Y84.05 E.11098
G1 X86.805 Y56.101 E1.271
G2 X85.361 Y56.259 I1.076 J16.508 E.0467
G1 X54.259 Y87.362 E1.41443
G3 X54.583 Y85.287 I21.567 J2.313 E.06755
G1 X61.05 Y91.753 E.29406
G1 X61.05 Y88.247 E.11277
G1 X54.101 Y95.195 E.31599
G3 X53.955 Y92.334 I29.457 J-2.944 E.09215
G1 X89.662 Y128.042 E1.62382
G1 X90.339 Y128.04 E.02179
G1 X118.429 Y99.95 E1.27743
G1 X115.302 Y99.95 E.10056
G1 X122.639 Y107.287 E.33362
G2 X123.299 Y105.799 I-18.618 J-9.157 E.05236
; WIPE_START
G1 X122.639 Y107.287 E-.61864
G1 X122.375 Y107.024 E-.14136
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X119.368 Y100.009 Z1.2 F42000
G1 X101.249 Y57.751 Z1.2
G1 Z.8
G1 E.8 F1800
G1 F5895.652
M204 S6000
G2 X99.69 Y57.282 I-17.398 J54.93 E.05236
G1 X68.95 Y88.022 E1.39794
G1 X68.95 Y87.05 E.03126
G1 X68.294 Y87.05 E.0211
; WIPE_START
G1 X68.95 Y87.05 E-.24934
G1 X68.95 Y88.022 E-.36942
G1 X69.213 Y87.759 E-.14124
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X64.364 Y93.653 Z1.2 F42000
G1 X61.65 Y96.95 Z1.2
G1 Z.8
G1 E.8 F1800
G1 F5895.652
M204 S6000
G1 X61.05 Y96.95 E.01931
G1 X61.05 Y95.922 E.03305
G1 X55.287 Y101.685 E.26207
G1 X55.152 Y101.208 E.01595
G1 X80.795 Y126.851 E1.16612
G2 X83.291 Y127.413 I11.912 J-47.022 E.08228
G1 X110.754 Y99.95 E1.2489
G1 X109.125 Y99.95 E.05236
; WIPE_START
G1 X110.754 Y99.95 E-.61876
G1 X110.491 Y100.213 E-.14124
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X107.553 Y93.169 Z1.2 F42000
G1 X91.55 Y54.798 Z1.2
G1 Z.8
G1 E.8 F1800
G1 F5895.652
M204 S6000
G1 X91.55 Y53.17 E.05236
G1 X90.33 Y51.95 E.05546
G1 X89.67 Y51.95 E.02123
G1 X88.45 Y53.17 E.05546
G1 X88.45 Y54.798 E.05236
; WIPE_START
G1 X88.45 Y53.17 E-.61876
G1 X88.713 Y52.907 E-.14124
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X81.85 Y56.246 Z1.2 F42000
G1 X78.749 Y57.755 Z1.2
G1 Z.8
G1 E.8 F1800
G1 F5895.652
M204 S6000
G3 X80.306 Y57.279 I25.836 J81.72 E.05236
G1 X108.55 Y85.522 E1.28439
G1 X108.55 Y86.802 E.04117
G1 X72.081 Y123.271 E1.65843
G2 X77.3 Y125.728 I17.016 J-29.373 E.18571
G1 X108.55 Y94.478 E1.42109
G1 X108.55 Y93.198 E.04117
G1 X74.709 Y59.357 E1.53894
G1 X74.472 Y59.473 E.00848
G1 X57.472 Y76.472 E.77308
G2 X56.272 Y79.3 I38.251 J17.894 E.09881
G1 X64.022 Y87.05 E.35241
G1 X62.247 Y87.05 E.05709
G1 X93.197 Y56.099 E1.40751
G3 X94.633 Y56.253 I-1.337 J19.188 E.04646
G1 X122.429 Y84.05 E1.26406
G1 X118.978 Y84.05 E.11098
G1 X123.731 Y79.297 E.21614
G2 X122.533 Y76.477 I-72.431 J29.119 E.09853
G1 X105.526 Y59.47 E.7734
G1 X105.289 Y59.359 E.00842
G1 X68.95 Y95.698 E1.65254
G1 X68.95 Y91.978 E.11961
G1 X102.701 Y125.729 E1.53485
G2 X104.211 Y125.121 I-6.151 J-17.445 E.05237
M204 S10000
G1 X59.571 Y72.688 F42000
G1 F5895.652
M204 S6000
G2 X58.729 Y74.081 I13.95 J9.376 E.05237
G1 X107.925 Y123.277 E2.23722
G2 X112.488 Y120.164 I-19.17 J-32.996 E.17778
G1 X61.834 Y69.51 E2.30353
G3 X65.53 Y65.53 I29.987 J24.145 E.1748
G1 X116.465 Y116.465 E2.31632
G2 X119.864 Y112.188 I-27.498 J-25.345 E.17583
G1 X69.817 Y62.141 E2.27597
M73 P39 R21
G2 X68.488 Y63.081 I10.678 J16.496 E.05236
; CHANGE_LAYER
; Z_HEIGHT: 1
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F5895.652
G1 X69.817 Y62.141 E-.61863
G1 X70.08 Y62.404 E-.14137
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 5/42
; update layer progress
M73 L5
M991 S0 P4 ;notify layer change
; OBJECT_ID: 15
M204 S10000
G17
G3 Z1.2 I-1.216 J-.053 P1  F42000
G1 X68.602 Y96.602 Z1.2
G1 Z1
G1 E.8 F1800
; FEATURE: Inner wall
G1 F5895.652
M204 S6000
G1 X61.398 Y96.602 E.23166
G1 X61.398 Y87.398 E.29597
G1 X68.602 Y87.398 E.23166
G1 X68.602 Y96.542 E.29404
M204 S250
G1 X68.21 Y96.21 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6364.704
M204 S5000
G1 X61.79 Y96.21 E.19123
G1 X61.79 Y87.79 E.2508
G1 X68.21 Y87.79 E.19123
G1 X68.21 Y96.15 E.24902
; WIPE_START
M204 S6000
G1 X66.21 Y96.169 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X73.568 Y94.14 Z1.4 F42000
G1 X108.898 Y84.398 Z1.4
G1 Z1
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F5895.652
M204 S6000
G1 X108.898 Y99.602 E.48891
G1 X125.596 Y99.602 E.53694
G3 X86.748 Y55.748 I-35.594 J-7.603 E5.16426
G1 X88.102 Y55.641 E.04368
G1 X88.102 Y51.602 E.12988
G1 X91.898 Y51.602 E.12206
G1 X91.898 Y55.642 E.12992
G3 X125.596 Y84.398 I-1.936 J36.392 E1.53111
G1 X108.958 Y84.398 E.53502
M204 S250
G1 X109.29 Y84.79 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6364.704
M204 S5000
G1 X109.29 Y99.21 E.42952
G1 X126.075 Y99.21 E.49996
G3 X87.71 Y55.279 I-36.075 J-7.214 E4.8794
G1 X87.71 Y51.21 E.12119
G1 X92.29 Y51.21 E.13642
G1 X92.29 Y55.279 E.12121
G3 X126.075 Y84.79 I-2.298 J36.724 E1.4369
G1 X109.35 Y84.79 E.49817
; WIPE_START
M204 S6000
G1 X109.342 Y86.79 E-.76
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




G1 X109.125 Y99.95 F42000
G1 Z1
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5895.652
M204 S6000
G1 X110.754 Y99.95 E.05236
G1 X83.291 Y127.413 E1.24889
G3 X80.795 Y126.851 I9.162 J-46.493 E.08229
G1 X55.152 Y101.208 E1.16612
G1 X55.287 Y101.685 E.01594
G1 X61.05 Y95.922 E.26207
G1 X61.05 Y96.95 E.03305
G1 X61.65 Y96.95 E.01931
; WIPE_START
G1 X61.05 Y96.95 E-.22818
G1 X61.05 Y95.922 E-.39059
G1 X60.787 Y96.185 E-.14124
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X65.633 Y90.288 Z1.4 F42000
G1 X68.294 Y87.05 Z1.4
G1 Z1
G1 E.8 F1800
G1 F5895.652
M204 S6000
G1 X68.95 Y87.05 E.0211
G1 X68.95 Y88.022 E.03126
G1 X99.69 Y57.282 E1.39794
G3 X101.249 Y57.751 I-15.809 J55.301 E.05236
; WIPE_START
G1 X99.69 Y57.282 E-.61869
G1 X99.428 Y57.545 E-.14132
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X92.023 Y55.692 Z1.4 F42000
G1 X88.45 Y54.798 Z1.4
G1 Z1
G1 E.8 F1800
G1 F5895.652
M204 S6000
G1 X88.45 Y53.17 E.05236
G1 X89.67 Y51.95 E.05546
G1 X90.33 Y51.95 E.02123
G1 X91.55 Y53.17 E.05546
G1 X91.55 Y54.798 E.05236
M204 S10000
G1 X68.488 Y63.081 F42000
G1 F5895.652
M204 S6000
G3 X69.816 Y62.14 I12.123 J15.712 E.05236
G1 X119.864 Y112.188 E2.27598
G3 X116.466 Y116.466 I-31.131 J-21.244 E.17583
G1 X65.53 Y65.53 E2.31635
G2 X61.834 Y69.51 I26.309 J28.142 E.1748
G1 X112.488 Y120.164 E2.30354
G3 X107.925 Y123.276 I-23.315 J-29.28 E.17779
G1 X58.729 Y74.081 E2.23719
G3 X59.571 Y72.688 I14.764 J7.965 E.05237
M204 S10000
G1 X104.211 Y125.121 F42000
G1 F5895.652
M204 S6000
G3 X102.701 Y125.729 I-7.649 J-16.806 E.05236
G1 X68.95 Y91.978 E1.53485
G1 X68.95 Y95.698 E.11961
G1 X105.289 Y59.359 E1.65254
G1 X105.526 Y59.47 E.00842
G1 X122.533 Y76.477 E.7734
G3 X123.731 Y79.297 I-71.292 J31.963 E.09853
G1 X118.978 Y84.05 E.21614
G1 X122.429 Y84.05 E.11098
G1 X94.633 Y56.254 E1.26405
G2 X93.201 Y56.095 I-2.99 J20.446 E.04635
G1 X62.247 Y87.05 E1.40769
G1 X64.022 Y87.05 E.05709
G1 X56.272 Y79.3 E.35241
G3 X57.472 Y76.472 I39.352 J15.025 E.09882
G1 X74.472 Y59.473 E.77306
G1 X74.709 Y59.357 E.00848
G1 X108.55 Y93.198 E1.53895
G1 X108.55 Y94.478 E.04117
G1 X77.3 Y125.728 E1.4211
G3 X72.081 Y123.27 I11.789 J-31.811 E.18571
G1 X108.55 Y86.802 E1.65843
G1 X108.55 Y85.522 E.04117
G1 X80.308 Y57.281 E1.2843
G2 X78.751 Y57.754 I4.929 J19.015 E.05237
; WIPE_START
G1 X80.308 Y57.281 E-.6187
G1 X80.571 Y57.543 E-.1413
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X85.631 Y63.258 Z1.4 F42000
G1 X123.299 Y105.799 Z1.4
G1 Z1
G1 E.8 F1800
G1 F5895.652
M204 S6000
M73 P40 R21
G3 X122.639 Y107.287 I-19.298 J-7.677 E.05236
G1 X115.302 Y99.95 E.33362
G1 X118.429 Y99.95 E.10056
G1 X90.339 Y128.041 E1.27743
G1 X89.662 Y128.041 E.02179
G1 X53.955 Y92.334 E1.62382
G2 X54.101 Y95.195 I29.522 J-.081 E.09214
G1 X61.05 Y88.247 E.31598
G1 X61.05 Y91.753 E.11277
G1 X54.583 Y85.287 E.29406
G2 X54.259 Y87.362 I21.194 J4.38 E.06755
G1 X85.363 Y56.257 E1.4145
G3 X86.805 Y56.101 I2.571 J16.982 E.04664
G1 X114.753 Y84.05 E1.271
G1 X111.302 Y84.05 E.11098
G1 X121.274 Y74.078 E.45348
G2 X118.167 Y69.509 I-31.491 J18.078 E.17784
G1 X67.51 Y120.166 E2.30366
G3 X63.53 Y116.47 I24.13 J-29.972 E.1748
G1 X114.469 Y65.531 E2.31648
G2 X110.188 Y62.136 I-29.407 J32.689 E.17581
G1 X60.135 Y112.189 E2.2762
G3 X57.36 Y107.288 I29.144 J-19.739 E.1813
G1 X67.698 Y96.95 E.47013
G1 X66.247 Y96.95 E.04667
G1 X96.707 Y127.41 E1.3852
G2 X99.207 Y126.849 I-7.491 J-39.218 E.08241
G1 X124.854 Y101.202 E1.16634
G3 X124.716 Y101.688 I-5.323 J-1.247 E.01626
G1 X122.978 Y99.95 E.07903
G1 X121.35 Y99.95 E.05236
; CHANGE_LAYER
; Z_HEIGHT: 1.2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F5895.652
G1 X122.978 Y99.95 E-.61876
G1 X123.241 Y100.213 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 6/42
; update layer progress
M73 L6
M991 S0 P5 ;notify layer change
; OBJECT_ID: 15
M204 S10000
G17
G3 Z1.4 I.08 J-1.214 P1  F42000
G1 X68.602 Y96.602 Z1.4
G1 Z1.2
G1 E.8 F1800
; FEATURE: Inner wall
G1 F5895.652
M204 S6000
G1 X61.398 Y96.602 E.23166
G1 X61.398 Y87.398 E.29597
G1 X68.602 Y87.398 E.23166
G1 X68.602 Y96.542 E.29404
M204 S250
G1 X68.21 Y96.21 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6364.704
M204 S5000
M73 P40 R20
G1 X61.79 Y96.21 E.19123
G1 X61.79 Y87.79 E.2508
G1 X68.21 Y87.79 E.19123
G1 X68.21 Y96.15 E.24902
; WIPE_START
M204 S6000
G1 X66.21 Y96.169 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X73.568 Y94.14 Z1.6 F42000
G1 X108.898 Y84.398 Z1.6
G1 Z1.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F5895.652
M204 S6000
G1 X108.898 Y99.602 E.48891
G1 X125.596 Y99.602 E.53696
G3 X86.748 Y55.748 I-35.594 J-7.603 E5.1643
G1 X88.102 Y55.641 E.04366
G1 X88.102 Y51.602 E.12988
G1 X91.898 Y51.602 E.12206
G1 X91.898 Y55.642 E.12992
G3 X125.596 Y84.398 I-1.937 J36.392 E1.53111
G1 X108.958 Y84.398 E.53502
M204 S250
G1 X109.29 Y84.79 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6364.704
M204 S5000
G1 X109.29 Y99.21 E.42952
G1 X126.075 Y99.21 E.49995
G3 X87.71 Y55.279 I-36.075 J-7.214 E4.87939
G1 X87.71 Y51.21 E.12119
G1 X92.29 Y51.21 E.13642
G1 X92.29 Y55.279 E.1212
G3 X126.075 Y84.79 I-2.298 J36.724 E1.4369
G1 X109.35 Y84.79 E.49817
; WIPE_START
M204 S6000
G1 X109.342 Y86.79 E-.76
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




G1 X121.35 Y99.95 F42000
G1 Z1.2
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5895.652
M204 S6000
G1 X122.978 Y99.95 E.05236
G1 X124.716 Y101.688 E.07903
G2 X124.854 Y101.202 I-5.23 J-1.747 E.01627
G1 X99.208 Y126.848 E1.1663
G3 X96.708 Y127.412 I-10.451 J-40.544 E.08242
G1 X66.247 Y96.95 E1.38525
G1 X67.698 Y96.95 E.04667
G1 X57.36 Y107.288 E.47014
G2 X60.135 Y112.189 I31.939 J-14.85 E.1813
G1 X110.188 Y62.136 E2.2762
G3 X114.469 Y65.531 I-25.129 J36.086 E.17581
G1 X63.532 Y116.468 E2.31639
G2 X67.51 Y120.166 I25.049 J-22.953 E.17484
G1 X118.167 Y69.509 E2.30367
G3 X121.274 Y74.078 I-28.372 J22.638 E.17784
G1 X111.302 Y84.05 E.45348
G1 X114.753 Y84.05 E.11098
G1 X86.805 Y56.101 E1.271
G2 X85.364 Y56.257 I1.144 J17.325 E.04663
G1 X54.259 Y87.362 E1.41452
G3 X54.583 Y85.287 I21.468 J2.297 E.06754
G1 X61.05 Y91.753 E.29406
G1 X61.05 Y88.247 E.11277
G1 X54.101 Y95.195 E.31598
G3 X53.955 Y92.334 I29.31 J-2.939 E.09214
G1 X89.662 Y128.041 E1.62381
G1 X90.339 Y128.041 E.02179
G1 X118.429 Y99.95 E1.27743
G1 X115.302 Y99.95 E.10056
G1 X122.639 Y107.287 E.33362
G2 X123.299 Y105.799 I-18.617 J-9.155 E.05236
; WIPE_START
G1 X122.639 Y107.287 E-.61864
G1 X122.375 Y107.024 E-.14136
; WIPE_END
G1 E-.04 F1800
M204 S10000
M73 P41 R20
G1 X119.368 Y100.009 Z1.6 F42000
G1 X101.249 Y57.751 Z1.6
G1 Z1.2
G1 E.8 F1800
G1 F5895.652
M204 S6000
G2 X99.69 Y57.282 I-17.351 J54.773 E.05236
G1 X68.95 Y88.022 E1.39794
G1 X68.95 Y87.05 E.03126
G1 X68.294 Y87.05 E.0211
; WIPE_START
G1 X68.95 Y87.05 E-.24934
G1 X68.95 Y88.022 E-.36942
G1 X69.213 Y87.759 E-.14124
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X64.364 Y93.653 Z1.6 F42000
G1 X61.65 Y96.95 Z1.6
G1 Z1.2
G1 E.8 F1800
G1 F5895.652
M204 S6000
G1 X61.05 Y96.95 E.01931
G1 X61.05 Y95.922 E.03305
G1 X55.287 Y101.685 E.26206
G1 X55.152 Y101.208 E.01594
G1 X80.795 Y126.851 E1.16612
G2 X83.291 Y127.413 I11.709 J-46.163 E.08228
G1 X110.754 Y99.95 E1.24889
G1 X109.125 Y99.95 E.05236
; WIPE_START
G1 X110.754 Y99.95 E-.61876
G1 X110.491 Y100.213 E-.14124
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X107.553 Y93.169 Z1.6 F42000
G1 X91.55 Y54.798 Z1.6
G1 Z1.2
G1 E.8 F1800
G1 F5895.652
M204 S6000
G1 X91.55 Y53.17 E.05236
G1 X90.33 Y51.95 E.05546
G1 X89.67 Y51.95 E.02123
G1 X88.45 Y53.17 E.05546
G1 X88.45 Y54.798 E.05236
; WIPE_START
G1 X88.45 Y53.17 E-.61876
G1 X88.713 Y52.907 E-.14124
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X81.85 Y56.246 Z1.6 F42000
G1 X78.75 Y57.754 Z1.6
G1 Z1.2
G1 E.8 F1800
G1 F5895.652
M204 S6000
G3 X80.308 Y57.28 I6.57 J18.783 E.05237
G1 X108.55 Y85.522 E1.28433
G1 X108.55 Y86.802 E.04117
G1 X72.082 Y123.27 E1.65842
G2 X77.3 Y125.728 I16.257 J-27.756 E.18574
G1 X108.55 Y94.478 E1.4211
G1 X108.55 Y93.198 E.04117
G1 X74.709 Y59.357 E1.53894
G1 X74.472 Y59.473 E.00848
G1 X57.473 Y76.472 E.77305
G2 X56.272 Y79.3 I37.909 J17.753 E.09883
G1 X64.022 Y87.05 E.35241
G1 X62.247 Y87.05 E.05709
G1 X93.197 Y56.099 E1.40751
G3 X94.633 Y56.253 I-1.337 J19.185 E.04646
G1 X122.429 Y84.05 E1.26406
G1 X118.978 Y84.05 E.11098
G1 X123.731 Y79.297 E.21614
G2 X122.533 Y76.477 I-72.477 J29.137 E.09853
G1 X105.526 Y59.47 E.7734
G1 X105.289 Y59.359 E.00842
G1 X68.95 Y95.698 E1.65254
G1 X68.95 Y91.978 E.11961
G1 X102.701 Y125.729 E1.53485
G2 X104.211 Y125.121 I-6.125 J-17.376 E.05237
M204 S10000
G1 X59.571 Y72.688 F42000
G1 F5895.652
M204 S6000
G2 X58.73 Y74.081 I13.896 J9.342 E.05237
G1 X107.925 Y123.277 E2.23722
G2 X112.488 Y120.164 I-19.163 J-32.985 E.17778
G1 X61.832 Y69.508 E2.30362
G3 X65.532 Y65.532 I27.899 J22.252 E.17482
G1 X116.465 Y116.465 E2.31624
G2 X119.864 Y112.188 I-27.625 J-25.443 E.17583
G1 X69.816 Y62.14 E2.27598
G2 X68.488 Y63.081 I10.822 J16.691 E.05236
; CHANGE_LAYER
; Z_HEIGHT: 1.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F5895.652
G1 X69.816 Y62.14 E-.61863
G1 X70.079 Y62.403 E-.14137
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 7/42
; update layer progress
M73 L7
M991 S0 P6 ;notify layer change
; OBJECT_ID: 15
M204 S10000
G17
G3 Z1.6 I-1.216 J-.053 P1  F42000
G1 X68.602 Y96.602 Z1.6
G1 Z1.4
G1 E.8 F1800
; FEATURE: Inner wall
G1 F5895.652
M204 S6000
G1 X61.398 Y96.602 E.23166
G1 X61.398 Y87.398 E.29597
G1 X68.602 Y87.398 E.23166
G1 X68.602 Y96.542 E.29404
M204 S250
G1 X68.21 Y96.21 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6364.704
M204 S5000
G1 X61.79 Y96.21 E.19123
G1 X61.79 Y87.79 E.2508
G1 X68.21 Y87.79 E.19123
G1 X68.21 Y96.15 E.24902
; WIPE_START
M204 S6000
G1 X66.21 Y96.169 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X73.568 Y94.14 Z1.8 F42000
G1 X108.898 Y84.398 Z1.8
G1 Z1.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F5895.652
M204 S6000
G1 X108.898 Y99.602 E.48891
G1 X125.596 Y99.602 E.53694
G3 X86.749 Y55.748 I-35.594 J-7.603 E5.1643
G1 X88.102 Y55.641 E.04364
G1 X88.102 Y51.602 E.12988
G1 X91.898 Y51.602 E.12206
G1 X91.898 Y55.642 E.12992
G3 X125.596 Y84.398 I-1.937 J36.392 E1.53111
G1 X108.958 Y84.398 E.53502
M204 S250
G1 X109.29 Y84.79 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6364.704
M204 S5000
G1 X109.29 Y99.21 E.42952
G1 X126.075 Y99.21 E.49996
G3 X87.71 Y55.279 I-36.075 J-7.214 E4.8794
G1 X87.71 Y51.21 E.12119
G1 X92.29 Y51.21 E.13642
G1 X92.29 Y55.279 E.1212
G3 X126.075 Y84.79 I-2.298 J36.725 E1.4369
G1 X109.35 Y84.79 E.49817
; WIPE_START
M204 S6000
G1 X109.342 Y86.79 E-.76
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




G1 X109.125 Y99.95 F42000
G1 Z1.4
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5895.652
M204 S6000
G1 X110.754 Y99.95 E.05236
G1 X83.291 Y127.413 E1.24889
G3 X80.795 Y126.851 I9.217 J-46.748 E.08228
G1 X55.152 Y101.208 E1.16612
G1 X55.287 Y101.685 E.01593
G1 X61.05 Y95.922 E.26206
G1 X61.05 Y96.95 E.03305
G1 X61.65 Y96.95 E.01931
; WIPE_START
G1 X61.05 Y96.95 E-.22818
G1 X61.05 Y95.922 E-.39059
G1 X60.787 Y96.185 E-.14124
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X65.633 Y90.288 Z1.8 F42000
G1 X68.294 Y87.05 Z1.8
G1 Z1.4
M73 P42 R20
G1 E.8 F1800
G1 F5895.652
M204 S6000
G1 X68.95 Y87.05 E.0211
G1 X68.95 Y88.022 E.03126
G1 X99.69 Y57.282 E1.39794
G3 X101.249 Y57.751 I-15.786 J55.223 E.05236
; WIPE_START
G1 X99.69 Y57.282 E-.61869
G1 X99.428 Y57.545 E-.14132
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X92.023 Y55.692 Z1.8 F42000
G1 X88.45 Y54.798 Z1.8
G1 Z1.4
G1 E.8 F1800
G1 F5895.652
M204 S6000
G1 X88.45 Y53.17 E.05236
G1 X89.67 Y51.95 E.05546
G1 X90.33 Y51.95 E.02123
G1 X91.55 Y53.17 E.05546
G1 X91.55 Y54.798 E.05236
M204 S10000
G1 X68.488 Y63.081 F42000
G1 F5895.652
M204 S6000
G3 X69.816 Y62.14 I12.197 J15.813 E.05236
G1 X119.864 Y112.188 E2.27598
G3 X116.465 Y116.465 I-30.891 J-21.059 E.17583
G1 X65.532 Y65.532 E2.31625
G2 X61.834 Y69.51 I23.063 J25.15 E.17484
G1 X112.488 Y120.164 E2.30355
G3 X107.925 Y123.277 I-31.947 J-41.924 E.1777
G1 X58.73 Y74.081 E2.23722
G3 X59.571 Y72.688 I14.7 J7.925 E.05237
M204 S10000
G1 X104.211 Y125.12 F42000
G1 F5895.652
M204 S6000
G3 X102.701 Y125.729 I-7.617 J-16.722 E.05237
G1 X68.95 Y91.978 E1.53485
G1 X68.95 Y95.698 E.11961
G1 X105.289 Y59.359 E1.65255
G1 X105.528 Y59.472 E.00848
G1 X122.533 Y76.477 E.77333
G3 X123.731 Y79.297 I-71.274 J31.956 E.09853
G1 X118.978 Y84.05 E.21614
G1 X122.429 Y84.05 E.11098
G1 X94.633 Y56.253 E1.26406
G2 X93.197 Y56.099 I-2.774 J19.037 E.04646
G1 X62.247 Y87.05 E1.40751
G1 X64.022 Y87.05 E.05709
G1 X56.272 Y79.3 E.35241
G3 X57.473 Y76.471 I38.877 J14.827 E.09884
G1 X74.472 Y59.473 E.77304
G1 X74.709 Y59.357 E.00848
G1 X108.55 Y93.198 E1.53894
G1 X108.55 Y94.478 E.04117
G1 X77.3 Y125.728 E1.4211
G3 X72.082 Y123.27 I11.032 J-30.2 E.18574
G1 X108.55 Y86.802 E1.65842
G1 X108.55 Y85.522 E.04117
G1 X80.308 Y57.28 E1.28433
G2 X78.75 Y57.754 I5.026 J19.294 E.05237
; WIPE_START
G1 X80.308 Y57.28 E-.61871
G1 X80.571 Y57.543 E-.1413
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X85.63 Y63.257 Z1.8 F42000
G1 X123.299 Y105.799 Z1.8
G1 Z1.4
G1 E.8 F1800
G1 F5895.652
M204 S6000
G3 X122.639 Y107.287 I-19.274 J-7.665 E.05236
G1 X115.302 Y99.95 E.33362
G1 X118.429 Y99.95 E.10056
G1 X90.337 Y128.043 E1.27753
G3 X89.666 Y128.046 I-.383 J-10.24 E.02158
G1 X53.955 Y92.334 E1.62402
G2 X54.102 Y95.195 I29.4 J-.076 E.09213
G1 X61.05 Y88.247 E.31597
G1 X61.05 Y91.753 E.11277
G1 X54.583 Y85.287 E.29406
G2 X54.259 Y87.361 I21.094 J4.363 E.06754
G1 X85.362 Y56.258 E1.41445
G3 X86.805 Y56.102 I2.503 J16.342 E.0467
G1 X114.753 Y84.05 E1.27097
G1 X111.302 Y84.05 E.11098
G1 X121.274 Y74.078 E.45347
G2 X118.167 Y69.509 I-31.464 J18.059 E.17784
G1 X67.51 Y120.166 E2.30367
G3 X63.532 Y116.468 I21.097 J-26.68 E.17484
G1 X114.469 Y65.531 E2.31639
G2 X110.188 Y62.136 I-29.399 J32.676 E.17581
G1 X60.135 Y112.189 E2.2762
G3 X57.36 Y107.288 I29.173 J-19.756 E.1813
G1 X67.698 Y96.95 E.47014
G1 X66.247 Y96.95 E.04667
G1 X96.713 Y127.417 E1.38549
G2 X99.211 Y126.845 I-5.204 J-28.46 E.08244
G1 X124.854 Y101.202 E1.16614
G3 X124.716 Y101.688 I-5.34 J-1.253 E.01627
G1 X122.978 Y99.95 E.07903
G1 X121.35 Y99.95 E.05236
; CHANGE_LAYER
; Z_HEIGHT: 1.6
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F5895.652
G1 X122.978 Y99.95 E-.61876
G1 X123.241 Y100.213 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 8/42
; update layer progress
M73 L8
M991 S0 P7 ;notify layer change
; OBJECT_ID: 15
M204 S10000
G17
G3 Z1.8 I.08 J-1.214 P1  F42000
G1 X68.602 Y96.602 Z1.8
G1 Z1.6
G1 E.8 F1800
; FEATURE: Inner wall
G1 F5895.652
M204 S6000
G1 X61.398 Y96.602 E.23166
G1 X61.398 Y87.398 E.29597
G1 X68.602 Y87.398 E.23166
G1 X68.602 Y96.542 E.29404
M204 S250
G1 X68.21 Y96.21 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6364.704
M204 S5000
G1 X61.79 Y96.21 E.19123
G1 X61.79 Y87.79 E.2508
G1 X68.21 Y87.79 E.19123
G1 X68.21 Y96.15 E.24902
; WIPE_START
M204 S6000
G1 X66.21 Y96.169 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X73.568 Y94.14 Z2 F42000
G1 X108.898 Y84.398 Z2
G1 Z1.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F5895.652
M204 S6000
G1 X108.898 Y99.602 E.48891
G1 X125.596 Y99.602 E.53694
G3 X86.748 Y55.748 I-35.595 J-7.602 E5.16446
G1 X88.102 Y55.641 E.04368
G1 X88.102 Y51.602 E.12988
G1 X91.898 Y51.602 E.12206
G1 X91.898 Y55.642 E.12992
G3 X125.596 Y84.398 I-1.923 J36.377 E1.53123
M73 P43 R20
G1 X108.958 Y84.398 E.53502
M204 S250
G1 X109.29 Y84.79 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6364.704
M204 S5000
G1 X109.29 Y99.21 E.42952
G1 X126.075 Y99.21 E.49996
G3 X87.71 Y55.279 I-36.076 J-7.213 E4.87957
G1 X87.71 Y51.21 E.12119
G1 X92.29 Y51.21 E.13642
G1 X92.29 Y55.279 E.12121
G3 X126.075 Y84.79 I-2.311 J36.739 E1.43679
G1 X109.35 Y84.79 E.49817
; WIPE_START
M204 S6000
G1 X109.342 Y86.79 E-.76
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




G1 X111.515 Y63.079 F42000
G1 Z1.6
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5895.652
M204 S6000
G2 X110.188 Y62.136 I-29.976 J40.845 E.05236
G1 X60.14 Y112.184 E2.27595
G2 X63.535 Y116.465 I28.406 J-19.041 E.17588
G1 X114.47 Y65.53 E2.31632
G3 X118.167 Y69.509 I-24.994 J26.923 E.17481
G1 X67.513 Y120.163 E2.30355
G2 X72.075 Y123.277 I24.039 J-30.332 E.17777
G1 X108.55 Y86.802 E1.6587
G1 X108.55 Y85.522 E.04117
G1 X80.308 Y57.281 E1.2843
G2 X78.751 Y57.754 I4.93 J19.016 E.05237
; WIPE_START
G1 X80.308 Y57.281 E-.6187
G1 X80.571 Y57.543 E-.1413
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X87.976 Y55.692 Z2 F42000
M73 P43 R19
G1 X91.55 Y54.798 Z2
G1 Z1.6
G1 E.8 F1800
G1 F5895.652
M204 S6000
G1 X91.55 Y53.17 E.05236
G1 X90.33 Y51.95 E.05546
G1 X89.67 Y51.95 E.02123
G1 X88.45 Y53.17 E.05546
G1 X88.45 Y54.798 E.05236
; WIPE_START
G1 X88.45 Y53.17 E-.61876
G1 X88.713 Y52.907 E-.14124
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X95.833 Y55.658 Z2 F42000
G1 X101.249 Y57.751 Z2
G1 Z1.6
G1 E.8 F1800
G1 F5895.652
M204 S6000
G2 X99.69 Y57.282 I-17.391 J54.907 E.05236
G1 X68.95 Y88.022 E1.39794
G1 X68.95 Y87.05 E.03126
G1 X68.294 Y87.05 E.0211
; WIPE_START
G1 X68.95 Y87.05 E-.24934
G1 X68.95 Y88.022 E-.36942
G1 X69.213 Y87.759 E-.14124
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X64.364 Y93.653 Z2 F42000
G1 X61.65 Y96.95 Z2
G1 Z1.6
G1 E.8 F1800
G1 F5895.652
M204 S6000
G1 X61.05 Y96.95 E.01931
G1 X61.05 Y95.922 E.03305
G1 X55.28 Y101.692 E.26236
G1 X55.154 Y101.209 E.01603
G1 X80.793 Y126.849 E1.16599
G2 X83.291 Y127.413 I11.319 J-44.326 E.08235
G1 X110.754 Y99.95 E1.24889
G1 X109.125 Y99.95 E.05236
M204 S10000
G1 X75.786 Y125.125 F42000
G1 F5895.652
M204 S6000
G2 X77.297 Y125.731 I7.072 J-15.434 E.05237
G1 X108.55 Y94.478 E1.42125
G1 X108.55 Y93.198 E.04117
G1 X74.709 Y59.357 E1.53894
G1 X74.472 Y59.473 E.00848
G1 X57.465 Y76.479 E.7734
G2 X56.269 Y79.297 I28.732 J13.855 E.09846
G1 X64.022 Y87.05 E.35256
G1 X62.247 Y87.05 E.05709
G1 X93.197 Y56.099 E1.40751
G3 X94.633 Y56.253 I-1.335 J19.169 E.04646
G1 X122.429 Y84.05 E1.26406
G1 X118.978 Y84.05 E.11098
G1 X123.731 Y79.297 E.21614
G2 X122.533 Y76.477 I-72.597 J29.189 E.09852
G1 X105.526 Y59.47 E.7734
G1 X105.289 Y59.359 E.00841
G1 X68.95 Y95.698 E1.65254
G1 X68.95 Y91.978 E.11961
G1 X102.701 Y125.729 E1.53485
G2 X107.925 Y123.277 I-13.529 J-35.615 E.18575
G1 X58.723 Y74.075 E2.2375
G3 X61.837 Y69.512 I33.533 J19.537 E.17777
G1 X112.488 Y120.164 E2.30343
G2 X116.465 Y116.465 I-31.244 J-37.588 E.17474
G1 X65.535 Y65.535 E2.3161
G3 X69.811 Y62.135 I25.412 J27.567 E.17582
G1 X119.864 Y112.188 E2.27622
G2 X122.638 Y107.287 I-43.098 J-27.63 E.18121
G1 X115.302 Y99.95 E.33362
G1 X118.429 Y99.95 E.10056
G1 X90.339 Y128.041 E1.27743
G1 X89.662 Y128.041 E.02179
G1 X53.961 Y92.341 E1.6235
G2 X54.095 Y95.202 I33.637 J-.132 E.09211
G1 X61.05 Y88.247 E.31629
G1 X61.05 Y91.753 E.11277
G1 X54.589 Y85.293 E.29379
G2 X54.249 Y87.371 I38.106 J7.306 E.06773
G1 X85.364 Y56.257 E1.41497
G3 X86.805 Y56.101 I2.587 J17.188 E.04663
G1 X114.753 Y84.05 E1.271
G1 X111.302 Y84.05 E.11098
G1 X121.274 Y74.078 E.45347
G2 X120.432 Y72.685 I-19.917 J11.086 E.05236
M204 S10000
G1 X56.702 Y105.8 F42000
G1 F5895.652
M204 S6000
G2 X57.357 Y107.291 I17.423 J-6.764 E.05237
G1 X67.698 Y96.95 E.47025
G1 X66.247 Y96.95 E.04667
G1 X96.707 Y127.411 E1.38521
G2 X99.206 Y126.849 I-7.703 J-40.158 E.08239
G1 X124.854 Y101.202 E1.16636
G3 X124.716 Y101.688 I-5.327 J-1.25 E.01627
G1 X122.978 Y99.95 E.07903
G1 X121.35 Y99.95 E.05236
; CHANGE_LAYER
; Z_HEIGHT: 1.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F5895.652
G1 X122.978 Y99.95 E-.61876
G1 X123.241 Y100.213 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 9/42
; update layer progress
M73 L9
M991 S0 P8 ;notify layer change
; OBJECT_ID: 15
M204 S10000
G17
G3 Z2 I.08 J-1.214 P1  F42000
G1 X68.602 Y96.602 Z2
G1 Z1.8
G1 E.8 F1800
; FEATURE: Inner wall
G1 F5895.652
M204 S6000
G1 X61.398 Y96.602 E.23166
G1 X61.398 Y87.398 E.29597
G1 X68.602 Y87.398 E.23166
M73 P44 R19
G1 X68.602 Y96.542 E.29404
M204 S250
G1 X68.21 Y96.21 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6364.704
M204 S5000
G1 X61.79 Y96.21 E.19123
G1 X61.79 Y87.79 E.2508
G1 X68.21 Y87.79 E.19123
G1 X68.21 Y96.15 E.24902
; WIPE_START
M204 S6000
G1 X66.21 Y96.169 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X73.568 Y94.14 Z2.2 F42000
G1 X108.898 Y84.398 Z2.2
G1 Z1.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F5895.652
M204 S6000
G1 X108.898 Y99.602 E.48891
G1 X125.596 Y99.602 E.53696
G3 X86.748 Y55.748 I-35.595 J-7.602 E5.16449
G1 X88.102 Y55.641 E.04368
G1 X88.102 Y51.602 E.12988
G1 X91.898 Y51.602 E.12206
G1 X91.898 Y55.642 E.12992
G3 X125.596 Y84.398 I-1.924 J36.377 E1.53122
G1 X108.958 Y84.398 E.53502
M204 S250
G1 X109.29 Y84.79 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6364.704
M204 S5000
G1 X109.29 Y99.21 E.42952
G1 X126.074 Y99.21 E.49995
G3 X87.71 Y55.279 I-36.076 J-7.213 E4.87958
G1 X87.71 Y51.21 E.12119
G1 X92.29 Y51.21 E.13642
G1 X92.29 Y55.279 E.1212
G3 X126.075 Y84.79 I-2.311 J36.74 E1.43679
G1 X109.35 Y84.79 E.49817
; WIPE_START
M204 S6000
G1 X109.342 Y86.79 E-.76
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




G1 X109.125 Y99.95 F42000
G1 Z1.8
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5895.652
M204 S6000
G1 X110.754 Y99.95 E.05236
G1 X83.288 Y127.416 E1.24904
G3 X80.793 Y126.849 I10.003 J-49.765 E.08226
G1 X55.147 Y101.203 E1.16631
G2 X55.28 Y101.692 I9.41 J-2.308 E.01631
G1 X61.05 Y95.922 E.26236
G1 X61.05 Y96.95 E.03305
G1 X61.65 Y96.95 E.01931
; WIPE_START
G1 X61.05 Y96.95 E-.22818
G1 X61.05 Y95.922 E-.39059
G1 X60.787 Y96.185 E-.14124
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X65.633 Y90.288 Z2.2 F42000
G1 X68.294 Y87.05 Z2.2
G1 Z1.8
G1 E.8 F1800
G1 F5895.652
M204 S6000
G1 X68.95 Y87.05 E.0211
G1 X68.95 Y88.022 E.03126
G1 X99.69 Y57.282 E1.39794
G3 X101.249 Y57.751 I-15.816 J55.322 E.05236
; WIPE_START
G1 X99.69 Y57.282 E-.61868
G1 X99.428 Y57.545 E-.14132
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X92.023 Y55.692 Z2.2 F42000
G1 X88.45 Y54.798 Z2.2
G1 Z1.8
G1 E.8 F1800
G1 F5895.652
M204 S6000
G1 X88.45 Y53.17 E.05236
G1 X89.67 Y51.95 E.05546
G1 X90.33 Y51.95 E.02123
G1 X91.55 Y53.17 E.05546
G1 X91.55 Y54.798 E.05236
; WIPE_START
G1 X91.55 Y53.17 E-.61876
G1 X91.287 Y52.907 E-.14124
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X84.168 Y55.66 Z2.2 F42000
G1 X78.751 Y57.754 Z2.2
G1 Z1.8
G1 E.8 F1800
G1 F5895.652
M204 S6000
G3 X80.308 Y57.281 I6.485 J18.534 E.05237
G1 X108.55 Y85.522 E1.2843
G1 X108.55 Y86.802 E.04117
G1 X72.075 Y123.277 E1.6587
G3 X67.513 Y120.163 I19.468 J-33.433 E.17777
G1 X118.167 Y69.509 E2.30354
G2 X114.469 Y65.531 I-28.412 J22.705 E.17481
G1 X63.535 Y116.465 E2.31625
G3 X60.14 Y112.184 I25.01 J-23.321 E.17588
G1 X110.185 Y62.139 E2.27582
G3 X111.515 Y63.078 I-15.991 J24.079 E.05236
M204 S10000
G1 X120.432 Y72.685 F42000
G1 F5895.652
M204 S6000
G3 X121.274 Y74.078 I-18.99 J12.426 E.05236
G1 X111.302 Y84.05 E.45347
G1 X114.753 Y84.05 E.11098
G1 X86.805 Y56.101 E1.271
G2 X85.364 Y56.257 I1.144 J17.323 E.04663
G1 X54.249 Y87.371 E1.41496
G3 X54.589 Y85.293 I38.362 J5.214 E.06772
G1 X61.05 Y91.753 E.29379
G1 X61.05 Y88.247 E.11277
G1 X54.095 Y95.202 E.31629
G3 X53.961 Y92.341 I33.472 J-2.991 E.09211
G1 X89.666 Y128.046 E1.62371
G2 X90.336 Y128.044 I.302 J-11.812 E.02153
G1 X118.429 Y99.95 E1.27759
G1 X115.302 Y99.95 E.10056
G1 X122.638 Y107.287 E.33362
G3 X119.864 Y112.188 I-45.872 J-22.729 E.18121
G1 X69.811 Y62.135 E2.27622
G2 X65.535 Y65.535 I21.111 J30.934 E.17582
G1 X116.466 Y116.466 E2.31611
G3 X112.488 Y120.164 I-35.34 J-34.017 E.17474
G1 X61.837 Y69.512 E2.30343
G2 X58.723 Y74.075 I30.423 J24.102 E.17777
G1 X107.925 Y123.277 E2.2375
G3 X102.701 Y125.729 I-18.741 J-33.137 E.18575
G1 X68.95 Y91.978 E1.53485
G1 X68.95 Y95.698 E.11961
G1 X105.29 Y59.359 E1.65256
G1 X105.53 Y59.475 E.0086
G1 X122.533 Y76.477 E.7732
G3 X123.731 Y79.297 I-71.321 J31.975 E.09852
G1 X118.978 Y84.05 E.21614
G1 X122.429 Y84.05 E.11098
G1 X94.633 Y56.253 E1.26406
G2 X93.197 Y56.099 I-2.773 J19.033 E.04646
G1 X62.247 Y87.05 E1.40751
G1 X64.022 Y87.05 E.05709
G1 X56.269 Y79.297 E.35256
G3 X57.465 Y76.479 I29.946 J11.045 E.09846
G1 X74.472 Y59.473 E.7734
G1 X74.709 Y59.357 E.00848
G1 X108.55 Y93.198 E1.53894
G1 X108.55 Y94.478 E.04117
G1 X77.297 Y125.731 E1.42125
G3 X75.786 Y125.125 I5.563 J-16.045 E.05237
M204 S10000
G1 X121.35 Y99.95 F42000
G1 F5895.652
M204 S6000
G1 X122.978 Y99.95 E.05236
G1 X124.716 Y101.688 E.07903
G2 X124.854 Y101.201 I-5.254 J-1.757 E.01628
G1 X99.208 Y126.848 E1.1663
G3 X96.707 Y127.411 I-9.653 J-37.056 E.08245
M73 P45 R19
G1 X66.247 Y96.95 E1.38521
G1 X67.698 Y96.95 E.04667
G1 X57.356 Y107.292 E.47029
G3 X56.702 Y105.801 I19.793 J-9.567 E.05237
; CHANGE_LAYER
; Z_HEIGHT: 2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F5895.652
G1 X57.356 Y107.292 E-.61872
G1 X57.619 Y107.029 E-.14128
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 10/42
; update layer progress
M73 L10
M991 S0 P9 ;notify layer change
; OBJECT_ID: 15
M204 S10000
G17
G3 Z2.2 I.838 J.883 P1  F42000
G1 X68.602 Y96.602 Z2.2
G1 Z2
G1 E.8 F1800
; FEATURE: Inner wall
G1 F5895.652
M204 S6000
G1 X61.398 Y96.602 E.23166
G1 X61.398 Y87.398 E.29597
G1 X68.602 Y87.398 E.23166
G1 X68.602 Y96.542 E.29404
M204 S250
G1 X68.21 Y96.21 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6364.704
M204 S5000
G1 X61.79 Y96.21 E.19123
G1 X61.79 Y87.79 E.2508
G1 X68.21 Y87.79 E.19123
G1 X68.21 Y96.15 E.24902
; WIPE_START
M204 S6000
G1 X66.21 Y96.169 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X73.568 Y94.14 Z2.4 F42000
G1 X108.898 Y84.398 Z2.4
G1 Z2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F5895.652
M204 S6000
G1 X108.898 Y99.602 E.48891
G1 X125.596 Y99.602 E.53696
G3 X86.748 Y55.748 I-35.595 J-7.602 E5.16449
G1 X88.102 Y55.641 E.04368
G1 X88.102 Y51.602 E.12988
G1 X91.898 Y51.602 E.12206
G1 X91.898 Y55.642 E.12992
G3 X125.596 Y84.398 I-1.923 J36.377 E1.53123
G1 X108.958 Y84.398 E.53502
M204 S250
G1 X109.29 Y84.79 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6364.704
M204 S5000
G1 X109.29 Y99.21 E.42952
G1 X126.074 Y99.21 E.49995
G3 X87.71 Y55.279 I-36.076 J-7.213 E4.87958
G1 X87.71 Y51.21 E.12119
G1 X92.29 Y51.21 E.13642
G1 X92.29 Y55.279 E.12121
G3 X126.075 Y84.79 I-2.311 J36.739 E1.43679
G1 X109.35 Y84.79 E.49817
; WIPE_START
M204 S6000
G1 X109.342 Y86.79 E-.76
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




G1 X111.515 Y63.078 F42000
G1 Z2
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5895.652
M204 S6000
G2 X110.187 Y62.137 I-26.982 J36.659 E.05236
G1 X60.14 Y112.184 E2.27593
G2 X63.535 Y116.465 I28.395 J-19.032 E.17588
G1 X114.469 Y65.531 E2.31624
G3 X118.167 Y69.509 I-24.708 J26.677 E.17481
G1 X67.513 Y120.163 E2.30354
G2 X72.075 Y123.277 I24.021 J-30.306 E.17777
G1 X108.55 Y86.802 E1.6587
G1 X108.55 Y85.522 E.04117
G1 X80.307 Y57.279 E1.28435
G2 X78.75 Y57.754 I5.082 J19.458 E.05237
; WIPE_START
G1 X80.307 Y57.279 E-.61871
G1 X80.57 Y57.542 E-.1413
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X87.975 Y55.692 Z2.4 F42000
G1 X91.55 Y54.798 Z2.4
G1 Z2
G1 E.8 F1800
G1 F5895.652
M204 S6000
G1 X91.55 Y53.17 E.05236
G1 X90.33 Y51.95 E.05546
G1 X89.67 Y51.95 E.02123
G1 X88.45 Y53.17 E.05546
G1 X88.45 Y54.798 E.05236
; WIPE_START
G1 X88.45 Y53.17 E-.61876
G1 X88.713 Y52.907 E-.14124
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X95.831 Y55.662 Z2.4 F42000
G1 X101.247 Y57.758 Z2.4
G1 Z2
G1 E.8 F1800
G1 F5895.652
M204 S6000
G2 X99.69 Y57.282 I-6.654 J18.976 E.05236
G1 X68.95 Y88.022 E1.3979
G1 X68.95 Y87.05 E.03126
G1 X68.294 Y87.05 E.0211
; WIPE_START
G1 X68.95 Y87.05 E-.24934
G1 X68.95 Y88.022 E-.36942
G1 X69.213 Y87.759 E-.14124
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X64.364 Y93.653 Z2.4 F42000
G1 X61.65 Y96.95 Z2.4
G1 Z2
G1 E.8 F1800
G1 F5895.652
M204 S6000
G1 X61.05 Y96.95 E.01931
G1 X61.05 Y95.922 E.03305
G1 X55.28 Y101.692 E.26236
G3 X55.147 Y101.202 I9.275 J-2.798 E.01631
G1 X80.794 Y126.849 E1.16631
G2 X83.288 Y127.416 I12.532 J-49.349 E.08225
G1 X110.754 Y99.95 E1.24904
G1 X109.125 Y99.95 E.05236
M204 S10000
G1 X75.786 Y125.125 F42000
G1 F5895.652
M204 S6000
G2 X77.297 Y125.731 I7.065 J-15.417 E.05237
M73 P46 R19
G1 X108.55 Y94.478 E1.42126
G1 X108.55 Y93.198 E.04117
G1 X74.709 Y59.357 E1.53894
G1 X74.472 Y59.473 E.00848
G1 X57.465 Y76.479 E.7734
G2 X56.269 Y79.297 I28.751 J13.864 E.09846
G1 X64.022 Y87.05 E.35256
G1 X62.247 Y87.05 E.05709
G1 X93.201 Y56.095 E1.40769
G3 X94.633 Y56.254 I-1.555 J20.586 E.04635
G1 X122.429 Y84.05 E1.26405
G1 X118.978 Y84.05 E.11098
M73 P46 R18
G1 X123.731 Y79.297 E.21614
G2 X122.533 Y76.477 I-72.498 J29.145 E.09852
G1 X105.527 Y59.472 E.77333
G1 X105.289 Y59.359 E.00848
G1 X68.95 Y95.698 E1.65255
G1 X68.95 Y91.978 E.11961
G1 X102.701 Y125.729 E1.53485
G2 X107.924 Y123.276 I-18.781 J-46.782 E.18566
G1 X58.723 Y74.075 E2.23746
G3 X61.837 Y69.512 I33.526 J19.532 E.17777
G1 X112.488 Y120.164 E2.30343
G2 X116.466 Y116.466 I-32.481 J-38.927 E.17474
G1 X65.535 Y65.535 E2.31613
G3 X69.811 Y62.135 I25.367 J27.509 E.17582
G1 X119.865 Y112.189 E2.27627
G2 X122.638 Y107.287 I-43.477 J-27.831 E.18122
G1 X115.302 Y99.95 E.33362
G1 X118.429 Y99.95 E.10056
G1 X90.339 Y128.041 E1.27744
G1 X89.662 Y128.041 E.02179
G1 X53.961 Y92.341 E1.6235
G2 X54.095 Y95.202 I33.633 J-.131 E.09211
G1 X61.05 Y88.247 E.31629
G1 X61.05 Y91.753 E.11277
G1 X54.589 Y85.293 E.29379
G2 X54.249 Y87.371 I37.993 J7.288 E.06772
G1 X85.363 Y56.258 E1.41492
G3 X86.805 Y56.101 I2.553 J16.769 E.04666
G1 X114.753 Y84.05 E1.271
G1 X111.302 Y84.05 E.11098
G1 X121.274 Y74.078 E.45346
G2 X120.432 Y72.685 I-19.787 J11.004 E.05236
M204 S10000
G1 X56.703 Y105.801 F42000
G1 F5895.652
M204 S6000
G2 X57.356 Y107.292 I20.402 J-8.056 E.05237
G1 X67.698 Y96.95 E.47029
G1 X66.247 Y96.95 E.04667
G1 X96.707 Y127.411 E1.38522
G2 X99.206 Y126.85 I-7.833 J-40.731 E.08238
G1 X124.854 Y101.201 E1.16638
G3 X124.716 Y101.688 I-5.411 J-1.276 E.01628
G1 X122.978 Y99.95 E.07903
G1 X121.35 Y99.95 E.05236
; CHANGE_LAYER
; Z_HEIGHT: 2.2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F5895.652
G1 X122.978 Y99.95 E-.61876
G1 X123.241 Y100.213 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 11/42
; update layer progress
M73 L11
M991 S0 P10 ;notify layer change
; OBJECT_ID: 15
M204 S10000
G17
G3 Z2.4 I.08 J-1.214 P1  F42000
G1 X68.602 Y96.602 Z2.4
G1 Z2.2
G1 E.8 F1800
; FEATURE: Inner wall
G1 F5895.652
M204 S6000
G1 X61.398 Y96.602 E.23166
G1 X61.398 Y87.398 E.29597
G1 X68.602 Y87.398 E.23166
G1 X68.602 Y96.542 E.29404
M204 S250
G1 X68.21 Y96.21 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6364.704
M204 S5000
G1 X61.79 Y96.21 E.19123
G1 X61.79 Y87.79 E.2508
G1 X68.21 Y87.79 E.19123
G1 X68.21 Y96.15 E.24902
; WIPE_START
M204 S6000
G1 X66.21 Y96.169 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X73.568 Y94.14 Z2.6 F42000
G1 X108.898 Y84.398 Z2.6
G1 Z2.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F5895.652
M204 S6000
G1 X108.898 Y99.602 E.48891
G1 X125.597 Y99.602 E.53697
G3 X86.749 Y55.748 I-35.595 J-7.602 E5.16453
G1 X88.102 Y55.641 E.04365
G1 X88.102 Y51.602 E.12988
G1 X91.898 Y51.602 E.12206
G1 X91.898 Y55.642 E.12992
G3 X125.596 Y84.398 I-1.923 J36.377 E1.53123
G1 X108.958 Y84.398 E.53502
M204 S250
G1 X109.29 Y84.79 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6364.704
M204 S5000
G1 X109.29 Y99.21 E.42952
G1 X126.074 Y99.21 E.49995
G3 X87.71 Y55.279 I-36.076 J-7.213 E4.87958
G1 X87.71 Y51.21 E.12119
G1 X92.29 Y51.21 E.13642
G1 X92.29 Y55.279 E.1212
G3 X126.075 Y84.79 I-2.311 J36.74 E1.43679
G1 X109.35 Y84.79 E.49817
; WIPE_START
M204 S6000
G1 X109.342 Y86.79 E-.76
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




G1 X109.125 Y99.95 F42000
G1 Z2.2
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5895.652
M204 S6000
G1 X110.754 Y99.95 E.05236
G1 X83.288 Y127.416 E1.24904
G3 X80.794 Y126.849 I10.078 J-50.1 E.08225
G1 X55.147 Y101.202 E1.16632
G2 X55.28 Y101.692 I9.415 J-2.311 E.01631
G1 X61.05 Y95.922 E.26236
G1 X61.05 Y96.95 E.03305
G1 X61.65 Y96.95 E.01931
; WIPE_START
G1 X61.05 Y96.95 E-.22818
G1 X61.05 Y95.922 E-.39059
G1 X60.787 Y96.185 E-.14124
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X65.633 Y90.288 Z2.6 F42000
G1 X68.294 Y87.05 Z2.6
G1 Z2.2
G1 E.8 F1800
G1 F5895.652
M204 S6000
G1 X68.95 Y87.05 E.0211
G1 X68.95 Y88.022 E.03126
G1 X99.691 Y57.281 E1.39795
G3 X101.25 Y57.751 I-18.502 J64.183 E.05236
; WIPE_START
G1 X99.691 Y57.281 E-.61869
G1 X99.428 Y57.544 E-.14131
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X92.024 Y55.692 Z2.6 F42000
G1 X88.45 Y54.798 Z2.6
G1 Z2.2
G1 E.8 F1800
G1 F5895.652
M204 S6000
G1 X88.45 Y53.17 E.05236
G1 X89.67 Y51.95 E.05546
G1 X90.33 Y51.95 E.02123
G1 X91.55 Y53.17 E.05546
G1 X91.55 Y54.798 E.05236
; WIPE_START
G1 X91.55 Y53.17 E-.61876
G1 X91.287 Y52.907 E-.14124
; WIPE_END
M73 P47 R18
G1 E-.04 F1800
M204 S10000
G1 X84.168 Y55.659 Z2.6 F42000
G1 X78.75 Y57.754 Z2.6
G1 Z2.2
G1 E.8 F1800
G1 F5895.652
M204 S6000
G3 X80.307 Y57.279 I6.649 J19.01 E.05237
G1 X108.55 Y85.522 E1.28435
G1 X108.55 Y86.802 E.04117
G1 X72.075 Y123.277 E1.6587
G3 X67.513 Y120.163 I19.459 J-33.421 E.17777
G1 X118.167 Y69.509 E2.30354
G2 X114.469 Y65.531 I-28.398 J22.693 E.17481
G1 X63.535 Y116.465 E2.31624
G3 X60.14 Y112.184 I24.999 J-23.312 E.17588
G1 X110.188 Y62.136 E2.27595
G3 X111.516 Y63.078 I-29.048 J42.356 E.05236
M204 S10000
G1 X120.432 Y72.685 F42000
G1 F5895.652
M204 S6000
G3 X121.274 Y74.078 I-18.898 J12.368 E.05236
G1 X111.302 Y84.05 E.45346
G1 X114.753 Y84.05 E.11098
G1 X86.807 Y56.103 E1.2709
G2 X85.363 Y56.257 I1.012 J16.36 E.04669
G1 X54.249 Y87.371 E1.41496
G3 X54.589 Y85.293 I38.14 J5.178 E.06772
G1 X61.05 Y91.753 E.29379
G1 X61.05 Y88.247 E.11277
G1 X54.094 Y95.202 E.31629
G3 X53.961 Y92.341 I33.504 J-2.992 E.09211
G1 X89.662 Y128.041 E1.6235
G1 X90.339 Y128.041 E.02179
G1 X118.429 Y99.95 E1.27744
G1 X115.302 Y99.95 E.10056
G1 X122.638 Y107.287 E.33362
G3 X119.864 Y112.188 I-45.849 J-22.717 E.1812
G1 X69.811 Y62.135 E2.27622
G2 X65.535 Y65.535 I21.068 J30.88 E.17582
G1 X116.466 Y116.466 E2.31613
G3 X112.488 Y120.164 I-36.504 J-35.276 E.17473
G1 X61.837 Y69.512 E2.30343
G2 X58.723 Y74.075 I30.408 J24.092 E.17777
G1 X107.925 Y123.277 E2.23749
G3 X102.701 Y125.729 I-18.695 J-33.036 E.18574
G1 X68.95 Y91.978 E1.53485
G1 X68.95 Y95.698 E.11961
G1 X105.289 Y59.359 E1.65254
G1 X105.526 Y59.47 E.00842
G1 X122.533 Y76.477 E.77341
G3 X123.731 Y79.297 I-71.244 J31.941 E.09852
G1 X118.978 Y84.05 E.21614
G1 X122.429 Y84.05 E.11098
G1 X94.633 Y56.253 E1.26406
G2 X93.197 Y56.099 I-2.773 J19.037 E.04646
G1 X62.247 Y87.05 E1.40751
G1 X64.022 Y87.05 E.05709
G1 X56.269 Y79.297 E.35256
G3 X57.465 Y76.479 I29.939 J11.044 E.09847
G1 X74.472 Y59.473 E.7734
G1 X74.709 Y59.357 E.00849
G1 X108.55 Y93.198 E1.53894
G1 X108.55 Y94.478 E.04117
G1 X77.297 Y125.731 E1.42126
G3 X75.786 Y125.125 I5.557 J-16.031 E.05237
M204 S10000
G1 X121.35 Y99.95 F42000
G1 F5895.652
M204 S6000
G1 X122.978 Y99.95 E.05236
G1 X124.716 Y101.688 E.07902
G2 X124.855 Y101.201 I-5.283 J-1.767 E.01628
G1 X99.206 Y126.85 E1.16639
G3 X96.707 Y127.411 I-10.406 J-40.494 E.08238
G1 X66.247 Y96.95 E1.38522
G1 X67.698 Y96.95 E.04667
G1 X57.356 Y107.292 E.47029
G3 X56.703 Y105.801 I19.775 J-9.559 E.05237
; CHANGE_LAYER
; Z_HEIGHT: 2.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F5895.652
G1 X57.356 Y107.292 E-.61872
G1 X57.619 Y107.029 E-.14128
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 12/42
; update layer progress
M73 L12
M991 S0 P11 ;notify layer change
M106 S102
; OBJECT_ID: 15
M204 S10000
G17
G3 Z2.6 I.462 J1.126 P1  F42000
G1 X110.398 Y85.398 Z2.6
G1 Z2.4
G1 E.8 F1800
; FEATURE: Overhang wall
M106 S229.5
G1 F600
M204 S5000
G1 X119.602 Y85.398 E.29597
G1 X119.602 Y98.602 E.4246
G1 X110.398 Y98.602 E.29597
G1 X110.398 Y85.458 E.42267
M106 S102
M204 S250
G1 X110.79 Y85.79 F42000
M106 S229.5
G1 F600
M204 S5000
G1 X119.21 Y85.79 E.27076
G1 X119.21 Y98.21 E.39938
G1 X110.79 Y98.21 E.27076
G1 X110.79 Y85.85 E.39745
M106 S102
; WIPE_START
M204 S6000
G1 X112.79 Y85.836 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G17
G3 Z2.8 I-.288 J-1.182 P1  F42000
G1 X68.602 Y96.602 Z2.8
G1 Z2.4
G1 E.8 F1800
; FEATURE: Inner wall
G1 F5895.652
M204 S6000
G1 X61.398 Y96.602 E.23166
G1 X61.398 Y87.398 E.29597
G1 X68.602 Y87.398 E.23166
G1 X68.602 Y96.542 E.29404
M204 S250
G1 X68.21 Y96.21 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6364.704
M204 S5000
G1 X61.79 Y96.21 E.19123
G1 X61.79 Y87.79 E.2508
G1 X68.21 Y87.79 E.19123
G1 X68.21 Y96.15 E.24902
; WIPE_START
M204 S6000
G1 X66.21 Y96.169 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X69.837 Y89.453 Z2.8 F42000
G1 X88.102 Y55.627 Z2.8
G1 Z2.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F5895.652
M204 S6000
G1 X88.102 Y51.602 E.12944
G1 X91.898 Y51.602 E.12206
G1 X91.898 Y55.644 E.12996
G3 X125.366 Y83.401 I-1.922 J36.374 E1.49826
G1 X125.508 Y84.036 E.02095
G1 X125.595 Y84.427 E.01286
G1 F5343.39
G1 X125.681 Y84.817 E.01286
M106 S229.5
G1 F2059.86
G1 X125.74 Y85.113 E.0097
M106 S102
M106 S229.5
G1 F600
G1 X125.757 Y85.2 E.00284
M106 S102
; FEATURE: Overhang wall
M106 S229.5

M204 S5000
G3 X125.757 Y98.8 I-36.043 J6.8 E.43987
M106 S102
; FEATURE: Inner wall
M106 S229.5
M204 S6000
G1 X125.741 Y98.883 E.00272
M106 S102
M106 S229.5
G1 F2083.163
G1 X125.682 Y99.182 E.00982
M106 S102
G1 F5380.881
G1 X125.595 Y99.573 E.01286
M73 P48 R18
G1 F5895.652
G1 X125.509 Y99.964 E.01286
G1 X125.376 Y100.559 E.01961
G3 X88.056 Y55.644 I-35.375 J-8.569 E5.17483
M204 S250
G1 X87.71 Y55.279 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6364.704
M204 S5000
G1 X87.71 Y51.21 E.1212
G1 X92.29 Y51.21 E.13642
G1 X92.29 Y55.28 E.12122
G3 X125.747 Y83.308 I-2.302 J36.731 E1.39165
G1 X125.912 Y84.05 E.02264
G1 X125.998 Y84.44 E.01191
G1 F4477.004
G1 X126.084 Y84.831 E.01191
M106 S229.5
G1 F1536.452
G1 X126.125 Y85.039 E.00632
M106 S102
M106 S229.5
G1 F600
G1 X126.155 Y85.2 E.00487
M106 S102
; FEATURE: Overhang wall
; LINE_WIDTH: 0.45
M106 S229.5

G3 X126.155 Y98.8 I-36.438 J6.8 E.43982
M106 S102
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
M106 S229.5
G1 X126.126 Y98.957 E.00477
M106 S102
M106 S229.5
G1 F1555.975
G1 X126.084 Y99.169 E.00643
M106 S102
G1 F4510.286
G1 X126.001 Y99.56 E.01191
G1 F6364.704
G1 X125.918 Y99.951 E.01191
G1 X125.868 Y100.181 E.007
G3 X87.65 Y55.283 I-35.868 J-8.184 E4.84809
; WIPE_START
M204 S6000
G1 X87.68 Y53.283 E-.76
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




G1 X91.55 Y54.798 F42000
G1 Z2.4
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5895.652
M204 S6000
G1 X91.55 Y53.17 E.05236
G1 X90.33 Y51.95 E.05546
G1 X89.67 Y51.95 E.02123
G1 X88.45 Y53.17 E.05546
G1 X88.45 Y54.798 E.05236
; WIPE_START
G1 X88.45 Y53.17 E-.61876
G1 X88.713 Y52.907 E-.14124
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X95.831 Y55.662 Z2.8 F42000
G1 X101.248 Y57.759 Z2.8
G1 Z2.4
G1 E.8 F1800
G1 F5895.652
M204 S6000
G2 X99.692 Y57.28 I-9.888 J29.309 E.05236
G1 X68.95 Y88.022 E1.39803
G1 X68.95 Y87.05 E.03126
G1 X68.294 Y87.05 E.0211
; WIPE_START
G1 X68.95 Y87.05 E-.24934
G1 X68.95 Y88.022 E-.36942
G1 X69.213 Y87.759 E-.14124
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X64.364 Y93.653 Z2.8 F42000
G1 X61.65 Y96.95 Z2.8
G1 Z2.4
G1 E.8 F1800
G1 F5895.652
M204 S6000
G1 X61.05 Y96.95 E.01931
G1 X61.05 Y95.922 E.03305
G1 X55.28 Y101.692 E.26236
G3 X55.147 Y101.202 I9.29 J-2.803 E.01631
G1 X80.794 Y126.849 E1.16632
G2 X83.288 Y127.416 I12.573 J-49.541 E.08225
G1 X110.674 Y100.03 E1.24544
G1 X109.046 Y100.03 E.05236
M204 S10000
G1 X108.865 Y99.807 F42000
; FEATURE: Bridge
; LINE_WIDTH: 0.42495
M106 S229.5
G1 F3000
M204 S6000
G1 X108.865 Y84.371 E.46582
G1 X109.247 Y84.363 E.01153
G1 X109.247 Y99.637 E.46096
G1 X109.629 Y99.637 E.01153
G1 X109.629 Y84.363 E.46096
G1 X110.011 Y84.363 E.01153
G1 X110.011 Y99.807 E.46608
M106 S102
M204 S10000
G1 X119.562 Y99.807 F42000
M106 S229.5
G1 F3000
M204 S6000
G1 X119.562 Y98.935 E.02631
G1 X119.18 Y98.935 E.01153
G1 X119.18 Y99.637 E.02119
G1 X118.798 Y99.637 E.01153
G1 X118.798 Y98.935 E.02119
G1 X118.416 Y98.935 E.01153
G1 X118.416 Y99.637 E.02119
G1 X118.034 Y99.637 E.01153
G1 X118.034 Y98.935 E.02119
G1 X117.652 Y98.935 E.01153
G1 X117.652 Y99.637 E.02119
G1 X117.27 Y99.637 E.01153
G1 X117.27 Y98.935 E.02119
G1 X116.888 Y98.935 E.01153
G1 X116.888 Y99.637 E.02119
G1 X116.506 Y99.637 E.01153
G1 X116.506 Y98.935 E.02119
G1 X116.124 Y98.935 E.01153
G1 X116.124 Y99.637 E.02119
G1 X115.742 Y99.637 E.01153
G1 X115.742 Y98.935 E.02119
G1 X115.36 Y98.935 E.01153
G1 X115.36 Y99.637 E.02119
G1 X114.978 Y99.637 E.01153
G1 X114.978 Y98.935 E.02119
G1 X114.596 Y98.935 E.01153
G1 X114.596 Y99.637 E.02119
G1 X114.214 Y99.637 E.01153
G1 X114.214 Y98.935 E.02119
G1 X113.832 Y98.935 E.01153
G1 X113.832 Y99.637 E.02119
G1 X113.45 Y99.637 E.01153
G1 X113.45 Y98.935 E.02119
G1 X113.068 Y98.935 E.01153
G1 X113.068 Y99.637 E.02119
G1 X112.686 Y99.637 E.01153
G1 X112.686 Y98.935 E.02119
G1 X112.304 Y98.935 E.01153
G1 X112.304 Y99.637 E.02119
G1 X111.922 Y99.637 E.01153
M73 P48 R17
G1 X111.922 Y98.935 E.02119
G1 X111.54 Y98.935 E.01153
G1 X111.54 Y99.637 E.02119
G1 X111.158 Y99.637 E.01153
G1 X111.158 Y98.935 E.02119
G1 X110.776 Y98.935 E.01153
G1 X110.776 Y99.637 E.02119
G1 X110.393 Y99.637 E.01153
G1 X110.393 Y98.935 E.02119
G1 X110.065 Y98.935 E.00992
G1 X110.065 Y85.065 E.41858
G1 X110.393 Y85.065 E.00992
G1 X110.393 Y84.363 E.02119
G1 X110.776 Y84.363 E.01153
G1 X110.776 Y85.065 E.02119
G1 X111.158 Y85.065 E.01153
G1 X111.158 Y84.363 E.02119
G1 X111.54 Y84.363 E.01153
G1 X111.54 Y85.065 E.02119
G1 X111.922 Y85.065 E.01153
G1 X111.922 Y84.363 E.02119
G1 X112.304 Y84.363 E.01153
G1 X112.304 Y85.065 E.02119
G1 X112.686 Y85.065 E.01153
G1 X112.686 Y84.363 E.02119
G1 X113.068 Y84.363 E.01153
G1 X113.068 Y85.065 E.02119
G1 X113.45 Y85.065 E.01153
G1 X113.45 Y84.363 E.02119
G1 X113.832 Y84.363 E.01153
G1 X113.832 Y85.065 E.02119
G1 X114.214 Y85.065 E.01153
G1 X114.214 Y84.363 E.02119
G1 X114.596 Y84.363 E.01153
G1 X114.596 Y85.065 E.02119
G1 X114.978 Y85.065 E.01153
G1 X114.978 Y84.363 E.02119
G1 X115.36 Y84.363 E.01153
G1 X115.36 Y85.065 E.02119
G1 X115.742 Y85.065 E.01153
G1 X115.742 Y84.363 E.02119
G1 X116.124 Y84.363 E.01153
G1 X116.124 Y85.065 E.02119
G1 X116.506 Y85.065 E.01153
G1 X116.506 Y84.363 E.02119
G1 X116.888 Y84.363 E.01153
G1 X116.888 Y85.065 E.02119
G1 X117.27 Y85.065 E.01153
G1 X117.27 Y84.363 E.02119
G1 X117.652 Y84.363 E.01153
G1 X117.652 Y85.065 E.02119
G1 X118.034 Y85.065 E.01153
G1 X118.034 Y84.363 E.02119
G1 X118.416 Y84.363 E.01153
G1 X118.416 Y85.065 E.02119
M73 P49 R17
G1 X118.798 Y85.065 E.01153
G1 X118.798 Y84.363 E.02119
G1 X119.18 Y84.363 E.01153
G1 X119.18 Y85.065 E.02119
G1 X119.562 Y85.065 E.01153
G1 X119.562 Y84.363 E.02119
G1 X119.944 Y84.363 E.01153
G1 X119.944 Y99.637 E.46096
G1 X120.326 Y99.637 E.01153
G1 X120.326 Y84.363 E.46096
G1 X120.708 Y84.363 E.01153
G1 X120.708 Y99.637 E.46096
G1 X121.09 Y99.637 E.01153
G1 X121.09 Y84.363 E.46096
G1 X121.472 Y84.363 E.01153
G1 X121.472 Y99.637 E.46096
G1 X121.854 Y99.637 E.01153
G1 X121.854 Y84.363 E.46096
G1 X122.236 Y84.363 E.01153
G1 X122.236 Y99.637 E.46096
G1 X122.618 Y99.637 E.01153
G1 X122.618 Y84.363 E.46096
G1 X123 Y84.363 E.01153
G1 X123 Y99.637 E.46096
G1 X123.383 Y99.637 E.01153
G1 X123.383 Y84.363 E.46096
G1 X123.765 Y84.363 E.01153
G1 X123.765 Y99.637 E.46096
G1 X124.147 Y99.637 E.01153
G1 X124.147 Y84.363 E.46096
G1 X124.529 Y84.363 E.01153
G1 X124.529 Y99.637 E.46096
G1 X124.911 Y99.637 E.01153
G1 X124.911 Y84.363 E.46096
G1 X125.236 Y84.363 E.00982
G1 X125.293 Y84.623 E.00805
G1 X125.293 Y99.405 E.44608
G2 X125.675 Y97.273 I-34.523 J-7.288 E.06536
G1 X125.675 Y86.732 E.31811
G3 X126.057 Y91.294 I-37.414 J5.43 E.13824
G1 X126.057 Y95.556 E.12861
M106 S102
; WIPE_START
G1 X126.057 Y93.556 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G17
G3 Z2.8 I1.098 J-.524 P1  F42000
G1 X111.516 Y63.079 Z2.8
G1 Z2.4
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5895.652
M204 S6000
G2 X110.189 Y62.135 I-10.522 J13.384 E.05238
G1 X60.14 Y112.184 E2.27602
G2 X63.535 Y116.465 I28.386 J-19.024 E.17588
G1 X114.47 Y65.53 E2.31629
G3 X118.168 Y69.508 I-23.779 J25.821 E.17483
G1 X67.513 Y120.163 E2.30362
G2 X72.075 Y123.276 I24.01 J-30.29 E.17777
G1 X108.47 Y86.882 E1.6551
G1 X108.47 Y85.443 E.04627
G1 X80.307 Y57.279 E1.28075
G2 X78.75 Y57.754 I5.113 J19.547 E.05237
; WIPE_START
G1 X80.307 Y57.279 E-.6187
G1 X80.57 Y57.542 E-.1413
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X77.186 Y64.384 Z2.8 F42000
G1 X56.703 Y105.801 Z2.8
G1 Z2.4
G1 E.8 F1800
G1 F5895.652
M204 S6000
G2 X57.356 Y107.292 I20.445 J-8.075 E.05237
G1 X67.698 Y96.95 E.47028
G1 X66.247 Y96.95 E.04667
G1 X96.711 Y127.415 E1.38541
G2 X99.213 Y126.843 I-8.577 J-43.285 E.08253
G1 X124.848 Y101.208 E1.16579
G1 X124.713 Y101.686 E.01596
G1 X123.057 Y100.03 E.07531
G1 X121.429 Y100.03 E.05236
M204 S10000
G1 X75.786 Y125.125 F42000
G1 F5895.652
M204 S6000
G2 X77.297 Y125.731 I7.066 J-15.421 E.05237
G1 X108.47 Y94.557 E1.41765
G1 X108.47 Y93.118 E.04627
G1 X74.709 Y59.357 E1.53534
G1 X74.472 Y59.473 E.00849
G1 X57.465 Y76.479 E.77339
G2 X56.269 Y79.297 I28.745 J13.863 E.09847
G1 X64.022 Y87.05 E.35256
G1 X62.247 Y87.05 E.05709
G1 X93.197 Y56.099 E1.4075
G3 X94.64 Y56.261 I-1.077 J16.179 E.04672
G1 X122.35 Y83.97 E1.26013
G1 X119.057 Y83.97 E.10588
G1 X123.728 Y79.3 E.21238
G2 X122.533 Y76.478 I-39.341 J14.981 E.09858
G1 X105.52 Y59.464 E.77371
G1 X105.288 Y59.36 E.00816
G1 X68.95 Y95.698 E1.65251
G1 X68.95 Y91.978 E.11961
G1 X102.699 Y125.727 E1.53476
G2 X107.919 Y123.271 I-11.004 J-30.155 E.18575
G1 X58.723 Y74.075 E2.23721
G3 X61.837 Y69.512 I33.516 J19.525 E.17777
G1 X112.491 Y120.167 E2.30354
G2 X116.47 Y116.47 I-24.243 J-30.089 E.1748
G1 X65.535 Y65.535 E2.31631
G3 X69.811 Y62.135 I25.331 J27.464 E.17582
G1 X119.865 Y112.189 E2.27627
G2 X122.64 Y107.288 I-29.717 J-20.064 E.18129
G1 X115.382 Y100.03 E.3301
G1 X118.35 Y100.03 E.09546
G1 X90.34 Y128.04 E1.27379
G3 X89.666 Y128.046 I-.421 J-9.08 E.02167
G1 X53.961 Y92.341 E1.62371
G2 X54.094 Y95.202 I33.624 J-.131 E.09211
G1 X61.05 Y88.247 E.31629
G1 X61.05 Y91.753 E.11277
G1 X54.589 Y85.293 E.29379
G2 X54.249 Y87.371 I37.711 J7.241 E.06772
G1 X85.364 Y56.257 E1.41496
G3 X86.805 Y56.101 I2.574 J17.081 E.04663
G1 X114.674 Y83.97 E1.26739
G1 X111.382 Y83.97 E.10588
G1 X121.271 Y74.081 E.44972
G2 X120.429 Y72.688 I-14.928 J8.067 E.05237
; CHANGE_LAYER
; Z_HEIGHT: 2.6
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F5895.652
G1 X121.271 Y74.081 E-.6186
G1 X121.008 Y74.344 E-.1414
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 13/42
; update layer progress
M73 L13
M991 S0 P12 ;notify layer change
M106 S127.5
; OBJECT_ID: 15
M204 S10000
G17
G3 Z2.8 I-1.115 J-.488 P1  F42000
G1 X110.398 Y98.602 Z2.8
G1 Z2.6
G1 E.8 F1800
; FEATURE: Inner wall
G1 F5895.652
M204 S6000
G1 X110.398 Y85.398 E.4246
G1 X119.602 Y85.398 E.29597
G1 X119.602 Y98.602 E.4246
G1 X110.458 Y98.602 E.29404
M204 S250
G1 X110.79 Y98.21 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6364.704
M204 S5000
G1 X110.79 Y85.79 E.36995
G1 X119.21 Y85.79 E.2508
G1 X119.21 Y98.21 E.36995
G1 X110.85 Y98.21 E.24902
; WIPE_START
M204 S6000
G1 X110.84 Y96.21 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G17
G3 Z3 I-.011 J-1.217 P1  F42000
G1 X68.602 Y96.602 Z3
G1 Z2.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F5895.652
M204 S6000
G1 X61.398 Y96.602 E.23166
G1 X61.398 Y87.398 E.29597
G1 X68.602 Y87.398 E.23166
G1 X68.602 Y96.542 E.29404
M204 S250
G1 X68.21 Y96.21 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6364.704
M204 S5000
G1 X61.79 Y96.21 E.19123
G1 X61.79 Y87.79 E.2508
G1 X68.21 Y87.79 E.19123
G1 X68.21 Y96.15 E.24902
; WIPE_START
M204 S6000
G1 X66.21 Y96.169 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X69.837 Y89.453 Z3 F42000
G1 X88.102 Y55.627 Z3
G1 Z2.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F5895.652
M204 S6000
G1 X88.102 Y51.602 E.12941
G1 X91.898 Y51.602 E.12206
G1 X91.898 Y55.644 E.12996
G3 X62.591 Y68.051 I-1.892 J36.348 E6.29467
M73 P50 R17
G3 X88.057 Y55.644 I27.457 J24.018 E.93549
M204 S250
G1 X87.71 Y55.279 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6364.704
M204 S5000
G1 X87.71 Y51.21 E.12119
G1 X92.29 Y51.21 E.13642
G1 X92.29 Y55.28 E.12122
G3 X85.439 Y55.494 I-2.28 J36.718 E6.68072
G3 X87.65 Y55.283 I5.197 J42.764 E.06617
; WIPE_START
M204 S6000
G1 X87.68 Y53.283 E-.76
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




G1 X88.45 Y54.798 F42000
G1 Z2.6
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5895.652
M204 S6000
G1 X88.45 Y53.17 E.05236
G1 X89.67 Y51.95 E.05546
G1 X90.33 Y51.95 E.02123
G1 X91.55 Y53.17 E.05546
G1 X91.55 Y54.798 E.05236
; WIPE_START
G1 X91.55 Y53.17 E-.61876
G1 X91.287 Y52.907 E-.14124
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X84.168 Y55.66 Z3 F42000
G1 X78.75 Y57.754 Z3
G1 Z2.6
G1 E.8 F1800
G1 F5895.652
M204 S6000
G3 X80.307 Y57.279 I6.686 J19.118 E.05237
G1 X108.47 Y85.443 E1.28076
G1 X108.47 Y86.882 E.04627
G1 X72.075 Y123.276 E1.65509
G3 X67.513 Y120.163 I19.437 J-33.389 E.17777
G1 X118.168 Y69.508 E2.30362
G2 X114.47 Y65.53 I-27.478 J21.844 E.17483
G1 X63.535 Y116.465 E2.31629
G3 X60.14 Y112.184 I24.984 J-23.301 E.17588
G1 X110.189 Y62.135 E2.27603
G3 X111.516 Y63.079 I-12.044 J18.324 E.05237
M204 S10000
G1 X120.428 Y72.687 F42000
G1 F5895.652
M204 S6000
G3 X121.275 Y74.077 I-18.324 J12.113 E.05236
G1 X111.382 Y83.97 E.44991
G1 X114.674 Y83.97 E.10588
G1 X86.805 Y56.101 E1.26739
G2 X85.364 Y56.257 I1.145 J17.332 E.04663
G1 X54.249 Y87.371 E1.41496
G3 X54.589 Y85.293 I38.052 J5.163 E.06772
G1 X61.05 Y91.753 E.29379
G1 X61.05 Y88.247 E.11277
G1 X54.094 Y95.202 E.31629
G3 X53.961 Y92.341 I33.508 J-2.992 E.09211
G1 X89.667 Y128.047 E1.62375
G2 X90.342 Y128.037 I.241 J-6.864 E.02172
G1 X118.35 Y100.03 E1.27369
G1 X115.382 Y100.03 E.09546
G1 X122.643 Y107.291 E.33021
G3 X119.865 Y112.189 I-32.25 J-15.049 E.18127
G1 X69.811 Y62.135 E2.27627
G2 X65.535 Y65.535 I21.03 J30.832 E.17582
G1 X116.471 Y116.471 E2.31636
G3 X112.493 Y120.169 I-26.204 J-24.204 E.17482
G1 X61.837 Y69.512 E2.30364
G2 X58.723 Y74.075 I30.398 J24.085 E.17777
G1 X107.92 Y123.272 E2.23728
G3 X102.7 Y125.727 I-16.566 J-28.445 E.18575
G1 X68.95 Y91.978 E1.53478
G1 X68.95 Y95.698 E.11961
G1 X105.293 Y59.355 E1.65272
G1 X105.52 Y59.464 E.0081
G1 X122.524 Y76.468 E.77328
G3 X123.728 Y79.3 I-34.737 J16.433 E.09897
G1 X119.057 Y83.97 E.21238
G1 X122.35 Y83.97 E.10588
G1 X94.636 Y56.256 E1.26035
G2 X93.197 Y56.099 I-2.654 J17.71 E.04655
G1 X62.247 Y87.05 E1.4075
G1 X64.022 Y87.05 E.05709
G1 X56.269 Y79.297 E.35256
G3 X57.465 Y76.479 I29.943 J11.046 E.09847
G1 X74.472 Y59.473 E.77339
G1 X74.709 Y59.357 E.00849
G1 X108.47 Y93.118 E1.53534
G1 X108.47 Y94.557 E.04627
G1 X77.297 Y125.731 E1.41766
G3 X75.786 Y125.125 I5.555 J-16.025 E.05237
; WIPE_START
G1 X77.297 Y125.731 E-.61869
G1 X77.56 Y125.468 E-.14132
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X75.77 Y118.049 Z3 F42000
G1 X68.294 Y87.05 Z3
G1 Z2.6
G1 E.8 F1800
G1 F5895.652
M204 S6000
G1 X68.95 Y87.05 E.0211
G1 X68.95 Y88.022 E.03126
G1 X99.692 Y57.28 E1.39803
G3 X101.25 Y57.754 I-14.625 J50.792 E.05236
M204 S10000
G1 X125.584 Y85.183 F42000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.42283
G1 F6317.285
M204 S6000
G1 X124.764 Y84.363 E.03483
G1 X124.226 Y84.363 E.01612
G1 X125.498 Y85.635 E.05399
G1 X125.605 Y86.279 E.0196
G1 X123.689 Y84.363 E.08133
G1 X123.152 Y84.363 E.01612
G1 X125.699 Y86.91 E.10811
G1 X125.783 Y87.531 E.01881
G1 X122.614 Y84.363 E.13447
G1 X122.077 Y84.363 E.01612
G1 X125.855 Y88.14 E.16032
G3 X125.917 Y88.739 I-8.099 J1.142 E.01809
G1 X121.54 Y84.363 E.18575
G1 X121.003 Y84.363 E.01612
G1 X125.955 Y89.315 E.21019
G1 X125.994 Y89.891 E.01732
G1 X120.465 Y84.363 E.23463
G1 X119.928 Y84.363 E.01612
G1 X126.032 Y90.466 E.25904
G1 X126.048 Y91.02 E.01663
G1 X119.391 Y84.363 E.28255
G1 X118.854 Y84.363 E.01612
G1 X119.556 Y85.065 E.0298
G1 X119.018 Y85.065 E.01612
G1 X118.316 Y84.363 E.0298
G1 X117.779 Y84.363 E.01612
G1 X118.481 Y85.065 E.0298
G1 X117.944 Y85.065 E.01612
G1 X117.242 Y84.363 E.0298
M73 P51 R17
G1 X116.704 Y84.363 E.01612
G1 X117.407 Y85.065 E.0298
G1 X116.869 Y85.065 E.01612
G1 X116.167 Y84.363 E.0298
G1 X115.63 Y84.363 E.01612
G1 X116.332 Y85.065 E.0298
G1 X115.795 Y85.065 E.01612
G1 X115.093 Y84.363 E.0298
G1 X114.555 Y84.363 E.01612
G1 X115.258 Y85.065 E.0298
G1 X114.72 Y85.065 E.01612
G1 X114.018 Y84.363 E.0298
G1 X113.481 Y84.363 E.01612
G1 X114.183 Y85.065 E.0298
G1 X113.646 Y85.065 E.01612
G1 X112.944 Y84.363 E.0298
G1 X112.406 Y84.363 E.01612
G1 X113.108 Y85.065 E.0298
G1 X112.571 Y85.065 E.01612
G1 X111.869 Y84.363 E.0298
G1 X111.332 Y84.363 E.01612
G1 X112.034 Y85.065 E.0298
G1 X111.497 Y85.065 E.01612
G1 X110.794 Y84.363 E.0298
G1 X110.257 Y84.363 E.01612
G1 X110.959 Y85.065 E.0298
G1 X110.422 Y85.065 E.01612
G1 X109.72 Y84.363 E.0298
G1 X109.183 Y84.363 E.01612
G1 X110.065 Y85.245 E.03743
G1 X110.065 Y85.782 E.01612
G1 X108.863 Y84.58 E.05102
G1 X108.863 Y85.117 E.01612
G1 X110.065 Y86.319 E.05102
G1 X110.065 Y86.856 E.01612
G1 X108.863 Y85.654 E.05102
G1 X108.863 Y86.192 E.01612
G1 X110.065 Y87.394 E.05102
G1 X110.065 Y87.931 E.01612
G1 X108.863 Y86.729 E.05102
G1 X108.863 Y87.266 E.01612
G1 X110.065 Y88.468 E.05102
G1 X110.065 Y89.005 E.01612
G1 X108.863 Y87.803 E.05102
G1 X108.863 Y88.341 E.01612
G1 X110.065 Y89.543 E.05102
G1 X110.065 Y90.08 E.01612
G1 X108.863 Y88.878 E.05102
G1 X108.863 Y89.415 E.01612
G1 X110.065 Y90.617 E.05102
G1 X110.065 Y91.155 E.01612
G1 X108.863 Y89.952 E.05102
G1 X108.863 Y90.49 E.01612
G1 X110.065 Y91.692 E.05102
G1 X110.065 Y92.229 E.01612
G1 X108.863 Y91.027 E.05102
G1 X108.863 Y91.564 E.01612
G1 X110.065 Y92.766 E.05102
G1 X110.065 Y93.304 E.01612
G1 X108.863 Y92.102 E.05102
G1 X108.863 Y92.639 E.01612
G1 X110.065 Y93.841 E.05102
G1 X110.065 Y94.378 E.01612
G1 X108.863 Y93.176 E.05102
G1 X108.863 Y93.713 E.01612
G1 X110.065 Y94.916 E.05102
G1 X110.065 Y95.453 E.01612
G1 X108.863 Y94.251 E.05102
G1 X108.863 Y94.788 E.01612
G1 X110.065 Y95.99 E.05102
G1 X110.065 Y96.527 E.01612
G1 X108.863 Y95.325 E.05102
G1 X108.863 Y95.862 E.01612
G1 X110.065 Y97.065 E.05102
G1 X110.065 Y97.602 E.01612
G1 X108.863 Y96.4 E.05102
G1 X108.863 Y96.937 E.01612
G1 X110.234 Y98.309 E.05822
M204 S10000
G1 X110.691 Y98.766 F42000
G1 F6317.285
M204 S6000
G1 X111.563 Y99.637 E.037
G1 X112.1 Y99.637 E.01612
G1 X111.398 Y98.935 E.0298
G1 X111.935 Y98.935 E.01612
G1 X112.638 Y99.637 E.0298
G1 X113.175 Y99.637 E.01612
G1 X112.473 Y98.935 E.0298
G1 X113.01 Y98.935 E.01612
G1 X113.712 Y99.637 E.0298
G1 X114.249 Y99.637 E.01612
G1 X113.547 Y98.935 E.0298
G1 X114.084 Y98.935 E.01612
G1 X114.787 Y99.637 E.0298
G1 X115.324 Y99.637 E.01612
G1 X114.622 Y98.935 E.0298
G1 X115.159 Y98.935 E.01612
G1 X115.861 Y99.637 E.0298
G1 X116.398 Y99.637 E.01612
G1 X115.696 Y98.935 E.0298
G1 X116.234 Y98.935 E.01612
G1 X116.936 Y99.637 E.0298
G1 X117.473 Y99.637 E.01612
G1 X116.771 Y98.935 E.0298
G1 X117.308 Y98.935 E.01612
G1 X118.01 Y99.637 E.0298
G1 X118.548 Y99.637 E.01612
G1 X117.845 Y98.935 E.0298
G1 X118.383 Y98.935 E.01612
G1 X119.085 Y99.637 E.0298
G1 X119.622 Y99.637 E.01612
G1 X118.92 Y98.935 E.0298
G1 X119.457 Y98.935 E.01612
G1 X120.159 Y99.637 E.0298
G1 X120.697 Y99.637 E.01612
G1 X119.935 Y98.876 E.03231
G1 X119.935 Y98.339 E.01612
G1 X121.234 Y99.637 E.05511
G1 X121.771 Y99.637 E.01612
G1 X119.935 Y97.802 E.07791
G1 X119.935 Y97.264 E.01612
G1 X122.308 Y99.637 E.10072
G1 X122.846 Y99.637 E.01612
G1 X119.935 Y96.727 E.12352
G1 X119.935 Y96.19 E.01612
G1 X123.383 Y99.637 E.14632
G1 X123.92 Y99.637 E.01612
G1 X119.935 Y95.652 E.16912
G1 X119.935 Y95.115 E.01612
G1 X124.458 Y99.637 E.19193
G1 X124.995 Y99.637 E.01612
G1 X119.935 Y94.578 E.21473
G1 X119.935 Y94.041 E.01612
G1 X125.297 Y99.402 E.22754
G1 X125.38 Y98.948 E.01386
G1 X119.935 Y93.503 E.23107
G1 X119.935 Y92.966 E.01612
G1 X125.463 Y98.494 E.2346
G1 X125.546 Y98.04 E.01386
G1 X119.935 Y92.429 E.23813
G1 X119.935 Y91.892 E.01612
G1 X125.629 Y97.586 E.24166
G1 X125.691 Y97.11 E.01438
G1 X119.935 Y91.354 E.24429
G1 X119.935 Y90.817 E.01612
G1 X125.753 Y96.635 E.24693
G1 X125.816 Y96.16 E.01438
G1 X119.935 Y90.28 E.24956
G1 X119.935 Y89.742 E.01612
G1 X125.875 Y95.682 E.25207
G1 X125.915 Y95.185 E.01497
G1 X119.935 Y89.205 E.25377
G1 X119.935 Y88.668 E.01612
G1 X125.955 Y94.687 E.25546
G1 X125.995 Y94.19 E.01497
G1 X119.935 Y88.131 E.25716
G1 X119.935 Y87.593 E.01612
G1 X126.02 Y93.678 E.25825
G1 X126.04 Y93.16 E.01556
G1 X119.935 Y87.056 E.25907
G1 X119.935 Y86.519 E.01612
G1 X126.059 Y92.642 E.25988
G2 X126.059 Y92.105 I-7.423 J-.275 E.01611
G1 X119.935 Y85.982 E.2599
G1 X119.935 Y85.444 E.01612
G1 X126.229 Y91.738 E.2671
M204 S10000
G1 X121.429 Y100.03 F42000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5895.652
M204 S6000
G1 X123.057 Y100.03 E.05236
G1 X124.714 Y101.686 E.07533
G1 X124.852 Y101.204 E.01613
G1 X99.215 Y126.841 E1.16587
G3 X96.714 Y127.418 I-13.408 J-52.39 E.08254
G1 X66.247 Y96.95 E1.38555
G1 X67.698 Y96.95 E.04667
G1 X57.356 Y107.292 E.47028
G3 X56.703 Y105.801 I19.757 J-9.551 E.05237
M204 S10000
G1 X108.693 Y99.454 F42000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.42283
G1 F6317.285
M204 S6000
G1 X108.877 Y99.637 E.0078
G1 X109.414 Y99.637 E.01612
G1 X108.863 Y99.086 E.0234
G1 X108.863 Y98.549 E.01612
G1 X109.951 Y99.637 E.0462
G1 X110.488 Y99.637 E.01612
G1 X108.863 Y98.012 E.069
G1 X108.863 Y97.474 E.01612
G1 X111.195 Y99.807 E.09901
M204 S10000
G1 X109.046 Y100.03 F42000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5895.652
M204 S6000
G1 X110.674 Y100.03 E.05236
G1 X83.293 Y127.411 E1.24517
G3 X80.794 Y126.849 I8.233 J-42.526 E.08239
G1 X55.147 Y101.202 E1.16633
G2 X55.28 Y101.692 I9.401 J-2.307 E.01631
G1 X61.05 Y95.922 E.26236
G1 X61.05 Y96.95 E.03305
G1 X61.65 Y96.95 E.01931
; CHANGE_LAYER
; Z_HEIGHT: 2.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F5895.652
G1 X61.05 Y96.95 E-.22818
G1 X61.05 Y95.922 E-.39059
G1 X60.787 Y96.185 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 14/42
; update layer progress
M73 L14
M991 S0 P13 ;notify layer change
M106 S132.6
; OBJECT_ID: 15
M204 S10000
G17
G3 Z3 I-.059 J1.216 P1  F42000
G1 X110.398 Y98.602 Z3
G1 Z2.8
G1 E.8 F1800
; FEATURE: Inner wall
G1 F5895.652
M204 S6000
G1 X110.398 Y85.398 E.4246
G1 X119.602 Y85.398 E.29597
G1 X119.602 Y98.602 E.4246
G1 X110.458 Y98.602 E.29404
M204 S250
G1 X110.79 Y98.21 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6364.704
M204 S5000
G1 X110.79 Y85.79 E.36995
G1 X119.21 Y85.79 E.2508
G1 X119.21 Y98.21 E.36995
G1 X110.85 Y98.21 E.24902
; WIPE_START
M204 S6000
G1 X110.84 Y96.21 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G17
G3 Z3.2 I-.011 J-1.217 P1  F42000
G1 X68.602 Y96.602 Z3.2
G1 Z2.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F5895.652
M204 S6000
G1 X61.398 Y96.602 E.23166
G1 X61.398 Y87.398 E.29597
G1 X68.602 Y87.398 E.23166
G1 X68.602 Y96.542 E.29404
M204 S250
G1 X68.21 Y96.21 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6364.704
M204 S5000
G1 X61.79 Y96.21 E.19123
G1 X61.79 Y87.79 E.2508
G1 X68.21 Y87.79 E.19123
G1 X68.21 Y96.15 E.24902
; WIPE_START
M204 S6000
G1 X66.21 Y96.169 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X69.836 Y89.453 Z3.2 F42000
G1 X88.102 Y55.621 Z3.2
G1 Z2.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F5895.652
M204 S6000
G1 X88.102 Y51.602 E.12925
G1 X91.898 Y51.602 E.12206
G1 X91.898 Y55.644 E.12996
G3 X62.907 Y67.694 I-1.892 J36.348 E6.30998
G3 X88.062 Y55.643 I27.172 J24.44 E.92023
M204 S250
G1 X87.71 Y55.279 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6364.704
M204 S5000
G1 X87.71 Y51.21 E.12119
G1 X92.29 Y51.21 E.13642
G1 X92.29 Y55.28 E.12122
G3 X85.916 Y55.437 I-2.28 J36.718 E6.69507
G3 X87.65 Y55.283 I4.533 J41.025 E.05186
; WIPE_START
M204 S6000
G1 X87.68 Y53.283 E-.76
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




G1 X91.55 Y54.798 F42000
G1 Z2.8
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5895.652
M204 S6000
G1 X91.55 Y53.17 E.05236
G1 X90.33 Y51.95 E.05546
G1 X89.67 Y51.95 E.02123
G1 X88.45 Y53.17 E.05546
G1 X88.45 Y54.798 E.05236
; WIPE_START
G1 X88.45 Y53.17 E-.61876
G1 X88.713 Y52.907 E-.14124
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X81.85 Y56.246 Z3.2 F42000
G1 X78.75 Y57.754 Z3.2
G1 Z2.8
G1 E.8 F1800
G1 F5895.652
M204 S6000
G3 X80.307 Y57.279 I6.706 J19.174 E.05237
G1 X109.198 Y86.171 E1.31387
G1 X72.082 Y123.27 E1.68752
G2 X77.3 Y125.728 I16.213 J-27.655 E.18573
G1 X109.198 Y93.829 E1.4506
G1 X74.709 Y59.357 E1.56806
G1 X74.472 Y59.473 E.00849
G1 X57.474 Y76.47 E.77297
G2 X56.272 Y79.3 I36.198 J17.041 E.0989
G1 X64.022 Y87.05 E.35241
G1 X62.247 Y87.05 E.05709
G1 X93.201 Y56.095 E1.40769
G3 X94.638 Y56.258 I-1.345 J18.264 E.04651
G1 X123.078 Y84.698 E1.29335
G1 X124.707 Y84.698 E.05236
M204 S10000
G1 X120.564 Y84.921 F42000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.42435
G1 F6292.111
M204 S6000
G1 X119.935 Y85.549 E.02677
G1 X119.935 Y86.089 E.01625
G1 X120.933 Y85.091 E.04252
G1 X121.473 Y85.091 E.01625
G1 X119.935 Y86.628 E.06551
M73 P51 R16
G1 X119.935 Y87.167 E.01625
G1 X122.012 Y85.091 E.08849
G1 X122.552 Y85.091 E.01625
G1 X119.935 Y87.707 E.11148
G1 X119.935 Y88.246 E.01625
G1 X123.091 Y85.091 E.13446
G1 X123.63 Y85.091 E.01625
G1 X119.935 Y88.786 E.15745
G1 X119.935 Y89.325 E.01625
G1 X124.17 Y85.091 E.18043
G1 X124.709 Y85.091 E.01625
G1 X119.935 Y89.865 E.20342
G1 X119.935 Y90.404 E.01625
G1 X125.249 Y85.091 E.2264
G1 X125.394 Y85.091 E.00436
G1 X125.457 Y85.421 E.01015
G1 X119.935 Y90.943 E.2353
G1 X119.935 Y91.483 E.01625
G1 X125.539 Y85.879 E.23878
G1 X125.616 Y86.342 E.01413
G1 X119.935 Y92.022 E.24205
G1 X119.935 Y92.562 E.01625
G1 X125.684 Y86.813 E.24497
G1 X125.746 Y87.291 E.01452
G1 X119.935 Y93.101 E.24758
G1 X119.935 Y93.64 E.01625
G1 X125.807 Y87.769 E.25019
G1 X125.868 Y88.247 E.01452
G1 X119.935 Y94.18 E.25281
G1 X119.935 Y94.719 E.01625
G1 X125.909 Y88.746 E.25455
G1 X125.949 Y89.245 E.0151
G1 X119.935 Y95.259 E.25625
G1 X119.935 Y95.798 E.01625
G1 X125.989 Y89.744 E.25795
G3 X126.016 Y90.257 I-5.178 J.533 E.01546
M73 P52 R16
G1 X119.935 Y96.338 E.25912
G1 X119.935 Y96.877 E.01625
G1 X126.032 Y90.78 E.2598
G1 X126.048 Y91.303 E.01578
G1 X119.935 Y97.416 E.26048
G1 X119.935 Y97.956 E.01625
G1 X126.064 Y91.827 E.26114
G1 X126.053 Y92.377 E.01657
G1 X119.935 Y98.495 E.26069
G1 X119.935 Y98.909 E.01248
G1 X120.061 Y98.909 E.00378
G1 X126.043 Y92.927 E.2549
G1 X126.032 Y93.477 E.01657
G1 X120.6 Y98.909 E.23146
G1 X121.139 Y98.909 E.01625
G1 X125.998 Y94.051 E.20702
G1 X125.959 Y94.629 E.01747
G1 X121.679 Y98.909 E.18237
G1 X122.218 Y98.909 E.01625
G1 X125.92 Y95.208 E.15772
G3 X125.853 Y95.815 I-6.194 J-.378 E.01839
G1 X122.758 Y98.909 E.13187
G1 X123.297 Y98.909 E.01625
G1 X125.781 Y96.426 E.10583
G1 X125.709 Y97.037 E.01854
G1 X123.837 Y98.909 E.07979
G1 X124.376 Y98.909 E.01625
G1 X125.605 Y97.68 E.05237
G1 X125.497 Y98.328 E.0198
G1 X124.746 Y99.079 E.03199
M204 S10000
G1 X123.297 Y105.8 F42000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5895.652
M204 S6000
G3 X122.644 Y107.292 I-15.415 J-5.865 E.05238
G1 X114.653 Y99.302 E.36337
G1 X111.402 Y99.302 E.10455
G1 X83.288 Y127.416 E1.27852
G3 X80.785 Y126.841 I8.783 J-43.979 E.08258
G1 X55.153 Y101.209 E1.16565
G1 X55.288 Y101.685 E.0159
G1 X61.05 Y95.922 E.26204
G1 X61.05 Y96.95 E.03305
G1 X61.65 Y96.95 E.01931
; WIPE_START
G1 X61.05 Y96.95 E-.22818
G1 X61.05 Y95.922 E-.39059
G1 X60.787 Y96.185 E-.14124
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X60.392 Y88.563 Z3.2 F42000
G1 X59.571 Y72.688 Z3.2
G1 Z2.8
G1 E.8 F1800
G1 F5895.652
M204 S6000
G2 X58.73 Y74.082 I13.672 J9.201 E.05237
G1 X107.917 Y123.269 E2.23683
G2 X112.487 Y120.163 I-15.052 J-27.058 E.17792
G1 X61.833 Y69.509 E2.30352
G3 X65.531 Y65.531 I27.035 J21.425 E.17483
G1 X116.465 Y116.465 E2.31625
G2 X119.859 Y112.183 I-23.591 J-22.192 E.17591
G1 X69.816 Y62.14 E2.27578
G2 X68.488 Y63.081 I11.084 J17.045 E.05236
M204 S10000
G1 X101.244 Y57.759 F42000
G1 F5895.652
M204 S6000
G2 X99.686 Y57.286 I-5.709 J15.982 E.05237
G1 X68.95 Y88.022 E1.39775
G1 X68.95 Y87.05 E.03126
G1 X68.294 Y87.05 E.0211
M204 S10000
G1 X109.775 Y84.921 F42000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.42435
G1 F6292.111
M204 S6000
G1 X109.591 Y85.105 E.00786
G1 X109.591 Y85.645 E.01625
G1 X110.065 Y85.171 E.0202
G1 X110.065 Y85.71 E.01625
G1 X109.591 Y86.184 E.0202
G1 X109.591 Y86.724 E.01625
G1 X110.065 Y86.25 E.0202
G1 X110.065 Y86.789 E.01625
G1 X109.591 Y87.263 E.0202
G1 X109.591 Y87.803 E.01625
G1 X110.065 Y87.328 E.0202
G1 X110.065 Y87.868 E.01625
G1 X109.591 Y88.342 E.0202
G1 X109.591 Y88.881 E.01625
G1 X110.065 Y88.407 E.0202
G1 X110.065 Y88.947 E.01625
G1 X109.591 Y89.421 E.0202
G1 X109.591 Y89.96 E.01625
G1 X110.065 Y89.486 E.0202
G1 X110.065 Y90.026 E.01625
G1 X109.591 Y90.5 E.0202
G1 X109.591 Y91.039 E.01625
G1 X110.065 Y90.565 E.0202
G1 X110.065 Y91.104 E.01625
G1 X109.591 Y91.578 E.0202
G1 X109.591 Y92.118 E.01625
G1 X110.065 Y91.644 E.0202
G1 X110.065 Y92.183 E.01625
G1 X109.591 Y92.657 E.0202
G1 X109.591 Y93.197 E.01625
G1 X110.065 Y92.723 E.0202
G1 X110.065 Y93.262 E.01625
G1 X109.591 Y93.736 E.0202
G1 X109.591 Y94.276 E.01625
G1 X110.065 Y93.802 E.0202
G1 X110.065 Y94.341 E.01625
G1 X109.591 Y94.815 E.0202
G1 X109.591 Y95.354 E.01625
G1 X110.065 Y94.88 E.0202
G1 X110.065 Y95.42 E.01625
G1 X109.591 Y95.894 E.0202
G1 X109.591 Y96.433 E.01625
G1 X110.065 Y95.959 E.0202
G1 X110.065 Y96.499 E.01625
G1 X109.591 Y96.973 E.0202
G1 X109.591 Y97.512 E.01625
G1 X110.065 Y97.038 E.0202
G1 X110.065 Y97.577 E.01625
G1 X109.591 Y98.052 E.0202
G1 X109.591 Y98.591 E.01625
G1 X110.065 Y98.117 E.0202
G1 X110.065 Y98.656 E.01625
G1 X109.642 Y99.079 E.01801
M204 S10000
G1 X104.213 Y125.123 F42000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5895.652
M204 S6000
G3 X102.702 Y125.73 I-6.896 J-14.979 E.05237
G1 X68.95 Y91.978 E1.5349
G1 X68.95 Y95.698 E.11961
G1 X105.292 Y59.356 E1.65268
G1 X105.53 Y59.474 E.00854
G1 X122.534 Y76.479 E.77329
G3 X123.73 Y79.298 I-27.955 J13.516 E.09851
G1 X118.329 Y84.698 E.24559
G1 X115.402 Y84.698 E.09413
G1 X86.807 Y56.103 E1.3004
G2 X85.363 Y56.257 I1.013 J16.363 E.04669
G1 X54.259 Y87.361 E1.41449
G3 X54.583 Y85.287 I21.143 J2.243 E.06752
G1 X61.05 Y91.753 E.29406
G1 X61.05 Y88.247 E.11277
G1 X54.102 Y95.194 E.31594
G3 X53.955 Y92.335 I28.829 J-2.92 E.09211
G1 X89.658 Y128.037 E1.62362
G2 X90.333 Y128.047 I.431 J-6.824 E.02173
G1 X119.078 Y99.302 E1.30721
G1 X122.329 Y99.302 E.10455
G1 X124.714 Y101.686 E.10842
G1 X124.84 Y101.216 E.01565
G1 X99.207 Y126.849 E1.16569
G3 X96.707 Y127.411 I-10.623 J-41.441 E.08241
G1 X66.247 Y96.95 E1.38521
G1 X67.698 Y96.95 E.04667
G1 X57.359 Y107.289 E.47014
G2 X60.135 Y112.19 I32.051 J-14.912 E.1813
G1 X110.185 Y62.139 E2.27609
G3 X114.465 Y65.535 I-19.042 J28.394 E.17588
G1 X63.532 Y116.468 E2.31624
G2 X67.509 Y120.167 I25.257 J-23.179 E.17483
G1 X118.163 Y69.513 E2.30351
G3 X121.269 Y74.083 I-23.999 J19.653 E.17792
G1 X110.653 Y84.698 E.48275
G1 X112.282 Y84.698 E.05236
; CHANGE_LAYER
; Z_HEIGHT: 3
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F5895.652
G1 X110.653 Y84.698 E-.61876
G1 X110.916 Y84.436 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 15/42
; update layer progress
M73 L15
M991 S0 P14 ;notify layer change
M106 S147.9
; OBJECT_ID: 15
M204 S10000
G17
G3 Z3.2 I-1.216 J-.045 P1  F42000
G1 X110.398 Y98.602 Z3.2
G1 Z3
G1 E.8 F1800
; FEATURE: Inner wall
G1 F5895.652
M204 S6000
G1 X110.398 Y85.398 E.4246
G1 X119.602 Y85.398 E.29597
G1 X119.602 Y98.602 E.4246
G1 X110.458 Y98.602 E.29404
M204 S250
G1 X110.79 Y98.21 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6364.704
M204 S5000
G1 X110.79 Y85.79 E.36995
G1 X119.21 Y85.79 E.2508
G1 X119.21 Y98.21 E.36995
G1 X110.85 Y98.21 E.24902
; WIPE_START
M204 S6000
G1 X110.84 Y96.21 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X103.208 Y96.281 Z3.4 F42000
G1 X68.602 Y96.602 Z3.4
G1 Z3
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F5895.652
M204 S6000
G1 X61.398 Y96.602 E.23166
G1 X61.398 Y87.398 E.29597
G1 X68.602 Y87.398 E.23166
G1 X68.602 Y96.542 E.29404
M204 S250
G1 X68.21 Y96.21 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6364.704
M204 S5000
G1 X61.79 Y96.21 E.19123
G1 X61.79 Y87.79 E.2508
G1 X68.21 Y87.79 E.19123
G1 X68.21 Y96.15 E.24902
; WIPE_START
M204 S6000
G1 X66.21 Y96.169 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X69.836 Y89.453 Z3.4 F42000
G1 X88.102 Y55.623 Z3.4
G1 Z3
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F5895.652
M204 S6000
G1 X88.102 Y51.602 E.1293
G1 X91.898 Y51.602 E.12206
G1 X91.898 Y55.644 E.12996
G3 X61.706 Y69.104 I-1.892 J36.347 E6.25036
G3 X88.061 Y55.645 I28.366 J23.013 E.97977
M204 S250
G1 X87.71 Y55.279 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6364.704
M204 S5000
G1 X87.71 Y51.21 E.1212
G1 X92.29 Y51.21 E.13642
G1 X92.29 Y55.28 E.12122
G3 X85.279 Y55.514 I-2.281 J36.719 E6.67609
G3 X87.65 Y55.283 I5.445 J43.617 E.07097
; WIPE_START
M204 S6000
G1 X87.68 Y53.283 E-.76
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
M73 P53 R16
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




G1 X88.45 Y54.798 F42000
G1 Z3
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5895.652
M204 S6000
G1 X88.45 Y53.17 E.05236
G1 X89.67 Y51.95 E.05546
G1 X90.33 Y51.95 E.02123
G1 X91.55 Y53.17 E.05546
G1 X91.55 Y54.798 E.05236
M204 S10000
G1 X68.488 Y63.081 F42000
G1 F5895.652
M204 S6000
G3 X69.816 Y62.14 I12.443 J16.146 E.05236
G1 X119.859 Y112.183 E2.27577
G3 X116.463 Y116.463 I-26.62 J-17.632 E.17591
G1 X65.531 Y65.531 E2.31619
G2 X61.833 Y69.509 I23.362 J25.425 E.17483
G1 X112.487 Y120.163 E2.30354
G3 X107.917 Y123.269 I-19.711 J-24.082 E.17791
G1 X58.73 Y74.082 E2.23685
G3 X59.571 Y72.688 I14.494 J7.795 E.05237
M204 S10000
G1 X68.294 Y87.05 F42000
G1 F5895.652
M204 S6000
G1 X68.95 Y87.05 E.0211
G1 X68.95 Y88.022 E.03126
G1 X99.688 Y57.285 E1.39781
G3 X101.247 Y57.752 I-8.243 J30.336 E.05236
M204 S10000
G1 X110.05 Y88.65 F42000
G1 F5895.652
M204 S6000
G1 X110.05 Y87.022 E.05236
G1 X80.308 Y57.281 E1.35251
G2 X78.751 Y57.754 I4.926 J19.003 E.05237
; WIPE_START
G1 X80.308 Y57.281 E-.6187
G1 X80.571 Y57.543 E-.1413
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X85.631 Y63.258 Z3.4 F42000
G1 X123.297 Y105.8 Z3.4
G1 Z3
G1 E.8 F1800
G1 F5895.652
M204 S6000
G3 X122.642 Y107.29 I-15.617 J-5.968 E.05238
G1 X114.302 Y98.95 E.37927
G1 X111.754 Y98.95 E.08196
G1 X83.288 Y127.416 E1.29449
G3 X80.785 Y126.841 I8.747 J-43.833 E.08258
G1 X55.153 Y101.209 E1.16565
G1 X55.288 Y101.685 E.0159
G1 X61.05 Y95.922 E.26204
G1 X61.05 Y96.95 E.03305
G1 X61.65 Y96.95 E.01931
M204 S10000
G1 X104.214 Y125.125 F42000
G1 F5895.652
M204 S6000
G3 X102.703 Y125.731 I-6.97 J-15.179 E.05238
G1 X68.95 Y91.978 E1.53495
G1 X68.95 Y95.698 E.11961
G1 X105.292 Y59.356 E1.65268
G1 X105.529 Y59.474 E.00851
G1 X122.535 Y76.479 E.77333
G3 X123.729 Y79.299 I-27.881 J13.475 E.09851
G1 X117.978 Y85.05 E.26154
G1 X115.753 Y85.05 E.07154
G1 X86.805 Y56.101 E1.31646
G2 X85.362 Y56.259 I1.047 J16.287 E.04671
G1 X54.259 Y87.361 E1.4144
G3 X54.584 Y85.287 I21.109 J2.238 E.06751
G1 X61.05 Y91.753 E.29405
G1 X61.05 Y88.247 E.11277
G1 X54.102 Y95.194 E.31594
G3 X53.955 Y92.335 I28.785 J-2.918 E.0921
G1 X89.658 Y128.037 E1.62362
G2 X90.333 Y128.047 I.431 J-6.729 E.02173
G1 X119.429 Y98.95 E1.32319
G1 X119.95 Y98.95 E.01675
G1 X119.95 Y98.429 E.01675
G1 X126.037 Y92.342 E.27682
G3 X125.906 Y95.202 I-29.197 J.093 E.0921
G1 X119.95 Y89.247 E.27085
G1 X119.95 Y90.754 E.04846
G1 X125.411 Y85.293 E.24831
G3 X125.738 Y87.358 I-20.791 J4.353 E.06726
G1 X94.636 Y56.257 E1.41437
G2 X93.195 Y56.102 I-2.526 J16.71 E.04665
G1 X62.247 Y87.05 E1.40739
G1 X64.022 Y87.05 E.05709
G1 X56.272 Y79.3 E.35241
G3 X57.474 Y76.47 I37.205 J14.13 E.09891
G1 X74.472 Y59.473 E.77296
G1 X74.709 Y59.357 E.00849
G1 X110.05 Y94.698 E1.60716
G1 X110.05 Y92.978 E.05529
G1 X77.3 Y125.728 E1.48931
G3 X72.082 Y123.27 I10.994 J-30.109 E.18573
G1 X110.05 Y85.302 E1.72661
G1 X110.05 Y85.05 E.00812
G1 X110.302 Y85.05 E.00812
G1 X121.269 Y74.082 E.49875
G2 X118.163 Y69.513 I-27.166 J15.129 E.17791
G1 X67.509 Y120.167 E2.30351
G3 X63.531 Y116.469 I21.297 J-26.897 E.17483
G1 X114.464 Y65.536 E2.31621
G2 X110.183 Y62.141 I-22.21 J23.607 E.1759
G1 X60.134 Y112.19 E2.27602
G3 X57.359 Y107.289 I29.287 J-19.819 E.1813
G1 X67.698 Y96.95 E.47014
G1 X66.247 Y96.95 E.04667
G1 X96.707 Y127.411 E1.38521
G2 X99.205 Y126.85 I-8.797 J-45.09 E.08235
G1 X124.841 Y101.214 E1.16582
G1 X124.715 Y101.687 E.01574
G1 X119.95 Y96.922 E.21668
G1 X119.95 Y95.294 E.05236
; CHANGE_LAYER
; Z_HEIGHT: 3.2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F5895.652
G1 X119.95 Y96.922 E-.61876
G1 X120.213 Y97.185 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 16/42
; update layer progress
M73 L16
M991 S0 P15 ;notify layer change
M106 S104.55
; OBJECT_ID: 15
M204 S10000
G17
G3 Z3.4 I-.174 J-1.204 P1  F42000
G1 X110.398 Y98.602 Z3.4
G1 Z3.2
G1 E.8 F1800
; FEATURE: Inner wall
G1 F5895.652
M204 S6000
G1 X110.398 Y85.398 E.4246
G1 X119.602 Y85.398 E.29597
G1 X119.602 Y98.602 E.4246
G1 X110.458 Y98.602 E.29404
M204 S250
G1 X110.79 Y98.21 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6364.704
M204 S5000
G1 X110.79 Y85.79 E.36995
G1 X119.21 Y85.79 E.2508
G1 X119.21 Y98.21 E.36995
G1 X110.85 Y98.21 E.24902
; WIPE_START
M204 S6000
G1 X110.84 Y96.21 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X103.208 Y96.281 Z3.6 F42000
G1 X68.602 Y96.602 Z3.6
G1 Z3.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F5895.652
M204 S6000
G1 X61.398 Y96.602 E.23166
G1 X61.398 Y87.398 E.29597
G1 X68.602 Y87.398 E.23166
G1 X68.602 Y96.542 E.29404
M204 S250
G1 X68.21 Y96.21 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6364.704
M204 S5000
G1 X61.79 Y96.21 E.19123
G1 X61.79 Y87.79 E.2508
G1 X68.21 Y87.79 E.19123
G1 X68.21 Y96.15 E.24902
; WIPE_START
M204 S6000
M73 P54 R16
G1 X66.21 Y96.169 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X69.837 Y89.453 Z3.6 F42000
G1 X88.102 Y55.627 Z3.6
G1 Z3.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F5895.652
M204 S6000
G1 X88.102 Y51.602 E.12943
G1 X91.898 Y51.602 E.12206
G1 X91.898 Y55.644 E.12996
G3 X61.976 Y68.774 I-1.892 J36.348 E6.26407
G3 X88.057 Y55.644 I28.071 J23.291 E.96603
M204 S250
G1 X87.71 Y55.279 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6364.704
M204 S5000
G1 X87.71 Y51.21 E.12119
G1 X92.29 Y51.21 E.13642
G1 X92.29 Y55.28 E.12122
G3 X85.279 Y55.514 I-2.281 J36.719 E6.67607
G3 X87.65 Y55.283 I5.339 J42.466 E.07097
; WIPE_START
M204 S6000
G1 X87.68 Y53.283 E-.76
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




G1 X91.173 Y54.421 F42000
G1 Z3.2
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5895.652
M204 S6000
G1 X91.173 Y52.793 E.05236
G1 X90.707 Y52.327 E.02116
G1 X89.293 Y52.327 E.04549
G1 X88.827 Y52.793 E.02116
G1 X88.827 Y54.421 E.05236
; WIPE_START
G1 X88.827 Y52.793 E-.61876
G1 X89.09 Y52.53 E-.14124
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X82.402 Y56.208 Z3.6 F42000
G1 X79.054 Y58.049 Z3.6
G1 Z3.2
G1 E.8 F1800
G1 F5895.652
M204 S6000
G3 X80.616 Y57.588 I6.684 J19.791 E.05237
G1 X109.673 Y86.645 E1.32138
G1 X109.673 Y85.679 E.03104
G1 X72.359 Y122.993 E1.69686
G2 X73.791 Y123.768 I8.786 J-14.517 E.05237
M204 S10000
G1 X67.313 Y119.997 F42000
; Slow Down Start
; FEATURE: Floating vertical shell
; LINE_WIDTH: 0.383739
G1 F3000;_EXTRUDE_SET_SPEED
M204 S6000
G3 X86.156 Y56.171 I22.696 J-27.994 E2.28319
G1 X88.319 Y55.987 E.05844
G1 X88.441 Y55.952 E.0034
G1 X88.465 Y55.828 E.0034
G1 X88.465 Y52.124 E.09973
G1 X88.492 Y51.992 E.00363
G1 X88.624 Y51.965 E.00363
G1 X91.376 Y51.965 E.07409
G1 X91.508 Y51.992 E.00363
G1 X91.535 Y52.124 E.00363
G1 X91.535 Y55.832 E.09982
G1 X91.559 Y55.955 E.00337
G1 X91.682 Y55.989 E.00344
G3 X102.836 Y58.328 I-2.024 J37.411 E.30801
G3 X73.208 Y123.881 I-12.838 J33.669 E3.1645
G1 X71.6 Y122.983 E.04959
G3 X67.361 Y120.034 I20.948 J-34.627 E.13912
; Slow Down End
M204 S10000
G1 X94.782 Y127.346 F42000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5895.652
M204 S6000
G2 X96.391 Y127.095 I-2.728 J-22.764 E.05237
G1 X66.624 Y97.327 E1.35369
G1 X67.321 Y97.327 E.02241
G1 X57.645 Y107.003 E.44002
G2 X60.407 Y111.917 I34.123 J-15.954 E.18143
G1 X109.916 Y62.408 E2.25144
G3 X114.203 Y65.797 I-19.507 J29.084 E.17591
M73 P54 R15
G1 X63.798 Y116.202 E2.29221
G1 X64.725 Y117.165 E.04297
G2 X67.778 Y119.898 I28.481 J-28.751 E.13183
G1 X117.894 Y69.782 E2.27908
G3 X120.993 Y74.359 I-25.963 J20.914 E.17795
G1 X110.679 Y84.672 E.46903
G1 X112.308 Y84.673 E.05236
M204 S10000
G1 X119.938 Y85.062 F42000
; Slow Down Start
; FEATURE: Floating vertical shell
; LINE_WIDTH: 0.399329
G1 F3000;_EXTRUDE_SET_SPEED
M204 S6000
G1 X119.965 Y85.194 E.00379
G1 X119.965 Y98.806 E.38321
G1 X119.938 Y98.938 E.00379
G1 X119.806 Y98.965 E.00379
G1 X110.194 Y98.965 E.27059
G1 X110.062 Y98.938 E.00379
G1 X110.035 Y98.806 E.00379
G1 X110.035 Y85.194 E.38321
G1 X110.062 Y85.062 E.00379
G1 X110.194 Y85.035 E.00379
G1 X119.806 Y85.035 E.27059
G1 X119.879 Y85.05 E.0021
; Slow Down End
; WIPE_START
G1 X119.806 Y85.035 E-.02839
G1 X117.88 Y85.035 E-.73161
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X117.637 Y92.664 Z3.6 F42000
G1 X117.424 Y99.327 Z3.6
G1 Z3.2
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5895.652
M204 S6000
G1 X119.052 Y99.327 E.05236
G1 X90.723 Y127.657 E1.28832
G1 X90.291 Y127.671 E.0139
G3 X89.274 Y127.653 I-.33 J-10.306 E.03273
G1 X54.344 Y92.724 E1.58847
G2 X54.453 Y94.843 I21.412 J-.04 E.06828
G1 X60.672 Y88.624 E.28284
G1 X60.672 Y91.376 E.08851
G1 X54.911 Y85.615 E.26201
G1 X54.69 Y86.93 E.0429
G1 X84.928 Y56.692 E1.37511
G3 X87.154 Y56.45 I4.01 J26.48 E.07202
G1 X115.376 Y84.673 E1.28345
G1 X118.355 Y84.672 E.0958
G1 X123.44 Y79.587 E.23125
G2 X121.681 Y75.625 I-30.916 J11.357 E.13951
G1 X106.361 Y60.305 E.69669
G2 X105.008 Y59.64 I-10.222 J19.074 E.04849
G1 X69.327 Y95.321 E1.62262
G1 X69.327 Y92.355 E.09535
G1 X102.41 Y125.438 E1.50448
G1 X101.92 Y125.622 E.01684
G3 X99.745 Y126.311 I-17.517 J-51.511 E.07337
G1 X124.312 Y101.744 E1.11719
G1 X124.411 Y101.383 E.01205
G1 X120.327 Y97.3 E.18569
G1 X120.327 Y98.052 E.0242
G1 X125.664 Y92.716 E.24268
M73 P55 R15
G3 X125.549 Y94.845 I-27.671 J-.43 E.06858
G1 X120.327 Y89.624 E.23744
G1 X120.327 Y90.376 E.0242
G1 X125.094 Y85.61 E.21677
G3 X125.306 Y86.926 I-39.376 J6.997 E.04287
G1 X95.076 Y56.697 E1.3747
G2 X92.852 Y56.444 I-4.437 J29.148 E.072
G1 X62.624 Y86.672 E1.37467
G1 X63.645 Y86.672 E.03283
G1 X56.565 Y79.593 E.32196
G3 X58.309 Y75.636 I33.047 J12.201 E.13914
G1 X73.646 Y60.298 E.69748
G3 X74.991 Y59.639 I11.424 J21.606 E.04818
G1 X109.673 Y94.321 E1.57718
G1 X109.673 Y93.355 E.03104
G1 X77.593 Y125.435 E1.45887
G1 X78.023 Y125.599 E.01481
G2 X80.25 Y126.306 I18.332 J-53.905 E.07514
G1 X55.7 Y101.755 E1.11646
G1 X55.593 Y101.379 E.01258
G1 X60.672 Y96.3 E.23099
G1 X60.672 Y97.327 E.03305
G1 X61.273 Y97.327 E.01931
; WIPE_START
G1 X60.672 Y97.327 E-.22818
G1 X60.672 Y96.3 E-.39059
G1 X60.41 Y96.562 E-.14124
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X65.508 Y90.883 Z3.6 F42000
G1 X68.937 Y87.062 Z3.6
G1 Z3.2
G1 E.8 F1800
; Slow Down Start
; FEATURE: Floating vertical shell
; LINE_WIDTH: 0.399282
G1 F3000;_EXTRUDE_SET_SPEED
M204 S6000
G1 X68.965 Y87.194 E.00379
G1 X68.965 Y96.806 E.27056
G1 X68.937 Y96.938 E.00379
G1 X68.806 Y96.965 E.00379
G1 X61.194 Y96.965 E.21425
G1 X61.062 Y96.938 E.00379
G1 X61.035 Y96.806 E.00379
G1 X61.035 Y87.194 E.27056
G1 X61.062 Y87.062 E.00379
G1 X61.194 Y87.035 E.00379
G1 X68.806 Y87.035 E.21425
G1 X68.879 Y87.05 E.0021
; Slow Down End
M204 S10000
G1 X59.845 Y72.961 F42000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5895.652
M204 S6000
G2 X59.001 Y74.353 I18.351 J12.073 E.05236
G1 X107.645 Y122.997 E2.21211
G2 X112.224 Y119.9 I-17.559 J-30.899 E.17794
G1 X62.102 Y69.778 E2.27934
G1 X62.262 Y69.57 E.00845
G3 X65.798 Y65.798 I30.409 J24.959 E.16636
G1 X116.198 Y116.198 E2.29198
G2 X119.59 Y111.914 I-30.039 J-27.281 E.17584
G1 X70.087 Y62.411 E2.25121
G2 X68.758 Y63.351 I11.125 J17.155 E.05236
M204 S10000
G1 X100.941 Y58.058 F42000
G1 F5895.652
M204 S6000
G2 X99.382 Y57.59 I-6.134 J17.625 E.05236
G1 X69.327 Y87.645 E1.36675
G1 X69.327 Y86.672 E.03126
G1 X68.671 Y86.672 E.0211
M204 S10000
G1 X121.636 Y108.464 F42000
G1 F5895.652
M204 S6000
G2 X122.357 Y107.005 I-16.37 J-8.993 E.05237
G1 X114.679 Y99.327 E.34913
G1 X111.376 Y99.327 E.10621
G1 X83.616 Y127.088 E1.26244
G2 X85.223 Y127.346 I3.375 J-15.874 E.05238
; CHANGE_LAYER
; Z_HEIGHT: 3.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F5895.652
G1 X83.616 Y127.088 E-.61867
G1 X83.879 Y126.825 E-.14133
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 17/42
; update layer progress
M73 L17
M991 S0 P16 ;notify layer change
M106 S102
; OBJECT_ID: 15
M204 S10000
G17
G3 Z3.6 I.887 J.833 P1  F42000
G1 X110.398 Y98.602 Z3.6
G1 Z3.4
G1 E.8 F1800
; FEATURE: Inner wall
G1 F5895.652
M204 S6000
G1 X110.398 Y85.398 E.4246
G1 X119.602 Y85.398 E.29597
G1 X119.602 Y98.602 E.4246
G1 X110.458 Y98.602 E.29404
M204 S250
G1 X110.79 Y98.21 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6364.704
M204 S5000
G1 X110.79 Y85.79 E.36995
G1 X119.21 Y85.79 E.2508
G1 X119.21 Y98.21 E.36995
G1 X110.85 Y98.21 E.24902
; WIPE_START
M204 S6000
G1 X110.84 Y96.21 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X103.208 Y96.281 Z3.8 F42000
G1 X68.602 Y96.602 Z3.8
G1 Z3.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F5895.652
M204 S6000
G1 X61.398 Y96.602 E.23166
G1 X61.398 Y87.398 E.29597
G1 X68.602 Y87.398 E.23166
G1 X68.602 Y96.542 E.29404
M204 S250
G1 X68.21 Y96.21 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6364.704
M204 S5000
G1 X61.79 Y96.21 E.19123
G1 X61.79 Y87.79 E.2508
G1 X68.21 Y87.79 E.19123
G1 X68.21 Y96.15 E.24902
; WIPE_START
M204 S6000
G1 X66.21 Y96.169 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X69.836 Y89.452 Z3.8 F42000
G1 X88.088 Y55.642 Z3.8
G1 Z3.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F5895.652
M204 S6000
G1 X88.102 Y55.641 E.00046
G1 X88.102 Y51.602 E.12989
G1 X91.898 Y51.602 E.12206
G1 X91.898 Y55.641 E.12988
G3 X112.658 Y120.485 I-1.924 J36.361 E2.82906
G3 X86.783 Y55.745 I-22.658 J-28.485 E4.35984
G1 X88.028 Y55.647 E.04014
M204 S250
G1 X87.71 Y55.279 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6364.704
M204 S5000
G1 X87.71 Y51.21 E.12119
G1 X92.29 Y51.21 E.13642
G1 X92.29 Y55.279 E.12119
G3 X82.433 Y55.997 I-2.28 J36.718 E6.58996
G3 X87.65 Y55.283 I7.758 J37.273 E.15697
; WIPE_START
M204 S6000
G1 X87.68 Y53.283 E-.76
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




G1 X88.269 Y52.694 F42000
G1 Z3.4
G1 E.8 F1800
; FEATURE: Bridge
; LINE_WIDTH: 0.40034
; LAYER_HEIGHT: 0.4
M106 S229.5
G1 F3000
M204 S6000
G1 X125.985 Y90.41 E2.65185
G2 X125.952 Y89.74 I-6.851 J.008 E.03339
G1 X92.252 Y56.04 E2.36946
G1 X92.943 Y56.094 E.03447
G1 X125.896 Y89.047 E2.3169
G1 X125.839 Y88.353 E.03457
G1 X93.646 Y56.16 E2.26355
G3 X94.364 Y56.242 I-.744 J9.726 E.03597
G1 X125.754 Y87.631 E2.20701
G1 X125.659 Y86.9 E.03668
G1 X95.105 Y56.346 E2.14825
G1 X95.846 Y56.45 E.0372
G1 X125.547 Y86.151 E2.08829
G2 X125.412 Y85.379 I-14.856 J2.203 E.03897
G1 X96.627 Y56.593 E2.0239
G1 X96.646 Y56.597 E.00096
G3 X97.418 Y56.747 I-1.339 J8.925 E.03911
G1 X125.254 Y84.583 E1.95716
G1 X125.061 Y83.754 E.04231
G1 X98.246 Y56.938 E1.88544
G3 X99.082 Y57.138 I-1.868 J9.686 E.04276
G1 X124.862 Y82.918 E1.81262
G1 X124.61 Y82.029 E.04593
G1 X99.963 Y57.382 E1.73295
G3 X100.882 Y57.665 I-2.777 J10.673 E.04783
G1 X124.343 Y81.125 E1.64954
G1 X124.021 Y80.166 E.05031
G1 X101.826 Y57.971 E1.56057
G3 X102.84 Y58.348 I-3.422 J10.746 E.05384
G1 X123.664 Y79.173 E1.46418
G2 X123.243 Y78.115 I-25.286 J9.452 E.05662
G1 X103.887 Y58.759 E1.36093
G3 X105.02 Y59.254 I-13.67 J32.778 E.06146
G1 X122.731 Y76.965 E1.24527
G2 X122.135 Y75.733 I-12.997 J5.522 E.06811
G1 X106.261 Y59.859 E1.11611
G3 X107.608 Y60.569 I-15.205 J30.472 E.07572
G1 X121.411 Y74.372 E.9705
G2 X120.495 Y72.819 I-21.72 J11.766 E.08965
G1 X109.205 Y61.529 E.79378
G3 X111.145 Y62.832 I-16.326 J26.403 E.11618
M73 P56 R15
G1 X119.137 Y70.824 E.56192
G1 X118.809 Y70.365 E.02805
G2 X115.359 Y66.409 I-28.707 J21.555 E.26116
G1 X112.764 Y63.815 E.18244
M106 S102
; WIPE_START
G1 X114.179 Y65.229 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X107.59 Y61.376 Z3.8 F42000
G1 X91.166 Y51.769 Z3.8
G1 Z3.4
G1 E.8 F1800
M106 S229.5
G1 F3000
M204 S6000
G1 X91.528 Y52.132 E.02549
G1 X91.528 Y52.769 E.03166
G1 X90.731 Y51.972 E.05604
G1 X90.094 Y51.972 E.03166
G1 X91.528 Y53.406 E.10081
G1 X91.528 Y54.042 E.03166
G1 X89.458 Y51.972 E.14559
G1 X88.821 Y51.972 E.03166
G1 X91.528 Y54.679 E.19037
G1 X91.528 Y55.316 E.03166
G1 X88.269 Y52.057 E.22915
M106 S102
; WIPE_START
G1 X89.683 Y53.471 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X85.726 Y59.998 Z3.8 F42000
G1 X68.769 Y87.965 Z3.8
G1 Z3.4
G1 E.8 F1800
M106 S229.5
G1 F3000
M204 S6000
G1 X105.378 Y124.575 E2.57401
G1 X104.94 Y124.773 E.02392
G1 X68.972 Y88.805 E2.52896
G1 X68.972 Y89.442 E.03166
G1 X104.502 Y124.972 E2.49815
G3 X104.063 Y125.17 I-2.886 J-5.806 E.02394
G1 X68.972 Y90.078 E2.4673
G1 X68.972 Y90.715 E.03166
G1 X103.611 Y125.355 E2.43552
G3 X103.158 Y125.539 I-10.344 J-24.88 E.02431
G1 X68.972 Y91.352 E2.40366
G1 X68.972 Y91.989 E.03166
G1 X102.694 Y125.712 E2.37107
G1 X102.231 Y125.885 E.0246
G1 X68.972 Y92.626 E2.33848
G1 X68.972 Y93.263 E.03166
G1 X101.759 Y126.05 E2.30531
G1 X101.281 Y126.209 E.02504
G1 X68.972 Y93.9 E2.2717
G1 X68.972 Y94.537 E.03166
G1 X100.803 Y126.368 E2.23809
G3 X100.312 Y126.513 I-1.91 J-5.561 E.0255
G1 X68.972 Y95.173 E2.20352
G1 X68.972 Y95.81 E.03166
G1 X99.816 Y126.654 E2.16867
G1 X99.32 Y126.796 E.02563
G1 X68.972 Y96.447 E2.13381
G1 X68.972 Y96.972 E.02607
G1 X68.859 Y96.972 E.00559
G1 X98.816 Y126.928 E2.10626
G1 X98.299 Y127.049 E.02636
G1 X68.222 Y96.972 E2.11473
G1 X67.586 Y96.972 E.03166
G1 X97.783 Y127.169 E2.12321
G3 X97.264 Y127.287 I-1.844 J-6.91 E.02646
G1 X66.949 Y96.972 E2.13151
G1 X66.312 Y96.972 E.03166
G1 X96.731 Y127.391 E2.1388
G3 X96.192 Y127.489 I-2.128 J-10.205 E.02725
G1 X65.675 Y96.972 E2.14567
G1 X65.038 Y96.972 E.03166
G1 X95.644 Y127.578 E2.15195
G3 X95.094 Y127.665 I-1.439 J-7.36 E.02771
G1 X64.401 Y96.972 E2.15804
G1 X63.764 Y96.972 E.03166
G1 X94.528 Y127.736 E2.16302
G1 X93.962 Y127.806 E.02836
G1 X63.127 Y96.972 E2.16801
G1 X62.49 Y96.972 E.03166
G1 X93.381 Y127.862 E2.1719
G1 X92.792 Y127.91 E.02938
G1 X61.651 Y96.769 E2.1895
M106 S102
M204 S10000
G1 X61.873 Y114.824 F42000
M106 S229.5
G1 F3000
M204 S6000
G1 X64.661 Y117.612 E.19602
G2 X68.843 Y121.157 I25.408 J-25.734 E.2728
G1 X60.863 Y113.177 E.56103
G3 X59.53 Y111.207 I19.616 J-14.711 E.11832
G1 X70.791 Y122.468 E.79179
G2 X72.362 Y123.402 I10.176 J-15.332 E.09085
G1 X58.59 Y109.63 E.9683
G3 X57.869 Y108.272 I13.305 J-7.934 E.07646
G1 X73.733 Y124.137 E1.11545
M73 P57 R15
G1 X74.265 Y124.4 E.02949
G2 X74.973 Y124.739 I3.851 J-7.136 E.03906
G1 X57.269 Y107.035 E1.24478
G1 X56.921 Y106.26 E.04223
G3 X56.758 Y105.887 I3.767 J-1.867 E.02024
G1 X76.105 Y125.234 E1.36028
G2 X77.158 Y125.651 I4.818 J-10.645 E.05634
G1 X56.347 Y104.84 E1.46322
G3 X55.981 Y103.837 I10.167 J-4.282 E.05313
G1 X78.171 Y126.026 E1.56017
G1 X79.114 Y126.333 E.04931
G1 X55.657 Y102.876 E1.64927
G3 X55.392 Y101.974 I8.954 J-3.123 E.04677
G1 X80.034 Y126.616 E1.73264
G1 X80.907 Y126.852 E.04495
G1 X55.141 Y101.086 E1.81165
M73 P57 R14
G3 X54.939 Y100.247 I8.343 J-2.454 E.04293
G1 X81.758 Y127.067 E1.88573
G1 X82.574 Y127.245 E.04149
G1 X54.748 Y99.42 E1.95641
G3 X54.597 Y98.632 I8.045 J-1.951 E.03991
G1 X83.374 Y127.408 E2.0233
G1 X84.139 Y127.536 E.03855
G1 X54.458 Y97.856 E2.08686
G3 X54.342 Y97.103 I7.712 J-1.572 E.03788
G1 X84.904 Y127.664 E2.14878
G2 X85.628 Y127.752 I1.235 J-7.188 E.03629
G1 X54.247 Y96.371 E2.20638
G3 X54.16 Y95.647 I7.255 J-1.244 E.03629
G1 X86.349 Y127.835 E2.26319
G2 X87.051 Y127.901 I1.025 J-7.207 E.03508
G1 X54.105 Y94.955 E2.31644
G1 X54.05 Y94.263 E.03451
G1 X87.734 Y127.947 E2.36832
G1 X88.416 Y127.993 E.03402
G1 X54.013 Y93.59 E2.41889
G1 X53.994 Y92.933 E.03265
G1 X89.066 Y128.005 E2.46594
G1 X89.714 Y128.017 E.03223
G1 X53.975 Y92.277 E2.51288
G3 X53.983 Y91.648 I6.479 J-.229 E.03127
G1 X90.359 Y128.025 E2.55764
G1 X90.976 Y128.005 E.03068
G1 X53.995 Y91.023 E2.60018
G3 X54.008 Y90.4 I6.441 J-.17 E.031
M73 P58 R14
G1 X91.593 Y127.985 E2.64258
G2 X92.203 Y127.958 I.027 J-6.285 E.03036
G1 X54.049 Y89.804 E2.68263
G1 X54.089 Y89.207 E.02973
G1 X61.028 Y96.146 E.48792
G1 X61.028 Y95.509 E.03166
G1 X54.134 Y88.615 E.48476
G1 X54.201 Y88.045 E.02853
G1 X61.028 Y94.873 E.48005
G1 X61.028 Y94.236 E.03166
G1 X54.268 Y87.475 E.47535
G1 X54.335 Y86.905 E.02853
G1 X61.028 Y93.599 E.47064
G1 X61.028 Y92.962 E.03166
G1 X54.425 Y86.359 E.46427
G1 X54.517 Y85.814 E.02749
G1 X61.028 Y92.325 E.45783
G1 X61.028 Y91.688 E.03166
G1 X54.608 Y85.268 E.45138
G3 X54.719 Y84.742 I5.476 J.873 E.02676
G1 X61.028 Y91.051 E.44362
G1 X61.028 Y90.414 E.03166
G1 X54.833 Y84.219 E.4356
G1 X54.947 Y83.696 E.0266
G1 X61.028 Y89.778 E.42757
G1 X61.028 Y89.141 E.03166
G1 X55.073 Y83.185 E.41875
G1 X55.208 Y82.683 E.02583
G1 X61.028 Y88.504 E.40923
G1 X61.028 Y87.867 E.03166
G1 X55.343 Y82.182 E.39972
G3 X55.482 Y81.683 I6.889 J1.644 E.02573
G1 X61.028 Y87.23 E.38999
G1 X61.028 Y87.028 E.01003
G1 X61.463 Y87.028 E.02163
G1 X55.632 Y81.197 E.41
G3 X55.787 Y80.715 I9.425 J2.762 E.02517
G1 X62.1 Y87.028 E.44389
G1 X62.737 Y87.028 E.03166
G1 X55.948 Y80.239 E.47736
G3 X56.117 Y79.771 I6.403 J2.045 E.02474
G1 X63.374 Y87.028 E.51027
G1 X64.011 Y87.028 E.03166
G1 X56.292 Y79.309 E.54273
G1 X56.467 Y78.848 E.02455
G1 X64.648 Y87.028 E.57519
G1 X65.285 Y87.028 E.03166
G1 X56.643 Y78.387 E.60758
G1 X56.837 Y77.943 E.02405
G1 X65.922 Y87.028 E.63876
G1 X66.558 Y87.028 E.03166
G1 X57.03 Y77.5 E.66994
G1 X57.224 Y77.057 E.02405
G1 X67.195 Y87.028 E.70112
G1 X67.832 Y87.028 E.03166
G1 X57.424 Y76.62 E.7318
G1 X57.635 Y76.194 E.02363
G1 X68.469 Y87.028 E.76175
G1 X68.972 Y87.028 E.02499
M73 P59 R14
G1 X68.972 Y87.531 E.02499
G1 X105.811 Y124.37 E2.59019
G1 X106.234 Y124.156 E.02356
G1 X57.846 Y75.768 E3.40217
G1 X58.057 Y75.342 E.02363
G1 X106.656 Y123.942 E3.41705
G2 X107.073 Y123.722 I-2.318 J-4.894 E.02344
G1 X58.277 Y74.926 E3.43084
G1 X58.501 Y74.513 E.02336
G1 X107.48 Y123.492 E3.44376
G1 X107.888 Y123.263 E.02325
G1 X58.732 Y74.107 E3.45616
G1 X58.965 Y73.703 E.02319
G1 X108.295 Y123.033 E3.46846
G2 X108.694 Y122.795 I-3.005 J-5.489 E.0231
G1 X59.208 Y73.309 E3.47942
G1 X59.453 Y72.917 E.02298
G1 X109.089 Y122.553 E3.48995
G2 X109.477 Y122.305 I-3.867 J-6.465 E.02292
G1 X59.698 Y72.525 E3.50001
G3 X59.944 Y72.135 I4.141 J2.34 E.02297
G1 X109.862 Y122.053 E3.50974
G1 X110.247 Y121.8 E.02287
G1 X60.206 Y71.759 E3.51842
G1 X60.467 Y71.383 E.02275
G1 X110.619 Y121.536 E3.52622
G1 X110.99 Y121.27 E.02269
G1 X60.728 Y71.008 E3.53393
G3 X60.993 Y70.636 I3.98 J2.551 E.02272
G1 X111.361 Y121.004 E3.54141
G2 X111.73 Y120.736 I-2.884 J-4.366 E.02268
G1 X61.27 Y70.276 E3.54789
G1 X61.547 Y69.916 E.02258
G1 X112.087 Y120.456 E3.5535
G1 X112.444 Y120.176 E.02255
G1 X61.824 Y69.556 E3.55912
G3 X62.107 Y69.203 I3.7 J2.681 E.02253
G1 X112.8 Y119.896 E3.56424
G1 X113.143 Y119.602 E.02245
G1 X62.4 Y68.859 E3.56775
G1 X62.693 Y68.515 E.02246
G1 X113.486 Y119.308 E3.57125
G1 X113.829 Y119.013 E.02245
G1 X62.986 Y68.171 E3.57475
G3 X63.284 Y67.832 I3.559 J2.832 E.02244
G1 X114.169 Y118.717 E3.57774
G1 X114.5 Y118.411 E.02241
G1 X63.593 Y67.504 E3.57929
G1 X63.902 Y67.176 E.0224
G1 X114.83 Y118.104 E3.58078
G1 X115.151 Y117.789 E.02239
G1 X64.211 Y66.848 E3.58165
G3 X64.527 Y66.528 I3.455 J3.094 E.0224
G1 X115.473 Y117.473 E3.58199
G2 X115.79 Y117.153 I-3.701 J-3.99 E.0224
G1 X64.852 Y66.215 E3.5815
G1 X65.176 Y65.903 E.02239
G1 X116.098 Y116.825 E3.58035
G1 X116.406 Y116.496 E.0224
G1 X65.5 Y65.59 E3.57921
G3 X65.833 Y65.286 I3.492 J3.484 E.02242
G1 X116.714 Y116.167 E3.57748
G2 X117.015 Y115.831 I-3.349 J-3.301 E.02243
G1 X66.172 Y64.988 E3.5748
G1 X66.511 Y64.69 E.02244
G1 X117.307 Y115.487 E3.57156
G1 X117.6 Y115.143 E.02246
G1 X66.852 Y64.394 E3.56814
G1 X67.205 Y64.11 E.02252
G1 X117.893 Y114.798 E3.56392
G2 X118.177 Y114.445 I-3.904 J-3.427 E.02253
G1 X67.557 Y63.826 E3.55907
G1 X67.91 Y63.542 E.02252
G1 X118.455 Y114.087 E3.55386
G1 X118.734 Y113.729 E.02256
G1 X68.272 Y63.267 E3.54799
G1 X68.638 Y62.996 E.02264
G1 X119.006 Y113.364 E3.54137
G1 X119.272 Y112.993 E.02269
G1 X69.004 Y62.726 E3.53433
M73 P60 R14
G3 X69.378 Y62.463 I3.497 J4.576 E.02273
G1 X119.538 Y112.622 E3.52675
G2 X119.798 Y112.245 I-5.015 J-3.736 E.02277
G1 X69.758 Y62.205 E3.51837
G1 X70.137 Y61.947 E.02279
G1 X120.052 Y111.862 E3.50957
G1 X120.306 Y111.48 E.02284
G1 X70.522 Y61.696 E3.50035
M73 P60 R13
G1 X70.915 Y61.452 E.02299
G1 X120.552 Y111.089 E3.49003
G1 X120.796 Y110.696 E.023
G1 X71.308 Y61.208 E3.47954
G3 X71.702 Y60.965 I3.16 J4.702 E.02303
G1 X121.031 Y110.294 E3.4683
G1 X121.262 Y109.888 E.02321
G1 X72.109 Y60.735 E3.45595
G1 X72.516 Y60.505 E.02324
G1 X110.028 Y98.018 E2.63751
G1 X110.028 Y97.381 E.03166
G1 X72.924 Y60.276 E2.60884
G1 X73.341 Y60.057 E.02345
G1 X110.028 Y96.744 E2.57949
G1 X110.028 Y96.107 E.03166
G1 X73.763 Y59.842 E2.54982
G1 X74.191 Y59.633 E.02368
G1 X110.028 Y95.47 E2.51972
G1 X110.028 Y94.833 E.03166
G1 X74.62 Y59.424 E2.48961
M73 P61 R13
G3 X75.054 Y59.222 I2.759 J5.365 E.02384
G1 X110.028 Y94.196 E2.45904
G1 X110.028 Y93.559 E.03166
G1 X75.497 Y59.028 E2.42793
G1 X75.939 Y58.834 E.02403
G1 X110.028 Y92.922 E2.39681
G1 X110.028 Y92.286 E.03166
G1 X76.389 Y58.646 E2.3652
G1 X76.847 Y58.467 E.02444
G1 X110.028 Y91.649 E2.333
G1 X110.028 Y91.012 E.03166
G1 X77.305 Y58.288 E2.3008
G3 X77.768 Y58.115 I2.347 J5.556 E.0246
G1 X110.028 Y90.375 E2.26823
G1 X110.028 Y89.738 E.03166
G1 X78.242 Y57.952 E2.23491
G1 X78.716 Y57.789 E.02491
G1 X110.028 Y89.101 E2.2016
G1 X110.028 Y88.464 E.03166
G1 X79.198 Y57.634 E2.16771
G1 X79.688 Y57.487 E.02543
G1 X110.028 Y87.827 E2.13327
G1 X110.028 Y87.191 E.03166
G1 X80.177 Y57.34 E2.09883
G3 X80.679 Y57.205 I1.885 J5.997 E.02584
G1 X110.028 Y86.554 E2.06356
G1 X110.028 Y85.917 E.03166
G1 X81.186 Y57.075 E2.0279
G1 X81.693 Y56.945 E.02603
G1 X110.028 Y85.28 E1.99224
M73 P62 R13
G1 X110.028 Y85.028 E.01251
G1 X110.414 Y85.028 E.01915
G1 X82.214 Y56.829 E1.98272
G1 X82.739 Y56.717 E.0267
G1 X111.05 Y85.028 E1.99056
G1 X111.687 Y85.028 E.03166
G1 X83.267 Y56.608 E1.99826
G1 X83.811 Y56.515 E.02743
G1 X112.324 Y85.028 E2.00481
G1 X112.961 Y85.028 E.03166
G1 X84.354 Y56.422 E2.01135
G1 X84.393 Y56.415 E.00195
G3 X84.908 Y56.338 I1.182 J6.18 E.02589
G1 X113.598 Y85.028 E2.0172
G1 X114.235 Y85.028 E.03166
G1 X85.472 Y56.266 E2.02232
G1 X86.036 Y56.193 E.02828
G1 X114.872 Y85.028 E2.02743
G1 X115.509 Y85.028 E.03166
G1 X86.618 Y56.138 E2.03128
G1 X87.205 Y56.088 E.02929
G1 X116.145 Y85.028 E2.03478
G1 X116.782 Y85.028 E.03166
G1 X87.793 Y56.039 E2.03828
G1 X88.38 Y55.989 E.02929
G1 X117.419 Y85.028 E2.04179
G1 X118.056 Y85.028 E.03166
G1 X88.472 Y55.444 E2.08009
G1 X88.472 Y54.807 E.03166
G1 X118.693 Y85.028 E2.12487
G1 X119.33 Y85.028 E.03166
G1 X88.472 Y54.17 E2.16965
M73 P63 R13
G1 X88.472 Y53.533 E.03166
G1 X126.007 Y91.068 E2.6391
G3 X126.027 Y91.726 I-8.918 J.607 E.03271
G1 X119.972 Y85.67 E.42575
M73 P63 R12
G1 X119.972 Y86.307 E.03166
G1 X126.024 Y92.359 E.42553
G3 X126.011 Y92.983 I-10.242 J.093 E.03101
G1 X119.972 Y86.944 E.42459
G1 X119.972 Y87.581 E.03166
G1 X125.989 Y93.598 E.42306
G3 X125.955 Y94.201 I-7.321 J-.109 E.03003
G1 X119.972 Y88.218 E.42068
G1 X119.972 Y88.855 E.03166
G1 X125.909 Y94.792 E.41749
G1 X125.864 Y95.384 E.02949
G1 X119.972 Y89.491 E.4143
G1 X119.972 Y90.128 E.03166
G1 X125.803 Y95.96 E.41
G1 X125.732 Y96.525 E.02834
G1 X119.972 Y90.765 E.40498
G1 X119.972 Y91.402 E.03166
G1 X125.66 Y97.091 E.39997
G3 X125.58 Y97.648 I-7.392 J-.777 E.02798
G1 X119.972 Y92.039 E.39435
G1 X119.972 Y92.676 E.03166
G1 X125.49 Y98.194 E.38801
G3 X125.391 Y98.732 I-10.405 J-1.65 E.02717
G1 X119.972 Y93.313 E.38102
G1 X119.972 Y93.95 E.03166
G1 X125.287 Y99.265 E.37374
G1 X125.168 Y99.783 E.02642
G1 X119.972 Y94.586 E.36536
G1 X119.972 Y95.223 E.03166
G1 X125.049 Y100.301 E.35699
G1 X124.93 Y100.819 E.02642
G1 X119.972 Y95.86 E.34862
G1 X119.972 Y96.497 E.03166
G1 X124.796 Y101.322 E.33922
G1 X124.659 Y101.822 E.02577
G1 X119.972 Y97.134 E.32959
G1 X119.972 Y97.771 E.03166
G1 X124.517 Y102.317 E.31961
G1 X124.368 Y102.804 E.02534
G1 X119.972 Y98.408 E.30909
G1 X119.972 Y98.972 E.02804
G1 X119.899 Y98.972 E.00363
G1 X124.21 Y103.283 E.30313
G1 X124.046 Y103.755 E.02487
G1 X119.262 Y98.972 E.33634
G1 X118.625 Y98.972 E.03166
M73 P64 R12
G1 X123.881 Y104.228 E.36956
G3 X123.715 Y104.699 I-4.999 J-1.498 E.02483
G1 X117.988 Y98.972 E.40266
G1 X117.351 Y98.972 E.03166
G1 X123.532 Y105.153 E.43458
G1 X123.349 Y105.607 E.02433
G1 X116.714 Y98.972 E.4665
G1 X116.078 Y98.972 E.03166
G1 X123.166 Y106.06 E.49842
G3 X122.974 Y106.506 I-5.191 J-1.973 E.0241
G1 X115.441 Y98.972 E.52971
G1 X114.804 Y98.972 E.03166
G1 X122.775 Y106.943 E.56049
G1 X122.576 Y107.381 E.02391
G1 X114.167 Y98.972 E.59128
G1 X113.53 Y98.972 E.03166
G1 X122.368 Y107.809 E.62139
G1 X122.153 Y108.232 E.02355
G1 X112.893 Y98.972 E.65108
G1 X112.256 Y98.972 E.03166
G1 X121.939 Y108.654 E.68077
G1 X121.724 Y109.076 E.02355
G1 X111.619 Y98.972 E.71046
G1 X110.982 Y98.972 E.03166
G1 X121.642 Y109.631 E.74945
M106 S102
; CHANGE_LAYER
; Z_HEIGHT: 3.6
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F3000
G1 X120.227 Y108.217 E-.76
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 18/42
; update layer progress
M73 L18
M991 S0 P17 ;notify layer change
; OBJECT_ID: 15
M204 S10000
G17
G3 Z3.8 I.851 J-.87 P1  F42000
G1 X110.398 Y98.602 Z3.8
G1 Z3.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F5895.652
M204 S6000
G1 X110.398 Y85.398 E.4246
G1 X119.602 Y85.398 E.29597
G1 X119.602 Y98.602 E.4246
G1 X110.458 Y98.602 E.29404
M204 S250
G1 X110.79 Y98.21 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6364.704
M204 S5000
G1 X110.79 Y85.79 E.36995
G1 X119.21 Y85.79 E.2508
G1 X119.21 Y98.21 E.36995
G1 X110.85 Y98.21 E.24902
; WIPE_START
M204 S6000
G1 X110.84 Y96.21 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X103.208 Y96.281 Z4 F42000
G1 X68.602 Y96.602 Z4
G1 Z3.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F5895.652
M204 S6000
G1 X61.398 Y96.602 E.23166
G1 X61.398 Y87.398 E.29597
G1 X68.602 Y87.398 E.23166
G1 X68.602 Y96.542 E.29404
M204 S250
G1 X68.21 Y96.21 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6364.704
M204 S5000
G1 X61.79 Y96.21 E.19123
G1 X61.79 Y87.79 E.2508
G1 X68.21 Y87.79 E.19123
G1 X68.21 Y96.15 E.24902
; WIPE_START
M204 S6000
G1 X66.21 Y96.169 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X69.836 Y89.452 Z4 F42000
G1 X88.088 Y55.642 Z4
G1 Z3.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F5895.652
M204 S6000
G1 X88.102 Y55.641 E.00047
G1 X88.102 Y51.602 E.12988
G1 X91.898 Y51.602 E.12206
G1 X91.898 Y55.641 E.12988
G3 X113.272 Y119.986 I-1.924 J36.362 E2.80364
G3 X86.749 Y55.748 I-23.27 J-27.987 E4.38399
G1 X88.028 Y55.647 E.04124
M204 S250
G1 X87.71 Y55.279 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6364.704
M204 S5000
G1 X87.71 Y51.21 E.12119
G1 X92.29 Y51.21 E.13642
G1 X92.29 Y55.279 E.12119
G3 X82.276 Y56.03 I-2.28 J36.719 E6.58531
G3 X87.65 Y55.283 I7.919 J37.252 E.16175
; WIPE_START
M204 S6000
G1 X87.68 Y53.283 E-.76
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




G1 X88.266 Y52.346 F42000
G1 Z3.6
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.42055
G1 F6355.427
M204 S6000
G1 X88.676 Y51.935 E.01733
G1 X89.21 Y51.935 E.01593
G1 X88.435 Y52.71 E.0327
G1 X88.435 Y53.244 E.01593
G1 X89.744 Y51.935 E.05523
G1 X90.278 Y51.935 E.01593
G1 X88.435 Y53.778 E.07776
G1 X88.435 Y54.313 E.01593
G1 X90.812 Y51.935 E.10029
G1 X91.347 Y51.935 E.01593
G1 X88.435 Y54.847 E.12282
G1 X88.435 Y55.381 E.01593
G1 X91.565 Y52.251 E.13202
G1 X91.565 Y52.785 E.01593
G1 X53.974 Y90.376 E1.58583
G2 X53.96 Y90.924 I5.657 J.415 E.01635
G1 X91.565 Y53.319 E1.5864
G1 X91.565 Y53.853 E.01593
G1 X53.95 Y91.468 E1.58683
G1 X53.939 Y92.013 E.01624
G1 X91.565 Y54.387 E1.58726
G1 X91.565 Y54.921 E.01593
G1 X53.946 Y92.54 E1.58699
G1 X53.961 Y93.059 E.01548
G1 X91.565 Y55.455 E1.58634
G1 X91.565 Y55.949 E.01473
G1 X91.602 Y55.952 E.00112
G1 X53.812 Y93.742 E1.59423
M204 S10000
G1 X53.83 Y89.986 F42000
G1 F6355.427
M204 S6000
G1 X87.816 Y56 E1.43373
G1 X87.231 Y56.051 E.0175
G1 X54.05 Y89.231 E1.39975
G3 X54.091 Y88.656 I7.886 J.272 E.0172
G1 X86.646 Y56.101 E1.37336
G1 X86.062 Y56.152 E.0175
G1 X54.153 Y88.06 E1.34608
G3 X54.226 Y87.454 I11.779 J1.099 E.01822
G1 X85.449 Y56.231 E1.31718
G1 X84.834 Y56.311 E.01849
G1 X54.308 Y86.838 E1.2878
G1 X54.416 Y86.196 E.01942
G1 X84.201 Y56.41 E1.25654
G1 X83.556 Y56.521 E.01952
G1 X54.523 Y85.554 E1.22479
G3 X54.648 Y84.896 I6.865 J.956 E.02
G1 X82.896 Y56.647 E1.19168
G1 X82.216 Y56.793 E.02074
G1 X54.797 Y84.212 E1.15671
G1 X54.946 Y83.529 E.02086
M73 P65 R12
G1 X81.528 Y56.948 E1.12137
G1 X80.808 Y57.133 E.02218
G1 X55.138 Y82.803 E1.08292
G1 X55.335 Y82.072 E.02259
G1 X80.076 Y57.332 E1.04371
G1 X79.312 Y57.561 E.02379
G1 X55.557 Y81.316 E1.00212
G3 X55.812 Y80.527 I15.401 J4.538 E.02473
G1 X78.521 Y57.818 E.958
G1 X77.704 Y58.102 E.0258
G1 X56.104 Y79.701 E.91119
G1 X56.431 Y78.84 E.02747
G1 X76.842 Y58.429 E.86108
G2 X75.948 Y58.789 I4.147 J11.574 E.02879
G1 X56.799 Y77.938 E.80778
G1 X57.212 Y76.991 E.03082
G1 X74.994 Y59.209 E.75015
G2 X73.974 Y59.695 I12.491 J27.517 E.03373
G1 X57.712 Y75.957 E.68604
G3 X58.268 Y74.866 I15.167 J7.054 E.03654
G1 X72.873 Y60.261 E.61613
G1 X71.638 Y60.963 E.04237
G1 X58.957 Y73.644 E.53498
G1 X59.845 Y72.222 E.05002
G1 X70.221 Y61.845 E.43774
G2 X68.421 Y63.111 I15.068 J23.337 E.06567
G1 X61.113 Y70.42 E.30831
G3 X64.33 Y66.668 I31.813 J24.029 E.14752
G1 X66.941 Y64.058 E.11012
M204 S10000
G1 X87.654 Y94.588 F42000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5895.652
M204 S6000
G3 X86.743 Y93.257 I2.429 J-2.639 E.05233
G1 X91.257 Y88.743 E.20525
G2 X88.743 Y88.743 I-1.257 J3.279 E.08266
G1 X93.257 Y93.257 E.20525
G3 X92.346 Y94.589 I-3.803 J-1.623 E.05222
; WIPE_START
G1 X92.808 Y94.079 E-.26151
G1 X93.257 Y93.257 E-.35586
G1 X92.991 Y92.991 E-.14263
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X99.996 Y89.96 Z4 F42000
G1 X110.918 Y85.234 Z4
G1 Z3.6
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.42055
G1 F6355.427
M204 S6000
G1 X121.572 Y74.581 E.44944
G3 X121.763 Y74.924 I-3.433 J2.138 E.01172
G1 X111.622 Y85.065 E.42782
G1 X112.156 Y85.065 E.01593
G1 X121.944 Y75.277 E.4129
G1 X122.124 Y75.631 E.01184
G1 X112.69 Y85.065 E.39799
G1 X113.224 Y85.065 E.01593
G1 X122.305 Y75.984 E.38307
G1 X122.485 Y76.338 E.01184
G1 X113.758 Y85.065 E.36815
G1 X114.292 Y85.065 E.01593
G1 X122.656 Y76.701 E.35283
G1 X122.825 Y77.066 E.01199
G1 X114.826 Y85.065 E.33745
G1 X115.36 Y85.065 E.01593
G1 X122.99 Y77.435 E.32188
G1 X123.152 Y77.807 E.01211
G1 X115.894 Y85.065 E.30616
G1 X116.428 Y85.065 E.01593
G1 X123.311 Y78.183 E.29033
G1 X123.46 Y78.567 E.0123
G1 X116.962 Y85.065 E.27413
G1 X117.496 Y85.065 E.01593
G1 X123.61 Y78.951 E.25792
G1 X123.76 Y79.335 E.0123
G1 X118.031 Y85.065 E.24171
G1 X118.565 Y85.065 E.01593
G1 X123.909 Y79.72 E.22545
G1 X124.043 Y80.12 E.01258
G1 X119.099 Y85.065 E.20859
G1 X119.633 Y85.065 E.01593
G1 X124.178 Y80.52 E.19174
G1 X124.312 Y80.919 E.01258
G1 X119.935 Y85.296 E.18464
G1 X119.935 Y85.83 E.01593
G1 X124.446 Y81.319 E.19031
G3 X124.565 Y81.735 I-4.259 J1.435 E.0129
G1 X119.935 Y86.364 E.1953
G1 X119.935 Y86.898 E.01593
G1 X124.683 Y82.151 E.20027
G1 X124.801 Y82.567 E.0129
G1 X119.935 Y87.432 E.20525
G1 X119.935 Y87.967 E.01593
G1 X124.918 Y82.983 E.21022
G3 X125.02 Y83.415 I-4.414 J1.269 E.01325
G1 X119.935 Y88.501 E.21452
G1 X119.935 Y89.035 E.01593
G1 X125.121 Y83.849 E.21876
G1 X125.221 Y84.283 E.01328
G1 X119.935 Y89.569 E.223
G1 X119.935 Y90.103 E.01593
G1 X125.321 Y84.717 E.22722
G1 X125.408 Y85.164 E.0136
G1 X119.935 Y90.637 E.23087
G1 X119.935 Y91.171 E.01593
G1 X125.494 Y85.612 E.23451
G3 X125.569 Y86.071 I-7.404 J1.441 E.01388
G1 X119.935 Y91.705 E.23767
G1 X119.935 Y92.239 E.01593
G1 X125.643 Y86.531 E.2408
G3 X125.713 Y86.995 I-5.594 J1.076 E.01401
G1 X119.935 Y92.773 E.24374
G1 X119.935 Y93.307 E.01593
G1 X125.77 Y87.472 E.24614
G1 X125.827 Y87.949 E.01433
G1 X119.935 Y93.841 E.24854
G1 X119.935 Y94.375 E.01593
G1 X125.884 Y88.427 E.25095
G3 X125.928 Y88.917 I-5.61 J.749 E.01469
G1 X119.935 Y94.909 E.2528
G1 X119.935 Y95.443 E.01593
G1 X125.965 Y89.413 E.25438
G1 X126.003 Y89.91 E.01485
G1 X119.935 Y95.977 E.25596
G1 X119.935 Y96.511 E.01593
G1 X126.022 Y90.424 E.25679
G1 X126.039 Y90.942 E.01545
G1 X119.935 Y97.045 E.25749
G1 X119.935 Y97.579 E.01593
G1 X126.055 Y91.459 E.25819
G3 X126.062 Y91.986 I-7.113 J.355 E.01573
G1 X119.766 Y98.283 E.26563
M204 S10000
G1 X113.061 Y119.941 F42000
G1 F6355.427
M204 S6000
G2 X116.266 Y116.714 I-126.447 J-128.77 E.13569
G2 X118.887 Y113.581 I-30.604 J-28.271 E.12191
G1 X111.599 Y120.869 E.30748
G3 X109.784 Y122.15 I-22.925 J-30.559 E.06627
G1 X120.158 Y111.776 E.43765
G1 X121.042 Y110.358 E.04984
G1 X108.36 Y123.04 E.53503
G1 X107.133 Y123.733 E.04202
G1 X121.721 Y109.145 E.6154
G2 X122.287 Y108.045 I-11.074 J-6.395 E.03693
G1 X106.039 Y124.293 E.68544
G3 X105.021 Y124.777 I-5.506 J-10.271 E.03363
G1 X122.792 Y107.006 E.74968
G2 X123.211 Y106.053 I-18.271 J-8.601 E.03106
G1 X104.048 Y125.216 E.80843
G3 X103.148 Y125.582 I-7.513 J-17.197 E.02897
G1 X123.57 Y105.16 E.86151
G1 X123.894 Y104.302 E.02737
G1 X102.291 Y125.904 E.91132
G1 X101.486 Y126.175 E.02535
G1 X124.179 Y103.483 E.95732
G1 X124.434 Y102.693 E.02475
G1 X100.681 Y126.447 E1.00206
G3 X99.935 Y126.659 I-2.52 J-7.449 E.02315
G1 X124.666 Y101.927 E1.04332
G1 X124.87 Y101.19 E.02282
G1 X99.189 Y126.87 E1.08336
G3 X98.481 Y127.044 I-2.165 J-7.286 E.02175
G1 X125.045 Y100.48 E1.12063
G1 X125.205 Y99.787 E.02123
G1 X97.785 Y127.206 E1.15671
G3 X97.104 Y127.353 I-1.877 J-7.026 E.02081
G1 X125.357 Y99.1 E1.1919
G1 X125.484 Y98.439 E.02006
G1 X96.451 Y127.473 E1.22479
G1 X95.797 Y127.592 E.01981
G1 X125.593 Y97.796 E1.25695
G2 X125.688 Y97.168 I-8.281 J-1.57 E.01897
G1 X95.165 Y127.69 E1.28762
G3 X94.546 Y127.775 I-1.958 J-11.937 E.01865
G1 X125.765 Y96.556 E1.317
G1 X125.842 Y95.945 E.01837
G1 X93.94 Y127.847 E1.34581
G3 X93.352 Y127.901 I-1.018 J-7.907 E.01761
G1 X125.903 Y95.35 E1.3732
G1 X125.948 Y94.771 E.01731
G1 X92.771 Y127.948 E1.3996
G1 X92.19 Y127.995 E.0174
G1 X125.992 Y94.193 E1.42599
G2 X126.024 Y93.627 I-6.827 J-.67 E.01692
G1 X91.631 Y128.02 E1.45092
G1 X91.079 Y128.038 E.01648
G1 X126.044 Y93.073 E1.47504
G2 X126.059 Y92.523 I-9.028 J-.531 E.01641
G1 X90.527 Y128.056 E1.49898
G3 X89.987 Y128.062 I-.353 J-7.283 E.01612
G1 X119.113 Y98.935 E1.22875
G1 X118.579 Y98.935 E.01593
G1 X89.455 Y128.06 E1.22865
G3 X88.935 Y128.046 I.009 J-10.106 E.01552
G1 X118.045 Y98.935 E1.22807
G1 X117.511 Y98.935 E.01593
M73 P65 R11
G1 X88.417 Y128.029 E1.22737
G1 X87.917 Y127.996 E.01496
G1 X116.977 Y98.935 E1.22595
G1 X116.443 Y98.935 E.01593
G1 X87.416 Y127.962 E1.22452
G1 X86.916 Y127.928 E.01496
G1 X115.909 Y98.935 E1.2231
G1 X115.375 Y98.935 E.01593
G1 X86.429 Y127.882 E1.22113
G1 X85.95 Y127.826 E.01437
G1 X114.841 Y98.935 E1.21879
G1 X114.307 Y98.935 E.01593
G1 X85.472 Y127.77 E1.21644
G1 X84.993 Y127.715 E.01437
G1 X113.773 Y98.935 E1.2141
M73 P66 R11
G1 X113.239 Y98.935 E.01593
G1 X84.53 Y127.644 E1.21113
G1 X84.067 Y127.573 E.01397
G1 X112.705 Y98.935 E1.20813
G1 X112.171 Y98.935 E.01593
G1 X83.614 Y127.492 E1.20469
G1 X83.162 Y127.41 E.01371
G1 X111.637 Y98.935 E1.20125
G1 X111.103 Y98.935 E.01593
G1 X82.723 Y127.315 E1.19723
G1 X82.285 Y127.219 E.01338
G1 X110.569 Y98.935 E1.19319
G1 X110.065 Y98.935 E.01503
G1 X110.065 Y98.905 E.0009
G1 X81.847 Y127.123 E1.19041
G3 X81.41 Y127.026 I.783 J-4.543 E.01335
G1 X110.065 Y98.371 E1.20884
G1 X110.065 Y97.837 E.01593
G1 X80.989 Y126.912 E1.22657
G1 X80.569 Y126.799 E.01299
G1 X110.065 Y97.303 E1.24431
G1 X110.065 Y96.769 E.01593
G1 X80.149 Y126.685 E1.26205
G3 X79.729 Y126.571 I1.326 J-5.709 E.01298
G1 X110.065 Y96.235 E1.27976
G1 X110.065 Y95.701 E.01593
G1 X79.321 Y126.444 E1.29695
G1 X78.914 Y126.318 E.01273
G1 X110.065 Y95.167 E1.31415
G1 X110.065 Y94.633 E.01593
G1 X78.514 Y126.184 E1.33101
G1 X78.115 Y126.048 E.01256
G1 X110.065 Y94.099 E1.34784
G1 X110.065 Y93.565 E.01593
G1 X77.724 Y125.905 E1.36433
G1 X77.337 Y125.758 E.01235
G1 X110.065 Y93.031 E1.38064
G1 X110.065 Y92.496 E.01593
G1 X76.951 Y125.611 E1.39696
G1 X76.564 Y125.463 E.01235
G1 X110.065 Y91.962 E1.41328
G1 X110.065 Y91.428 E.01593
G1 X76.184 Y125.309 E1.42929
G1 X75.813 Y125.146 E.0121
G1 X110.065 Y90.894 E1.44496
G1 X110.065 Y90.36 E.01593
G1 X75.441 Y124.984 E1.46064
G1 X75.07 Y124.821 E.0121
G1 X110.065 Y89.826 E1.47631
G1 X110.065 Y89.292 E.01593
G1 X74.7 Y124.657 E1.4919
G1 X74.343 Y124.48 E.01189
G1 X110.065 Y88.758 E1.50696
G1 X110.065 Y88.224 E.01593
G1 X73.986 Y124.303 E1.52202
G1 X73.629 Y124.126 E.01189
G1 X110.065 Y87.69 E1.53708
G1 X110.065 Y87.156 E.01593
G1 X73.272 Y123.949 E1.55213
G3 X72.924 Y123.763 I2.361 J-4.848 E.01178
G1 X110.065 Y86.622 E1.56683
G1 X110.065 Y86.088 E.01593
G1 X72.578 Y123.575 E1.58143
G3 X72.235 Y123.384 I3.527 J-6.715 E.01171
G1 X110.065 Y85.554 E1.59589
G1 X110.065 Y85.065 E.01459
G1 X110.554 Y85.065 E.01459
G1 X121.377 Y74.241 E.45661
G1 X121.183 Y73.902 E.01167
G1 X71.896 Y123.188 E2.07921
G3 X71.558 Y122.992 I2.486 J-4.675 E.01166
G1 X120.988 Y73.562 E2.08526
G2 X120.79 Y73.226 I-3.566 J1.879 E.01164
G1 X71.23 Y122.786 E2.09075
G1 X70.902 Y122.581 E.01156
G1 X120.582 Y72.9 E2.09581
G1 X120.374 Y72.575 E.01153
G1 X70.574 Y122.375 E2.10087
G1 X70.245 Y122.169 E.01156
G1 X120.166 Y72.249 E2.10594
G1 X119.957 Y71.923 E.01153
G1 X69.925 Y121.955 E2.11066
G1 X69.61 Y121.736 E.01144
G1 X119.741 Y71.605 E2.11481
G1 X119.523 Y71.29 E.01145
G1 X69.296 Y121.517 E2.11888
G1 X68.981 Y121.297 E.01144
G1 X119.301 Y70.977 E2.12282
G1 X119.076 Y70.668 E.0114
G1 X68.666 Y121.078 E2.12658
G1 X68.365 Y120.845 E.01136
G1 X118.85 Y70.36 E2.12979
G2 X118.615 Y70.061 I-4.18 J3.045 E.01135
G1 X68.063 Y120.613 E2.1326
G1 X67.762 Y120.38 E.01136
G1 X118.38 Y69.762 E2.13538
G1 X118.144 Y69.464 E.01134
G1 X67.46 Y120.148 E2.13816
G3 X67.163 Y119.911 I3.082 J-4.163 E.01134
G1 X91.489 Y95.585 E1.0262
G3 X90.727 Y95.813 I-1.5 J-3.629 E.02376
G1 X66.871 Y119.668 E1.00637
M73 P67 R11
G3 X66.58 Y119.425 I4.576 J-5.783 E.01131
G1 X90.124 Y95.882 E.99321
G3 X89.609 Y95.862 I-.151 J-2.775 E.01538
G1 X66.295 Y119.176 E.98352
G1 X66.011 Y118.927 E.01129
G1 X89.149 Y95.789 E.97612
G1 X89.069 Y95.773 E.00242
G3 X88.732 Y95.672 I.883 J-3.552 E.01051
G1 X65.732 Y118.672 E.97029
G1 X65.457 Y118.413 E.01127
G1 X88.35 Y95.518 E.96579
G3 X88.002 Y95.333 I13.945 J-26.565 E.01174
G1 X65.182 Y118.153 E.9627
G1 X64.907 Y117.894 E.01127
G1 X87.681 Y95.118 E.96078
G3 X87.389 Y94.878 I1.587 J-2.224 E.01129
G1 X64.63 Y117.632 E.96003
G1 X64.371 Y117.363 E.01116
G1 X87.122 Y94.611 E.9598
G3 X86.881 Y94.318 I2.669 J-2.439 E.01132
G1 X64.109 Y117.091 E.96068
G1 X63.847 Y116.818 E.01127
G1 X86.665 Y93.994 E.96273
G3 X86.482 Y93.65 I3.336 J-1.995 E.01165
G1 X63.585 Y116.546 E.96592
G3 X63.327 Y116.27 I2.728 J-2.799 E.01128
G1 X86.329 Y93.268 E.97034
G3 X86.212 Y92.851 I2.143 J-.826 E.01294
G1 X63.078 Y115.985 E.9759
G1 X62.829 Y115.7 E.01129
G1 X86.138 Y92.391 E.98329
G3 X86.119 Y91.876 I2.698 J-.357 E.0154
G1 X62.58 Y115.414 E.99299
G1 X62.332 Y115.129 E.01129
G1 X86.186 Y91.275 E1.00634
G3 X86.414 Y90.512 I3.914 J.756 E.02377
G1 X62.09 Y114.837 E1.02615
G1 X61.851 Y114.542 E.01133
G1 X112.541 Y63.852 E2.13842
G1 X112.835 Y64.092 E.01132
G1 X88.512 Y88.414 E1.02606
G3 X89.274 Y88.187 I1.499 J3.63 E.02375
G1 X113.128 Y64.333 E1.00631
G3 X113.419 Y64.576 I-3.13 J4.045 E.01131
G1 X89.877 Y88.118 E.99316
G3 X90.391 Y88.138 I.154 J2.723 E.01538
G1 X113.703 Y64.826 E.98342
G1 X113.986 Y65.077 E.01129
G1 X90.852 Y88.211 E.97595
G1 X90.932 Y88.227 E.00244
G3 X91.268 Y88.329 I-.852 J3.441 E.01049
G1 X114.27 Y65.328 E.97033
G3 X114.547 Y65.584 I-2.799 J3.308 E.01128
G1 X91.65 Y88.482 E.96595
G3 X91.998 Y88.667 I-13.23 J25.207 E.01175
G1 X114.819 Y65.846 E.96273
G1 X115.091 Y66.108 E.01127
G1 X92.319 Y88.882 E.96069
G3 X92.611 Y89.122 I-18.98 J23.39 E.0113
G1 X115.363 Y66.371 E.95979
G1 X115.634 Y66.633 E.01127
G1 X92.882 Y89.394 E.96
G3 X93.119 Y89.682 I-31.854 J26.384 E.01113
G1 X115.894 Y66.907 E.9608
G1 X116.153 Y67.182 E.01127
G1 X93.336 Y90.007 E.96273
G3 X93.519 Y90.351 I-35.74 J19.212 E.01163
G1 X116.412 Y67.457 E.9658
G1 X116.671 Y67.732 E.01127
G1 X93.672 Y90.732 E.97027
G3 X93.789 Y91.149 I-2.145 J.827 E.01294
G1 X116.926 Y68.011 E.9761
G1 X117.174 Y68.298 E.0113
G1 X93.862 Y91.609 E.98342
G3 X93.881 Y92.125 I-2.699 J.357 E.0154
G1 X117.421 Y68.585 E.99305
G1 X117.668 Y68.871 E.0113
G1 X93.814 Y92.726 E1.00634
G3 X93.585 Y93.489 I-3.911 J-.756 E.02378
G1 X118.029 Y69.044 E1.03121
M204 S10000
G1 X105.784 Y59.394 F42000
G1 F6355.427
M204 S6000
M73 P68 R11
G1 X68.935 Y96.243 E1.55451
G1 X68.935 Y95.709 E.01593
G1 X105.301 Y59.343 E1.53413
G2 X104.934 Y59.176 I-2.47 J4.939 E.01203
G1 X68.935 Y95.174 E1.51865
G1 X68.935 Y94.64 E.01593
G1 X104.566 Y59.009 E1.50314
G2 X104.193 Y58.848 I-3.298 J7.128 E.01212
G1 X68.935 Y94.106 E1.4874
G1 X68.935 Y93.572 E.01593
G1 X103.818 Y58.69 E1.47155
G2 X103.438 Y58.536 I-2.265 J5.037 E.01223
G1 X68.935 Y93.038 E1.45553
G1 X68.935 Y92.504 E.01593
G1 X103.05 Y58.389 E1.43918
G1 X102.663 Y58.242 E.01236
G1 X68.935 Y91.97 E1.42284
G1 X68.935 Y91.436 E.01593
G1 X102.276 Y58.096 E1.4065
G2 X101.886 Y57.952 I-1.841 J4.382 E.0124
G1 X68.935 Y90.902 E1.39005
G1 X68.935 Y90.368 E.01593
G1 X101.484 Y57.819 E1.3731
G1 X101.082 Y57.687 E.01262
G1 X68.935 Y89.834 E1.35616
G1 X68.935 Y89.3 E.01593
G1 X100.681 Y57.555 E1.33921
G2 X100.266 Y57.435 I-1.581 J4.684 E.01287
G1 X68.935 Y88.766 E1.32174
G1 X68.935 Y88.232 E.01593
G1 X99.85 Y57.317 E1.30417
G1 X99.433 Y57.2 E.01291
G1 X68.935 Y87.698 E1.28659
G1 X68.935 Y87.164 E.01593
G1 X99.017 Y57.082 E1.26902
G2 X98.587 Y56.978 I-1.409 J4.868 E.0132
G1 X68.5 Y87.065 E1.26924
G1 X67.966 Y87.065 E.01593
G1 X98.155 Y56.876 E1.27353
G1 X97.722 Y56.775 E.01325
G1 X67.432 Y87.065 E1.27783
G1 X66.898 Y87.065 E.01593
G1 X97.279 Y56.684 E1.28166
G1 X96.83 Y56.598 E.01363
G1 X66.364 Y87.065 E1.28526
G1 X65.83 Y87.065 E.01593
G1 X96.381 Y56.513 E1.28885
G1 X95.933 Y56.428 E.01363
G1 X65.296 Y87.065 E1.29244
G1 X64.762 Y87.065 E.01593
G1 X95.467 Y56.36 E1.29533
G1 X94.999 Y56.294 E.01411
G1 X64.228 Y87.065 E1.2981
G1 X63.694 Y87.065 E.01593
G1 X94.53 Y56.228 E1.30088
G2 X94.059 Y56.166 I-1.078 J6.32 E.01419
G1 X63.16 Y87.065 E1.30352
G1 X62.626 Y87.065 E.01593
G1 X93.575 Y56.116 E1.30562
G2 X93.087 Y56.069 I-1.22 J10.127 E.0146
G1 X62.092 Y87.065 E1.30759
G1 X61.557 Y87.065 E.01593
G1 X92.592 Y56.03 E1.30924
G1 X92.097 Y55.991 E.01481
G1 X53.998 Y94.091 E1.60727
G1 X54.031 Y94.591 E.01497
G1 X61.065 Y87.557 E.29672
G1 X61.065 Y88.092 E.01593
G1 X54.07 Y95.087 E.29509
G1 X54.115 Y95.575 E.01464
G1 X61.065 Y88.626 E.29318
G1 X61.065 Y89.16 E.01593
G1 X54.17 Y96.055 E.29088
G1 X54.231 Y96.528 E.01422
G1 X61.065 Y89.694 E.28829
G1 X61.065 Y90.228 E.01593
G1 X54.292 Y97 E.2857
G1 X54.354 Y97.473 E.01422
G1 X61.065 Y90.762 E.28311
G1 X61.065 Y91.296 E.01593
G1 X54.434 Y97.927 E.27974
G1 X54.515 Y98.38 E.01372
G1 X61.065 Y91.83 E.27631
G1 X61.065 Y92.364 E.01593
G1 X54.596 Y98.832 E.27288
M73 P68 R10
G2 X54.68 Y99.283 I4.706 J-.639 E.01367
G1 X61.065 Y92.898 E.26936
G1 X61.065 Y93.432 E.01593
G1 X54.779 Y99.717 E.26515
G1 X54.879 Y100.152 E.01329
G1 X61.065 Y93.966 E.26094
G1 X61.065 Y94.5 E.01593
G1 X54.979 Y100.586 E.25673
G2 X55.082 Y101.017 I5.855 J-1.17 E.01322
G1 X61.065 Y95.034 E.25239
G1 X61.065 Y95.568 E.01593
G1 X55.195 Y101.438 E.24761
G2 X55.309 Y101.858 I8.199 J-1.998 E.01299
G1 X61.065 Y96.102 E.24281
G1 X61.065 Y96.636 E.01593
G1 X55.431 Y102.27 E.23765
G1 X55.554 Y102.681 E.01281
G1 X61.3 Y96.935 E.24241
G1 X61.834 Y96.935 E.01593
G1 X55.688 Y103.081 E.25928
G1 X55.822 Y103.481 E.01257
G1 X62.368 Y96.935 E.27613
M73 P69 R10
G1 X62.902 Y96.935 E.01593
G1 X55.957 Y103.88 E.29298
G1 X56.092 Y104.279 E.01257
G1 X63.436 Y96.935 E.30982
G1 X63.97 Y96.935 E.01593
G1 X56.24 Y104.666 E.32611
G1 X56.39 Y105.049 E.01229
G1 X64.504 Y96.935 E.3423
G1 X65.038 Y96.935 E.01593
G1 X56.541 Y105.433 E.35848
G1 X56.691 Y105.816 E.01229
G1 X65.572 Y96.935 E.37467
G1 X66.106 Y96.935 E.01593
G1 X56.85 Y106.191 E.39048
G1 X57.016 Y106.56 E.01205
G1 X66.64 Y96.935 E.40603
G1 X67.174 Y96.935 E.01593
G1 X57.181 Y106.929 E.42158
G1 X57.347 Y107.297 E.01205
G1 X67.708 Y96.935 E.43713
G1 X68.243 Y96.935 E.01593
G1 X57.515 Y107.662 E.45254
G1 X57.692 Y108.02 E.01189
G1 X106.014 Y59.698 E2.03853
G1 X106.371 Y59.875 E.01188
G1 X57.869 Y108.377 E2.04612
G2 X58.052 Y108.728 I6.922 J-3.407 E.0118
G1 X106.728 Y60.052 E2.05342
G3 X107.074 Y60.24 I-1.783 J3.711 E.01176
G1 X58.237 Y109.077 E2.06027
G2 X58.427 Y109.421 I4.766 J-2.425 E.01172
G1 X107.417 Y60.431 E2.06667
G1 X107.76 Y60.623 E.01171
G1 X58.622 Y109.76 E2.07291
G1 X58.817 Y110.099 E.01167
G1 X108.102 Y60.814 E2.07914
G3 X108.441 Y61.01 I-1.87 J3.624 E.01166
G1 X59.012 Y110.438 E2.08519
G2 X59.21 Y110.775 I3.588 J-1.878 E.01165
G1 X108.77 Y61.215 E2.09074
G1 X109.099 Y61.42 E.01156
G1 X59.418 Y111.1 E2.09582
G1 X59.627 Y111.426 E.01153
G1 X109.428 Y61.625 E2.1009
G1 X109.757 Y61.83 E.01156
G1 X59.835 Y111.751 E2.10598
G1 X60.044 Y112.077 E.01153
G1 X110.076 Y62.045 E2.11064
G1 X110.393 Y62.262 E.01146
G1 X60.261 Y112.393 E2.11487
G1 X60.483 Y112.705 E.01142
G1 X110.71 Y62.478 E2.11889
G3 X111.023 Y62.699 I-3.411 J5.164 E.01143
G1 X60.705 Y113.018 E2.12273
G1 X60.927 Y113.33 E.01142
G1 X111.332 Y62.924 E2.1264
G3 X111.641 Y63.15 I-4.182 J6.048 E.0114
G1 X61.15 Y113.64 E2.13
G1 X61.382 Y113.942 E.01136
G1 X111.942 Y63.382 E2.13294
G1 X112.244 Y63.615 E.01136
G1 X61.493 Y114.365 E2.14098
; CHANGE_LAYER
; Z_HEIGHT: 3.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F6355.427
G1 X62.908 Y112.951 E-.76
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 19/42
; update layer progress
M73 L19
M991 S0 P18 ;notify layer change
; OBJECT_ID: 15
M204 S10000
G17
G3 Z4 I.352 J1.165 P1  F42000
G1 X110.398 Y98.602 Z4
G1 Z3.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F5895.652
M204 S6000
G1 X110.398 Y85.398 E.4246
G1 X119.602 Y85.398 E.29597
G1 X119.602 Y98.602 E.4246
G1 X110.458 Y98.602 E.29404
M204 S250
G1 X110.79 Y98.21 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6364.704
M204 S5000
G1 X110.79 Y85.79 E.36995
G1 X119.21 Y85.79 E.2508
G1 X119.21 Y98.21 E.36995
G1 X110.85 Y98.21 E.24902
; WIPE_START
M204 S6000
G1 X110.84 Y96.21 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X103.208 Y96.281 Z4.2 F42000
G1 X68.602 Y96.602 Z4.2
G1 Z3.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F5895.652
M204 S6000
G1 X61.398 Y96.602 E.23166
G1 X61.398 Y87.398 E.29597
G1 X68.602 Y87.398 E.23166
G1 X68.602 Y96.542 E.29404
M204 S250
G1 X68.21 Y96.21 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6364.704
M204 S5000
G1 X61.79 Y96.21 E.19123
G1 X61.79 Y87.79 E.2508
G1 X68.21 Y87.79 E.19123
G1 X68.21 Y96.15 E.24902
; WIPE_START
M204 S6000
G1 X66.21 Y96.169 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X69.836 Y89.453 Z4.2 F42000
G1 X88.102 Y55.623 Z4.2
G1 Z3.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F5895.652
M204 S6000
G1 X88.102 Y51.602 E.1293
G1 X91.898 Y51.602 E.12206
G1 X91.898 Y55.644 E.12996
G3 X62.595 Y68.047 I-1.892 J36.348 E6.2948
G3 X88.061 Y55.645 I27.452 J24.021 E.93547
M204 S250
G1 X87.71 Y55.279 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6364.704
M204 S5000
G1 X87.71 Y51.21 E.12121
G1 X92.29 Y51.21 E.13642
G1 X92.29 Y55.28 E.12122
G3 X85.298 Y55.512 I-2.28 J36.718 E6.67644
G3 X87.65 Y55.283 I5.426 J43.639 E.0704
; WIPE_START
M204 S6000
G1 X87.68 Y53.283 E-.76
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
M73 P70 R10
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




G1 X91.734 Y52.346 F42000
G1 Z3.8
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.42055
G1 F6355.427
M204 S6000
G1 X91.324 Y51.935 E.01732
G1 X90.79 Y51.935 E.01593
G1 X91.565 Y52.71 E.03269
G1 X91.565 Y53.244 E.01593
G1 X90.256 Y51.935 E.05522
G1 X89.722 Y51.935 E.01593
G1 X91.565 Y53.778 E.07775
G1 X91.565 Y54.312 E.01593
G1 X89.188 Y51.935 E.10028
G1 X88.654 Y51.935 E.01593
G1 X91.565 Y54.846 E.12281
G1 X91.565 Y55.38 E.01593
G1 X88.435 Y52.251 E.13201
G1 X88.435 Y52.785 E.01593
G1 X126.021 Y90.37 E1.58557
G1 X126.038 Y90.922 E.01646
G1 X88.435 Y53.319 E1.58632
G1 X88.435 Y53.853 E.01593
G1 X126.056 Y91.474 E1.58706
G3 X126.062 Y92.014 I-7.283 J.354 E.01612
G1 X119.935 Y85.887 E.25846
G1 X119.935 Y86.421 E.01593
G1 X126.059 Y92.545 E.25834
G3 X126.044 Y93.064 I-8.561 J.01 E.01549
G1 X119.935 Y86.955 E.2577
G1 X119.935 Y87.489 E.01593
G1 X126.026 Y93.58 E.25693
G3 X126 Y94.088 I-6.15 J-.053 E.01519
G1 X119.935 Y88.024 E.25585
G1 X119.935 Y88.558 E.01593
G1 X125.962 Y94.584 E.25424
G1 X125.924 Y95.08 E.01483
G1 X119.935 Y89.092 E.25263
G1 X119.935 Y89.626 E.01593
G1 X125.885 Y95.576 E.25101
G3 X125.828 Y96.053 I-4.935 J-.352 E.01433
G1 X119.935 Y90.16 E.2486
G1 X119.935 Y90.694 E.01593
G1 X125.768 Y96.527 E.24607
G1 X125.709 Y97.001 E.01426
G1 X119.935 Y91.228 E.24355
G1 X119.935 Y91.762 E.01593
G1 X125.646 Y97.472 E.24091
G1 X125.571 Y97.931 E.01387
G1 X119.935 Y92.296 E.23773
G1 X119.935 Y92.83 E.01593
G1 X125.493 Y98.388 E.23447
G1 X125.408 Y98.836 E.01362
G1 X119.935 Y93.364 E.23086
G1 X119.935 Y93.898 E.01593
G1 X125.32 Y99.283 E.22717
G1 X125.22 Y99.717 E.01329
G1 X119.935 Y94.432 E.22296
G1 X119.935 Y94.966 E.01593
G1 X125.121 Y100.152 E.21875
G1 X125.021 Y100.586 E.01329
G1 X119.935 Y95.5 E.21454
G1 X119.935 Y96.034 E.01593
G1 X124.918 Y101.017 E.2102
G1 X124.805 Y101.438 E.013
G1 X119.935 Y96.568 E.20542
G1 X119.935 Y97.102 E.01593
G1 X124.691 Y101.858 E.20061
G1 X124.567 Y102.268 E.01278
G1 X119.935 Y97.636 E.19538
G1 X119.935 Y98.17 E.01593
G1 X124.443 Y102.678 E.19015
G3 X124.317 Y103.086 I-5.556 J-1.485 E.01275
G1 X119.935 Y98.705 E.18485
G1 X119.935 Y98.935 E.00688
G1 X119.632 Y98.935 E.00905
G1 X124.181 Y103.484 E.19189
G1 X124.044 Y103.882 E.01254
G1 X119.098 Y98.935 E.20867
G1 X118.564 Y98.935 E.01593
G1 X123.908 Y104.279 E.22544
G3 X123.761 Y104.666 I-4.529 J-1.503 E.01235
G1 X118.03 Y98.935 E.24176
G1 X117.496 Y98.935 E.01593
G1 X123.61 Y105.05 E.25794
G1 X123.46 Y105.433 E.01229
G1 X116.962 Y98.935 E.27412
G1 X116.428 Y98.935 E.01593
G1 X123.309 Y105.817 E.2903
G3 X123.15 Y106.191 I-3.981 J-1.477 E.01215
G1 X115.894 Y98.935 E.30609
G1 X115.36 Y98.935 E.01593
G1 X122.984 Y106.56 E.32164
G1 X122.819 Y106.928 E.01205
G1 X114.826 Y98.935 E.33719
G1 X114.292 Y98.935 E.01593
G1 X122.653 Y107.297 E.35275
G3 X122.484 Y107.662 I-4.262 J-1.754 E.012
G1 X113.758 Y98.935 E.36814
G1 X113.223 Y98.935 E.01593
G1 X122.306 Y108.017 E.38313
G1 X122.127 Y108.373 E.01187
G1 X112.689 Y98.935 E.39813
G1 X112.155 Y98.935 E.01593
G1 X121.948 Y108.728 E.41313
G3 X121.76 Y109.074 I-4.06 J-1.991 E.01175
G1 X111.621 Y98.935 E.42771
G1 X111.087 Y98.935 E.01593
G1 X121.569 Y109.417 E.44217
G1 X121.377 Y109.759 E.01171
G1 X110.553 Y98.935 E.45663
G1 X110.065 Y98.935 E.01457
G1 X110.065 Y98.447 E.01457
G1 X72.234 Y60.616 E1.59593
G1 X71.895 Y60.811 E.01166
G1 X121.186 Y110.102 E2.07939
G3 X120.991 Y110.442 I-4.665 J-2.451 E.01167
G1 X71.559 Y61.009 E2.08537
G1 X71.229 Y61.213 E.01157
G1 X120.789 Y110.774 E2.09078
G1 X120.588 Y111.106 E.0116
G1 X70.899 Y61.417 E2.09618
G1 X70.569 Y61.621 E.01157
G1 X120.379 Y111.431 E2.10129
G1 X120.17 Y111.756 E.01153
G1 X70.246 Y61.832 E2.1061
G1 X69.927 Y62.048 E.01147
G1 X119.955 Y112.076 E2.11049
G1 X119.736 Y112.39 E.01144
G1 X69.609 Y62.263 E2.11467
G1 X69.29 Y62.479 E.01147
G1 X119.516 Y112.705 E2.11884
G1 X119.297 Y113.02 E.01144
G1 X68.978 Y62.7 E2.12278
G1 X68.671 Y62.927 E.01139
G1 X119.078 Y113.334 E2.12647
G1 X118.845 Y113.636 E.01136
G1 X68.364 Y63.154 E2.12961
G1 X68.056 Y63.381 E.01139
G1 X118.612 Y113.937 E2.13275
G1 X118.38 Y114.238 E.01136
G1 X67.758 Y63.617 E2.13551
G1 X67.463 Y63.855 E.01133
G1 X118.147 Y114.54 E2.13818
G3 X117.909 Y114.836 I-3.185 J-2.314 E.01134
G1 X93.586 Y90.513 E1.02611
G3 X93.813 Y91.274 I-3.637 J1.501 E.02375
G1 X117.664 Y115.124 E1.00615
G1 X117.418 Y115.413 E.0113
G1 X93.882 Y91.877 E.99289
G3 X93.862 Y92.391 I-2.723 J.153 E.01538
G1 X117.172 Y115.701 E.98336
G1 X116.927 Y115.99 E.0113
G1 X93.789 Y92.852 E.9761
G1 X93.773 Y92.93 E.00239
G3 X93.671 Y93.269 I-3.345 J-.82 E.01054
G1 X116.673 Y116.27 E.97034
G1 X116.417 Y116.548 E.01128
G1 X93.518 Y93.65 E.966
G3 X93.333 Y93.998 I-33.88 J-17.822 E.01176
G1 X116.159 Y116.824 E.96292
G1 X115.895 Y117.094 E.01127
G1 X93.119 Y94.319 E.96082
G3 X92.878 Y94.611 I-2.219 J-1.582 E.01131
G1 X115.631 Y117.365 E.95988
G1 X115.371 Y117.632 E.01113
G1 X92.607 Y94.882 E.96002
G3 X92.318 Y95.119 I-2.341 J-2.56 E.01116
G1 X115.093 Y117.894 E.96078
G1 X114.818 Y118.153 E.01127
G1 X91.994 Y95.336 E.96272
G3 X91.649 Y95.519 I-17.308 J-32.145 E.01163
G1 X114.543 Y118.412 E.9658
G1 X114.268 Y118.672 E.01127
G1 X91.268 Y95.672 E.97028
G3 X90.851 Y95.789 I-.828 J-2.149 E.01294
G1 X113.988 Y118.926 E.97608
G1 X113.702 Y119.174 E.01129
G1 X90.391 Y95.862 E.98341
G3 X89.876 Y95.882 I-.363 J-2.761 E.01538
G1 X113.416 Y119.421 E.99303
G1 X113.129 Y119.669 E.01129
G1 X89.273 Y95.813 E1.00639
G3 X88.511 Y95.585 I.74 J-3.864 E.02376
G1 X112.837 Y119.911 E1.02619
G1 X112.542 Y120.15 E.01132
G1 X61.852 Y69.46 E2.13843
G3 X62.09 Y69.163 I4.117 J3.064 E.01133
M73 P71 R10
G1 X86.415 Y93.489 E1.02618
G3 X86.187 Y92.727 I3.637 J-1.502 E.02376
G1 X62.332 Y68.871 E1.00636
G3 X62.575 Y68.581 I5.765 J4.572 E.01131
G1 X86.118 Y92.124 E.9932
G3 X86.138 Y91.609 I2.725 J-.154 E.01538
G1 X62.824 Y68.296 E.98352
G1 X63.073 Y68.011 E.01129
G1 X86.211 Y91.149 E.97611
G1 X86.227 Y91.07 E.00241
G3 X86.328 Y90.732 I3.425 J.845 E.01052
G1 X63.329 Y67.732 E.97027
G1 X63.588 Y67.457 E.01127
G1 X86.482 Y90.349 E.96577
G3 X86.667 Y90.002 I25.731 J13.508 E.01173
G1 X63.847 Y67.182 E.9627
G1 X64.106 Y66.907 E.01127
G1 X86.881 Y89.682 E.96079
G3 X87.122 Y89.389 I24.404 J19.808 E.01129
G1 X64.365 Y66.633 E.96
G1 X64.634 Y66.368 E.01127
G1 X87.394 Y89.117 E.95993
G3 X87.682 Y88.881 I26.539 J32.037 E.01111
G1 X64.903 Y66.102 E.96094
G3 X65.176 Y65.841 I5.131 J5.091 E.01127
G1 X88.007 Y88.664 E.96297
G3 X88.35 Y88.481 I19.904 J37.026 E.01161
G1 X65.452 Y65.583 E.96599
G3 X65.729 Y65.326 I4.01 J4.033 E.01127
G1 X88.731 Y88.329 E.9704
G3 X89.148 Y88.212 I.828 J2.148 E.01294
G1 X66.013 Y65.076 E.97598
G1 X66.298 Y64.827 E.01129
G1 X89.609 Y88.138 E.98338
G3 X90.124 Y88.119 I.358 J2.701 E.0154
G1 X66.583 Y64.578 E.9931
G3 X66.871 Y64.332 I3.122 J3.362 E.0113
G1 X90.725 Y88.186 E1.00632
G3 X91.487 Y88.414 I-.756 J3.913 E.02377
G1 X67.046 Y63.973 E1.03108
M204 S10000
G1 X57.394 Y76.217 F42000
G1 F6355.427
M204 S6000
G1 X68.242 Y87.065 E.45763
G1 X67.708 Y87.065 E.01593
G1 X57.344 Y76.701 E.43721
G2 X57.178 Y77.069 I3.725 J1.898 E.01205
G1 X67.174 Y87.065 E.42167
G1 X66.64 Y87.065 E.01593
G1 X57.016 Y77.441 E.40598
G1 X56.854 Y77.813 E.0121
G1 X66.106 Y87.065 E.3903
G1 X65.572 Y87.065 E.01593
G1 X56.692 Y78.185 E.37461
G2 X56.536 Y78.563 I3.841 J1.798 E.01221
G1 X65.037 Y87.065 E.35864
M73 P71 R9
G1 X64.503 Y87.065 E.01593
G1 X56.389 Y78.95 E.34231
G1 X56.242 Y79.338 E.01235
G1 X63.969 Y87.065 E.32598
G1 X63.435 Y87.065 E.01593
G1 X56.095 Y79.725 E.30965
G2 X55.951 Y80.115 I5.187 J2.135 E.01241
G1 X62.901 Y87.065 E.29319
G1 X62.367 Y87.065 E.01593
G1 X55.817 Y80.514 E.27635
G2 X55.682 Y80.913 I7.484 J2.746 E.01257
G1 X61.833 Y87.065 E.2595
G1 X61.299 Y87.065 E.01593
G1 X55.556 Y81.321 E.24229
G1 X55.43 Y81.729 E.01274
G1 X61.065 Y87.364 E.23772
G1 X61.065 Y87.898 E.01593
G1 X55.315 Y82.148 E.24257
G1 X55.201 Y82.569 E.013
G1 X61.065 Y88.432 E.24735
G1 X61.065 Y88.966 E.01593
G1 X55.088 Y82.99 E.25213
G1 X54.975 Y83.411 E.013
G1 X61.065 Y89.5 E.25691
G1 X61.065 Y90.035 E.01593
G1 X54.877 Y83.846 E.26105
G1 X54.781 Y84.285 E.01339
G1 X61.065 Y90.569 E.26509
G1 X61.065 Y91.103 E.01593
G1 X54.685 Y84.723 E.26912
G1 X54.59 Y85.162 E.01339
G1 X61.065 Y91.637 E.27315
G1 X61.065 Y92.171 E.01593
G1 X54.508 Y85.614 E.27659
G1 X54.427 Y86.067 E.01372
G1 X61.065 Y92.705 E.28001
G1 X61.065 Y93.239 E.01593
G1 X54.356 Y86.53 E.28303
G1 X54.285 Y86.993 E.01398
G1 X61.065 Y93.773 E.28601
G1 X61.065 Y94.307 E.01593
G1 X54.229 Y87.471 E.28836
G1 X54.174 Y87.95 E.01438
G1 X61.065 Y94.841 E.29069
G1 X61.065 Y95.375 E.01593
G1 X54.119 Y88.429 E.29303
G2 X54.072 Y88.916 I5.05 J.733 E.0146
M73 P72 R9
G1 X61.065 Y95.909 E.29501
G1 X61.065 Y96.443 E.01593
G1 X54.038 Y89.417 E.29642
G1 X54.005 Y89.917 E.01496
G1 X92.09 Y128.003 E1.60668
G1 X92.584 Y127.963 E.01479
G1 X61.557 Y96.935 E1.30892
G1 X62.091 Y96.935 E.01593
G1 X93.078 Y127.923 E1.30724
G1 X93.572 Y127.883 E.01479
G1 X62.625 Y96.935 E1.30555
G1 X63.159 Y96.935 E.01593
G1 X94.055 Y127.831 E1.30339
G1 X94.53 Y127.772 E.01427
G1 X63.693 Y96.935 E1.30088
G1 X64.227 Y96.935 E.01593
G1 X95.004 Y127.713 E1.29837
G2 X95.468 Y127.642 I-.581 J-5.348 E.01398
G1 X64.761 Y96.935 E1.29539
G1 X65.295 Y96.935 E.01593
G1 X95.924 Y127.564 E1.29212
G1 X96.381 Y127.487 E.01381
G1 X65.829 Y96.935 E1.28885
G1 X66.363 Y96.935 E.01593
G1 X96.837 Y127.409 E1.28558
G2 X97.277 Y127.315 I-.762 J-4.636 E.01342
G1 X66.897 Y96.935 E1.28161
G1 X67.431 Y96.935 E.01593
G1 X97.715 Y127.219 E1.27755
G1 X98.153 Y127.123 E.01337
G1 X67.965 Y96.935 E1.2735
G1 X68.5 Y96.935 E.01593
G1 X98.591 Y127.026 E1.26942
G1 X99.015 Y126.917 E.01307
G1 X68.935 Y96.837 E1.26894
G1 X68.935 Y96.303 E.01593
G1 X99.439 Y126.807 E1.28684
G2 X99.855 Y126.689 I-2.049 J-8.019 E.0129
G1 X68.935 Y95.769 E1.30439
G1 X68.935 Y95.235 E.01593
G1 X100.27 Y126.57 E1.3219
G2 X100.676 Y126.442 I-1.521 J-5.536 E.0127
G1 X68.935 Y94.701 E1.33903
G1 X68.935 Y94.167 E.01593
G1 X101.079 Y126.31 E1.356
G1 X101.481 Y126.178 E.01263
G1 X68.935 Y93.633 E1.37298
G1 X68.935 Y93.099 E.01593
G1 X101.883 Y126.047 E1.38995
G2 X102.277 Y125.906 I-1.422 J-4.608 E.01247
G1 X68.935 Y92.565 E1.40655
G1 X68.935 Y92.031 E.01593
G1 X102.665 Y125.76 E1.42293
G1 X103.053 Y125.614 E.01237
G1 X68.935 Y91.497 E1.4393
G1 X68.935 Y90.963 E.01593
G1 X103.438 Y125.466 E1.45555
G1 X103.815 Y125.308 E.01217
G1 X68.935 Y90.428 E1.47143
G1 X68.935 Y89.894 E.01593
G1 X104.191 Y125.15 E1.4873
G2 X104.566 Y124.991 I-2.4 J-6.196 E.01216
G1 X68.935 Y89.36 E1.50313
G1 X68.935 Y88.826 E.01593
G1 X104.933 Y124.824 E1.51862
G1 X105.3 Y124.657 E.01203
G1 X68.935 Y88.292 E1.5341
G1 X68.935 Y87.758 E.01593
G1 X105.658 Y124.481 E1.54919
G1 X106.014 Y124.303 E.01187
G1 X57.697 Y75.986 E2.03828
G1 X57.874 Y75.629 E.01189
G1 X106.37 Y124.124 E2.04584
G1 X106.725 Y123.946 E.01187
G1 X58.051 Y75.272 E2.05339
G3 X58.24 Y74.927 I3.673 J1.796 E.01173
G1 X107.075 Y123.762 E2.06016
G1 X107.417 Y123.57 E.0117
G1 X58.431 Y74.584 E2.06652
G1 X58.622 Y74.241 E.01171
G1 X107.759 Y123.377 E2.07289
G1 X108.101 Y123.185 E.0117
G1 X58.813 Y73.897 E2.07926
G3 X59.009 Y73.559 I4.699 J2.499 E.01166
G1 X108.442 Y122.993 E2.0854
G1 X108.773 Y122.79 E.01159
G1 X59.21 Y73.227 E2.09087
G3 X59.412 Y72.895 I6.479 J3.722 E.01159
G1 X109.104 Y122.587 E2.09631
G2 X109.431 Y122.379 I-3.24 J-5.44 E.01154
G1 X59.621 Y72.569 E2.10127
G1 X59.83 Y72.244 E.01153
G1 X109.753 Y122.167 E2.10608
G1 X110.076 Y121.956 E.01151
G1 X60.045 Y71.926 E2.11059
G1 X60.264 Y71.61 E.01145
G1 X110.395 Y121.741 E2.11482
G1 X110.707 Y121.52 E.01143
G1 X60.483 Y71.295 E2.11877
G1 X60.702 Y70.98 E.01145
G1 X111.02 Y121.298 E2.12271
G1 X111.332 Y121.076 E.01143
G1 X60.923 Y70.667 E2.12656
G1 X61.155 Y70.365 E.01136
G1 X111.638 Y120.848 E2.12966
G1 X111.94 Y120.616 E.01136
G1 X61.387 Y70.063 E2.13262
G1 X61.62 Y69.762 E.01136
G1 X112.363 Y120.505 E2.14068
M204 S10000
G1 X91.74 Y128.187 F42000
G1 F6355.427
M204 S6000
G1 X53.971 Y90.418 E1.59332
G2 X53.96 Y90.94 I5.435 J.38 E.0156
G1 X91.058 Y128.039 E1.56505
G1 X90.541 Y128.056 E.01544
G1 X53.95 Y91.464 E1.54364
G1 X53.94 Y91.989 E.01564
G1 X90.013 Y128.062 E1.5218
G1 X89.477 Y128.06 E.016
G1 X53.946 Y92.528 E1.49892
G1 X53.962 Y93.079 E.01642
G1 X88.929 Y128.046 E1.47511
G3 X88.376 Y128.027 I-.019 J-7.471 E.01651
G1 X53.978 Y93.629 E1.45109
G2 X54.004 Y94.189 I7.571 J-.072 E.01673
G1 X87.803 Y127.988 E1.42583
G1 X87.23 Y127.949 E.01712
G1 X54.043 Y94.761 E1.40006
G2 X54.094 Y95.347 I11.312 J-.699 E.01753
G1 X86.655 Y127.908 E1.37361
G1 X86.051 Y127.838 E.01815
G1 X54.155 Y95.942 E1.34555
G1 X54.235 Y96.556 E.01847
G1 X85.446 Y127.767 E1.3167
G3 X84.834 Y127.69 I.499 J-6.368 E.01841
G1 X54.315 Y97.17 E1.28752
G2 X54.411 Y97.8 I6.584 J-.685 E.01904
M73 P73 R9
G1 X84.195 Y127.584 E1.25645
G1 X83.555 Y127.478 E.01935
G1 X54.528 Y98.451 E1.22453
G1 X54.645 Y99.102 E.01972
G1 X82.898 Y127.356 E1.19191
G3 X82.223 Y127.215 I2.387 J-13.115 E.02057
G1 X54.796 Y99.787 E1.15707
G1 X54.955 Y100.48 E.02122
G1 X81.529 Y127.055 E1.12107
G3 X80.802 Y126.862 I2.236 J-9.894 E.02244
G1 X55.128 Y101.187 E1.08311
G2 X55.328 Y101.922 I14.296 J-3.505 E.02271
G1 X80.071 Y126.664 E1.0438
G3 X79.306 Y126.434 I2.006 J-8.029 E.02384
G1 X55.554 Y102.681 E1.00201
G2 X55.824 Y103.486 I11.072 J-3.275 E.02532
G1 X78.518 Y126.18 E.95736
G3 X77.706 Y125.901 I3.348 J-11.096 E.02562
G1 X56.096 Y104.292 E.91161
G2 X56.436 Y105.165 I9.197 J-3.071 E.02796
G1 X76.848 Y125.578 E.86111
G3 X75.937 Y125.201 I4.623 J-12.465 E.02941
G1 X56.787 Y106.051 E.80787
G1 X57.222 Y107.02 E.03169
G1 X74.989 Y124.787 E.7495
G3 X73.977 Y124.309 I5.938 J-13.887 E.03338
G1 X57.696 Y108.028 E.68684
G2 X58.265 Y109.131 I21.605 J-10.447 E.03703
G1 X72.859 Y123.724 E.61564
G1 X71.639 Y123.039 E.04174
G1 X58.978 Y110.377 E.53413
G2 X59.868 Y111.802 I15.198 J-8.51 E.05013
G1 X70.216 Y122.15 E.43653
G3 X68.432 Y120.9 I10.799 J-17.31 E.06502
G1 X61.089 Y113.557 E.30977
G2 X64.604 Y117.606 I29.573 J-22.122 E.16012
G1 X66.951 Y119.953 E.09899
M204 S10000
G1 X92.346 Y94.589 F42000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5895.652
M204 S6000
G2 X93.257 Y93.257 I-2.892 J-2.954 E.05222
G1 X88.743 Y88.743 E.20526
G3 X91.257 Y88.743 I1.257 J3.278 E.08266
G1 X86.743 Y93.257 E.20526
G2 X87.654 Y94.588 I3.341 J-1.308 E.05233
M204 S10000
G1 X110.234 Y98.082 F42000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.42055
G1 F6355.427
M204 S6000
G1 X72.579 Y60.427 E1.58852
G1 X72.927 Y60.241 E.01177
G1 X110.065 Y97.379 E1.56671
G1 X110.065 Y96.845 E.01593
G1 X73.274 Y60.054 E1.55205
G3 X73.623 Y59.869 I2.534 J4.368 E.01179
G1 X110.065 Y96.311 E1.53731
G1 X110.065 Y95.777 E.01593
G1 X73.983 Y59.694 E1.52216
G1 X74.342 Y59.519 E.01191
G1 X110.065 Y95.242 E1.50702
G1 X110.065 Y94.708 E.01593
G1 X74.701 Y59.344 E1.49187
G3 X75.067 Y59.177 I2.305 J4.555 E.01202
G1 X110.065 Y94.174 E1.47641
G1 X110.065 Y93.64 E.01593
G1 X75.438 Y59.014 E1.46076
G1 X75.809 Y58.851 E.01209
G1 X110.065 Y93.106 E1.44511
G1 X110.065 Y92.572 E.01593
G1 X76.181 Y58.689 E1.42941
G1 X76.565 Y58.539 E.0123
G1 X110.065 Y92.038 E1.41321
G1 X110.065 Y91.504 E.01593
G1 X76.949 Y58.389 E1.39702
G1 X77.333 Y58.238 E.0123
G1 X110.065 Y90.97 E1.38082
M73 P74 R9
G1 X110.065 Y90.436 E.01593
G1 X77.721 Y58.093 E1.36445
G1 X78.118 Y57.956 E.01253
G1 X110.065 Y89.902 E1.34768
G1 X110.065 Y89.368 E.01593
G1 X78.516 Y57.819 E1.33092
G1 X78.913 Y57.682 E.01253
G1 X110.065 Y88.834 E1.31416
G1 X110.065 Y88.3 E.01593
G1 X79.323 Y57.558 E1.29687
G1 X79.734 Y57.435 E.01279
G1 X110.065 Y87.766 E1.27955
G1 X110.065 Y87.232 E.01593
G1 X80.144 Y57.311 E1.26222
G3 X80.564 Y57.197 I1.594 J5.008 E.01297
G1 X110.065 Y86.698 E1.24453
G1 X110.065 Y86.164 E.01593
G1 X80.989 Y57.088 E1.22659
G1 X81.414 Y56.979 E.01309
G1 X110.065 Y85.63 E1.20865
G1 X110.065 Y85.096 E.01593
G1 X81.84 Y56.871 E1.19067
G1 X82.282 Y56.778 E.01345
G1 X110.568 Y85.065 E1.19328
G1 X111.102 Y85.065 E.01593
G1 X82.723 Y56.686 E1.1972
G1 X83.164 Y56.593 E.01345
G1 X111.636 Y85.065 E1.20111
G1 X112.17 Y85.065 E.01593
G1 X83.615 Y56.509 E1.20463
G1 X84.072 Y56.433 E.01384
G1 X112.704 Y85.065 E1.20786
G1 X113.238 Y85.065 E.01593
G1 X84.53 Y56.356 E1.21109
G3 X84.996 Y56.288 I1.099 J5.894 E.01405
G1 X113.772 Y85.065 E1.21396
G1 X114.306 Y85.065 E.01593
G1 X85.47 Y56.228 E1.2165
G1 X85.943 Y56.168 E.01425
G1 X114.84 Y85.065 E1.21904
G1 X115.374 Y85.065 E.01593
G1 X86.428 Y56.118 E1.22115
G1 X86.92 Y56.076 E.01474
G1 X115.908 Y85.065 E1.2229
G1 X116.442 Y85.065 E.01593
G1 X87.413 Y56.035 E1.22465
G1 X87.905 Y55.993 E.01474
G1 X116.976 Y85.065 E1.2264
G1 X117.511 Y85.065 E.01593
G1 X88.398 Y55.952 E1.22816
G1 X88.435 Y55.949 E.00113
G1 X88.435 Y55.455 E.01471
G1 X118.045 Y85.065 E1.2491
G1 X118.579 Y85.065 E.01593
G1 X88.435 Y54.921 E1.27163
G1 X88.435 Y54.387 E.01593
G1 X119.282 Y85.234 E1.30131
M204 S10000
G1 X117.968 Y68.966 F42000
M73 P74 R8
G1 F6355.427
M204 S6000
G1 X115.317 Y66.315 E.11184
G2 X111.555 Y63.088 I-25.101 J25.449 E.14795
G1 X118.907 Y70.44 E.31013
G1 X119.843 Y71.75 E.04803
G1 X120.131 Y72.198 E.0159
G1 X109.807 Y61.874 E.43554
G2 X108.384 Y60.985 I-9.979 J14.389 E.05007
G1 X121.036 Y73.637 E.53373
G3 X121.735 Y74.87 I-36.57 J21.549 E.04229
G1 X107.139 Y60.274 E.61574
G2 X106.027 Y59.695 I-10.018 J17.905 E.03742
G1 X122.293 Y75.962 E.68621
G3 X122.792 Y76.995 I-13.571 J7.196 E.03425
G1 X105.014 Y59.217 E.75001
G2 X104.056 Y58.793 I-5.332 J10.764 E.03124
G1 X123.214 Y77.951 E.80819
G3 X123.565 Y78.836 I-11.79 J5.186 E.0284
G1 X103.161 Y58.432 E.86077
G2 X102.301 Y58.106 I-3.819 J8.79 E.02742
G1 X123.906 Y79.711 E.91144
G1 X124.176 Y80.515 E.02529
G1 X101.481 Y57.82 E.95742
G2 X100.687 Y57.56 I-3.531 J9.446 E.02492
G1 X124.446 Y81.319 E1.00229
G3 X124.659 Y82.066 I-7.69 J2.597 E.02318
G1 X99.921 Y57.328 E1.04361
G2 X99.186 Y57.127 I-3.661 J11.971 E.02271
G1 X124.87 Y82.811 E1.08349
G3 X125.044 Y83.52 I-7.291 J2.174 E.02179
G1 X98.48 Y56.955 E1.12066
G1 X97.786 Y56.795 E.02125
G1 X125.206 Y84.215 E1.15674
G3 X125.357 Y84.9 I-9.276 J2.408 E.02094
G1 X97.101 Y56.644 E1.19201
G1 X96.445 Y56.523 E.01989
G1 X125.485 Y85.563 E1.22507
G3 X125.589 Y86.201 I-10.427 J2.032 E.0193
G1 X95.794 Y56.406 E1.25694
G1 X95.173 Y56.318 E.01872
G1 X125.693 Y86.838 E1.28751
G3 X125.767 Y87.446 I-7.235 J1.187 E.01827
G1 X94.552 Y56.231 E1.31684
G2 X93.939 Y56.153 I-1.417 J8.664 E.01841
G1 X125.839 Y88.053 E1.34572
G3 X125.908 Y88.656 I-6.868 J1.089 E.0181
G1 X93.343 Y56.091 E1.37377
G1 X92.764 Y56.046 E.01734
G1 X125.951 Y89.233 E1.40005
G1 X125.995 Y89.811 E.01728
G1 X92 Y55.816 E1.43412
; CHANGE_LAYER
; Z_HEIGHT: 4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F6355.427
G1 X93.414 Y57.23 E-.76
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 20/42
; update layer progress
M73 L20
M991 S0 P19 ;notify layer change
; OBJECT_ID: 15
M204 S10000
G17
M73 P75 R8
G3 Z4.2 I-1.126 J.462 P1  F42000
G1 X110.398 Y98.602 Z4.2
G1 Z4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F5895.652
M204 S6000
G1 X110.398 Y85.398 E.4246
G1 X119.602 Y85.398 E.29597
G1 X119.602 Y98.602 E.4246
G1 X110.458 Y98.602 E.29404
M204 S250
G1 X110.79 Y98.21 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6364.704
M204 S5000
G1 X110.79 Y85.79 E.36995
G1 X119.21 Y85.79 E.2508
G1 X119.21 Y98.21 E.36995
G1 X110.85 Y98.21 E.24902
; WIPE_START
M204 S6000
G1 X110.84 Y96.21 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X103.208 Y96.281 Z4.4 F42000
G1 X68.602 Y96.602 Z4.4
G1 Z4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F5895.652
M204 S6000
G1 X61.398 Y96.602 E.23166
G1 X61.398 Y87.398 E.29597
G1 X68.602 Y87.398 E.23166
G1 X68.602 Y96.542 E.29404
M204 S250
G1 X68.21 Y96.21 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6364.704
M204 S5000
G1 X61.79 Y96.21 E.19123
G1 X61.79 Y87.79 E.2508
G1 X68.21 Y87.79 E.19123
G1 X68.21 Y96.15 E.24902
; WIPE_START
M204 S6000
G1 X66.21 Y96.169 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X69.837 Y89.453 Z4.4 F42000
G1 X88.102 Y55.627 Z4.4
G1 Z4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F5895.652
M204 S6000
G1 X88.102 Y51.602 E.12941
G1 X91.898 Y51.602 E.12206
G1 X91.898 Y55.644 E.12996
G3 X62.595 Y68.046 I-1.892 J36.348 E6.29484
G3 X88.057 Y55.644 I27.456 J24.028 E.9353
M204 S250
G1 X87.71 Y55.279 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6364.704
M204 S5000
G1 X87.71 Y51.21 E.12119
G1 X92.29 Y51.21 E.13642
G1 X92.29 Y55.28 E.12122
G3 X85.28 Y55.514 I-2.28 J36.718 E6.6759
G3 X87.65 Y55.283 I5.289 J41.94 E.07095
; WIPE_START
M204 S6000
G1 X87.68 Y53.283 E-.76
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




G1 X88.266 Y52.347 F42000
G1 Z4
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.42054
G1 F6355.595
M204 S6000
G1 X88.677 Y51.935 E.01737
G1 X89.211 Y51.935 E.01593
G1 X88.435 Y52.711 E.03274
G1 X88.435 Y53.245 E.01593
G1 X89.745 Y51.935 E.05526
G1 X90.279 Y51.935 E.01593
G1 X88.435 Y53.779 E.07779
G1 X88.435 Y54.313 E.01593
G1 X90.813 Y51.935 E.10032
G1 X91.347 Y51.935 E.01593
G1 X88.435 Y54.847 E.12285
G1 X88.435 Y55.381 E.01593
G1 X91.565 Y52.252 E.13202
G1 X91.565 Y52.786 E.01593
G1 X53.977 Y90.374 E1.58566
G1 X53.955 Y90.929 E.01657
G1 X91.565 Y53.32 E1.58655
G1 X91.565 Y53.854 E.01593
G1 X53.941 Y91.477 E1.58715
G1 X53.937 Y92.016 E.01605
G1 X91.565 Y54.388 E1.58732
G1 X91.565 Y54.922 E.01593
G1 X53.946 Y92.541 E1.58695
G1 X53.961 Y93.059 E.01548
G1 X91.565 Y55.456 E1.5863
G1 X91.565 Y55.95 E.01473
G1 X91.602 Y55.953 E.00111
G1 X53.812 Y93.743 E1.59417
M204 S10000
G1 X53.821 Y89.995 F42000
G1 F6355.595
M204 S6000
G1 X87.817 Y56 E1.43411
G1 X87.233 Y56.049 E.01747
G1 X54.048 Y89.234 E1.3999
G1 X54.092 Y88.657 E.01728
G1 X86.65 Y56.099 E1.37345
G2 X86.062 Y56.153 I.324 J6.746 E.01762
G1 X54.161 Y88.054 E1.34573
G1 X54.233 Y87.447 E.01822
G1 X85.448 Y56.232 E1.31681
G1 X84.835 Y56.311 E.01845
G1 X54.307 Y86.839 E1.28781
G1 X54.415 Y86.197 E.01942
G1 X84.202 Y56.41 E1.25656
G1 X83.557 Y56.521 E.01951
G1 X54.523 Y85.555 E1.2248
G3 X54.643 Y84.901 I8.873 J1.291 E.01984
G1 X82.898 Y56.646 E1.19192
G1 X82.22 Y56.79 E.02068
G1 X54.783 Y84.227 E1.15742
G1 X54.951 Y83.526 E.02151
G1 X81.527 Y56.95 E1.12111
G1 X80.811 Y57.131 E.02203
G1 X55.13 Y82.812 E1.08335
G1 X55.341 Y82.068 E.02309
G1 X80.073 Y57.335 E1.04334
G1 X79.312 Y57.562 E.02369
G1 X55.553 Y81.321 E1.00226
G1 X55.817 Y80.523 E.02506
G1 X78.524 Y57.816 E.95788
G1 X77.71 Y58.096 E.02568
G1 X56.104 Y79.703 E.91145
G1 X56.43 Y78.842 E.02747
G1 X76.844 Y58.428 E.86116
G2 X75.946 Y58.792 I4.19 J11.618 E.02893
G1 X56.788 Y77.95 E.80818
G3 X57.207 Y76.996 I18.47 J7.557 E.03108
G1 X75.001 Y59.203 E.75064
G2 X73.967 Y59.703 I5.507 J12.704 E.03429
G1 X57.71 Y75.96 E.68579
G3 X58.275 Y74.861 I11.727 J5.33 E.03685
G1 X72.855 Y60.281 E.61506
G2 X71.628 Y60.973 I7.745 J15.153 E.04201
G1 X58.957 Y73.645 E.53456
G1 X59.843 Y72.225 E.04995
G1 X70.21 Y61.858 E.43733
G2 X68.425 Y63.108 I15.368 J23.829 E.06502
G1 X61.09 Y70.444 E.30947
G3 X64.313 Y66.687 I28.349 J21.059 E.14781
G1 X66.948 Y64.052 E.11113
M204 S10000
G1 X87.654 Y94.588 F42000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5895.652
M204 S6000
G3 X86.743 Y93.257 I2.429 J-2.639 E.05233
G1 X91.257 Y88.743 E.20525
G2 X88.743 Y88.743 I-1.257 J3.279 E.08266
G1 X93.257 Y93.257 E.20525
M73 P76 R8
G3 X92.346 Y94.589 I-3.803 J-1.623 E.05222
; WIPE_START
G1 X92.808 Y94.079 E-.26151
G1 X93.257 Y93.257 E-.35586
G1 X92.991 Y92.991 E-.14263
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X99.996 Y89.96 Z4.4 F42000
G1 X110.918 Y85.234 Z4.4
G1 Z4
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.42054
G1 F6355.595
M204 S6000
G1 X121.572 Y74.58 E.44946
G3 X121.763 Y74.923 I-3.486 J2.16 E.01172
G1 X111.621 Y85.065 E.42781
G1 X112.155 Y85.065 E.01593
G1 X121.943 Y75.277 E.4129
G1 X122.124 Y75.63 E.01184
G1 X112.689 Y85.065 E.39799
G1 X113.223 Y85.065 E.01593
G1 X122.304 Y75.984 E.38308
G1 X122.485 Y76.337 E.01184
G1 X113.757 Y85.065 E.36816
G1 X114.292 Y85.065 E.01593
G1 X122.653 Y76.704 E.35271
G1 X122.819 Y77.072 E.01204
G1 X114.826 Y85.065 E.33719
G1 X115.36 Y85.065 E.01593
G1 X122.985 Y77.44 E.32167
G1 X123.151 Y77.808 E.01204
G1 X115.894 Y85.065 E.30615
G1 X116.428 Y85.065 E.01593
G1 X123.31 Y78.182 E.29034
G1 X123.465 Y78.562 E.01222
G1 X116.962 Y85.065 E.27433
G1 X117.496 Y85.065 E.01593
G1 X123.617 Y78.944 E.25822
G1 X123.763 Y79.331 E.01236
G1 X118.03 Y85.065 E.24186
G1 X118.564 Y85.065 E.01593
G1 X123.909 Y79.719 E.22549
G1 X124.043 Y80.119 E.01258
G1 X119.098 Y85.065 E.20863
G1 X119.632 Y85.065 E.01593
G1 X124.178 Y80.519 E.19176
G1 X124.312 Y80.919 E.01258
G1 X119.935 Y85.295 E.18463
G1 X119.935 Y85.829 E.01593
G1 X124.446 Y81.319 E.19029
G3 X124.565 Y81.733 I-4.453 J1.507 E.01287
G1 X119.935 Y86.364 E.19533
G1 X119.935 Y86.898 E.01593
G1 X124.684 Y82.149 E.20033
G1 X124.803 Y82.564 E.01289
G1 X119.935 Y87.432 E.20533
G1 X119.935 Y87.966 E.01593
G1 X124.918 Y82.983 E.21019
G1 X125.024 Y83.411 E.01315
G1 X119.935 Y88.5 E.21467
G1 X119.935 Y89.034 E.01593
G1 X125.129 Y83.84 E.21909
G1 X125.225 Y84.278 E.01337
G1 X119.935 Y89.568 E.22316
G1 X119.935 Y90.102 E.01593
G1 X125.321 Y84.716 E.2272
G1 X125.403 Y85.168 E.0137
G1 X119.935 Y90.636 E.23067
G1 X119.935 Y91.17 E.01593
G1 X125.485 Y85.62 E.23413
G1 X125.567 Y86.072 E.0137
G1 X119.935 Y91.704 E.2376
G1 X119.935 Y92.238 E.01593
G1 X125.644 Y86.529 E.24084
G1 X125.707 Y87 E.01419
G1 X119.935 Y92.772 E.24347
G1 X119.935 Y93.306 E.01593
G1 X125.769 Y87.472 E.2461
G1 X125.832 Y87.944 E.01419
G1 X119.935 Y93.84 E.24873
G1 X119.935 Y94.374 E.01593
G1 X125.885 Y88.425 E.25097
G1 X125.931 Y88.913 E.01462
G1 X119.935 Y94.908 E.25292
G1 X119.935 Y95.442 E.01593
G1 X125.969 Y89.409 E.25452
G1 X126.003 Y89.908 E.01494
G1 X119.935 Y95.976 E.25597
G1 X119.935 Y96.51 E.01593
G1 X126.022 Y90.423 E.25678
G1 X126.039 Y90.941 E.01545
G1 X119.935 Y97.044 E.25747
G1 X119.935 Y97.578 E.01593
G1 X126.055 Y91.459 E.25815
G3 X126.062 Y91.985 I-7.114 J.367 E.01571
G1 X119.766 Y98.282 E.26563
M204 S10000
G1 X113.061 Y119.94 F42000
G1 F6355.595
M204 S6000
G2 X116.57 Y116.386 I-100.716 J-102.976 E.14899
G2 X118.909 Y113.558 I-34.32 J-30.756 E.10951
G1 X111.547 Y120.919 E.31056
G1 X110.148 Y121.912 E.05115
G1 X109.779 Y122.154 E.01319
G1 X120.151 Y111.782 E.43755
G1 X121.042 Y110.356 E.05015
G1 X108.366 Y123.032 E.53473
G1 X107.13 Y123.735 E.04243
G1 X121.733 Y109.132 E.61603
G2 X122.289 Y108.041 I-14.438 J-8.055 E.03653
G1 X106.039 Y124.291 E.68552
G3 X105.016 Y124.78 I-5.601 J-10.41 E.03382
G1 X122.786 Y107.01 E.74963
G1 X123.204 Y106.059 E.03098
G1 X104.05 Y125.212 E.80798
G3 X103.146 Y125.583 I-5.466 J-12.057 E.02916
G1 X123.579 Y105.149 E.86198
G2 X123.902 Y104.292 I-16.202 J-6.596 E.02733
G1 X102.295 Y125.899 E.91148
G3 X101.476 Y126.184 I-4.254 J-10.906 E.02587
G1 X124.18 Y103.48 E.95775
G1 X124.436 Y102.69 E.02476
G1 X100.683 Y126.444 E1.00202
G3 X99.932 Y126.66 I-2.842 J-8.449 E.0233
G1 X124.664 Y101.928 E1.04331
G1 X124.863 Y101.195 E.02266
G1 X99.191 Y126.867 E1.08297
G3 X98.477 Y127.047 I-2.218 J-7.308 E.02196
G1 X125.052 Y100.472 E1.12106
G1 X125.203 Y99.787 E.02093
G1 X97.785 Y127.204 E1.15662
G3 X97.097 Y127.358 I-2.433 J-9.254 E.02104
G1 X125.355 Y99.101 E1.19202
G2 X125.482 Y98.44 I-8.855 J-2.05 E.0201
G1 X96.438 Y127.483 E1.2252
G3 X95.795 Y127.593 I-2.428 J-12.321 E.01948
G1 X125.594 Y97.794 E1.25708
G1 X125.692 Y97.162 E.01908
G1 X95.165 Y127.689 E1.28781
G1 X94.554 Y127.766 E.01835
G1 X125.767 Y96.553 E1.31672
G1 X125.838 Y95.948 E.01817
G1 X93.944 Y127.842 E1.34546
G3 X93.348 Y127.903 I-.938 J-6.172 E.01786
G1 X125.909 Y95.343 E1.37357
G2 X125.949 Y94.769 I-5.946 J-.704 E.01717
G1 X92.77 Y127.948 E1.39966
G1 X92.192 Y127.992 E.0173
G1 X125.988 Y94.195 E1.42572
G1 X126.028 Y93.622 E.01714
G1 X91.627 Y128.022 E1.45119
G1 X91.078 Y128.038 E.0164
G1 X126.046 Y93.07 E1.47514
G2 X126.059 Y92.522 I-10.598 J-.537 E.01634
G1 X90.528 Y128.054 E1.4989
G3 X89.985 Y128.063 I-.397 J-7.325 E.01621
G1 X119.112 Y98.935 E1.22875
G1 X118.578 Y98.935 E.01593
G1 X89.455 Y128.058 E1.22856
G3 X88.934 Y128.045 I-.043 J-8.521 E.01554
G1 X118.044 Y98.935 E1.228
G1 X117.51 Y98.935 E.01593
G1 X88.421 Y128.025 E1.22715
G3 X87.908 Y128.003 I.053 J-7.359 E.0153
G1 X116.976 Y98.935 E1.22624
G1 X116.442 Y98.935 E.01593
G1 X87.411 Y127.966 E1.22467
G1 X86.914 Y127.929 E.01487
G1 X115.908 Y98.935 E1.22311
G1 X115.374 Y98.935 E.01593
G1 X86.425 Y127.885 E1.22123
G1 X85.941 Y127.834 E.01449
G1 X114.84 Y98.935 E1.21909
G1 X114.306 Y98.935 E.01593
G1 X85.468 Y127.773 E1.21651
G1 X85.001 Y127.706 E.01408
G1 X113.772 Y98.935 E1.2137
G1 X113.238 Y98.935 E.01593
G1 X84.534 Y127.639 E1.21088
G1 X84.066 Y127.573 E.01408
G1 X112.704 Y98.935 E1.20807
G1 X112.17 Y98.935 E.01593
G1 X83.616 Y127.489 E1.20455
G1 X83.166 Y127.405 E.01365
G1 X111.636 Y98.935 E1.20099
G1 X111.102 Y98.935 E.01593
G1 X82.716 Y127.321 E1.19743
G3 X82.281 Y127.222 I.921 J-5.054 E.01331
G1 X110.568 Y98.935 E1.19326
G1 X110.065 Y98.935 E.015
G1 X110.065 Y98.904 E.00093
G1 X81.848 Y127.121 E1.19031
G1 X81.415 Y127.02 E.01327
G1 X110.065 Y98.37 E1.20859
G1 X110.065 Y97.836 E.01593
G1 X80.982 Y126.919 E1.22686
G1 X80.566 Y126.801 E.0129
M73 P77 R8
G1 X110.065 Y97.302 E1.24441
G1 X110.065 Y96.768 E.01593
G1 X80.15 Y126.683 E1.26195
G1 X79.734 Y126.565 E.0129
G1 X110.065 Y96.234 E1.2795
G1 X110.065 Y95.7 E.01593
G1 X79.318 Y126.446 E1.29704
G1 X78.917 Y126.313 E.0126
G1 X110.065 Y95.166 E1.31396
G1 X110.065 Y94.632 E.01593
G1 X78.516 Y126.18 E1.33088
G1 X78.115 Y126.047 E.0126
G1 X110.065 Y94.098 E1.34779
G1 X110.065 Y93.564 E.01593
G1 X77.724 Y125.905 E1.36432
G1 X77.337 Y125.758 E.01234
G1 X110.065 Y93.03 E1.38063
G1 X110.065 Y92.496 E.01593
G1 X76.95 Y125.61 E1.39694
G1 X76.564 Y125.463 E.01234
G1 X110.065 Y91.962 E1.41325
G1 X110.065 Y91.428 E.01593
G1 X76.182 Y125.31 E1.42935
G1 X75.807 Y125.151 E.01215
G1 X110.065 Y90.894 E1.44517
G1 X110.065 Y90.36 E.01593
G1 X75.433 Y124.991 E1.46093
G1 X75.066 Y124.824 E.01203
M73 P77 R7
G1 X110.065 Y89.826 E1.47641
G1 X110.065 Y89.291 E.01593
G1 X74.699 Y124.657 E1.4919
G3 X74.341 Y124.481 I2.201 J-4.924 E.0119
G1 X110.065 Y88.757 E1.50699
G1 X110.065 Y88.223 E.01593
G1 X73.985 Y124.303 E1.522
G1 X73.63 Y124.125 E.01187
G1 X110.065 Y87.689 E1.53702
G1 X110.065 Y87.155 E.01593
G1 X73.274 Y123.946 E1.55203
G3 X72.924 Y123.762 I1.747 J-3.725 E.01179
G1 X110.065 Y86.621 E1.56676
G1 X110.065 Y86.087 E.01593
G1 X72.583 Y123.569 E1.58118
G1 X72.241 Y123.377 E.0117
G1 X110.065 Y85.553 E1.5956
G1 X110.065 Y85.065 E.01457
G1 X110.553 Y85.065 E.01457
G1 X121.378 Y74.24 E.45662
G1 X121.183 Y73.901 E.01167
G1 X71.899 Y123.185 E2.07905
G3 X71.558 Y122.992 I1.838 J-3.648 E.01169
G1 X120.989 Y73.561 E2.08524
G2 X120.79 Y73.226 I-3.588 J1.906 E.01163
G1 X71.23 Y122.786 E2.09068
G1 X70.902 Y122.58 E.01156
G1 X120.582 Y72.9 E2.09575
G1 X120.373 Y72.574 E.01154
G1 X70.573 Y122.374 E2.10081
G1 X70.245 Y122.169 E.01156
G1 X120.165 Y72.248 E2.10588
G1 X119.957 Y71.922 E.01154
G1 X69.923 Y121.957 E2.1107
G1 X69.605 Y121.741 E.01147
G1 X119.741 Y71.605 E2.11497
G1 X119.522 Y71.289 E.01145
G1 X69.288 Y121.523 E2.11912
G1 X68.979 Y121.299 E.01141
G1 X119.301 Y70.977 E2.12284
G1 X119.076 Y70.668 E.0114
G1 X68.669 Y121.074 E2.12638
G1 X68.36 Y120.85 E.01141
G1 X118.85 Y70.359 E2.12993
G2 X118.615 Y70.06 I-4.097 J2.98 E.01135
G1 X68.06 Y120.615 E2.13266
G1 X67.762 Y120.38 E.01134
G1 X118.379 Y69.762 E2.1353
G1 X118.144 Y69.464 E.01134
G1 X67.464 Y120.144 E2.13794
G1 X67.165 Y119.908 E.01134
G1 X91.488 Y95.585 E1.02605
G3 X90.726 Y95.813 I-1.499 J-3.63 E.02375
G1 X66.871 Y119.669 E1.00635
G1 X66.584 Y119.421 E.01129
G1 X90.123 Y95.882 E.993
G3 X89.609 Y95.862 I-.151 J-2.776 E.01537
G1 X66.298 Y119.173 E.98338
G1 X66.011 Y118.926 E.01129
G1 X89.149 Y95.788 E.97605
G1 X89.069 Y95.773 E.00242
G3 X88.732 Y95.671 I.883 J-3.553 E.01052
G1 X65.732 Y118.672 E.97027
G1 X65.457 Y118.412 E.01127
G1 X88.35 Y95.518 E.96577
G3 X88.002 Y95.333 I13.763 J-26.221 E.01174
G1 X65.182 Y118.153 E.96267
G1 X64.907 Y117.894 E.01127
G1 X87.681 Y95.118 E.96075
M73 P78 R7
G3 X87.389 Y94.878 I1.592 J-2.23 E.01129
G1 X64.632 Y117.635 E.95999
G3 X64.367 Y117.366 I3.473 J-3.69 E.01127
G1 X87.122 Y94.611 E.9599
G3 X86.881 Y94.318 I2.78 J-2.53 E.01132
G1 X64.102 Y117.097 E.96091
G3 X63.842 Y116.823 I4.344 J-4.41 E.01127
G1 X86.665 Y93.994 E.96292
G3 X86.481 Y93.65 I3.294 J-1.973 E.01166
G1 X63.585 Y116.546 E.96589
G1 X63.328 Y116.269 E.01127
G1 X86.329 Y93.268 E.97027
G3 X86.212 Y92.851 I2.143 J-.826 E.01294
G1 X63.073 Y115.99 E.97609
G1 X62.828 Y115.701 E.0113
G1 X86.138 Y92.391 E.98334
G3 X86.119 Y91.876 I2.698 J-.357 E.0154
G1 X62.582 Y115.413 E.9929
G1 X62.336 Y115.124 E.0113
G1 X86.186 Y91.275 E1.00611
G3 X86.414 Y90.512 I3.914 J.756 E.02377
G1 X62.091 Y114.836 E1.0261
G3 X61.852 Y114.541 I3.264 J-2.883 E.01133
G1 X112.537 Y63.856 E2.13814
G1 X112.836 Y64.091 E.01134
G1 X88.512 Y88.414 E1.02607
G3 X89.274 Y88.187 I1.499 J3.63 E.02375
G1 X113.129 Y64.331 E1.00635
G1 X113.418 Y64.577 E.0113
G1 X89.877 Y88.118 E.9931
G3 X90.391 Y88.138 I.154 J2.725 E.01538
G1 X113.707 Y64.822 E.98358
G1 X113.989 Y65.074 E.01128
G1 X90.852 Y88.211 E.97604
G1 X90.932 Y88.227 E.00244
G3 X91.268 Y88.329 I-.852 J3.44 E.01049
G1 X114.27 Y65.327 E.97034
G3 X114.547 Y65.584 I-3.331 J3.859 E.01127
G1 X91.65 Y88.482 E.96592
G3 X91.998 Y88.667 I-13.274 J25.289 E.01174
G1 X114.819 Y65.846 E.96271
G1 X115.091 Y66.108 E.01127
G1 X92.319 Y88.882 E.96066
G3 X92.611 Y89.122 I-19.087 J23.521 E.01129
G1 X115.363 Y66.371 E.95977
G1 X115.634 Y66.633 E.01127
G1 X92.882 Y89.394 E.95998
G3 X93.119 Y89.682 I-31.973 J26.482 E.01113
G1 X115.894 Y66.907 E.96077
G1 X116.153 Y67.182 E.01127
G1 X93.336 Y90.007 E.96271
G3 X93.519 Y90.351 I-36.452 J19.593 E.01163
G1 X116.412 Y67.457 E.96577
G1 X116.671 Y67.732 E.01127
G1 X93.671 Y90.732 E.97025
G3 X93.788 Y91.149 I-2.145 J.827 E.01294
G1 X116.926 Y68.011 E.97607
G1 X117.174 Y68.298 E.01129
G1 X93.862 Y91.609 E.98339
G3 X93.881 Y92.124 I-2.698 J.357 E.0154
G1 X117.421 Y68.584 E.99303
G1 X117.668 Y68.871 E.01129
G1 X93.814 Y92.726 E1.00631
G3 X93.585 Y93.488 I-3.911 J-.756 E.02378
G1 X118.029 Y69.044 E1.03116
M204 S10000
G1 X105.785 Y59.393 F42000
G1 F6355.595
M204 S6000
G1 X68.935 Y96.243 E1.55449
G1 X68.935 Y95.709 E.01593
G1 X105.302 Y59.342 E1.53411
G1 X104.932 Y59.178 E.01207
G1 X68.935 Y95.175 E1.51852
G1 X68.935 Y94.641 E.01593
G1 X104.562 Y59.013 E1.50293
G1 X104.193 Y58.849 E.01207
G1 X68.935 Y94.107 E1.48734
G1 X68.935 Y93.573 E.01593
G1 X103.816 Y58.692 E1.47146
G1 X103.433 Y58.541 E.01228
G1 X68.935 Y93.039 E1.45529
G1 X68.935 Y92.505 E.01593
G1 X103.05 Y58.39 E1.43913
G1 X102.667 Y58.239 E.01228
G1 X68.935 Y91.971 E1.42296
G1 X68.935 Y91.436 E.01593
G1 X102.279 Y58.093 E1.40661
G1 X101.882 Y57.956 E.01253
G1 X68.935 Y90.902 E1.38985
M73 P79 R7
G1 X68.935 Y90.368 E.01593
G1 X101.485 Y57.819 E1.37309
G1 X101.087 Y57.682 E.01253
G1 X68.935 Y89.834 E1.35633
G1 X68.935 Y89.3 E.01593
G1 X100.678 Y57.557 E1.33908
G1 X100.268 Y57.433 E.01277
G1 X68.935 Y88.766 E1.32179
G1 X68.935 Y88.232 E.01593
G1 X99.859 Y57.309 E1.3045
G1 X99.438 Y57.195 E.01299
G1 X68.935 Y87.698 E1.28676
G1 X68.935 Y87.164 E.01593
G1 X99.018 Y57.082 E1.26903
G2 X98.588 Y56.977 I-1.922 J6.979 E.01319
G1 X68.501 Y87.065 E1.26923
G1 X67.967 Y87.065 E.01593
G1 X98.156 Y56.875 E1.27356
G1 X97.725 Y56.772 E.01323
G1 X67.433 Y87.065 E1.27789
G1 X66.898 Y87.065 E.01593
G1 X97.283 Y56.68 E1.28176
G2 X96.837 Y56.592 I-1.492 J6.337 E.01355
G1 X66.364 Y87.065 E1.2855
G1 X65.83 Y87.065 E.01593
G1 X96.382 Y56.514 E1.2888
G1 X95.926 Y56.435 E.0138
G1 X65.296 Y87.065 E1.2921
G1 X64.762 Y87.065 E.01593
G1 X95.47 Y56.357 E1.2954
G2 X95.005 Y56.288 I-1.026 J5.317 E.01403
G1 X64.228 Y87.065 E1.2983
G1 X63.694 Y87.065 E.01593
G1 X94.531 Y56.228 E1.30085
G1 X94.057 Y56.168 E.01425
G1 X63.16 Y87.065 E1.30339
G1 X62.626 Y87.065 E.01593
G1 X93.573 Y56.118 E1.30548
G1 X93.08 Y56.077 E.01475
G1 X62.092 Y87.065 E1.30722
G1 X61.558 Y87.065 E.01593
G1 X92.587 Y56.036 E1.30896
G1 X92.095 Y55.994 E.01475
G1 X53.999 Y94.09 E1.60707
G1 X54.035 Y94.588 E.01488
G1 X61.065 Y87.558 E.29654
G1 X61.065 Y88.092 E.01593
G1 X54.072 Y95.085 E.295
G2 X54.118 Y95.573 I5.621 J-.284 E.01463
G1 X61.065 Y88.626 E.29306
G1 X61.065 Y89.16 E.01593
G1 X54.174 Y96.051 E.2907
G1 X54.23 Y96.529 E.01436
G1 X61.065 Y89.694 E.28833
G1 X61.065 Y90.228 E.01593
G1 X54.286 Y97.007 E.28597
G2 X54.356 Y97.471 I6.259 J-.706 E.014
G1 X61.065 Y90.762 E.28302
G1 X61.065 Y91.296 E.01593
G1 X54.427 Y97.934 E.27999
G2 X54.51 Y98.385 I7.42 J-1.121 E.0137
G1 X61.065 Y91.83 E.27652
G1 X61.065 Y92.364 E.01593
G1 X54.594 Y98.835 E.27298
G2 X54.68 Y99.283 I5.447 J-.813 E.01361
G1 X61.065 Y92.898 E.26935
G1 X61.065 Y93.433 E.01593
G1 X54.78 Y99.718 E.26514
G1 X54.879 Y100.152 E.01329
G1 X61.065 Y93.967 E.26093
G1 X61.065 Y94.501 E.01593
G1 X54.979 Y100.586 E.25673
G2 X55.083 Y101.017 I4.971 J-.969 E.01321
G1 X61.065 Y95.035 E.25235
G1 X61.065 Y95.569 E.01593
G1 X55.198 Y101.435 E.24748
G1 X55.314 Y101.854 E.01295
G1 X61.065 Y96.103 E.24261
G1 X61.065 Y96.637 E.01593
G1 X55.429 Y102.272 E.23773
G1 X55.56 Y102.676 E.01265
G1 X61.3 Y96.935 E.24217
G1 X61.834 Y96.935 E.01593
G1 X55.69 Y103.079 E.25919
G1 X55.821 Y103.483 E.01265
G1 X62.368 Y96.935 E.27621
G1 X62.902 Y96.935 E.01593
G1 X55.951 Y103.886 E.29323
G2 X56.094 Y104.277 I4.784 J-1.527 E.01242
G1 X63.436 Y96.935 E.30973
G1 X63.97 Y96.935 E.01593
G1 X56.239 Y104.667 E.32617
G1 X56.383 Y105.057 E.0124
G1 X64.505 Y96.935 E.34262
G1 X65.039 Y96.935 E.01593
G1 X56.536 Y105.438 E.3587
G1 X56.69 Y105.818 E.01223
G1 X65.573 Y96.935 E.37473
G1 X66.107 Y96.935 E.01593
G1 X56.85 Y106.192 E.39048
G1 X57.016 Y106.56 E.01205
G1 X66.641 Y96.935 E.40603
M73 P80 R7
G1 X67.175 Y96.935 E.01593
G1 X57.181 Y106.929 E.42158
G1 X57.347 Y107.297 E.01205
G1 X67.709 Y96.935 E.43712
G1 X68.243 Y96.935 E.01593
G1 X57.516 Y107.662 E.45251
G1 X57.695 Y108.017 E.01187
G1 X106.015 Y59.698 E2.03837
G1 X106.371 Y59.875 E.01188
G1 X57.873 Y108.373 E2.04588
G1 X58.052 Y108.728 E.01187
G1 X106.727 Y60.053 E2.05338
G3 X107.075 Y60.239 I-1.776 J3.719 E.01177
G1 X58.24 Y109.074 E2.0601
G1 X58.431 Y109.417 E.01171
G1 X107.417 Y60.431 E2.06647
G1 X107.76 Y60.623 E.0117
G1 X58.622 Y109.76 E2.07285
G1 X58.814 Y110.102 E.01171
G1 X108.102 Y60.814 E2.07922
M73 P80 R6
G3 X108.442 Y61.008 I-2.446 J4.678 E.01168
G1 X59.01 Y110.441 E2.08529
G1 X59.215 Y110.77 E.01156
G1 X108.774 Y61.211 E2.09065
G1 X109.106 Y61.413 E.01159
G1 X59.42 Y111.099 E2.096
G1 X59.625 Y111.428 E.01156
G1 X109.431 Y61.621 E2.1011
G1 X109.756 Y61.831 E.01152
G1 X59.83 Y111.757 E2.10614
G2 X60.044 Y112.077 I4.436 J-2.735 E.01149
G1 X110.078 Y62.043 E2.11069
G1 X110.396 Y62.259 E.01147
G1 X60.259 Y112.395 E2.11502
G2 X60.478 Y112.711 I5.275 J-3.43 E.01145
G1 X110.711 Y62.478 E2.11908
G1 X111.021 Y62.702 E.01141
G1 X60.702 Y113.021 E2.12272
G1 X60.925 Y113.331 E.01141
G1 X111.331 Y62.926 E2.12636
G3 X111.641 Y63.15 I-2.519 J3.799 E.01141
G1 X61.15 Y113.64 E2.12992
G1 X61.384 Y113.94 E.01135
G1 X111.939 Y63.385 E2.13266
G1 X112.238 Y63.621 E.01134
G1 X61.497 Y114.361 E2.1405
; CHANGE_LAYER
; Z_HEIGHT: 4.2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F6355.595
G1 X62.911 Y112.947 E-.76
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 21/42
; update layer progress
M73 L21
M991 S0 P20 ;notify layer change
; OBJECT_ID: 15
M204 S10000
G17
G3 Z4.4 I.639 J1.036 P1  F42000
G1 X90.561 Y95.88 Z4.4
G1 Z4.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F5895.652
M204 S6000
G3 X90.002 Y88.078 I-.561 J-3.881 E.41428
G1 X90.205 Y88.083 E.00654
G3 X90.62 Y95.871 I-.205 J3.916 E.36953
; WIPE_START
G1 X90.188 Y95.917 E-.16545
G1 X89.813 Y95.917 E-.14245
G1 X89.438 Y95.881 E-.14307
G1 X89.052 Y95.806 E-.14933
G1 X88.675 Y95.691 E-.14979
G1 X88.651 Y95.681 E-.00991
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X96.234 Y96.547 Z4.6 F42000
G1 X110.79 Y98.21 Z4.6
G1 Z4.2
G1 E.8 F1800
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6364.704
M204 S5000
G1 X110.79 Y85.79 E.36995
G1 X119.21 Y85.79 E.2508
G1 X119.21 Y98.21 E.36995
G1 X110.85 Y98.21 E.24902
; WIPE_START
M204 S6000
G1 X110.84 Y96.21 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X103.208 Y96.21 Z4.6 F42000
G1 X68.21 Y96.21 Z4.6
G1 Z4.2
G1 E.8 F1800
G1 F6364.704
M204 S5000
G1 X61.79 Y96.21 E.19123
G1 X61.79 Y87.79 E.2508
G1 X68.21 Y87.79 E.19123
G1 X68.21 Y96.15 E.24902
; WIPE_START
M204 S6000
G1 X66.21 Y96.169 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X69.762 Y89.413 Z4.6 F42000
G1 X87.71 Y55.279 Z4.6
G1 Z4.2
G1 E.8 F1800
G1 F6364.704
M204 S5000
G1 X87.71 Y51.21 E.12119
G1 X92.29 Y51.21 E.13642
G1 X92.29 Y55.28 E.12122
G3 X86.076 Y55.42 I-2.279 J36.718 E6.69986
G3 X87.65 Y55.283 I4.406 J41.473 E.04707
; WIPE_START
M204 S6000
G1 X87.68 Y53.283 E-.76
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
            G0 Z4.6 F4000
            G39.3 S1
            G0 Z4.6 F4000
            G392 S0
          
        M623
    
    M623
M623
; SKIPPABLE_END




G1 X112.422 Y63.096 F42000
G1 Z4.2
G1 E.8 F1800
; FEATURE: Top surface
G1 F6364.704
M204 S2000
G1 X118.908 Y69.582 E.27323
; WIPE_START
M204 S6000
G1 X117.494 Y68.168 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X120.31 Y71.517 Z4.6 F42000
G1 Z4.2
G1 E.8 F1800
G1 F6364.704
M204 S2000
G1 X110.482 Y61.689 E.41403
; WIPE_START
M204 S6000
G1 X111.896 Y63.103 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X108.996 Y60.736 Z4.6 F42000
G1 Z4.2
G1 E.8 F1800
G1 F6364.704
M204 S2000
G1 X121.263 Y73.003 E.51674
; WIPE_START
M204 S6000
G1 X119.849 Y71.589 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X122.001 Y74.274 Z4.6 F42000
G1 Z4.2
G1 E.8 F1800
M73 P81 R6
G1 F6364.704
M204 S2000
G1 X107.726 Y60 E.60129
; WIPE_START
M204 S6000
G1 X109.141 Y61.414 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X106.588 Y59.395 Z4.6 F42000
G1 Z4.2
G1 E.8 F1800
G1 F6364.704
M204 S2000
G1 X122.605 Y75.411 E.67468
G1 X123.112 Y76.452
G1 X105.545 Y58.885 E.73997
G1 X104.572 Y58.445
G1 X123.552 Y77.426 E.79953
G1 X123.937 Y78.344
G1 X103.656 Y58.062 E.85435
G1 X102.786 Y57.725
G1 X124.275 Y79.215 E.90523
G1 X124.574 Y80.047
G1 X101.953 Y57.426 E.9529
G1 X101.153 Y57.159
G1 X124.839 Y80.845 E.99774
G1 X125.078 Y81.617
G1 X100.382 Y56.922 E1.04027
G1 X99.638 Y56.711
G1 X125.29 Y82.363 E1.08058
G1 X125.478 Y83.084
G1 X98.915 Y56.521 E1.11895
G1 X98.214 Y56.354
G1 X125.648 Y83.788 E1.15564
G1 X125.799 Y84.472
G1 X97.53 Y56.203 E1.1908
G1 X96.862 Y56.067
G1 X125.931 Y85.137 E1.22455
G1 X126.051 Y85.791
G1 X96.21 Y55.949 E1.25707
G1 X95.574 Y55.846
G1 X126.155 Y86.428 E1.28821
G1 X126.246 Y87.051
G1 X94.948 Y55.754 E1.31838
G1 X94.337 Y55.676
G1 X126.324 Y87.663 E1.34746
G1 X126.391 Y88.263
G1 X93.737 Y55.609 E1.37552
G1 X93.148 Y55.554
G1 X126.446 Y88.852 E1.40265
G1 X126.49 Y89.429
G1 X92.57 Y55.508 E1.42889
; WIPE_START
M204 S6000
G1 X93.984 Y56.922 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X92.083 Y51.822 Z4.6 F42000
G1 Z4.2
G1 E.8 F1800
G1 F6364.704
M204 S2000
G1 X91.678 Y51.417 E.01703
G1 X91.145 Y51.417
G1 X92.083 Y52.355 E.0395
G1 X92.083 Y52.888
G1 X90.612 Y51.417 E.06196
G1 X90.078 Y51.417
G1 X92.083 Y53.422 E.08442
G1 X92.083 Y53.955
G1 X89.545 Y51.417 E.10689
G1 X89.012 Y51.417
G1 X92.083 Y54.488 E.12935
G1 X92.083 Y55.021
G1 X88.479 Y51.417 E.15181
G1 X87.945 Y51.417
G1 X126.528 Y90 E1.62526
G1 X126.554 Y90.559
G1 X87.917 Y51.923 E1.62754
G1 X87.917 Y52.456
G1 X126.57 Y91.109 E1.62823
G1 X126.58 Y91.652
G1 X87.917 Y52.989 E1.62865
G1 X87.917 Y53.522
G1 X126.582 Y92.187 E1.62873
G1 X126.575 Y92.714
G1 X87.917 Y54.056 E1.62845
G1 X87.917 Y54.589
G1 X118.911 Y85.583 E1.3056
G1 X118.378 Y85.583
G1 X87.917 Y55.122 E1.28314
G1 X87.746 Y55.484
G1 X117.845 Y85.583 E1.2679
G1 X117.311 Y85.583
G1 X87.252 Y55.523 E1.26626
G1 X86.757 Y55.562
G1 X116.778 Y85.583 E1.26462
G1 X116.245 Y85.583
G1 X86.271 Y55.609 E1.26262
G1 X85.791 Y55.662
G1 X115.712 Y85.583 E1.26038
G1 X115.178 Y85.583
G1 X85.315 Y55.719 E1.258
G1 X84.847 Y55.784
G1 X114.645 Y85.583 E1.25524
G1 X114.112 Y85.583
G1 X84.382 Y55.853 E1.25236
G1 X83.923 Y55.927
G1 X113.579 Y85.583 E1.24922
G1 X113.045 Y85.583
G1 X83.469 Y56.006 E1.24588
G1 X83.02 Y56.09
G1 X112.512 Y85.583 E1.24235
G1 X111.979 Y85.583
G1 X82.577 Y56.18 E1.23855
G1 X82.137 Y56.274
G1 X111.446 Y85.583 E1.23463
G1 X110.912 Y85.583
G1 X81.701 Y56.371 E1.23052
G1 X81.272 Y56.475
G1 X110.583 Y85.786 E1.23472
G1 X110.583 Y86.319
G1 X80.846 Y56.583 E1.25263
G1 X80.424 Y56.694
G1 X110.583 Y86.853 E1.27042
G1 X110.583 Y87.386
G1 X80.007 Y56.811 E1.28797
G1 X79.593 Y56.93
G1 X110.583 Y87.919 E1.30543
G1 X110.583 Y88.452
G1 X79.185 Y57.055 E1.32261
G1 X78.778 Y57.181
G1 X110.583 Y88.986 E1.33976
G1 X110.583 Y89.519
G1 X78.378 Y57.314 E1.35662
G1 X77.98 Y57.45
G1 X110.583 Y90.052 E1.37335
G1 X110.583 Y90.586
G1 X77.587 Y57.589 E1.38995
G1 X77.197 Y57.733
G1 X110.583 Y91.119 E1.40637
G1 X110.583 Y91.652
G1 X76.81 Y57.879 E1.42266
G1 X76.428 Y58.03
G1 X110.583 Y92.185 E1.43876
G1 X110.583 Y92.719
G1 X76.048 Y58.184 E1.45477
G1 X75.673 Y58.342
G1 X110.583 Y93.252 E1.47057
G1 X110.583 Y93.785
G1 X75.3 Y58.502 E1.48628
G1 X74.931 Y58.667
G1 X110.583 Y94.318 E1.50181
G1 X110.583 Y94.852
G1 X74.565 Y58.834 E1.51723
G1 X74.204 Y59.006
G1 X110.583 Y95.385 E1.53245
G1 X110.583 Y95.918
G1 X73.844 Y59.179 E1.54762
G1 X73.488 Y59.357
G1 X110.583 Y96.451 E1.56259
G1 X110.583 Y96.985
G1 X73.136 Y59.538 E1.57742
G1 X72.787 Y59.722
G1 X110.583 Y97.518 E1.59214
G1 X110.583 Y98.051
G1 X72.441 Y59.909 E1.60672
; WIPE_START
M204 S6000
M73 P82 R6
G1 X73.855 Y61.323 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X80.384 Y65.276 Z4.6 F42000
G1 X126.561 Y93.233 Z4.6
G1 Z4.2
G1 E.8 F1800
G1 F6364.704
M204 S2000
G1 X119.417 Y86.089 E.30094
G1 X119.417 Y86.622
G1 X126.54 Y93.745 E.30003
G1 X126.512 Y94.25
G1 X119.417 Y87.155 E.29885
G1 X119.417 Y87.689
G1 X126.478 Y94.75 E.29744
G1 X126.438 Y95.242
G1 X119.417 Y88.222 E.29574
G1 X119.417 Y88.755
G1 X126.39 Y95.728 E.29372
G1 X126.339 Y96.21
G1 X119.417 Y89.288 E.29158
G1 X119.417 Y89.822
G1 X126.281 Y96.685 E.28913
G1 X126.217 Y97.155
G1 X119.417 Y90.355 E.28645
G1 X119.417 Y90.888
G1 X126.148 Y97.619 E.28354
G1 X126.074 Y98.078
G1 X119.417 Y91.421 E.28041
G1 X119.417 Y91.955
G1 X125.993 Y98.53 E.27699
G1 X125.91 Y98.98
G1 X119.417 Y92.488 E.27349
G1 X119.417 Y93.021
G1 X125.821 Y99.425 E.26974
G1 X125.727 Y99.864
G1 X119.417 Y93.554 E.26579
G1 X119.417 Y94.088
G1 X125.629 Y100.299 E.26165
G1 X125.526 Y100.729
G1 X119.417 Y94.621 E.25731
G1 X119.417 Y95.154
G1 X125.417 Y101.154 E.25272
G1 X125.306 Y101.577
G1 X119.417 Y95.687 E.24807
G1 X119.417 Y96.221
G1 X125.191 Y101.994 E.2432
G1 X125.071 Y102.407
G1 X119.417 Y96.754 E.23815
G1 X119.417 Y97.287
G1 X124.945 Y102.815 E.23285
G1 X124.819 Y103.222
G1 X119.417 Y97.821 E.22753
G1 X119.417 Y98.354
G1 X124.687 Y103.623 E.22198
G1 X124.551 Y104.021
G1 X118.948 Y98.417 E.23603
G1 X118.414 Y98.417
G1 X124.41 Y104.413 E.25256
G1 X124.268 Y104.804
G1 X117.881 Y98.417 E.26905
G1 X117.348 Y98.417
G1 X124.121 Y105.191 E.28532
G1 X123.971 Y105.573
G1 X116.815 Y98.417 E.30144
G1 X116.281 Y98.417
G1 X123.817 Y105.952 E.31741
G1 X123.659 Y106.328
G1 X115.748 Y98.417 E.33324
G1 X115.215 Y98.417
G1 X123.498 Y106.7 E.34892
G1 X123.333 Y107.069
G1 X114.682 Y98.417 E.36442
G1 X114.148 Y98.417
G1 X123.166 Y107.435 E.37987
G1 X122.996 Y107.798
G1 X113.615 Y98.417 E.39514
G1 X113.082 Y98.417
G1 X122.821 Y108.157 E.41026
G1 X122.643 Y108.512
G1 X112.549 Y98.417 E.42524
G1 X112.015 Y98.417
G1 X122.463 Y108.865 E.44008
G1 X122.278 Y109.213
G1 X111.482 Y98.417 E.45477
G1 X110.949 Y98.417
G1 X122.091 Y109.559 E.46935
G1 X121.902 Y109.903
G1 X72.097 Y60.099 E2.09798
G1 X71.757 Y60.292
G1 X121.709 Y110.244 E2.10419
G1 X121.512 Y110.581
G1 X71.419 Y60.488 E2.11015
G1 X71.087 Y60.688
G1 X121.313 Y110.914 E2.11575
G1 X121.11 Y111.245
G1 X70.755 Y60.89 E2.12121
G1 X70.427 Y61.095
G1 X120.904 Y111.572 E2.12633
G1 X120.696 Y111.897
G1 X70.102 Y61.303 E2.13127
G1 X69.781 Y61.515
G1 X120.486 Y112.22 E2.13592
G1 X120.272 Y112.54
G1 X69.46 Y61.728 E2.14041
G1 X69.145 Y61.946
G1 X120.055 Y112.856 E2.14454
G1 X119.835 Y113.169
G1 X68.831 Y62.165 E2.14853
M73 P82 R5
G1 X68.522 Y62.389
G1 X119.612 Y113.479 E2.15216
G1 X119.386 Y113.787
G1 X68.213 Y62.613 E2.15565
G1 X67.909 Y62.843
G1 X119.157 Y114.091 E2.15882
M73 P83 R5
G1 X118.927 Y114.394
G1 X67.606 Y63.074 E2.16185
G1 X67.308 Y63.309
G1 X118.693 Y114.693 E2.16457
G1 X118.456 Y114.99
G1 X93.872 Y90.406 E1.03559
G1 X94.105 Y91.172
G1 X118.215 Y115.282 E1.01564
G1 X117.973 Y115.574
G1 X94.135 Y91.735 E1.00418
G1 X94.135 Y92.268
G1 X117.728 Y115.862 E.99386
G1 X117.48 Y116.147
G1 X94.114 Y92.781 E.98427
G1 X94.009 Y93.209
G1 X117.229 Y116.429 E.97815
G1 X116.975 Y116.708
G1 X93.868 Y93.602 E.97335
G1 X93.698 Y93.965
G1 X116.72 Y116.987 E.96979
G1 X116.461 Y117.261
G1 X93.5 Y94.3 E.96722
G1 X93.276 Y94.609
G1 X116.199 Y117.532 E.96561
G1 X115.934 Y117.8
G1 X93.027 Y94.894 E.96493
G1 X92.756 Y95.155
G1 X115.667 Y118.067 E.96512
G1 X115.397 Y118.33
G1 X92.459 Y95.392 E.96625
G1 X92.139 Y95.605
G1 X115.124 Y118.59 E.96825
G1 X114.848 Y118.848
G1 X91.791 Y95.79 E.9713
G1 X91.413 Y95.946
G1 X114.569 Y119.102 E.97543
G1 X114.288 Y119.354
G1 X91.004 Y96.07 E.98083
G1 X90.554 Y96.153
G1 X114.005 Y119.604 E.98788
G1 X113.719 Y119.851
G1 X90.012 Y96.144 E.99865
G1 X89.491 Y96.157
G1 X113.429 Y120.095 E1.00837
G1 X113.136 Y120.335
G1 X88.818 Y96.017 E1.02438
G1 X87.884 Y95.616
G1 X112.842 Y120.574 E1.05134
; WIPE_START
M204 S6000
G1 X111.427 Y119.16 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X107.317 Y112.729 Z4.6 F42000
G1 X91.594 Y88.128 Z4.6
G1 Z4.2
G1 E.8 F1800
G1 F6364.704
M204 S2000
G1 X67.01 Y63.544 E1.03559
G1 X66.717 Y63.784
G1 X90.828 Y87.895 E1.01564
G1 X90.264 Y87.865
G1 X66.427 Y64.027 E1.00415
G1 X66.139 Y64.273
G1 X89.732 Y87.865 E.99383
G1 X89.219 Y87.886
G1 X65.853 Y64.52 E.98428
G1 X65.571 Y64.772
G1 X88.791 Y87.991 E.97811
G1 X88.398 Y88.131
G1 X65.291 Y65.024 E.97339
G1 X65.013 Y65.28
G1 X88.035 Y88.302 E.96979
G1 X87.701 Y88.501
G1 X64.74 Y65.54 E.96722
G1 X64.468 Y65.801
G1 X87.391 Y88.724 E.96561
G1 X87.106 Y88.973
G1 X64.2 Y66.066 E.96493
G1 X63.933 Y66.333
G1 X86.845 Y89.245 E.96514
G1 X86.608 Y89.541
G1 X63.67 Y66.603 E.96626
G1 X63.41 Y66.876
G1 X86.396 Y89.862 E.96827
G1 X86.21 Y90.21
G1 X63.153 Y67.153 E.97126
G1 X62.898 Y67.431
G1 X86.054 Y90.587 E.97543
G1 X85.931 Y90.997
G1 X62.645 Y67.711 E.98089
G1 X62.396 Y67.995
G1 X85.848 Y91.447 E.98791
G1 X85.856 Y91.988
G1 X62.149 Y68.281 E.99866
G1 X61.905 Y68.571
G1 X85.843 Y92.508 E1.00836
G1 X85.983 Y93.182
G1 X61.664 Y68.863 E1.02442
G1 X61.426 Y69.159
G1 X86.383 Y94.115 E1.05127
; WIPE_START
M204 S6000
G1 X84.968 Y92.701 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X79.511 Y87.365 Z4.6 F42000
G1 X61.191 Y69.457 Z4.6
G1 Z4.2
G1 E.8 F1800
M73 P84 R5
G1 F6364.704
M204 S2000
G1 X112.544 Y120.81 E2.16322
G1 X112.244 Y121.042
G1 X60.958 Y69.756 E2.1604
G1 X60.727 Y70.059
G1 X111.94 Y121.272 E2.15731
G1 X111.633 Y121.498
G1 X60.5 Y70.366 E2.15393
G1 X60.278 Y70.676
G1 X111.325 Y121.724 E2.15036
G1 X111.013 Y121.945
G1 X60.055 Y70.987 E2.14658
G1 X59.837 Y71.302
G1 X110.698 Y122.163 E2.14252
G1 X110.38 Y122.379
G1 X59.621 Y71.62 E2.13821
G1 X59.409 Y71.94
G1 X110.06 Y122.591 E2.13366
G1 X109.737 Y122.801
G1 X59.2 Y72.265 E2.12884
G1 X58.992 Y72.59
G1 X109.41 Y123.008 E2.12385
G1 X109.08 Y123.212
G1 X58.788 Y72.919 E2.11856
G1 X58.587 Y73.252
G1 X108.747 Y123.412 E2.11296
G1 X108.412 Y123.61
G1 X58.39 Y73.588 E2.10717
G1 X58.195 Y73.926
G1 X108.073 Y123.804 E2.1011
G1 X107.732 Y123.996
G1 X58.003 Y74.268 E2.09479
G1 X57.816 Y74.613
G1 X107.388 Y124.185 E2.08821
G1 X107.04 Y124.371
G1 X57.629 Y74.96 E2.08142
G1 X57.446 Y75.311
G1 X106.689 Y124.553 E2.07433
G1 X106.334 Y124.731
G1 X57.267 Y75.665 E2.0669
G1 X57.092 Y76.022
G1 X105.978 Y124.909 E2.05931
G1 X105.617 Y125.081
G1 X68.417 Y87.881 E1.56703
G1 X68.417 Y88.415
G1 X105.253 Y125.25 E1.55169
G1 X104.885 Y125.415
G1 X68.417 Y88.948 E1.53617
G1 X68.417 Y89.481
G1 X104.515 Y125.579 E1.5206
G1 X104.141 Y125.738
G1 X68.417 Y90.014 E1.50485
G1 X68.417 Y90.548
G1 X103.764 Y125.894 E1.48894
G1 X103.383 Y126.046
G1 X68.417 Y91.081 E1.4729
G1 X68.417 Y91.614
G1 X102.998 Y126.195 E1.4567
G1 X102.61 Y126.34
G1 X68.417 Y92.147 E1.44036
G1 X68.417 Y92.681
G1 X102.218 Y126.482 E1.42386
G1 X101.823 Y126.619
G1 X68.417 Y93.214 E1.40718
G1 X68.417 Y93.747
G1 X101.422 Y126.752 E1.3903
G1 X101.02 Y126.883
G1 X68.417 Y94.28 E1.37337
G1 X68.417 Y94.814
G1 X100.613 Y127.009 E1.35621
G1 X100.201 Y127.131
G1 X68.417 Y95.347 E1.33888
G1 X68.417 Y95.88
G1 X99.786 Y127.249 E1.32138
G1 X99.366 Y127.362
G1 X68.417 Y96.413 E1.30371
G1 X67.888 Y96.417
G1 X98.943 Y127.472 E1.30816
G1 X98.515 Y127.577
G1 X67.355 Y96.417 E1.31259
G1 X66.822 Y96.417
G1 X98.082 Y127.678 E1.31684
G1 X97.645 Y127.774
G1 X66.288 Y96.417 E1.32089
G1 X65.755 Y96.417
G1 X97.203 Y127.866 E1.32474
G1 X96.756 Y127.951
G1 X65.222 Y96.417 E1.32836
G1 X64.689 Y96.417
G1 X96.305 Y128.034 E1.33182
G1 X95.849 Y128.111
G1 X64.155 Y96.417 E1.33507
G1 X63.622 Y96.417
G1 X95.388 Y128.183 E1.33812
G1 X94.921 Y128.249
G1 X63.089 Y96.417 E1.34091
M73 P85 R5
G1 X62.555 Y96.417
G1 X94.449 Y128.31 E1.34348
G1 X93.971 Y128.366
G1 X62.022 Y96.417 E1.34581
; WIPE_START
M204 S6000
G1 X63.436 Y97.832 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X66.608 Y90.889 Z4.6 F42000
G1 X68.119 Y87.583 Z4.6
G1 Z4.2
G1 E.8 F1800
G1 F6364.704
M204 S2000
G1 X56.919 Y76.383 E.47177
G1 X56.75 Y76.748
G1 X67.585 Y87.583 E.45642
G1 X67.052 Y87.583
G1 X56.585 Y77.115 E.44094
G1 X56.421 Y77.485
G1 X66.519 Y87.583 E.42536
G1 X65.986 Y87.583
G1 X56.262 Y77.859 E.40961
G1 X56.106 Y78.236
G1 X65.452 Y87.583 E.39372
G1 X64.919 Y87.583
G1 X55.953 Y78.617 E.37768
G1 X55.805 Y79.002
G1 X64.386 Y87.583 E.36146
G1 X63.853 Y87.583
G1 X55.661 Y79.391 E.34506
G1 X55.519 Y79.782
G1 X63.319 Y87.583 E.3286
G1 X62.786 Y87.583
G1 X55.381 Y80.178 E.31194
G1 X55.247 Y80.577
G1 X62.253 Y87.583 E.29511
G1 X61.72 Y87.583
G1 X55.117 Y80.98 E.27811
G1 X54.991 Y81.388
G1 X61.583 Y87.979 E.27766
G1 X61.583 Y88.512
G1 X54.87 Y81.799 E.28278
G1 X54.752 Y82.215
G1 X61.583 Y89.045 E.28773
G1 X61.583 Y89.579
G1 X54.638 Y82.634 E.29256
G1 X54.528 Y83.057
G1 X61.583 Y90.112 E.29717
G1 X61.583 Y90.645
G1 X54.423 Y83.486 E.30158
G1 X54.323 Y83.919
G1 X61.583 Y91.178 E.30581
G1 X61.583 Y91.712
G1 X54.226 Y84.355 E.3099
G1 X54.134 Y84.797
G1 X61.583 Y92.245 E.31375
G1 X61.583 Y92.778
G1 X54.048 Y85.244 E.31738
G1 X53.966 Y85.695
G1 X61.583 Y93.311 E.32084
G1 X61.583 Y93.845
G1 X53.889 Y86.151 E.3241
M73 P85 R4
G1 X53.817 Y86.612
G1 X61.583 Y94.378 E.32712
G1 X61.583 Y94.911
G1 X53.751 Y87.079 E.32992
G1 X53.69 Y87.552
G1 X61.583 Y95.445 E.33249
G1 X61.583 Y95.978
G1 X53.635 Y88.031 E.33477
G1 X53.584 Y88.513
G1 X93.487 Y128.415 E1.68088
G1 X92.997 Y128.459
G1 X53.54 Y89.002 E1.6621
G1 X53.503 Y89.498
G1 X92.5 Y128.495 E1.64272
G1 X91.999 Y128.528
G1 X53.474 Y90.002 E1.62286
G1 X53.449 Y90.51
G1 X91.49 Y128.552 E1.60249
G1 X90.974 Y128.568
M73 P86 R4
G1 X53.431 Y91.026 E1.58146
G1 X53.421 Y91.549
G1 X90.451 Y128.579 E1.55986
G1 X89.921 Y128.582
G1 X53.418 Y92.079 E1.53767
G1 X53.423 Y92.617
G1 X89.383 Y128.577 E1.51479
G1 X88.836 Y128.564
G1 X53.436 Y93.164 E1.49121
G1 X53.46 Y93.721
G1 X88.28 Y128.541 E1.46679
G1 X87.716 Y128.51
G1 X53.489 Y94.284 E1.44178
G1 X53.529 Y94.857
G1 X87.143 Y128.471 E1.41597
G1 X86.559 Y128.42
G1 X53.58 Y95.441 E1.38924
G1 X53.642 Y96.036
G1 X85.965 Y128.359 E1.36156
G1 X85.357 Y128.285
G1 X53.713 Y96.64 E1.333
G1 X53.798 Y97.258
G1 X84.741 Y128.202 E1.30348
G1 X84.111 Y128.105
G1 X53.897 Y97.891 E1.27276
G1 X54.006 Y98.533
G1 X83.465 Y127.992 E1.24094
G1 X82.808 Y127.868
G1 X54.132 Y99.192 E1.20795
G1 X54.276 Y99.869
G1 X82.132 Y127.726 E1.17345
G1 X81.439 Y127.566
G1 X54.433 Y100.56 E1.13763
G1 X54.613 Y101.273
G1 X80.727 Y127.387 E1.10005
G1 X79.991 Y127.184
G1 X54.813 Y102.006 E1.06063
G1 X55.037 Y102.764
G1 X79.236 Y126.963 E1.01936
G1 X78.451 Y126.711
G1 X55.289 Y103.549 E.97569
G1 X55.571 Y104.364
G1 X77.635 Y126.428 E.92943
G1 X76.785 Y126.112
G1 X55.888 Y105.215 E.88027
G1 X56.247 Y106.107
G1 X75.89 Y125.75 E.82745
G1 X74.951 Y125.343
G1 X56.659 Y107.052 E.77053
G1 X57.129 Y108.055
G1 X73.944 Y124.87 E.70833
G1 X72.857 Y124.317
G1 X57.684 Y109.143 E.63918
; WIPE_START
M204 S6000
G1 X59.098 Y110.557 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X58.348 Y110.341 Z4.6 F42000
G1 Z4.2
G1 E.8 F1800
G1 F6364.704
M204 S2000
G1 X71.66 Y123.653 E.56079
; WIPE_START
M204 S6000
G1 X70.246 Y122.239 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X70.297 Y122.823 Z4.6 F42000
G1 Z4.2
G1 E.8 F1800
G1 F6364.704
M204 S2000
G1 X59.176 Y111.702 E.46843
; WIPE_START
M204 S6000
G1 X60.591 Y113.117 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X60.306 Y113.366 Z4.6 F42000
G1 Z4.2
G1 E.8 F1800
G1 F6364.704
M204 S2000
G1 X68.63 Y121.69 E.35065
; WIPE_START
M204 S6000
G1 X67.216 Y120.275 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X70.169 Y113.237 Z4.6 F42000
G1 X94.323 Y55.655 Z4.6
G1 Z4.2
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.0956721
G1 F15000
M204 S6000
G1 X94.087 Y55.655 E.00098
G1 X94.056 Y55.64 E.00014
; WIPE_START
G1 X94.087 Y55.655 E-.09786
G1 X94.323 Y55.655 E-.66214
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X95.509 Y55.911 Z4.6 F42000
G1 Z4.2
G1 E.8 F1800
; LINE_WIDTH: 0.0948043
G1 F15000
M204 S6000
G1 X95.28 Y55.797 E.00105
; WIPE_START
G1 X95.509 Y55.911 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X96.797 Y56.132 Z4.6 F42000
G1 Z4.2
G1 E.8 F1800
; LINE_WIDTH: 0.0906618
G1 F15000
M204 S6000
G1 X96.557 Y56.007 E.00102
; WIPE_START
G1 X96.797 Y56.132 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X98.219 Y56.349 Z4.6 F42000
G1 Z4.2
G1 E.8 F1800
; LINE_WIDTH: 0.157359
G1 F15000
M204 S6000
G1 X97.944 Y56.349 E.00249
; WIPE_START
G1 X98.219 Y56.349 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X104.51 Y58.508 Z4.6 F42000
G1 Z4.2
G1 E.8 F1800
; LINE_WIDTH: 0.191276
G1 F15000
M204 S6000
G1 X104.352 Y58.401 E.00223
; LINE_WIDTH: 0.150579
G1 X104.253 Y58.335 E.00101
; LINE_WIDTH: 0.108976
G1 X104.154 Y58.268 E.00062
; WIPE_START
G1 X104.253 Y58.335 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X106.527 Y59.457 Z4.6 F42000
G1 Z4.2
G1 E.8 F1800
; LINE_WIDTH: 0.195764
G1 F15000
M204 S6000
G1 X106.379 Y59.35 E.0022
; LINE_WIDTH: 0.151886
G1 X106.231 Y59.243 E.00157
; LINE_WIDTH: 0.10907
G1 X106.11 Y59.156 E.00078
; WIPE_START
G1 X106.231 Y59.243 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X107.665 Y60.061 Z4.6 F42000
G1 Z4.2
G1 E.8 F1800
; LINE_WIDTH: 0.198702
G1 F15000
M204 S6000
G1 X107.512 Y59.947 E.00236
; LINE_WIDTH: 0.154487
G1 X107.358 Y59.832 E.00169
; LINE_WIDTH: 0.110271
G1 X107.205 Y59.718 E.00102
; WIPE_START
G1 X107.358 Y59.832 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X108.935 Y60.797 Z4.6 F42000
G1 Z4.2
G1 E.8 F1800
; LINE_WIDTH: 0.205532
G1 F14759.069
M204 S6000
G1 X108.772 Y60.67 E.00266
; LINE_WIDTH: 0.166172
G1 F15000
G1 X108.609 Y60.542 E.00202
; LINE_WIDTH: 0.131915
G1 X108.51 Y60.466 E.00088
; LINE_WIDTH: 0.102751
G1 X108.411 Y60.39 E.00059
; WIPE_START
G1 X108.51 Y60.466 E-.76
; WIPE_END
M73 P87 R4
G1 E-.04 F1800
M204 S10000
G1 X110.421 Y61.749 Z4.6 F42000
G1 Z4.2
G1 E.8 F1800
; LINE_WIDTH: 0.213717
G1 F14051.763
M204 S6000
G1 X110.256 Y61.614 E.00288
; LINE_WIDTH: 0.180998
G1 F15000
G1 X110.091 Y61.478 E.00233
; LINE_WIDTH: 0.145533
G1 X109.943 Y61.359 E.00154
; LINE_WIDTH: 0.107288
G1 X109.795 Y61.24 E.00097
; WIPE_START
G1 X109.943 Y61.359 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X112.362 Y63.156 Z4.6 F42000
G1 Z4.2
G1 E.8 F1800
; LINE_WIDTH: 0.236839
G1 F12376.297
M204 S6000
G1 X112.274 Y63.078 E.00181
; LINE_WIDTH: 0.219219
G1 F13613.24
G1 X112.091 Y62.918 E.00337
; LINE_WIDTH: 0.186413
G1 F15000
G1 X111.909 Y62.759 E.00274
; LINE_WIDTH: 0.152427
G1 X111.73 Y62.605 E.00205
; LINE_WIDTH: 0.110732
G2 X111.48 Y62.391 I-12.219 J14.005 E.00176
; WIPE_START
G1 X111.73 Y62.605 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X117.367 Y67.751 Z4.6 F42000
G1 X117.463 Y67.839 Z4.6
G1 Z4.2
G1 E.8 F1800
; LINE_WIDTH: 0.106753
G1 F15000
M204 S6000
G1 X116.992 Y67.341 E.00346
; LINE_WIDTH: 0.150218
G2 X114.741 Y65.086 I-62.703 J60.355 E.027
; LINE_WIDTH: 0.110101
G2 X114.155 Y64.531 I-42.63 J44.406 E.00429
; WIPE_START
G1 X114.741 Y65.086 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X119.609 Y70.52 Z4.6 F42000
G1 Z4.2
G1 E.8 F1800
; LINE_WIDTH: 0.0967113
G1 F15000
M204 S6000
G1 X119.526 Y70.422 E.00055
; LINE_WIDTH: 0.122965
G1 X119.369 Y70.24 E.00152
; LINE_WIDTH: 0.158381
G1 X119.212 Y70.058 E.00219
; LINE_WIDTH: 0.191419
G1 X119.063 Y69.887 E.00267
; LINE_WIDTH: 0.220022
G1 F13551.559
G1 X118.913 Y69.715 E.00319
G1 X118.922 Y69.569 E.00204
; WIPE_START
G1 X118.913 Y69.715 E-.29693
G1 X119.063 Y69.887 E-.46307
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X120.766 Y72.211 Z4.6 F42000
G1 Z4.2
G1 E.8 F1800
; LINE_WIDTH: 0.109339
G1 F15000
M204 S6000
G1 X120.631 Y72.044 E.00113
; LINE_WIDTH: 0.151666
G1 X120.496 Y71.878 E.00184
; LINE_WIDTH: 0.18717
G1 X120.373 Y71.728 E.00221
; LINE_WIDTH: 0.215851
G1 F13878.374
G1 X120.25 Y71.578 E.00265
; WIPE_START
G1 X120.373 Y71.728 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X121.61 Y73.589 Z4.6 F42000
G1 Z4.2
G1 E.8 F1800
; LINE_WIDTH: 0.110819
G1 F15000
M204 S6000
G1 X121.493 Y73.438 E.00103
; LINE_WIDTH: 0.156275
G1 X121.376 Y73.287 E.00171
; LINE_WIDTH: 0.20216
G1 X121.202 Y73.064 E.00355
; WIPE_START
G1 X121.376 Y73.287 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X122.281 Y74.794 Z4.6 F42000
G1 Z4.2
G1 E.8 F1800
; LINE_WIDTH: 0.104095
G1 F15000
M204 S6000
G1 X122.211 Y74.699 E.00057
; LINE_WIDTH: 0.135934
G1 X122.142 Y74.605 E.00087
; LINE_WIDTH: 0.169218
G1 X122.04 Y74.47 E.00168
; LINE_WIDTH: 0.203969
G1 F14902.322
G1 X121.939 Y74.335 E.00214
; WIPE_START
G1 X122.04 Y74.47 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X123.322 Y76.902 Z4.6 F42000
G1 Z4.2
G1 E.8 F1800
; LINE_WIDTH: 0.0892791
G1 F15000
M204 S6000
G1 X123.306 Y76.879 E.0001
; LINE_WIDTH: 0.111106
G1 X123.22 Y76.757 E.0008
; LINE_WIDTH: 0.152553
G1 X123.135 Y76.635 E.00129
; LINE_WIDTH: 0.194
G1 X123.05 Y76.514 E.00177
; WIPE_START
G1 X123.135 Y76.635 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X124.098 Y78.743 Z4.6 F42000
G1 Z4.2
G1 E.8 F1800
; LINE_WIDTH: 0.201188
G1 F15000
M204 S6000
G1 X123.875 Y78.406 E.00505
; WIPE_START
G1 X124.098 Y78.743 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X118.666 Y84.105 Z4.6 F42000
G1 X76.302 Y125.923 Z4.6
G1 Z4.2
G1 E.8 F1800
; LINE_WIDTH: 0.159425
G1 F15000
M204 S6000
G1 X76.127 Y125.805 E.00194
; LINE_WIDTH: 0.193703
G1 X75.952 Y125.688 E.00251
; WIPE_START
G1 X76.127 Y125.805 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X74.405 Y125.092 Z4.6 F42000
G1 Z4.2
G1 E.8 F1800
; LINE_WIDTH: 0.105183
G1 F15000
M204 S6000
G1 X74.318 Y125.03 E.00053
; LINE_WIDTH: 0.139215
G1 X74.23 Y124.968 E.00082
; LINE_WIDTH: 0.173247
G1 X74.142 Y124.906 E.0011
; LINE_WIDTH: 0.203435
G1 F14951.946
G1 X74.005 Y124.808 E.00213
; WIPE_START
G1 X74.142 Y124.906 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X72.212 Y123.965 Z4.6 F42000
G1 Z4.2
G1 E.8 F1800
; LINE_WIDTH: 0.110351
G1 F15000
M204 S6000
G1 X72.048 Y123.841 E.00109
; LINE_WIDTH: 0.155294
G1 X71.885 Y123.717 E.00182
; LINE_WIDTH: 0.200238
G1 X71.722 Y123.592 E.00255
M204 S10000
G1 X70.923 Y123.211 F42000
; LINE_WIDTH: 0.107795
G1 F15000
M204 S6000
G1 X70.785 Y123.102 E.0009
; LINE_WIDTH: 0.147032
G1 X70.646 Y122.993 E.00145
; LINE_WIDTH: 0.181919
G1 X70.502 Y122.877 E.00203
; LINE_WIDTH: 0.212403
G1 F14160.742
G1 X70.357 Y122.762 E.00248
; WIPE_START
G1 X70.502 Y122.877 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X69.423 Y122.245 Z4.6 F42000
G1 Z4.2
G1 E.8 F1800
; LINE_WIDTH: 0.10864
G1 F15000
M204 S6000
G1 X69.241 Y122.093 E.00123
; LINE_WIDTH: 0.1496
G1 X69.058 Y121.941 E.002
; LINE_WIDTH: 0.185907
G1 X68.875 Y121.785 E.00272
; LINE_WIDTH: 0.217561
G1 F13742.5
G1 X68.691 Y121.629 E.00332
; WIPE_START
G1 X68.875 Y121.785 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X67.431 Y120.787 Z4.6 F42000
G1 Z4.2
G1 E.8 F1800
; LINE_WIDTH: 0.101498
G1 F15000
M204 S6000
G1 X67.248 Y120.625 E.00113
; LINE_WIDTH: 0.127489
G1 X67.073 Y120.467 E.00158
; LINE_WIDTH: 0.152861
G1 X66.897 Y120.309 E.00205
; LINE_WIDTH: 0.183605
G1 X66.6 Y120.038 E.00447
; LINE_WIDTH: 0.219753
G1 F13572.155
G1 X66.303 Y119.767 E.00562
; LINE_WIDTH: 0.254875
G1 F11323.183
G1 X65.958 Y119.446 E.00788
; LINE_WIDTH: 0.286136
G1 F9867.797
G1 X65.61 Y119.118 E.00918
; LINE_WIDTH: 0.329473
G1 F8375.429
G3 X64.465 Y118.008 I50.3 J-53.034 E.03611
; LINE_WIDTH: 0.341523
G1 F8037.447
G3 X63.129 Y116.649 I68.323 J-68.509 E.04497
; LINE_WIDTH: 0.305679
G1 F9133.869
G1 X62.799 Y116.302 E.00992
; LINE_WIDTH: 0.279021
G1 F10165.176
G1 X62.476 Y115.959 E.0088
; LINE_WIDTH: 0.248165
G1 F11693.361
G1 X62.204 Y115.664 E.00651
; LINE_WIDTH: 0.215996
G1 F13866.732
G1 X61.932 Y115.368 E.00549
; LINE_WIDTH: 0.176891
G1 F15000
G1 X61.614 Y115.019 E.005
; LINE_WIDTH: 0.140463
G1 X61.453 Y114.838 E.00187
; LINE_WIDTH: 0.107214
G3 X61.211 Y114.567 I20.119 J-18.17 E.00184
; WIPE_START
G1 X61.453 Y114.838 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X60.367 Y113.305 Z4.6 F42000
G1 Z4.2
G1 E.8 F1800
; LINE_WIDTH: 0.232751
G1 F12642.867
M204 S6000
G1 X60.29 Y113.216 E.00176
; LINE_WIDTH: 0.210838
G1 F14292.735
G1 X60.138 Y113.035 E.00314
; LINE_WIDTH: 0.170267
G1 F15000
G1 X59.986 Y112.854 E.00238
; LINE_WIDTH: 0.134541
G1 X59.872 Y112.717 E.00129
; LINE_WIDTH: 0.103621
G1 X59.757 Y112.579 E.00086
; WIPE_START
G1 X59.872 Y112.717 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X59.237 Y111.642 Z4.6 F42000
G1 Z4.2
G1 E.8 F1800
; LINE_WIDTH: 0.203774
G1 F14920.382
M204 S6000
G1 X59.087 Y111.452 E.00307
; LINE_WIDTH: 0.157529
G1 F15000
G1 X58.936 Y111.263 E.00219
; LINE_WIDTH: 0.111284
G1 X58.786 Y111.073 E.00131
M204 S10000
G1 X58.409 Y110.28 F42000
; LINE_WIDTH: 0.213289
G1 F14087.071
M204 S6000
G1 X58.304 Y110.143 E.00232
; LINE_WIDTH: 0.183702
G1 F15000
G1 X58.214 Y110.025 E.00165
; LINE_WIDTH: 0.145491
G1 X58.124 Y109.907 E.0012
; LINE_WIDTH: 0.107281
G1 X58.034 Y109.788 E.00075
M204 S10000
G1 X57.745 Y109.082 F42000
; LINE_WIDTH: 0.198765
G1 F15000
M204 S6000
G1 X57.608 Y108.896 E.00284
; LINE_WIDTH: 0.155343
G1 X57.516 Y108.77 E.00138
; LINE_WIDTH: 0.110555
G1 X57.424 Y108.644 E.00083
; WIPE_START
G1 X57.516 Y108.77 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X56.721 Y106.99 Z4.6 F42000
G1 Z4.2
G1 E.8 F1800
; LINE_WIDTH: 0.206504
G1 F14671.372
M204 S6000
G1 X56.647 Y106.883 E.00168
; LINE_WIDTH: 0.180474
G1 F15000
G1 X56.587 Y106.796 E.00115
; LINE_WIDTH: 0.143554
G1 X56.527 Y106.708 E.00084
; LINE_WIDTH: 0.106634
G1 X56.468 Y106.62 E.00053
; WIPE_START
G1 X56.527 Y106.708 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X62.294 Y101.708 Z4.6 F42000
G1 X68.519 Y96.312 Z4.6
G1 Z4.2
G1 E.8 F1800
; LINE_WIDTH: 0.101549
G1 F15000
M204 S6000
G1 X68.428 Y96.198 E.00068
G1 X68.399 Y96.221 E.00017
; WIPE_START
G1 X68.428 Y96.198 E-.15399
G1 X68.519 Y96.312 E-.60601
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X76.147 Y96.061 Z4.6 F42000
G1 X87.822 Y95.678 Z4.6
G1 Z4.2
G1 E.8 F1800
; LINE_WIDTH: 0.208923
G1 F14457.564
M204 S6000
G1 X87.651 Y95.538 E.00289
; LINE_WIDTH: 0.174287
G1 F15000
G1 X87.476 Y95.395 E.00235
; LINE_WIDTH: 0.130736
G1 X86.876 Y94.822 E.00575
G1 X86.594 Y94.511 E.00291
; LINE_WIDTH: 0.176652
G1 X86.458 Y94.343 E.00228
; LINE_WIDTH: 0.210403
G1 F14329.867
G1 X86.321 Y94.176 E.00286
M204 S10000
G1 X86.108 Y93.553 F42000
; LINE_WIDTH: 0.147891
G1 F15000
M204 S6000
G1 X85.916 Y93.249 E.00299
M204 S10000
G1 X85.883 Y92.282 F42000
; LINE_WIDTH: 0.108551
G1 F15000
M204 S6000
G1 X85.785 Y92.059 E.00126
; WIPE_START
G1 X85.883 Y92.282 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X89.924 Y87.791 Z4.6 F42000
G1 Z4.2
G1 E.8 F1800
; LINE_WIDTH: 0.111721
G1 F15000
M204 S6000
G1 X89.714 Y87.883 E.00124
M204 S10000
G1 X91.152 Y87.972 F42000
; LINE_WIDTH: 0.145188
G1 F15000
M204 S6000
G1 X90.896 Y87.827 E.00238
M204 S10000
G1 X92.056 Y88.351 F42000
; LINE_WIDTH: 0.107857
G1 F15000
M204 S6000
G1 X91.939 Y88.264 E.00075
; LINE_WIDTH: 0.147907
G1 X91.817 Y88.174 E.00126
; LINE_WIDTH: 0.189687
G1 X91.657 Y88.066 E.00225
M204 S10000
G1 X93.937 Y90.34 F42000
; LINE_WIDTH: 0.173988
G1 F15000
M204 S6000
G1 X93.833 Y90.193 E.00187
; LINE_WIDTH: 0.151721
G1 X93.742 Y90.069 E.00133
; LINE_WIDTH: 0.109395
G1 X93.65 Y89.944 E.00081
; WIPE_START
G1 X93.742 Y90.069 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X91.611 Y95.391 Z4.6 F42000
G1 Z4.2
G1 E.8 F1800
; FEATURE: Bridge
; LINE_WIDTH: 0.42158
; LAYER_HEIGHT: 0.4
M106 S229.5
G1 F3000
M204 S6000
G1 X92.703 Y94.299 E.08515
G2 X93.433 Y92.902 I-2.766 J-2.335 E.08761
G1 X90.902 Y95.433 E.1974
G3 X90.12 Y95.548 I-.757 J-2.442 E.04371
G1 X93.547 Y92.121 E.26718
G2 X93.514 Y91.487 I-4.914 J-.064 E.03503
G1 X89.487 Y95.514 E.31401
G1 X89.415 Y95.5 E.00402
G3 X88.947 Y95.387 I.326 J-2.383 E.02661
G1 X93.387 Y90.947 E.34623
G1 X93.382 Y90.93 E.00099
G2 X93.202 Y90.465 I-4.354 J1.422 E.02747
G1 X88.465 Y95.202 E.36932
G3 X88.042 Y94.958 I1.028 J-2.272 E.02696
G1 X92.958 Y90.042 E.38328
G2 X92.671 Y89.662 I-2.07 J1.264 E.02629
G1 X87.662 Y94.671 E.39054
G3 X87.329 Y94.337 I3.38 J-3.706 E.02601
G1 X92.337 Y89.329 E.39049
G2 X91.957 Y89.042 I-1.614 J1.743 E.0263
G1 X87.042 Y93.958 E.38326
G3 X86.798 Y93.535 I3.541 J-2.322 E.02694
G1 X91.535 Y88.798 E.36931
G2 X91.053 Y88.613 I-1.847 J4.08 E.02846
G1 X86.613 Y93.053 E.34622
G3 X86.486 Y92.513 I2.615 J-.899 E.03064
G1 X90.513 Y88.486 E.31398
G2 X89.879 Y88.452 I-.524 J3.892 E.03501
G1 X86.453 Y91.879 E.26715
G3 X86.567 Y91.098 I2.552 J-.027 E.04367
G1 X89.098 Y88.567 E.19738
G2 X87.701 Y89.297 I1.067 J3.742 E.08754
G1 X86.609 Y90.389 E.0851
M106 S102
; CHANGE_LAYER
; Z_HEIGHT: 4.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F3000
G1 X87.701 Y89.297 E-.58655
G1 X87.887 Y89.146 E-.09112
G1 X88.067 Y89.026 E-.08233
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 22/42
; update layer progress
M73 L22
M991 S0 P21 ;notify layer change
M106 S229.5
; OBJECT_ID: 15
M204 S10000
G17
G3 Z4.6 I-.876 J-.844 P1  F42000
G1 X85.625 Y91.56 Z4.6
G1 Z4.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F1200
M204 S6000
G3 X90.002 Y87.602 I4.375 J.44 E.20801
G1 X90.229 Y87.608 E.0073
G3 X85.62 Y91.619 I-.229 J4.391 E.67118
M204 S250
G1 X85.235 Y91.52 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1200
M204 S5000
G3 X90.003 Y87.21 I4.765 J.479 E.20987
G1 X90.25 Y87.217 E.00735
G3 X85.23 Y91.58 I-.249 J4.783 E.67732
; WIPE_START
G1 F6364.704
M204 S6000
G1 X85.302 Y91.065 E-.19758
G1 X85.419 Y90.6 E-.1825
G1 X85.575 Y90.167 E-.17452
G1 X85.771 Y89.751 E-.17503
G1 X85.812 Y89.682 E-.03037
; WIPE_END
G1 E-.04 F1800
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
            G0 Z4.8 F4000
            G39.3 S1
            G0 Z4.8 F4000
            G392 S0
          
        M623
    
    M623
M623
; SKIPPABLE_END




G1 X86.283 Y89.983 F42000
G1 Z4.4
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.42909
G1 F1200
M204 S6000
G1 X87.31 Y88.956 E.04433
G3 X88.641 Y88.171 I2.802 J3.23 E.04741
G1 X86.171 Y90.641 E.10659
G2 X85.986 Y91.372 I3.924 J1.38 E.02302
G1 X89.371 Y87.987 E.14603
G3 X89.963 Y87.941 I.66 J4.652 E.01813
G1 X85.941 Y91.963 E.17352
G2 X85.968 Y92.482 I2.651 J.122 E.01588
G1 X90.482 Y87.969 E.19471
G3 X90.947 Y88.049 I-.187 J2.459 E.01443
G1 X86.049 Y92.947 E.21128
G2 X86.073 Y93.037 I.462 J-.072 E.00286
G1 X86.174 Y93.369 E.01056
G1 X91.369 Y88.174 E.22412
G3 X91.754 Y88.335 I-6.36 J15.723 E.01273
G1 X86.335 Y93.754 E.23377
G2 X86.527 Y94.108 I1.852 J-.772 E.01231
G1 X92.108 Y88.527 E.24077
G3 X92.435 Y88.746 I-.953 J1.778 E.01203
G1 X86.746 Y94.435 E.24541
G2 X86.993 Y94.734 I1.594 J-1.064 E.01185
G1 X92.734 Y88.993 E.24766
G1 X93.006 Y89.267 E.01178
G1 X87.267 Y95.006 E.24761
G2 X87.566 Y95.253 I1.408 J-1.4 E.01185
G1 X93.253 Y89.566 E.24536
G3 X93.473 Y89.892 I-1.553 J1.281 E.01202
G1 X87.892 Y95.473 E.24075
G2 X88.246 Y95.665 I1.151 J-1.697 E.01231
G1 X93.665 Y90.246 E.23377
G3 X93.826 Y90.631 I-15.608 J6.765 E.01273
G1 X88.631 Y95.826 E.22412
G2 X89.053 Y95.951 I1.319 J-3.706 E.01343
G1 X93.951 Y91.053 E.21127
G3 X94.032 Y91.518 I-2.321 J.645 E.01442
G1 X89.518 Y96.032 E.19472
G2 X90.037 Y96.059 I.403 J-2.68 E.01586
G1 X94.059 Y92.037 E.17353
G3 X94.014 Y92.628 I-5.09 J-.089 E.01809
G1 X90.629 Y96.013 E.14602
G2 X91.038 Y95.927 I-.223 J-2.068 E.01275
G1 X91.359 Y95.829 E.01024
G1 X93.829 Y93.359 E.10658
G3 X93.043 Y94.691 I-4.04 J-1.486 E.04744
G1 X92.017 Y95.717 E.04428
; CHANGE_LAYER
; Z_HEIGHT: 4.6
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F6214.879
G1 X93.043 Y94.691 E-.55155
G1 X93.267 Y94.418 E-.13412
G1 X93.375 Y94.255 E-.07433
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 23/42
; update layer progress
M73 L23
M991 S0 P22 ;notify layer change
; OBJECT_ID: 15
M204 S10000
G17
G3 Z4.8 I-.681 J-1.009 P1  F42000
G1 X90.208 Y96.392 Z4.8
G1 Z4.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F1200
M204 S6000
G3 X90.008 Y87.602 I-.208 J-4.392 E.45114
G1 X90.227 Y87.608 E.00706
G3 X90.268 Y96.388 I-.227 J4.391 E.42829
M204 S250
G1 X90.227 Y96.783 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1200
M204 S5000
G3 X90.009 Y87.21 I-.227 J-4.784 E.45517
G1 X90.248 Y87.216 E.00712
G3 X90.287 Y96.78 I-.247 J4.783 E.43226
; WIPE_START
G1 F6364.704
M204 S6000
G1 X89.773 Y96.785 E-.19524
G1 X89.293 Y96.737 E-.18337
G1 X88.84 Y96.647 E-.17538
G1 X88.402 Y96.516 E-.17382
G1 X88.324 Y96.483 E-.03219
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
            G0 Z5 F4000
            G39.3 S1
            G0 Z5 F4000
            G392 S0
          
        M623
    
    M623
M623
; SKIPPABLE_END




G1 X87.983 Y95.717 F42000
G1 Z4.6
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.42909
G1 F1200
M204 S6000
G1 X86.962 Y94.696 E.04404
G3 X86.17 Y93.358 I2.997 J-2.678 E.04775
G1 X88.642 Y95.83 E.10666
G2 X89.372 Y96.014 I1.788 J-5.563 E.02297
G1 X85.986 Y92.628 E.14607
G3 X85.94 Y92.036 I5.46 J-.718 E.01811
G1 X89.964 Y96.06 E.17356
G2 X90.481 Y96.031 I.114 J-2.649 E.01584
G1 X85.969 Y91.519 E.19467
G3 X86.049 Y91.053 I2.392 J.175 E.01444
G1 X90.947 Y95.951 E.21128
G2 X91.368 Y95.826 I-2.536 J-9.358 E.01341
G1 X86.174 Y90.632 E.22409
G3 X86.334 Y90.246 I2.004 J.605 E.01277
G1 X91.754 Y95.665 E.23379
G2 X92.108 Y95.474 I-.797 J-1.899 E.01231
G1 X86.526 Y89.892 E.2408
G3 X86.747 Y89.566 I1.761 J.953 E.01202
G1 X92.434 Y95.253 E.24535
G1 X92.732 Y95.009 E.01177
G1 X86.993 Y89.266 E.24766
G1 X87.266 Y88.993 E.01178
G1 X93.007 Y94.734 E.24766
G1 X93.253 Y94.434 E.01184
G1 X87.566 Y88.747 E.24535
G3 X87.892 Y88.526 I1.282 J1.546 E.01202
G1 X93.474 Y94.108 E.2408
G2 X93.666 Y93.754 I-1.741 J-1.175 E.0123
G1 X88.246 Y88.335 E.23379
G3 X88.632 Y88.174 I.993 J1.835 E.01276
G1 X93.826 Y93.368 E.22409
G2 X93.951 Y92.947 I-9.066 J-2.909 E.01341
G1 X89.053 Y88.049 E.21127
G3 X89.519 Y87.969 I.64 J2.312 E.01444
G1 X94.031 Y92.481 E.19467
G2 X94.06 Y91.964 I-2.621 J-.403 E.01584
G1 X90.037 Y87.941 E.17354
G3 X90.628 Y87.986 I-.09 J5.079 E.0181
G1 X94.014 Y91.372 E.14607
G2 X93.927 Y90.962 I-2.173 J.247 E.01279
G1 X93.83 Y90.642 E.0102
G1 X91.359 Y88.171 E.10662
G3 X92.696 Y88.962 I-1.462 J3.997 E.04767
G1 X93.716 Y89.982 E.044
; CHANGE_LAYER
; Z_HEIGHT: 4.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F6214.879
G1 X92.696 Y88.962 E-.5481
G1 X92.418 Y88.734 E-.13671
G1 X92.254 Y88.624 E-.07519
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 24/42
; update layer progress
M73 L24
M991 S0 P23 ;notify layer change
; OBJECT_ID: 15
M204 S10000
G17
G3 Z5 I.505 J-1.107 P1  F42000
G1 X90.013 Y87.602 Z5
G1 Z4.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F1200
M204 S6000
M73 P88 R4
G1 X90.225 Y87.608 E.0068
G3 X89.953 Y87.602 I-.225 J4.391 E.87967
M204 S250
G1 X90.015 Y87.21 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1200
M204 S5000
G1 X90.245 Y87.216 E.00687
G3 X89.955 Y87.21 I-.245 J4.783 E.88766
; WIPE_START
G1 F6364.704
M204 S6000
G1 X90.245 Y87.216 E-.11046
G1 X90.954 Y87.306 E-.27141
G1 X91.399 Y87.419 E-.1745
G1 X91.851 Y87.582 E-.1827
G1 X91.901 Y87.606 E-.02094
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
            G0 Z5.2 F4000
            G39.3 S1
            G0 Z5.2 F4000
            G392 S0
          
        M623
    
    M623
M623
; SKIPPABLE_END




G1 X86.286 Y89.979 F42000
G1 Z4.8
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.42913
G1 F1200
M204 S6000
G1 X87.304 Y88.961 E.04394
G3 X88.64 Y88.17 I2.681 J3.009 E.04767
G1 X86.171 Y90.64 E.10655
G2 X85.985 Y91.372 I3.904 J1.379 E.02306
G1 X89.37 Y87.987 E.14602
G3 X89.963 Y87.941 I.683 J4.9 E.01815
G1 X85.941 Y91.962 E.17352
G2 X85.968 Y92.481 I2.66 J.119 E.01587
G1 X90.48 Y87.969 E.19466
G3 X90.946 Y88.05 I-.175 J2.39 E.01444
G1 X86.049 Y92.946 E.21125
G2 X86.174 Y93.368 I9.641 J-2.614 E.01342
G1 X91.368 Y88.173 E.22411
G3 X91.754 Y88.334 I-17.734 J43.147 E.01274
G1 X86.335 Y93.753 E.23379
G2 X86.527 Y94.107 I1.898 J-.8 E.01231
G1 X92.108 Y88.526 E.2408
G3 X92.434 Y88.746 I-.977 J1.797 E.01202
G1 X86.747 Y94.433 E.24538
G2 X86.993 Y94.733 I1.611 J-1.073 E.01186
G1 X92.734 Y88.993 E.24766
G1 X93.006 Y89.267 E.01178
G1 X87.266 Y95.007 E.24766
G1 X87.565 Y95.254 E.01184
G1 X93.253 Y89.566 E.24541
G3 X93.473 Y89.892 I-1.556 J1.284 E.01202
G1 X87.891 Y95.474 E.24083
G1 X88.245 Y95.666 E.0123
G1 X93.665 Y90.246 E.23382
G3 X93.826 Y90.631 I-1.873 J1.009 E.01276
G1 X88.631 Y95.826 E.22414
G2 X89.053 Y95.95 I1.082 J-2.914 E.01344
G1 X93.95 Y91.053 E.21128
G3 X94.032 Y91.518 I-2.292 J.639 E.01443
G1 X89.519 Y96.031 E.19471
G2 X90.037 Y96.059 I.4 J-2.592 E.01585
G1 X94.059 Y92.037 E.17353
G3 X94.015 Y92.627 I-5.669 J-.125 E.01806
G1 X90.629 Y96.013 E.14609
G2 X91.358 Y95.83 I-1.04 J-5.694 E.02294
G1 X93.829 Y93.359 E.10664
G3 X93.038 Y94.696 I-4.027 J-1.48 E.04766
G1 X92.017 Y95.717 E.04405
; CHANGE_LAYER
; Z_HEIGHT: 5
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F6214.236
G1 X93.038 Y94.696 E-.54865
G1 X93.257 Y94.431 E-.13076
G1 X93.376 Y94.255 E-.08059
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 25/42
; update layer progress
M73 L25
M991 S0 P24 ;notify layer change
M106 S226.95
; OBJECT_ID: 15
M204 S10000
G17
G3 Z5.2 I1.086 J-.548 P1  F42000
G1 X90.018 Y87.602 Z5.2
G1 Z5
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F1259
M204 S6000
G1 X90.242 Y87.609 E.0072
G3 X89.958 Y87.602 I-.242 J4.39 E.87927
M204 S250
G1 X90.02 Y87.21 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1259
M204 S5000
G1 X90.263 Y87.217 E.00725
G3 X89.96 Y87.21 I-.263 J4.782 E.88728
; WIPE_START
G1 F6364.704
M204 S6000
G1 X90.263 Y87.217 E-.11527
G1 X90.731 Y87.266 E-.17884
G1 X91.177 Y87.357 E-.17282
G1 X91.636 Y87.498 E-.18264
G1 X91.904 Y87.611 E-.11044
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
G1 X0 Y90 F18000 ; move to safe pos
G1 X-13.0 F3000 ; move to safe pos
M400
M1004 S5 P1  ; external shutter
M400 P300
M971 S11 C11 O0
G92 E0
M73 P88 R3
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




G1 X91.87 Y90.131 F42000
G1 Z5
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F1259
M204 S6000
G1 X93.525 Y90.131 E.04929
G1 X93.228 Y89.63 E.01734
G1 X92.707 Y89.049 E.02324
G1 X92.074 Y88.574 E.02357
G1 X91.87 Y88.47 E.00681
G1 X91.87 Y90.071 E.04767
M204 S10000
G1 X92.243 Y89.758 F42000
; LINE_WIDTH: 0.41212
G1 F1259
M204 S6000
G1 X92.841 Y89.758 E.01744
G1 X92.454 Y89.326 E.01692
G1 X92.243 Y89.168 E.00767
G1 X92.243 Y89.698 E.01546
M204 S10000
G1 X93.271 Y90.338 F42000
; FEATURE: Top surface
; LINE_WIDTH: 0.42
G1 F1259
M204 S2000
G1 X94.083 Y91.15 E.03422
G1 X94.166 Y91.766
G1 X92.738 Y90.338 E.06017
G1 X92.204 Y90.338
G1 X94.162 Y92.296 E.08246
G1 X94.1 Y92.767
G1 X91.671 Y90.338 E.10231
M204 S10000
G1 X91.663 Y88.73 F42000
G1 F1259
M204 S2000
G1 X90.85 Y87.917 E.03426
G1 X90.231 Y87.831
G1 X91.663 Y89.263 E.06032
G1 X91.663 Y89.796
G1 X89.706 Y87.84 E.08243
G1 X89.234 Y87.901
G1 X91.663 Y90.329 E.10231
; WIPE_START
G1 F6364.704
M204 S6000
G1 X90.248 Y88.915 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X88.805 Y88.005 Z5.4 F42000
G1 Z5
G1 E.8 F1800
G1 F1259
M204 S2000
G1 X93.995 Y93.195 E.21863
M73 P89 R3
G1 X93.856 Y93.589
G1 X88.411 Y88.144 E.22936
G1 X88.338 Y88.605
G1 X93.397 Y93.663 E.21309
G1 X92.863 Y93.663
G1 X88.338 Y89.138 E.19062
G1 X88.338 Y89.671
G1 X92.33 Y93.663 E.16815
G1 X91.796 Y93.663
G1 X88.338 Y90.204 E.14567
G1 X87.938 Y90.338
G1 X91.662 Y94.062 E.15686
G1 X91.662 Y94.595
G1 X87.405 Y90.338 E.17933
G1 X86.872 Y90.338
G1 X91.662 Y95.128 E.20179
G1 X91.662 Y95.662
G1 X86.338 Y90.338 E.22425
G1 X86.067 Y90.6
G1 X91.4 Y95.933 E.22465
G1 X90.99 Y96.056
G1 X85.945 Y91.011 E.2125
G1 X85.863 Y91.463
G1 X88.063 Y93.662 E.09265
G1 X87.53 Y93.662
G1 X85.83 Y91.963 E.07157
G1 X85.861 Y92.527
G1 X86.996 Y93.662 E.04782
G1 X86.463 Y93.662
G1 X86.008 Y93.207 E.01916
M204 S10000
G1 X88.338 Y93.937 F42000
G1 F1259
M204 S2000
G1 X90.538 Y96.138 E.09269
G1 X90.038 Y96.171
G1 X88.338 Y94.47 E.07161
G1 X88.338 Y95.004
G1 X89.472 Y96.138 E.04776
G1 X88.792 Y95.991
G1 X88.338 Y95.537 E.01913
; WIPE_START
G1 F6364.704
M204 S6000
G1 X88.792 Y95.991 E-.244
G1 X89.472 Y96.138 E-.26425
G1 X89.003 Y95.669 E-.25175
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X91.611 Y88.496 Z5.4 F42000
G1 X91.682 Y88.302 Z5.4
G1 Z5
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.231118
G1 F1259
M204 S6000
G1 X91.464 Y88.155 E.0039
; LINE_WIDTH: 0.192262
G1 X91.246 Y88.009 E.0031
; WIPE_START
G1 F15000
G1 X91.464 Y88.155 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X91.681 Y95.754 Z5.4 F42000
G1 Z5
G1 E.8 F1800
; LINE_WIDTH: 0.153231
G1 F1259
M204 S6000
G2 X91.456 Y95.931 I.564 J.948 E.0025
M204 S10000
G1 X91.869 Y93.87 F42000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F1259
M204 S6000
G1 X91.869 Y95.525 E.04929
G1 X92.37 Y95.228 E.01734
G1 X92.951 Y94.707 E.02324
G1 X93.426 Y94.074 E.02357
G1 X93.53 Y93.87 E.00681
G1 X91.929 Y93.87 E.04767
M204 S10000
G1 X92.242 Y94.243 F42000
; LINE_WIDTH: 0.41212
G1 F1259
M204 S6000
G1 X92.242 Y94.841 E.01744
G1 X92.674 Y94.454 E.01692
G1 X92.832 Y94.243 E.00767
G1 X92.302 Y94.243 E.01546
; WIPE_START
G1 F6500.542
G1 X92.832 Y94.243 E-.20431
G1 X92.674 Y94.454 E-.10144
G1 X92.242 Y94.841 E-.2237
G1 X92.242 Y94.243 E-.23055
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X88.131 Y93.869 Z5.4 F42000
G1 Z5
G1 E.8 F1800
; LINE_WIDTH: 0.41999
G1 F1259
M204 S6000
G1 X86.475 Y93.869 E.04931
G1 X86.772 Y94.37 E.01733
G1 X87.293 Y94.951 E.02324
G1 X87.926 Y95.426 E.02357
G1 X88.131 Y95.53 E.00686
G1 X88.131 Y93.929 E.04769
M204 S10000
G1 X87.757 Y94.242 F42000
; LINE_WIDTH: 0.41238
G1 F1259
M204 S6000
G1 X87.159 Y94.242 E.01746
G1 X87.546 Y94.674 E.01692
G1 X87.758 Y94.833 E.00771
G1 X87.758 Y94.302 E.01548
; WIPE_START
G1 F6495.967
G1 X87.758 Y94.833 E-.20431
G1 X87.546 Y94.674 E-.10182
G1 X87.159 Y94.242 E-.22335
G1 X87.757 Y94.242 E-.23052
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X88.131 Y90.131 Z5.4 F42000
G1 Z5
G1 E.8 F1800
; LINE_WIDTH: 0.41999
G1 F1259
M204 S6000
G1 X88.131 Y88.475 E.04931
G1 X87.63 Y88.772 E.01734
G1 X87.049 Y89.293 E.02324
G1 X86.574 Y89.926 E.02357
G1 X86.47 Y90.131 E.00685
G1 X88.071 Y90.131 E.04768
M204 S10000
G1 X87.758 Y89.758 F42000
; LINE_WIDTH: 0.41237
G1 F1259
M204 S6000
G1 X87.758 Y89.159 E.01747
G1 X87.326 Y89.546 E.01693
G1 X87.167 Y89.758 E.00771
G1 X87.698 Y89.758 E.01548
; CHANGE_LAYER
; Z_HEIGHT: 5.2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F6496.143
G1 X87.167 Y89.758 E-.2043
G1 X87.326 Y89.546 E-.10172
G1 X87.758 Y89.159 E-.22345
G1 X87.758 Y89.758 E-.23053
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 26/42
; update layer progress
M73 L26
M991 S0 P25 ;notify layer change
M106 S229.5
; OBJECT_ID: 15
M204 S10000
G17
G3 Z5.4 I-.861 J.86 P1  F42000
G1 X90.877 Y92.877 Z5.4
G1 Z5.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F1200
M204 S6000
G1 X94.316 Y92.879 E.11058
G3 X90.877 Y96.309 I-4.328 J-.9 E.16535
G1 X90.877 Y92.937 E.10841
M204 S250
G1 X90.485 Y92.485 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1200
M204 S5000
G1 X94.765 Y92.487 E.12749
G3 X90.485 Y96.765 I-4.781 J-.502 E.19499
G1 X90.485 Y92.545 E.12571
; WIPE_START
G1 F6364.704
M204 S6000
G1 X92.485 Y92.518 E-.76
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
            G0 Z5.6 F4000
            G39.3 S1
            G0 Z5.6 F4000
            G392 S0
          
        M623
    
    M623
M623
; SKIPPABLE_END




G1 X91.269 Y93.269 F42000
G1 Z5.2
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F1200
M204 S6000
G1 X91.269 Y95.79 E.07509
G1 X91.926 Y95.509 E.02129
G2 X93.791 Y93.27 I-2.03 J-3.587 E.0887
G1 X91.329 Y93.27 E.07333
M204 S10000
G1 X91.646 Y93.647 F42000
G1 F1200
M204 S6000
G1 X91.646 Y95.224 E.04699
G1 X92.165 Y94.908 E.01808
G2 X93.223 Y93.647 I-2.359 J-3.056 E.04942
G1 X91.706 Y93.647 E.04519
M204 S10000
G1 X92.009 Y94.01 F42000
; LINE_WIDTH: 0.39159
G1 F1200
M204 S6000
G1 X92.009 Y94.567 E.01534
G2 X92.567 Y94.01 I-1.798 J-2.359 E.02177
G1 X92.069 Y94.01 E.01371
; WIPE_START
G1 F6883.299
G1 X92.567 Y94.01 E-.2051
G1 X92.315 Y94.299 E-.15797
G1 X92.009 Y94.567 E-.16746
G1 X92.009 Y94.01 E-.22947
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X90.877 Y91.123 Z5.6 F42000
G1 Z5.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F1200
M204 S6000
G1 X90.879 Y87.684 E.11058
G1 X91.234 Y87.779 E.01183
G3 X94.309 Y91.123 I-1.257 J4.242 E.15341
G1 X90.937 Y91.123 E.10842
M204 S250
G1 X90.485 Y91.515 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1200
M204 S5000
G1 X90.487 Y87.235 E.12749
G1 X90.706 Y87.262 E.00657
G3 X94.765 Y91.515 I-.71 J4.742 E.18851
G1 X90.545 Y91.515 E.1257
; WIPE_START
G1 F6364.704
M204 S6000
G1 X90.518 Y89.515 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X91.269 Y90.731 Z5.6 F42000
G1 Z5.2
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F1200
M204 S6000
G1 X93.797 Y90.731 E.07529
G1 X93.792 Y90.712 E.00058
G2 X91.27 Y88.215 I-3.78 J1.296 E.10952
G1 X91.27 Y90.671 E.07314
M204 S10000
G1 X91.647 Y90.354 F42000
G1 F1200
M204 S6000
G1 X93.229 Y90.354 E.04714
G2 X91.647 Y88.778 I-3.299 J1.731 E.06755
G1 X91.647 Y90.294 E.04515
M204 S10000
G1 X92.008 Y89.992 F42000
; LINE_WIDTH: 0.38882
G1 F1200
M204 S6000
G1 X92.565 Y89.992 E.0152
G1 X92.091 Y89.493 E.01881
G1 X92.009 Y89.433 E.00278
G1 X92.008 Y89.932 E.01364
; WIPE_START
G1 F6938.422
G1 X92.009 Y89.433 E-.20556
G1 X92.091 Y89.493 E-.04191
G1 X92.565 Y89.992 E-.28344
G1 X92.008 Y89.992 E-.22909
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X89.123 Y91.123 Z5.6 F42000
G1 Z5.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F1200
M204 S6000
G1 X85.692 Y91.123 E.11034
G3 X89.123 Y87.691 I4.323 J.891 E.16522
G1 X89.123 Y91.063 E.10842
M204 S250
G1 X89.515 Y91.515 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1200
M204 S5000
G1 X85.235 Y91.515 E.1275
G3 X89.515 Y87.235 I4.78 J.5 E.19505
G1 X89.515 Y91.455 E.12571
; WIPE_START
G1 F6364.704
M204 S6000
G1 X87.515 Y91.483 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X88.731 Y90.731 Z5.6 F42000
G1 Z5.2
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F1200
M204 S6000
G1 X88.731 Y88.209 E.0751
G1 X88.07 Y88.493 E.02143
G2 X86.21 Y90.731 I1.937 J3.503 E.0887
G1 X88.671 Y90.731 E.07331
M204 S10000
G1 X88.354 Y90.354 F42000
G1 F1200
M204 S6000
G1 X88.354 Y88.776 E.047
G1 X87.826 Y89.099 E.01844
G2 X86.776 Y90.354 I2.365 J3.045 E.0491
G1 X88.294 Y90.354 E.04521
M204 S10000
G1 X87.991 Y89.991 F42000
; LINE_WIDTH: 0.39178
G1 F1200
M204 S6000
G1 X87.991 Y89.433 E.01539
G2 X87.432 Y89.991 I1.824 J2.383 E.02182
G1 X87.931 Y89.991 E.01374
; WIPE_START
G1 F6879.55
G1 X87.432 Y89.991 E-.20497
G1 X87.683 Y89.703 E-.15683
G1 X87.991 Y89.433 E-.1686
G1 X87.991 Y89.991 E-.2296
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X89.123 Y92.877 Z5.6 F42000
G1 Z5.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F1200
M204 S6000
G1 X89.123 Y96.309 E.11035
G3 X85.691 Y92.877 I.894 J-4.325 E.16522
G1 X89.063 Y92.877 E.10842
M204 S250
G1 X89.515 Y92.485 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1200
M204 S5000
G1 X89.515 Y96.765 E.1275
G3 X85.235 Y92.485 I.501 J-4.781 E.19504
G1 X89.455 Y92.485 E.12571
; WIPE_START
G1 F6364.704
M204 S6000
G1 X89.483 Y94.485 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X88.731 Y93.269 Z5.6 F42000
G1 Z5.2
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F1200
M204 S6000
G1 X86.209 Y93.269 E.0751
G1 X86.493 Y93.93 E.02141
G2 X88.731 Y95.791 I3.503 J-1.937 E.08872
G1 X88.731 Y93.329 E.07331
M204 S10000
G1 X88.354 Y93.646 F42000
G1 F1200
M204 S6000
G1 X86.776 Y93.646 E.047
G1 X87.099 Y94.174 E.01845
G2 X88.354 Y95.224 I3.018 J-2.332 E.04911
G1 X88.354 Y93.706 E.04522
M204 S10000
G1 X87.991 Y94.009 F42000
; LINE_WIDTH: 0.39179
G1 F1200
M204 S6000
G1 X87.433 Y94.009 E.01538
G2 X87.991 Y94.567 I2.355 J-1.8 E.0218
G1 X87.991 Y94.069 E.01371
; CHANGE_LAYER
; Z_HEIGHT: 5.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F6879.354
G1 X87.991 Y94.567 E-.20474
G1 X87.702 Y94.316 E-.15728
G1 X87.433 Y94.009 E-.16817
G1 X87.991 Y94.009 E-.2298
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 27/42
; update layer progress
M73 L27
M991 S0 P26 ;notify layer change
; OBJECT_ID: 15
M204 S10000
G17
G3 Z5.6 I.444 J1.133 P1  F42000
G1 X90.877 Y92.877 Z5.6
G1 Z5.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F1200
M204 S6000
G1 X94.309 Y92.877 E.11035
G1 X94.275 Y93.03 E.00503
G3 X90.877 Y96.308 I-4.278 J-1.034 E.16027
G1 X90.877 Y92.937 E.10841
M204 S250
G1 X90.485 Y92.485 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1200
M204 S5000
M73 P90 R3
G1 X94.765 Y92.485 E.12749
G1 X94.74 Y92.692 E.0062
G3 X90.485 Y96.765 I-4.744 J-.696 E.18894
G1 X90.485 Y92.545 E.1257
; WIPE_START
G1 F6364.704
M204 S6000
G1 X92.485 Y92.517 E-.76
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
            G0 Z5.8 F4000
            G39.3 S1
            G0 Z5.8 F4000
            G392 S0
          
        M623
    
    M623
M623
; SKIPPABLE_END




G1 X91.269 Y93.269 F42000
G1 Z5.4
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F1200
M204 S6000
G1 X91.269 Y95.791 E.07512
G1 X91.926 Y95.509 E.0213
G2 X93.789 Y93.269 I-2.007 J-3.564 E.08872
G1 X91.329 Y93.269 E.07327
M204 S10000
G1 X91.646 Y93.646 F42000
G1 F1200
M204 S6000
G1 X91.646 Y95.224 E.04699
G1 X92.165 Y94.908 E.0181
G2 X93.224 Y93.646 I-2.072 J-2.815 E.04953
G1 X91.706 Y93.646 E.04522
M204 S10000
G1 X92.009 Y94.009 F42000
; LINE_WIDTH: 0.39168
G1 F1200
M204 S6000
G1 X92.009 Y94.567 E.01536
G2 X92.567 Y94.009 I-1.793 J-2.35 E.02179
G1 X92.069 Y94.009 E.0137
; WIPE_START
G1 F6881.523
G1 X92.567 Y94.009 E-.20488
G1 X92.315 Y94.298 E-.15777
G1 X92.009 Y94.567 E-.16769
G1 X92.009 Y94.009 E-.22965
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X89.123 Y92.877 Z5.8 F42000
G1 Z5.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F1200
M204 S6000
G1 X89.123 Y96.309 E.11035
G3 X85.691 Y92.877 I.895 J-4.327 E.16521
G1 X89.063 Y92.877 E.10842
M204 S250
G1 X89.515 Y92.485 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1200
M204 S5000
G1 X89.515 Y96.765 E.12749
G3 X85.235 Y92.485 I.501 J-4.782 E.19503
G1 X89.455 Y92.485 E.1257
; WIPE_START
G1 F6364.704
M204 S6000
G1 X89.483 Y94.485 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X88.731 Y93.269 Z5.8 F42000
G1 Z5.4
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F1200
M204 S6000
G1 X86.209 Y93.269 E.07511
G1 X86.491 Y93.926 E.02128
G2 X88.731 Y95.791 I3.509 J-1.936 E.08887
G1 X88.731 Y93.329 E.07334
M204 S10000
G1 X88.354 Y93.646 F42000
G1 F1200
M204 S6000
G1 X86.776 Y93.646 E.047
G1 X87.092 Y94.165 E.0181
G2 X88.354 Y95.224 I2.812 J-2.069 E.04953
G1 X88.354 Y93.706 E.04521
M204 S10000
G1 X87.991 Y94.009 F42000
; LINE_WIDTH: 0.3917
G1 F1200
M204 S6000
G1 X87.433 Y94.009 E.01536
G2 X87.991 Y94.567 I2.335 J-1.777 E.02179
G1 X87.991 Y94.069 E.01371
; WIPE_START
G1 F6881.129
G1 X87.991 Y94.567 E-.20494
G1 X87.704 Y94.317 E-.15655
G1 X87.433 Y94.009 E-.16892
G1 X87.991 Y94.009 E-.22959
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X89.123 Y91.123 Z5.8 F42000
G1 Z5.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F1200
M204 S6000
G1 X85.691 Y91.123 E.11035
G3 X89.123 Y87.691 I4.327 J.895 E.16521
G1 X89.123 Y91.063 E.10843
M204 S250
G1 X89.515 Y91.515 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1200
M204 S5000
G1 X85.235 Y91.515 E.12749
G3 X89.515 Y87.235 I4.782 J.501 E.19503
G1 X89.515 Y91.455 E.1257
; WIPE_START
G1 F6364.704
M204 S6000
G1 X87.515 Y91.483 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X88.731 Y90.731 Z5.8 F42000
G1 Z5.4
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F1200
M204 S6000
G1 X88.731 Y88.209 E.07511
G1 X88.074 Y88.491 E.02129
G2 X86.209 Y90.731 I1.934 J3.506 E.08885
G1 X88.671 Y90.731 E.07332
M204 S10000
G1 X88.354 Y90.354 F42000
G1 F1200
M204 S6000
G1 X88.354 Y88.776 E.047
G1 X87.835 Y89.092 E.01809
G2 X86.776 Y90.354 I2.072 J2.816 E.04954
G1 X88.294 Y90.354 E.04522
M204 S10000
G1 X87.991 Y89.991 F42000
; LINE_WIDTH: 0.3917
G1 F1200
M204 S6000
G1 X87.991 Y89.433 E.01536
G2 X87.433 Y89.991 I1.777 J2.335 E.02179
G1 X87.931 Y89.991 E.01371
; WIPE_START
G1 F6881.129
G1 X87.433 Y89.991 E-.20494
G1 X87.683 Y89.704 E-.15657
G1 X87.991 Y89.433 E-.1689
G1 X87.991 Y89.991 E-.2296
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X90.877 Y91.123 Z5.8 F42000
G1 Z5.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F1200
M204 S6000
G1 X90.877 Y87.691 E.11035
G1 X91.043 Y87.728 E.00545
G3 X94.309 Y91.123 I-1.047 J4.276 E.15986
G1 X90.937 Y91.123 E.10842
M204 S250
G1 X90.485 Y91.515 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1200
M204 S5000
G1 X90.485 Y87.235 E.1275
G1 X90.705 Y87.262 E.00661
G3 X94.765 Y91.515 I-.709 J4.742 E.18853
G1 X90.545 Y91.515 E.1257
; WIPE_START
G1 F6364.704
M204 S6000
G1 X90.517 Y89.515 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X91.269 Y90.731 Z5.8 F42000
G1 Z5.4
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F1200
M204 S6000
G1 X93.791 Y90.731 E.07512
G1 X93.735 Y90.557 E.00545
G2 X91.269 Y88.211 I-3.796 J1.521 E.10457
G1 X91.269 Y90.671 E.07328
M204 S10000
G1 X91.646 Y90.354 F42000
G1 F1200
M204 S6000
G1 X93.224 Y90.354 E.04699
G1 X92.908 Y89.835 E.0181
G2 X91.646 Y88.776 I-2.815 J2.072 E.04953
G1 X91.646 Y90.294 E.04522
M204 S10000
G1 X92.009 Y89.991 F42000
; LINE_WIDTH: 0.39169
G1 F1200
M204 S6000
G1 X92.567 Y89.991 E.01536
G2 X92.009 Y89.433 I-2.35 J1.793 E.02179
G1 X92.009 Y89.931 E.0137
; CHANGE_LAYER
; Z_HEIGHT: 5.6
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F6881.325
G1 X92.009 Y89.433 E-.20489
G1 X92.298 Y89.685 E-.15778
G1 X92.567 Y89.991 E-.16769
G1 X92.009 Y89.991 E-.22965
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 28/42
; update layer progress
M73 L28
M991 S0 P27 ;notify layer change
; OBJECT_ID: 15
M204 S10000
G17
G3 Z5.8 I-1.133 J-.444 P1  F42000
G1 X90.877 Y92.877 Z5.8
G1 Z5.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F1200
M204 S6000
G1 X94.309 Y92.877 E.11035
G1 X94.272 Y93.042 E.00544
G3 X90.877 Y96.308 I-4.274 J-1.046 E.15986
G1 X90.877 Y92.937 E.10841
M204 S250
G1 X90.485 Y92.485 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1200
M204 S5000
G1 X94.765 Y92.485 E.1275
G1 X94.738 Y92.705 E.00659
G3 X90.485 Y96.765 I-4.742 J-.708 E.18855
G1 X90.485 Y92.545 E.12571
; WIPE_START
G1 F6364.704
M204 S6000
G1 X92.485 Y92.517 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G17
G3 Z6 I1.217 J0 P1  F42000
;===================== date: 20250206 =====================

; don't support timelapse gcode in spiral_mode and by object sequence for I3 structure printer
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
G92 E0
G1 Z6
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
            G0 Z6 F4000
            G39.3 S1
            G0 Z6 F4000
            G392 S0
          
        M623
    
    M623
M623
; SKIPPABLE_END




G1 X91.269 Y93.269 F42000
G1 Z5.6
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F1200
M204 S6000
G1 X91.269 Y95.791 E.0751
G1 X91.931 Y95.506 E.02146
G2 X93.789 Y93.269 I-2.018 J-3.566 E.08855
G1 X91.329 Y93.269 E.07328
M204 S10000
G1 X91.646 Y93.646 F42000
G1 F1200
M204 S6000
G1 X91.646 Y95.224 E.04699
G1 X92.174 Y94.901 E.01842
G2 X93.224 Y93.646 I-2.374 J-3.053 E.04912
G1 X91.706 Y93.646 E.04521
M204 S10000
G1 X92.009 Y94.009 F42000
; LINE_WIDTH: 0.39172
G1 F1200
M204 S6000
G1 X92.009 Y94.568 E.01539
G2 X92.567 Y94.009 I-1.842 J-2.4 E.02182
G1 X92.069 Y94.009 E.01373
; WIPE_START
G1 F6880.734
G1 X92.567 Y94.009 E-.20492
G1 X92.315 Y94.298 E-.15787
G1 X92.009 Y94.568 E-.16756
G1 X92.009 Y94.009 E-.22965
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X89.123 Y92.877 Z6 F42000
G1 Z5.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F1200
M204 S6000
G1 X89.123 Y96.309 E.11036
G3 X85.692 Y92.877 I.893 J-4.324 E.16522
G1 X89.063 Y92.877 E.10841
M204 S250
G1 X89.515 Y92.485 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1200
M204 S5000
G1 X89.515 Y96.765 E.1275
G3 X85.235 Y92.485 I.5 J-4.78 E.19505
G1 X89.455 Y92.485 E.12571
; WIPE_START
G1 F6364.704
M204 S6000
G1 X89.483 Y94.485 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X88.731 Y93.269 Z6 F42000
G1 Z5.6
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F1200
M204 S6000
G1 X86.209 Y93.269 E.0751
G1 X86.494 Y93.931 E.02146
G2 X88.731 Y95.791 I3.503 J-1.938 E.08868
G1 X88.731 Y93.329 E.07332
M204 S10000
G1 X88.354 Y93.646 F42000
G1 F1200
M204 S6000
G1 X86.776 Y93.646 E.04699
G1 X87.098 Y94.173 E.01841
G2 X88.354 Y95.224 I3.044 J-2.363 E.04913
G1 X88.354 Y93.706 E.04521
M204 S10000
G1 X87.991 Y94.009 F42000
; LINE_WIDTH: 0.39173
G1 F1200
M204 S6000
G1 X87.433 Y94.009 E.01538
G2 X87.991 Y94.568 I2.379 J-1.82 E.02182
G1 X87.991 Y94.069 E.01373
; WIPE_START
G1 F6880.537
G1 X87.991 Y94.568 E-.20497
G1 X87.704 Y94.318 E-.1564
G1 X87.433 Y94.009 E-.16904
G1 X87.991 Y94.009 E-.2296
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X89.123 Y91.123 Z6 F42000
G1 Z5.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F1200
M204 S6000
G1 X85.692 Y91.123 E.11034
G3 X89.123 Y87.692 I4.323 J.891 E.16522
G1 X89.123 Y91.063 E.10841
M204 S250
G1 X89.515 Y91.515 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1200
M204 S5000
G1 X85.235 Y91.515 E.1275
G3 X89.515 Y87.235 I4.78 J.5 E.19505
G1 X89.515 Y91.455 E.12571
; WIPE_START
G1 F6364.704
M204 S6000
G1 X87.515 Y91.483 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X88.731 Y90.731 Z6 F42000
G1 Z5.6
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F1200
M204 S6000
G1 X88.731 Y88.209 E.07511
G1 X88.069 Y88.494 E.02146
G2 X86.209 Y90.731 I1.938 J3.502 E.08867
G1 X88.671 Y90.731 E.07332
M204 S10000
G1 X88.354 Y90.354 F42000
G1 F1200
M204 S6000
G1 X88.354 Y88.776 E.04699
G1 X87.827 Y89.098 E.0184
G2 X86.776 Y90.354 I2.363 J3.045 E.04913
G1 X88.294 Y90.354 E.04521
M204 S10000
G1 X87.991 Y89.991 F42000
; LINE_WIDTH: 0.39174
G1 F1200
M204 S6000
G1 X87.991 Y89.433 E.01538
G2 X87.432 Y89.991 I1.821 J2.38 E.02182
G1 X87.931 Y89.991 E.01373
; WIPE_START
G1 F6880.339
G1 X87.432 Y89.991 E-.20497
G1 X87.682 Y89.704 E-.15644
G1 X87.991 Y89.433 E-.16899
G1 X87.991 Y89.991 E-.2296
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X90.877 Y91.123 Z6 F42000
G1 Z5.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F1200
M204 S6000
G1 X90.877 Y87.691 E.11035
G1 X91.042 Y87.728 E.00544
G3 X94.309 Y91.123 I-1.046 J4.275 E.15987
G1 X90.937 Y91.123 E.10842
M204 S250
G1 X90.485 Y91.515 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1200
M204 S5000
G1 X90.485 Y87.235 E.1275
G1 X90.705 Y87.262 E.00659
G3 X94.765 Y91.515 I-.708 J4.742 E.18855
G1 X90.545 Y91.515 E.12571
; WIPE_START
G1 F6364.704
M204 S6000
G1 X90.517 Y89.515 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X91.269 Y90.731 Z6 F42000
G1 Z5.6
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F1200
M204 S6000
G1 X93.791 Y90.731 E.07511
G1 X93.731 Y90.546 E.00577
G2 X91.269 Y88.212 I-3.784 J1.524 E.10424
G1 X91.269 Y90.671 E.07325
M204 S10000
G1 X91.646 Y90.354 F42000
M73 P91 R3
G1 F1200
M204 S6000
G1 X93.224 Y90.354 E.04699
G1 X92.901 Y89.826 E.01842
G2 X91.646 Y88.776 I-3.06 J2.38 E.04912
G1 X91.646 Y90.294 E.04522
M204 S10000
G1 X92.009 Y89.991 F42000
; LINE_WIDTH: 0.39172
G1 F1200
M204 S6000
G1 X92.568 Y89.991 E.01539
G2 X92.009 Y89.433 I-2.4 J1.842 E.02182
G1 X92.009 Y89.931 E.01373
; CHANGE_LAYER
; Z_HEIGHT: 5.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F6880.734
G1 X92.009 Y89.433 E-.20492
G1 X92.298 Y89.685 E-.15787
G1 X92.568 Y89.991 E-.16756
G1 X92.009 Y89.991 E-.22964
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 29/42
; update layer progress
M73 L29
M991 S0 P28 ;notify layer change
; OBJECT_ID: 15
M204 S10000
G17
G3 Z6 I-1.133 J-.444 P1  F42000
G1 X90.877 Y92.877 Z6
G1 Z5.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F1200
M204 S6000
G1 X94.309 Y92.878 E.11035
G3 X90.877 Y96.309 I-4.325 J-.894 E.16521
G1 X90.877 Y92.937 E.10842
M204 S250
G1 X90.485 Y92.485 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1200
M204 S5000
G1 X94.765 Y92.486 E.12749
G3 X90.485 Y96.765 I-4.78 J-.5 E.19503
G1 X90.485 Y92.545 E.1257
; WIPE_START
G1 F6364.704
M204 S6000
G1 X92.485 Y92.517 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G17
G3 Z6.2 I1.217 J0 P1  F42000
;===================== date: 20250206 =====================

; don't support timelapse gcode in spiral_mode and by object sequence for I3 structure printer
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
G92 E0
G1 Z6.2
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
            G0 Z6.2 F4000
            G39.3 S1
            G0 Z6.2 F4000
            G392 S0
          
        M623
    
    M623
M623
; SKIPPABLE_END




G1 X91.269 Y93.269 F42000
G1 Z5.8
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F1200
M204 S6000
G1 X91.269 Y95.791 E.0751
G1 X91.932 Y95.506 E.02148
G2 X93.791 Y93.27 I-2.027 J-3.576 E.08853
G1 X91.329 Y93.269 E.07332
M204 S10000
G1 X91.646 Y93.646 F42000
G1 F1200
M204 S6000
G1 X91.646 Y95.224 E.04699
G1 X92.173 Y94.902 E.01841
G2 X93.224 Y93.647 I-2.374 J-3.054 E.04911
G1 X91.706 Y93.646 E.0452
M204 S10000
G1 X92.009 Y94.009 F42000
; LINE_WIDTH: 0.39166
G1 F1200
M204 S6000
G1 X92.009 Y94.568 E.01538
G2 X92.567 Y94.009 I-1.839 J-2.397 E.02181
G1 X92.069 Y94.009 E.01372
; WIPE_START
G1 F6881.919
G1 X92.567 Y94.009 E-.20492
G1 X92.315 Y94.298 E-.15785
G1 X92.009 Y94.568 E-.16757
G1 X92.009 Y94.009 E-.22967
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X89.123 Y92.877 Z6.2 F42000
G1 Z5.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F1200
M204 S6000
G1 X89.123 Y96.309 E.11035
G3 X85.691 Y92.877 I.893 J-4.325 E.16522
G1 X89.063 Y92.877 E.10842
M204 S250
G1 X89.515 Y92.485 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1200
M204 S5000
G1 X89.515 Y96.765 E.12749
G3 X85.235 Y92.485 I.499 J-4.78 E.19504
G1 X89.455 Y92.485 E.1257
; WIPE_START
G1 F6364.704
M204 S6000
G1 X89.483 Y94.485 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X88.731 Y93.269 Z6.2 F42000
G1 Z5.8
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F1200
M204 S6000
G1 X86.209 Y93.269 E.07511
G1 X86.494 Y93.932 E.02148
G2 X88.731 Y95.791 I3.502 J-1.939 E.08866
G1 X88.731 Y93.329 E.07332
M204 S10000
G1 X88.354 Y93.646 F42000
G1 F1200
M204 S6000
G1 X86.776 Y93.646 E.04699
G1 X87.098 Y94.173 E.01839
G2 X88.354 Y95.224 I3.044 J-2.361 E.04915
G1 X88.354 Y93.706 E.0452
M204 S10000
G1 X87.991 Y94.009 F42000
; LINE_WIDTH: 0.39172
G1 F1200
M204 S6000
G1 X87.433 Y94.009 E.01538
G2 X87.991 Y94.568 I2.378 J-1.819 E.02182
G1 X87.991 Y94.069 E.01373
; WIPE_START
G1 F6880.734
G1 X87.991 Y94.568 E-.20498
G1 X87.704 Y94.318 E-.15633
G1 X87.433 Y94.009 E-.16911
G1 X87.991 Y94.009 E-.22958
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X89.123 Y91.123 Z6.2 F42000
G1 Z5.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F1200
M204 S6000
G1 X85.691 Y91.123 E.11035
G3 X89.123 Y87.691 I4.324 J.893 E.16522
G1 X89.123 Y91.063 E.10842
M204 S250
G1 X89.515 Y91.515 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1200
M204 S5000
G1 X85.235 Y91.515 E.12749
G3 X89.515 Y87.235 I4.78 J.499 E.19504
G1 X89.515 Y91.455 E.1257
; WIPE_START
G1 F6364.704
M204 S6000
G1 X87.515 Y91.483 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X88.731 Y90.731 Z6.2 F42000
G1 Z5.8
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F1200
M204 S6000
G1 X88.731 Y88.209 E.07511
G1 X88.068 Y88.494 E.02148
G2 X86.209 Y90.731 I1.939 J3.502 E.08866
G1 X88.671 Y90.731 E.07332
M204 S10000
G1 X88.354 Y90.354 F42000
G1 F1200
M204 S6000
G1 X88.354 Y88.776 E.04699
G1 X87.827 Y89.098 E.01839
G2 X86.776 Y90.354 I2.362 J3.044 E.04914
G1 X88.294 Y90.354 E.04521
M204 S10000
G1 X87.991 Y89.991 F42000
; LINE_WIDTH: 0.39171
G1 F1200
M204 S6000
G1 X87.991 Y89.433 E.01538
G2 X87.432 Y89.991 I1.82 J2.379 E.02182
G1 X87.931 Y89.991 E.01373
; WIPE_START
G1 F6880.931
G1 X87.432 Y89.991 E-.20497
G1 X87.682 Y89.705 E-.15618
G1 X87.991 Y89.433 E-.16926
G1 X87.991 Y89.991 E-.22959
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X90.877 Y91.123 Z6.2 F42000
G1 Z5.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F1200
M204 S6000
G1 X90.878 Y87.691 E.11036
G1 X91.042 Y87.727 E.0054
G3 X94.309 Y91.123 I-1.046 J4.276 E.15989
G1 X90.937 Y91.123 E.10842
M204 S250
G1 X90.485 Y91.515 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1200
M204 S5000
G1 X90.486 Y87.235 E.1275
G3 X94.765 Y91.515 I-.501 J4.781 E.19502
G1 X90.545 Y91.515 E.1257
; WIPE_START
G1 F6364.704
M204 S6000
G1 X90.517 Y89.515 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X91.269 Y90.731 Z6.2 F42000
M73 P91 R2
G1 Z5.8
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F1200
M204 S6000
G1 X93.791 Y90.731 E.0751
G1 X93.731 Y90.547 E.00576
G2 X91.27 Y88.211 I-3.788 J1.527 E.10425
G1 X91.269 Y90.671 E.07327
M204 S10000
G1 X91.646 Y90.354 F42000
G1 F1200
M204 S6000
G1 X93.224 Y90.354 E.04699
G1 X92.902 Y89.827 E.01841
G2 X91.647 Y88.776 I-3.054 J2.374 E.04911
G1 X91.646 Y90.294 E.0452
M204 S10000
G1 X92.009 Y89.991 F42000
; LINE_WIDTH: 0.39166
G1 F1200
M204 S6000
G1 X92.568 Y89.991 E.01538
G2 X92.009 Y89.433 I-2.398 J1.841 E.02181
G1 X92.009 Y89.931 E.01372
; CHANGE_LAYER
; Z_HEIGHT: 6
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F6881.919
G1 X92.009 Y89.433 E-.20492
G1 X92.298 Y89.685 E-.15785
G1 X92.568 Y89.991 E-.16757
G1 X92.009 Y89.991 E-.22967
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 30/42
; update layer progress
M73 L30
M991 S0 P29 ;notify layer change
; OBJECT_ID: 15
M204 S10000
G17
G3 Z6.2 I-1.133 J-.444 P1  F42000
G1 X90.877 Y92.877 Z6.2
G1 Z6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F1200
M204 S6000
G1 X94.309 Y92.877 E.11035
G1 X94.273 Y93.041 E.00539
G3 X90.877 Y96.309 I-4.276 J-1.045 E.15991
G1 X90.877 Y92.937 E.10842
M204 S250
G1 X90.485 Y92.485 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1200
M204 S5000
G1 X94.764 Y92.497 E.12746
G3 X90.485 Y96.765 I-4.78 J-.513 E.19468
G1 X90.485 Y92.545 E.1257
; WIPE_START
G1 F6364.704
M204 S6000
G1 X92.485 Y92.522 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G17
G3 Z6.4 I1.217 J0 P1  F42000
;===================== date: 20250206 =====================

; don't support timelapse gcode in spiral_mode and by object sequence for I3 structure printer
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
G92 E0
G1 Z6.4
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
            G0 Z6.4 F4000
            G39.3 S1
            G0 Z6.4 F4000
            G392 S0
          
        M623
    
    M623
M623
; SKIPPABLE_END




G1 X91.269 Y93.269 F42000
G1 Z6
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F1200
M204 S6000
G1 X91.269 Y95.79 E.0751
G1 X91.925 Y95.51 E.02124
G2 X93.789 Y93.269 I-2.002 J-3.562 E.08877
G1 X91.329 Y93.269 E.07327
M204 S10000
G1 X91.646 Y93.646 F42000
G1 F1200
M204 S6000
G1 X91.646 Y95.225 E.04701
G1 X92.167 Y94.907 E.01817
G2 X93.224 Y93.646 I-2.361 J-3.053 E.04937
G1 X91.706 Y93.646 E.0452
M204 S10000
G1 X92.009 Y94.009 F42000
; LINE_WIDTH: 0.39171
G1 F1200
M204 S6000
G1 X92.009 Y94.567 E.01537
G2 X92.567 Y94.009 I-1.817 J-2.376 E.0218
G1 X92.069 Y94.009 E.01373
; WIPE_START
G1 F6880.931
G1 X92.567 Y94.009 E-.20503
G1 X92.315 Y94.298 E-.15794
G1 X92.009 Y94.567 E-.1675
G1 X92.009 Y94.009 E-.22953
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X89.123 Y92.877 Z6.4 F42000
G1 Z6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F1200
M204 S6000
G1 X89.123 Y96.309 E.11034
G3 X85.691 Y92.877 I.894 J-4.326 E.16522
G1 X89.063 Y92.877 E.10843
M204 S250
G1 X89.515 Y92.485 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1200
M204 S5000
G1 X89.515 Y96.765 E.12749
G3 X85.235 Y92.485 I.5 J-4.78 E.19503
G1 X89.455 Y92.485 E.1257
; WIPE_START
G1 F6364.704
M204 S6000
G1 X89.483 Y94.485 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X88.731 Y93.269 Z6.4 F42000
G1 Z6
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F1200
M204 S6000
G1 X86.209 Y93.269 E.07511
G1 X86.494 Y93.932 E.02149
G2 X88.731 Y95.791 I3.502 J-1.939 E.08864
G1 X88.731 Y93.329 E.07332
M204 S10000
G1 X88.354 Y93.646 F42000
G1 F1200
M204 S6000
G1 X86.776 Y93.646 E.04699
G1 X87.098 Y94.173 E.01837
G2 X88.354 Y95.224 I3.05 J-2.367 E.04917
G1 X88.354 Y93.706 E.04522
M204 S10000
G1 X87.991 Y94.009 F42000
; LINE_WIDTH: 0.39173
G1 F1200
M204 S6000
G1 X87.433 Y94.009 E.01538
G2 X87.991 Y94.568 I2.375 J-1.816 E.02182
G1 X87.991 Y94.069 E.01373
; WIPE_START
G1 F6880.537
G1 X87.991 Y94.568 E-.20499
G1 X87.704 Y94.318 E-.15638
G1 X87.433 Y94.009 E-.16906
G1 X87.991 Y94.009 E-.22957
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X89.123 Y91.123 Z6.4 F42000
G1 Z6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F1200
M204 S6000
G1 X85.691 Y91.123 E.11035
G3 X89.123 Y87.691 I4.325 J.894 E.16522
G1 X89.123 Y91.063 E.10842
M204 S250
G1 X89.515 Y91.515 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1200
M204 S5000
G1 X85.235 Y91.515 E.12749
G3 X89.515 Y87.235 I4.78 J.5 E.19503
G1 X89.515 Y91.455 E.1257
; WIPE_START
G1 F6364.704
M204 S6000
G1 X87.515 Y91.483 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X88.731 Y90.731 Z6.4 F42000
G1 Z6
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F1200
M204 S6000
G1 X88.731 Y88.209 E.07511
G1 X88.068 Y88.495 E.02151
G2 X86.209 Y90.731 I1.939 J3.502 E.08863
G1 X88.671 Y90.731 E.07332
M204 S10000
G1 X88.354 Y90.354 F42000
G1 F1200
M204 S6000
G1 X88.354 Y88.776 E.04699
G1 X87.827 Y89.098 E.01837
G2 X86.776 Y90.354 I2.368 J3.051 E.04917
G1 X88.294 Y90.354 E.04522
M204 S10000
G1 X87.991 Y89.991 F42000
; LINE_WIDTH: 0.39174
G1 F1200
M204 S6000
G1 X87.991 Y89.433 E.01538
G2 X87.432 Y89.991 I1.817 J2.376 E.02182
G1 X87.931 Y89.991 E.01373
; WIPE_START
G1 F6880.339
G1 X87.432 Y89.991 E-.20498
G1 X87.682 Y89.704 E-.15638
G1 X87.991 Y89.433 E-.16906
G1 X87.991 Y89.991 E-.22958
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X90.877 Y91.123 Z6.4 F42000
G1 Z6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F1200
M204 S6000
G1 X90.877 Y87.691 E.11035
G1 X91.041 Y87.727 E.0054
G3 X94.309 Y91.123 I-1.045 J4.276 E.15991
G1 X90.937 Y91.123 E.10842
M204 S250
G1 X90.485 Y91.515 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1200
M204 S5000
G1 X90.497 Y87.236 E.12746
G3 X94.765 Y91.515 I-.512 J4.779 E.1947
G1 X90.545 Y91.515 E.1257
; WIPE_START
G1 F6364.704
M204 S6000
M73 P92 R2
G1 X90.522 Y89.515 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X91.269 Y90.731 Z6.4 F42000
G1 Z6
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F1200
M204 S6000
G1 X93.791 Y90.731 E.07511
G1 X93.732 Y90.547 E.00575
G2 X91.269 Y88.211 I-3.784 J1.522 E.10427
G1 X91.269 Y90.671 E.07327
M204 S10000
G1 X91.646 Y90.354 F42000
G1 F1200
M204 S6000
G1 X93.224 Y90.354 E.04699
G1 X92.902 Y89.827 E.01839
G2 X91.646 Y88.776 I-3.042 J2.36 E.04914
G1 X91.646 Y90.294 E.0452
M204 S10000
G1 X92.009 Y89.991 F42000
; LINE_WIDTH: 0.39174
G1 F1200
M204 S6000
G1 X92.567 Y89.991 E.01538
G2 X92.009 Y89.432 I-2.416 J1.855 E.02183
G1 X92.009 Y89.931 E.01375
; CHANGE_LAYER
; Z_HEIGHT: 6.2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F6880.339
G1 X92.009 Y89.432 E-.20507
G1 X92.298 Y89.685 E-.15804
G1 X92.567 Y89.991 E-.16739
G1 X92.009 Y89.991 E-.22951
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 31/42
; update layer progress
M73 L31
M991 S0 P30 ;notify layer change
; OBJECT_ID: 15
M204 S10000
G17
G3 Z6.4 I-1.133 J-.444 P1  F42000
G1 X90.877 Y92.877 Z6.4
G1 Z6.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F1200
M204 S6000
G1 X94.309 Y92.879 E.11034
G3 X90.879 Y96.308 I-4.326 J-.896 E.1651
G1 X90.877 Y92.937 E.10841
M204 S250
G1 X90.485 Y92.485 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1200
M204 S5000
G1 X94.765 Y92.487 E.12749
G3 X90.485 Y96.765 I-4.769 J-.491 E.19508
G1 X90.485 Y92.545 E.12571
; WIPE_START
G1 F6364.704
M204 S6000
G1 X92.485 Y92.518 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G17
G3 Z6.6 I1.217 J0 P1  F42000
;===================== date: 20250206 =====================

; don't support timelapse gcode in spiral_mode and by object sequence for I3 structure printer
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
G92 E0
G1 Z6.6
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
            G0 Z6.6 F4000
            G39.3 S1
            G0 Z6.6 F4000
            G392 S0
          
        M623
    
    M623
M623
; SKIPPABLE_END




G1 X91.27 Y93.27 F42000
G1 Z6.2
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F1200
M204 S6000
G1 X91.271 Y95.79 E.07508
G1 X91.924 Y95.51 E.02117
G2 X93.79 Y93.271 I-2.019 J-3.58 E.08876
G1 X91.33 Y93.27 E.07329
M204 S10000
G1 X91.647 Y93.647 F42000
G1 F1200
M204 S6000
G1 X91.648 Y95.224 E.04697
G1 X92.167 Y94.906 E.01814
G2 X93.223 Y93.647 I-2.349 J-3.041 E.04931
G1 X91.707 Y93.647 E.04515
M204 S10000
G1 X92.01 Y94.01 F42000
; LINE_WIDTH: 0.39124
G1 F1200
M204 S6000
G1 X92.01 Y94.567 E.01532
G2 X92.568 Y94.01 I-1.835 J-2.396 E.02174
G1 X92.07 Y94.01 E.0137
; WIPE_START
G1 F6890.216
G1 X92.568 Y94.01 E-.20521
G1 X92.315 Y94.299 E-.1581
G1 X92.01 Y94.567 E-.16725
G1 X92.01 Y94.01 E-.22943
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X89.123 Y92.877 Z6.6 F42000
G1 Z6.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F1200
M204 S6000
G1 X89.123 Y96.309 E.11035
G3 X85.692 Y92.879 I.894 J-4.326 E.16516
G1 X89.063 Y92.877 E.10841
M204 S250
G1 X89.515 Y92.485 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1200
M204 S5000
G1 X89.515 Y96.765 E.12749
G1 X89.513 Y96.765 E.00006
G3 X85.235 Y92.485 I.491 J-4.769 E.19507
G1 X89.455 Y92.485 E.12571
; WIPE_START
G1 F6364.704
M204 S6000
G1 X89.483 Y94.485 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X88.731 Y93.27 Z6.6 F42000
G1 Z6.2
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F1200
M204 S6000
G1 X86.21 Y93.271 E.07509
G1 X86.498 Y93.939 E.02168
G2 X88.731 Y95.791 I3.496 J-1.944 E.08841
G1 X88.731 Y93.33 E.0733
M204 S10000
G1 X88.354 Y93.647 F42000
G1 F1200
M204 S6000
G1 X86.777 Y93.648 E.04696
G1 X87.103 Y94.18 E.0186
G2 X88.354 Y95.224 I3.056 J-2.388 E.04889
G1 X88.354 Y93.707 E.0452
M204 S10000
G1 X87.991 Y94.01 F42000
; LINE_WIDTH: 0.39151
G1 F1200
M204 S6000
G1 X87.433 Y94.01 E.01538
G2 X87.991 Y94.567 I2.375 J-1.822 E.02178
G1 X87.991 Y94.07 E.01369
; WIPE_START
G1 F6884.879
G1 X87.991 Y94.567 E-.20474
G1 X87.704 Y94.318 E-.15661
G1 X87.433 Y94.01 E-.16879
G1 X87.991 Y94.01 E-.22986
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X89.123 Y91.123 Z6.6 F42000
G1 Z6.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F1200
M204 S6000
G1 X85.691 Y91.123 E.11035
G3 X89.121 Y87.692 I4.326 J.894 E.16516
G1 X89.123 Y91.063 E.10841
M204 S250
G1 X89.515 Y91.515 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1200
M204 S5000
G1 X85.235 Y91.513 E.12749
G3 X89.515 Y87.235 I4.769 J.491 E.19507
G1 X89.515 Y91.455 E.12571
; WIPE_START
G1 F6364.704
M204 S6000
G1 X87.515 Y91.482 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X88.73 Y90.731 Z6.6 F42000
G1 Z6.2
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F1200
M204 S6000
G1 X88.729 Y88.21 E.07509
G1 X88.067 Y88.495 E.02148
G2 X86.209 Y90.731 I1.939 J3.501 E.08861
G1 X88.67 Y90.731 E.07331
M204 S10000
G1 X88.353 Y90.354 F42000
G1 F1200
M204 S6000
G1 X88.352 Y88.777 E.04697
G1 X87.828 Y89.097 E.01831
G2 X86.776 Y90.354 I2.366 J3.049 E.04918
G1 X88.293 Y90.354 E.04518
M204 S10000
G1 X87.99 Y89.991 F42000
; LINE_WIDTH: 0.39147
G1 F1200
M204 S6000
G1 X87.99 Y89.433 E.01535
G2 X87.433 Y89.991 I1.8 J2.356 E.02177
G1 X87.93 Y89.991 E.0137
; WIPE_START
G1 F6885.669
G1 X87.433 Y89.991 E-.20489
G1 X87.682 Y89.705 E-.15623
G1 X87.99 Y89.433 E-.16918
G1 X87.99 Y89.991 E-.2297
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X90.877 Y91.123 Z6.6 F42000
G1 Z6.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F1200
M204 S6000
G1 X90.879 Y87.691 E.11034
G1 X91.041 Y87.727 E.00534
G3 X94.308 Y91.121 I-1.045 J4.276 E.15985
G1 X90.937 Y91.123 E.1084
M204 S250
G1 X90.485 Y91.515 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1200
M204 S5000
G1 X90.487 Y87.235 E.12749
G3 X94.765 Y91.515 I-.491 J4.769 E.19508
G1 X90.545 Y91.515 E.12571
; WIPE_START
G1 F6364.704
M204 S6000
G1 X90.518 Y89.515 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X91.27 Y90.73 Z6.6 F42000
G1 Z6.2
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F1200
M204 S6000
G1 X93.79 Y90.729 E.07508
G1 X93.732 Y90.548 E.00568
G2 X91.271 Y88.211 I-3.79 J1.528 E.10423
G1 X91.27 Y90.67 E.07325
M204 S10000
G1 X91.647 Y90.353 F42000
G1 F1200
M204 S6000
G1 X93.224 Y90.352 E.04697
G1 X92.906 Y89.833 E.01814
G2 X91.647 Y88.777 I-3.057 J2.366 E.04931
G1 X91.647 Y90.293 E.04516
M204 S10000
G1 X92.01 Y89.99 F42000
; LINE_WIDTH: 0.39119
G1 F1200
M204 S6000
G1 X92.566 Y89.99 E.01532
G2 X92.01 Y89.433 I-2.376 J1.818 E.02173
G1 X92.01 Y89.93 E.01368
; CHANGE_LAYER
; Z_HEIGHT: 6.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F6891.206
G1 X92.01 Y89.433 E-.20503
G1 X92.298 Y89.685 E-.15789
G1 X92.566 Y89.99 E-.16748
G1 X92.01 Y89.99 E-.22961
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 32/42
; update layer progress
M73 L32
M991 S0 P31 ;notify layer change
; OBJECT_ID: 15
M204 S10000
G17
G3 Z6.6 I-1.133 J-.444 P1  F42000
G1 X90.877 Y92.877 Z6.6
G1 Z6.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F1200
M204 S6000
G1 X94.309 Y92.877 E.11035
G1 X94.273 Y93.04 E.00537
G3 X90.877 Y96.309 I-4.276 J-1.044 E.15994
G1 X90.877 Y92.937 E.10842
M204 S250
G1 X90.485 Y92.485 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1200
M204 S5000
G1 X94.765 Y92.488 E.12749
G3 X90.485 Y96.765 I-4.779 J-.503 E.19496
G1 X90.485 Y92.545 E.1257
; WIPE_START
G1 F6364.704
M204 S6000
G1 X92.485 Y92.518 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G17
G3 Z6.8 I1.217 J0 P1  F42000
;===================== date: 20250206 =====================

; don't support timelapse gcode in spiral_mode and by object sequence for I3 structure printer
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
G92 E0
G1 Z6.8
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
            G0 Z6.8 F4000
            G39.3 S1
            G0 Z6.8 F4000
            G392 S0
          
        M623
    
    M623
M623
; SKIPPABLE_END




G1 X91.269 Y93.269 F42000
G1 Z6.4
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F1200
M204 S6000
G1 X91.269 Y95.791 E.07511
G1 X91.924 Y95.51 E.02121
G2 X93.789 Y93.269 I-2.007 J-3.567 E.0888
G1 X91.329 Y93.269 E.07326
M204 S10000
G1 X91.646 Y93.646 F42000
G1 F1200
M204 S6000
G1 X91.646 Y95.224 E.04701
G1 X92.168 Y94.906 E.0182
G2 X93.224 Y93.646 I-2.354 J-3.046 E.04934
G1 X91.706 Y93.646 E.0452
M204 S10000
G1 X92.009 Y94.009 F42000
; LINE_WIDTH: 0.39172
G1 F1200
M204 S6000
G1 X92.009 Y94.567 E.01537
G2 X92.568 Y94.009 I-1.842 J-2.404 E.02182
G1 X92.069 Y94.009 E.01375
; WIPE_START
G1 F6880.734
G1 X92.568 Y94.009 E-.20519
G1 X92.315 Y94.298 E-.15814
G1 X92.009 Y94.567 E-.16729
G1 X92.009 Y94.009 E-.22938
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X89.123 Y92.877 Z6.8 F42000
G1 Z6.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F1200
M204 S6000
G1 X89.123 Y96.309 E.11035
G3 X85.691 Y92.877 I.894 J-4.326 E.16522
G1 X89.063 Y92.877 E.10842
M204 S250
G1 X89.515 Y92.485 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1200
M204 S5000
G1 X89.515 Y96.765 E.12749
G3 X85.235 Y92.485 I.489 J-4.769 E.19513
G1 X89.455 Y92.485 E.12571
; WIPE_START
G1 F6364.704
M204 S6000
G1 X89.483 Y94.485 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X88.731 Y93.269 Z6.8 F42000
G1 Z6.4
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F1200
M204 S6000
G1 X86.21 Y93.269 E.07509
G1 X86.498 Y93.939 E.02172
G2 X88.731 Y95.791 I3.499 J-1.947 E.08841
G1 X88.731 Y93.329 E.07332
M204 S10000
G1 X88.354 Y93.646 F42000
G1 F1200
M204 S6000
G1 X86.776 Y93.646 E.04699
G1 X87.097 Y94.171 E.01832
G2 X88.354 Y95.224 I3.058 J-2.373 E.04921
G1 X88.354 Y93.706 E.04522
M204 S10000
G1 X87.991 Y94.009 F42000
; LINE_WIDTH: 0.39167
G1 F1200
M204 S6000
G1 X87.433 Y94.009 E.01538
G2 X87.991 Y94.567 I2.357 J-1.8 E.0218
G1 X87.991 Y94.069 E.01372
; WIPE_START
G1 F6881.721
G1 X87.991 Y94.567 E-.20489
G1 X87.705 Y94.319 E-.15568
G1 X87.433 Y94.009 E-.16977
G1 X87.991 Y94.009 E-.22966
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X89.123 Y91.123 Z6.8 F42000
G1 Z6.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F1200
M204 S6000
G1 X85.691 Y91.123 E.11035
G3 X89.123 Y87.691 I4.324 J.893 E.16522
G1 X89.123 Y91.063 E.10842
M204 S250
G1 X89.515 Y91.515 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1200
M204 S5000
G1 X85.235 Y91.515 E.12749
G3 X89.515 Y87.235 I4.768 J.488 E.19514
G1 X89.515 Y91.455 E.12571
; WIPE_START
G1 F6364.704
M204 S6000
G1 X87.515 Y91.483 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X88.731 Y90.731 Z6.8 F42000
G1 Z6.4
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F1200
M204 S6000
G1 X88.731 Y88.209 E.0751
G1 X88.061 Y88.498 E.02173
G2 X86.209 Y90.731 I1.945 J3.498 E.08841
G1 X88.671 Y90.731 E.07332
M204 S10000
G1 X88.354 Y90.354 F42000
G1 F1200
M204 S6000
M73 P93 R2
G1 X88.354 Y88.777 E.04698
G1 X87.828 Y89.097 E.01833
G2 X86.776 Y90.354 I2.374 J3.058 E.0492
G1 X88.294 Y90.354 E.04522
M204 S10000
G1 X87.991 Y89.991 F42000
; LINE_WIDTH: 0.3917
G1 F1200
M204 S6000
G1 X87.991 Y89.433 E.01538
G2 X87.433 Y89.991 I1.8 J2.357 E.02181
G1 X87.931 Y89.991 E.01372
; WIPE_START
G1 F6881.129
G1 X87.433 Y89.991 E-.20488
G1 X87.682 Y89.705 E-.15594
G1 X87.991 Y89.433 E-.16951
G1 X87.991 Y89.991 E-.22967
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X90.877 Y91.123 Z6.8 F42000
G1 Z6.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F1200
M204 S6000
G1 X90.877 Y87.691 E.11035
G1 X91.04 Y87.727 E.00537
G3 X94.309 Y91.123 I-1.044 J4.276 E.15994
G1 X90.937 Y91.123 E.10842
M204 S250
G1 X90.485 Y91.515 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1200
M204 S5000
G1 X90.495 Y87.236 E.12747
G3 X94.765 Y91.515 I-.511 J4.78 E.19473
G1 X90.545 Y91.515 E.1257
; WIPE_START
G1 F6364.704
M204 S6000
G1 X90.522 Y89.515 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X91.269 Y90.731 Z6.8 F42000
G1 Z6.4
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F1200
M204 S6000
G1 X93.791 Y90.731 E.0751
G1 X93.732 Y90.548 E.00573
G2 X91.269 Y88.211 I-3.79 J1.528 E.10429
G1 X91.269 Y90.671 E.07328
M204 S10000
G1 X91.646 Y90.354 F42000
G1 F1200
M204 S6000
G1 X93.224 Y90.354 E.04701
G1 X92.906 Y89.832 E.0182
G2 X91.646 Y88.777 I-3.011 J2.313 E.04934
G1 X91.646 Y90.294 E.04519
M204 S10000
G1 X92.009 Y89.991 F42000
; LINE_WIDTH: 0.39166
G1 F1200
M204 S6000
G1 X92.567 Y89.991 E.01537
G2 X92.009 Y89.433 I-2.386 J1.827 E.0218
G1 X92.009 Y89.931 E.01372
; CHANGE_LAYER
; Z_HEIGHT: 6.6
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F6881.919
G1 X92.009 Y89.433 E-.20498
G1 X92.298 Y89.685 E-.15792
G1 X92.567 Y89.991 E-.16752
G1 X92.009 Y89.991 E-.22958
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 33/42
; update layer progress
M73 L33
M991 S0 P32 ;notify layer change
; OBJECT_ID: 15
M204 S10000
G17
G3 Z6.8 I-1.133 J-.444 P1  F42000
G1 X90.877 Y92.877 Z6.8
G1 Z6.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F1200
M204 S6000
G1 X94.309 Y92.877 E.11036
G1 X94.27 Y93.053 E.00581
G3 X90.877 Y96.309 I-4.274 J-1.058 E.1595
G1 X90.877 Y92.937 E.10843
M204 S250
G1 X90.485 Y92.485 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1200
M204 S5000
G1 X94.764 Y92.495 E.12747
G3 X90.485 Y96.765 I-4.768 J-.499 E.19485
G1 X90.485 Y92.545 E.12571
; WIPE_START
G1 F6364.704
M204 S6000
G1 X92.485 Y92.521 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G17
G3 Z7 I1.217 J0 P1  F42000
;===================== date: 20250206 =====================

; don't support timelapse gcode in spiral_mode and by object sequence for I3 structure printer
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
G92 E0
G1 Z7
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
            G0 Z7 F4000
            G39.3 S1
            G0 Z7 F4000
            G392 S0
          
        M623
    
    M623
M623
; SKIPPABLE_END




G1 X91.269 Y93.269 F42000
G1 Z6.6
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F1200
M204 S6000
G1 X91.269 Y95.791 E.07512
G1 X91.92 Y95.512 E.02108
G2 X93.789 Y93.269 I-2.009 J-3.575 E.08893
G1 X91.329 Y93.269 E.07327
M204 S10000
G1 X91.646 Y93.646 F42000
G1 F1200
M204 S6000
G1 X91.646 Y95.224 E.04701
G1 X92.159 Y94.913 E.01787
G2 X93.224 Y93.646 I-2.354 J-3.062 E.04968
G1 X91.706 Y93.646 E.04521
M204 S10000
G1 X92.009 Y94.009 F42000
; LINE_WIDTH: 0.39158
G1 F1200
M204 S6000
G1 X92.009 Y94.566 E.01535
G2 X92.568 Y94.009 I-1.841 J-2.406 E.0218
G1 X92.069 Y94.009 E.01375
; WIPE_START
G1 F6883.497
G1 X92.568 Y94.009 E-.20533
G1 X92.314 Y94.298 E-.15829
G1 X92.009 Y94.566 E-.16714
G1 X92.009 Y94.009 E-.22924
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X89.123 Y92.877 Z7 F42000
G1 Z6.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F1200
M204 S6000
G1 X89.123 Y96.309 E.11035
G3 X85.691 Y92.877 I.894 J-4.326 E.16522
G1 X89.063 Y92.877 E.10842
M204 S250
G1 X89.515 Y92.485 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1200
M204 S5000
G1 X89.515 Y96.765 E.12749
G1 X89.511 Y96.765 E.00011
G3 X85.235 Y92.485 I.504 J-4.78 E.19492
G1 X89.455 Y92.485 E.1257
; WIPE_START
G1 F6364.704
M204 S6000
G1 X89.483 Y94.485 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X88.731 Y93.269 Z7 F42000
G1 Z6.6
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F1200
M204 S6000
G1 X86.21 Y93.269 E.0751
G1 X86.495 Y93.933 E.02152
G2 X88.731 Y95.79 I3.502 J-1.941 E.0886
G1 X88.731 Y93.329 E.07331
M204 S10000
G1 X88.354 Y93.646 F42000
G1 F1200
M204 S6000
G1 X86.776 Y93.646 E.047
G1 X87.104 Y94.181 E.01868
G2 X88.354 Y95.224 I3.01 J-2.335 E.04887
G1 X88.354 Y93.706 E.04521
M204 S10000
G1 X87.991 Y94.009 F42000
; LINE_WIDTH: 0.39159
G1 F1200
M204 S6000
G1 X87.432 Y94.009 E.0154
G2 X87.991 Y94.566 I2.354 J-1.803 E.02181
G1 X87.991 Y94.069 E.0137
; WIPE_START
G1 F6883.299
G1 X87.991 Y94.566 E-.20455
G1 X87.708 Y94.321 E-.15412
G1 X87.432 Y94.009 E-.17133
G1 X87.991 Y94.009 E-.23
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X89.123 Y91.123 Z7 F42000
G1 Z6.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F1200
M204 S6000
G1 X85.691 Y91.123 E.11035
G3 X89.123 Y87.691 I4.326 J.894 E.16522
G1 X89.123 Y91.063 E.10842
M204 S250
G1 X89.515 Y91.515 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1200
M204 S5000
G1 X85.235 Y91.515 E.12749
G3 X89.515 Y87.235 I4.768 J.488 E.19514
G1 X89.515 Y91.455 E.12571
; WIPE_START
G1 F6364.704
M204 S6000
G1 X87.515 Y91.483 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X88.731 Y90.731 Z7 F42000
G1 Z6.6
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F1200
M204 S6000
G1 X88.731 Y88.21 E.0751
G1 X88.066 Y88.495 E.02154
G2 X86.209 Y90.731 I1.943 J3.504 E.0886
G1 X88.671 Y90.731 E.07333
M204 S10000
G1 X88.354 Y90.354 F42000
G1 F1200
M204 S6000
G1 X88.354 Y88.776 E.047
G1 X87.819 Y89.104 E.01868
G2 X86.776 Y90.354 I2.342 J3.017 E.04887
G1 X88.294 Y90.354 E.04522
M204 S10000
G1 X87.991 Y89.991 F42000
; LINE_WIDTH: 0.39159
G1 F1200
M204 S6000
G1 X87.991 Y89.432 E.0154
G2 X87.434 Y89.991 I1.804 J2.355 E.02181
G1 X87.931 Y89.991 E.0137
; WIPE_START
G1 F6883.299
G1 X87.434 Y89.991 E-.20454
G1 X87.679 Y89.708 E-.15414
G1 X87.991 Y89.432 E-.17131
G1 X87.991 Y89.991 E-.23001
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X90.877 Y91.123 Z7 F42000
G1 Z6.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F1200
M204 S6000
G1 X90.877 Y87.691 E.11036
G1 X91.053 Y87.73 E.00581
G3 X94.309 Y91.123 I-1.058 J4.274 E.1595
G1 X90.937 Y91.123 E.10843
M204 S250
G1 X90.485 Y91.515 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1200
M204 S5000
G1 X90.495 Y87.236 E.12747
G3 X94.765 Y91.515 I-.499 J4.768 E.19484
G1 X90.545 Y91.515 E.12571
; WIPE_START
G1 F6364.704
M204 S6000
G1 X90.522 Y89.515 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X91.269 Y90.731 Z7 F42000
G1 Z6.6
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F1200
M204 S6000
G1 X93.791 Y90.731 E.07512
G1 X93.734 Y90.553 E.00557
G2 X91.269 Y88.211 I-3.789 J1.52 E.10445
G1 X91.269 Y90.671 E.07327
M204 S10000
G1 X91.646 Y90.354 F42000
G1 F1200
M204 S6000
G1 X93.224 Y90.354 E.04701
G1 X92.913 Y89.841 E.01787
G2 X91.646 Y88.776 I-3.062 J2.354 E.04968
G1 X91.646 Y90.294 E.04521
M204 S10000
G1 X92.009 Y89.991 F42000
; LINE_WIDTH: 0.39158
G1 F1200
M204 S6000
G1 X92.566 Y89.991 E.01535
G2 X92.009 Y89.432 I-2.407 J1.842 E.0218
G1 X92.009 Y89.931 E.01375
; CHANGE_LAYER
; Z_HEIGHT: 6.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F6883.497
G1 X92.009 Y89.432 E-.20533
G1 X92.298 Y89.686 E-.1583
G1 X92.566 Y89.991 E-.16713
G1 X92.009 Y89.991 E-.22924
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 34/42
; update layer progress
M73 L34
M991 S0 P33 ;notify layer change
; OBJECT_ID: 15
M204 S10000
G17
G3 Z7 I-1.133 J-.444 P1  F42000
G1 X90.877 Y92.877 Z7
G1 Z6.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F1200
M204 S6000
G1 X94.309 Y92.877 E.11035
G1 X94.273 Y93.039 E.00532
G3 X90.877 Y96.308 I-4.276 J-1.043 E.15998
G1 X90.877 Y92.937 E.10841
M204 S250
G1 X90.485 Y92.485 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1200
M204 S5000
G1 X94.764 Y92.494 E.12747
G3 X90.485 Y96.765 I-4.768 J-.498 E.19486
G1 X90.485 Y92.545 E.12571
; WIPE_START
G1 F6364.704
M204 S6000
G1 X92.485 Y92.521 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G17
G3 Z7.2 I1.217 J0 P1  F42000
;===================== date: 20250206 =====================

; don't support timelapse gcode in spiral_mode and by object sequence for I3 structure printer
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
G92 E0
G1 Z7.2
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
            G0 Z7.2 F4000
            G39.3 S1
            G0 Z7.2 F4000
            G392 S0
          
        M623
    
    M623
M623
; SKIPPABLE_END




G1 X91.269 Y93.269 F42000
G1 Z6.8
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F1200
M204 S6000
G1 X91.269 Y95.791 E.07511
G1 X91.924 Y95.51 E.02122
G2 X93.789 Y93.269 I-2.008 J-3.568 E.08879
G1 X91.329 Y93.269 E.07326
M204 S10000
G1 X91.646 Y93.646 F42000
G1 F1200
M204 S6000
G1 X91.646 Y95.224 E.047
G1 X92.158 Y94.913 E.01785
G2 X93.224 Y93.646 I-2.35 J-3.058 E.04969
G1 X91.706 Y93.646 E.0452
M204 S10000
G1 X92.009 Y94.009 F42000
; LINE_WIDTH: 0.39157
G1 F1200
M204 S6000
G1 X92.009 Y94.566 E.01535
G2 X92.568 Y94.009 I-1.842 J-2.408 E.0218
G1 X92.069 Y94.009 E.01375
; WIPE_START
G1 F6883.695
G1 X92.568 Y94.009 E-.20534
G1 X92.314 Y94.298 E-.1583
G1 X92.009 Y94.566 E-.16713
G1 X92.009 Y94.009 E-.22923
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X89.123 Y92.877 Z7.2 F42000
G1 Z6.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F1200
M204 S6000
G1 X89.123 Y96.309 E.11035
G3 X85.691 Y92.877 I.895 J-4.326 E.1652
G1 X89.063 Y92.877 E.10841
M204 S250
G1 X89.515 Y92.485 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1200
M204 S5000
G1 X89.515 Y96.765 E.12749
G3 X85.235 Y92.485 I.501 J-4.781 E.19502
G1 X89.455 Y92.485 E.1257
; WIPE_START
G1 F6364.704
M204 S6000
G1 X89.483 Y94.485 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X88.731 Y93.269 Z7.2 F42000
G1 Z6.8
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F1200
M204 S6000
G1 X86.21 Y93.269 E.07509
G1 X86.497 Y93.937 E.02166
G2 X88.731 Y95.791 I3.501 J-1.946 E.08847
G1 X88.731 Y93.329 E.07333
M204 S10000
G1 X88.354 Y93.646 F42000
G1 F1200
M204 S6000
G1 X86.776 Y93.646 E.04699
G1 X87.104 Y94.181 E.01868
G2 X88.354 Y95.224 I3.014 J-2.34 E.04886
G1 X88.354 Y93.706 E.04522
M204 S10000
G1 X87.991 Y94.009 F42000
; LINE_WIDTH: 0.3916
G1 F1200
M204 S6000
G1 X87.432 Y94.009 E.0154
G2 X87.991 Y94.566 I2.354 J-1.803 E.02181
G1 X87.991 Y94.069 E.0137
; WIPE_START
G1 F6883.102
G1 X87.991 Y94.566 E-.20454
G1 X87.708 Y94.321 E-.15418
G1 X87.432 Y94.009 E-.17127
G1 X87.991 Y94.009 E-.23001
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X89.123 Y91.123 Z7.2 F42000
G1 Z6.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F1200
M204 S6000
G1 X85.691 Y91.123 E.11034
G3 X89.123 Y87.691 I4.326 J.894 E.16521
G1 X89.123 Y91.063 E.10842
M204 S250
G1 X89.515 Y91.515 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1200
M204 S5000
G1 X85.235 Y91.515 E.12749
G3 X89.515 Y87.235 I4.768 J.488 E.19514
G1 X89.515 Y91.455 E.12571
; WIPE_START
G1 F6364.704
M204 S6000
G1 X87.515 Y91.483 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X88.731 Y90.731 Z7.2 F42000
G1 Z6.8
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F1200
M204 S6000
M73 P94 R2
G1 X88.731 Y88.21 E.07509
G1 X88.062 Y88.498 E.02168
G2 X86.209 Y90.731 I1.949 J3.503 E.08845
G1 X88.671 Y90.731 E.07332
M204 S10000
G1 X88.354 Y90.354 F42000
G1 F1200
M204 S6000
G1 X88.354 Y88.776 E.04699
G1 X87.83 Y89.096 E.01829
G2 X86.776 Y90.354 I2.331 J3.024 E.04926
G1 X88.294 Y90.354 E.04522
M204 S10000
G1 X87.991 Y89.991 F42000
; LINE_WIDTH: 0.39156
G1 F1200
M204 S6000
G1 X87.991 Y89.433 E.01537
G2 X87.434 Y89.991 I1.774 J2.328 E.02179
G1 X87.931 Y89.991 E.01369
; WIPE_START
G1 F6883.892
G1 X87.434 Y89.991 E-.20473
G1 X87.679 Y89.708 E-.15417
G1 X87.991 Y89.433 E-.17129
G1 X87.991 Y89.991 E-.22981
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X90.877 Y91.123 Z7.2 F42000
G1 Z6.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F1200
M204 S6000
G1 X90.877 Y87.691 E.11036
G1 X91.039 Y87.727 E.00533
G3 X94.308 Y91.123 I-1.043 J4.276 E.15998
G1 X90.937 Y91.123 E.10841
M204 S250
G1 X90.485 Y91.515 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1200
M204 S5000
G1 X90.494 Y87.236 E.12747
G3 X94.765 Y91.515 I-.511 J4.781 E.19475
G1 X90.545 Y91.515 E.1257
; WIPE_START
G1 F6364.704
M204 S6000
G1 X90.521 Y89.515 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X91.269 Y90.731 Z7.2 F42000
G1 Z6.8
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F1200
M204 S6000
G1 X93.791 Y90.731 E.07511
G1 X93.734 Y90.553 E.00558
G2 X91.269 Y88.211 I-3.787 J1.519 E.10444
G1 X91.269 Y90.671 E.07326
M204 S10000
G1 X91.646 Y90.354 F42000
G1 F1200
M204 S6000
G1 X93.224 Y90.354 E.047
G1 X92.913 Y89.842 E.01786
G2 X91.646 Y88.776 I-3.058 J2.35 E.04968
G1 X91.646 Y90.294 E.0452
M204 S10000
G1 X92.009 Y89.991 F42000
; LINE_WIDTH: 0.39158
G1 F1200
M204 S6000
G1 X92.566 Y89.991 E.01535
G2 X92.009 Y89.432 I-2.407 J1.841 E.0218
G1 X92.009 Y89.931 E.01375
; CHANGE_LAYER
; Z_HEIGHT: 7
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F6883.497
G1 X92.009 Y89.432 E-.20534
G1 X92.298 Y89.686 E-.15831
G1 X92.566 Y89.991 E-.16713
G1 X92.009 Y89.991 E-.22922
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 35/42
; update layer progress
M73 L35
M991 S0 P34 ;notify layer change
; OBJECT_ID: 15
M204 S10000
G17
G3 Z7.2 I-1.133 J-.444 P1  F42000
G1 X90.877 Y92.877 Z7.2
G1 Z7
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F1200
M204 S6000
G1 X94.309 Y92.877 E.11036
G1 X94.273 Y93.039 E.00534
G3 X90.877 Y96.309 I-4.278 J-1.044 E.15997
G1 X90.877 Y92.937 E.10843
M204 S250
G1 X90.485 Y92.485 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1200
M204 S5000
G1 X94.764 Y92.494 E.12747
G3 X90.485 Y96.765 I-4.768 J-.498 E.19487
G1 X90.485 Y92.545 E.12571
; WIPE_START
G1 F6364.704
M204 S6000
G1 X92.485 Y92.521 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G17
G3 Z7.4 I1.217 J0 P1  F42000
;===================== date: 20250206 =====================

; don't support timelapse gcode in spiral_mode and by object sequence for I3 structure printer
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
G92 E0
G1 Z7.4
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
            G0 Z7.4 F4000
            G39.3 S1
            G0 Z7.4 F4000
            G392 S0
          
        M623
    
    M623
M623
; SKIPPABLE_END




G1 X91.269 Y93.269 F42000
G1 Z7
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F1200
M204 S6000
G1 X91.269 Y95.791 E.0751
G1 X91.922 Y95.511 E.02117
G2 X93.789 Y93.269 I-2 J-3.563 E.08884
G1 X91.329 Y93.269 E.07326
M204 S10000
G1 X91.646 Y93.646 F42000
G1 F1200
M204 S6000
G1 X91.646 Y95.224 E.04701
G1 X92.158 Y94.913 E.01783
G2 X93.224 Y93.646 I-2.315 J-3.03 E.04972
G1 X91.706 Y93.646 E.04521
M204 S10000
G1 X92.009 Y94.009 F42000
; LINE_WIDTH: 0.39155
M73 P94 R1
G1 F1200
M204 S6000
G1 X92.009 Y94.566 E.01534
G2 X92.567 Y94.009 I-1.811 J-2.372 E.02178
G1 X92.069 Y94.009 E.01372
; WIPE_START
G1 F6884.089
G1 X92.567 Y94.009 E-.2051
G1 X92.315 Y94.298 E-.15802
G1 X92.009 Y94.566 E-.16743
G1 X92.009 Y94.009 E-.22945
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X89.123 Y92.877 Z7.4 F42000
G1 Z7
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F1200
M204 S6000
G1 X89.123 Y96.309 E.11035
G3 X85.691 Y92.877 I.893 J-4.324 E.16523
G1 X89.063 Y92.877 E.10842
M204 S250
G1 X89.515 Y92.485 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1200
M204 S5000
G1 X89.515 Y96.765 E.12749
G1 X89.509 Y96.765 E.00017
G3 X85.235 Y92.485 I.494 J-4.768 E.19497
G1 X89.455 Y92.485 E.12571
; WIPE_START
G1 F6364.704
M204 S6000
G1 X89.483 Y94.485 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X88.731 Y93.269 Z7.4 F42000
G1 Z7
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F1200
M204 S6000
G1 X86.209 Y93.269 E.0751
G1 X86.496 Y93.935 E.02161
G2 X88.731 Y95.791 I3.504 J-1.947 E.08853
G1 X88.731 Y93.329 E.07333
M204 S10000
G1 X88.354 Y93.646 F42000
G1 F1200
M204 S6000
G1 X86.776 Y93.646 E.04698
G1 X87.096 Y94.17 E.01826
G2 X88.354 Y95.224 I3.023 J-2.329 E.04928
G1 X88.354 Y93.706 E.04522
M204 S10000
G1 X87.991 Y94.009 F42000
; LINE_WIDTH: 0.39155
G1 F1200
M204 S6000
G1 X87.433 Y94.009 E.01537
G2 X87.991 Y94.566 I2.324 J-1.769 E.02178
G1 X87.991 Y94.069 E.01369
; WIPE_START
G1 F6884.089
G1 X87.991 Y94.566 E-.20474
G1 X87.708 Y94.321 E-.15414
G1 X87.433 Y94.009 E-.17133
G1 X87.991 Y94.009 E-.22979
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X89.123 Y91.123 Z7.4 F42000
G1 Z7
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F1200
M204 S6000
G1 X85.691 Y91.123 E.11035
G3 X89.123 Y87.691 I4.326 J.894 E.16522
G1 X89.123 Y91.063 E.10843
M204 S250
G1 X89.515 Y91.515 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1200
M204 S5000
G1 X85.235 Y91.51 E.12748
G3 X89.515 Y87.235 I4.768 J.494 E.19498
G1 X89.515 Y91.455 E.12571
; WIPE_START
G1 F6364.704
M204 S6000
G1 X87.515 Y91.48 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X88.731 Y90.731 Z7.4 F42000
G1 Z7
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F1200
M204 S6000
G1 X88.731 Y88.209 E.0751
G1 X88.065 Y88.496 E.0216
G2 X86.209 Y90.731 I1.946 J3.504 E.08854
G1 X88.671 Y90.731 E.07333
M204 S10000
G1 X88.354 Y90.354 F42000
G1 F1200
M204 S6000
G1 X88.354 Y88.776 E.04698
G1 X87.83 Y89.096 E.01826
G2 X86.776 Y90.354 I2.329 J3.024 E.04928
G1 X88.294 Y90.354 E.04522
M204 S10000
G1 X87.991 Y89.991 F42000
; LINE_WIDTH: 0.39155
G1 F1200
M204 S6000
G1 X87.991 Y89.433 E.01537
G2 X87.434 Y89.991 I1.773 J2.328 E.02179
G1 X87.931 Y89.991 E.01369
; WIPE_START
G1 F6884.089
G1 X87.434 Y89.991 E-.20473
G1 X87.679 Y89.708 E-.15425
G1 X87.991 Y89.433 E-.17122
G1 X87.991 Y89.991 E-.2298
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X90.877 Y91.123 Z7.4 F42000
G1 Z7
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F1200
M204 S6000
G1 X90.877 Y87.691 E.11035
G1 X91.039 Y87.727 E.00533
G3 X94.309 Y91.123 I-1.044 J4.277 E.15998
G1 X90.937 Y91.123 E.10843
M204 S250
G1 X90.485 Y91.515 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1200
M204 S5000
G1 X90.494 Y87.236 E.12747
G3 X94.765 Y91.515 I-.498 J4.768 E.19487
G1 X90.545 Y91.515 E.12571
; WIPE_START
G1 F6364.704
M204 S6000
G1 X90.521 Y89.515 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X91.269 Y90.731 Z7.4 F42000
G1 Z7
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F1200
M204 S6000
G1 X93.79 Y90.731 E.07509
G2 X91.269 Y88.211 I-3.749 J1.23 E.11015
G1 X91.269 Y90.671 E.07326
M204 S10000
G1 X91.646 Y90.354 F42000
G1 F1200
M204 S6000
G1 X93.225 Y90.354 E.04702
G1 X92.913 Y89.842 E.01784
G2 X91.646 Y88.776 I-3.031 J2.316 E.04972
G1 X91.646 Y90.294 E.04521
M204 S10000
G1 X92.009 Y89.991 F42000
; LINE_WIDTH: 0.39155
G1 F1200
M204 S6000
G1 X92.566 Y89.991 E.01534
G2 X92.009 Y89.433 I-2.372 J1.812 E.02178
G1 X92.009 Y89.931 E.01372
; CHANGE_LAYER
; Z_HEIGHT: 7.2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F6884.089
G1 X92.009 Y89.433 E-.2051
G1 X92.298 Y89.685 E-.15802
G1 X92.566 Y89.991 E-.16743
G1 X92.009 Y89.991 E-.22945
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 36/42
; update layer progress
M73 L36
M991 S0 P35 ;notify layer change
; OBJECT_ID: 15
M204 S10000
G17
G3 Z7.4 I-1.133 J-.444 P1  F42000
G1 X90.877 Y92.877 Z7.4
G1 Z7.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F1200
M204 S6000
G1 X94.309 Y92.877 E.11035
G1 X94.269 Y93.056 E.00588
G3 X90.877 Y96.309 I-4.273 J-1.06 E.15943
G1 X90.877 Y92.937 E.10842
M204 S250
G1 X90.485 Y92.485 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1200
M204 S5000
G1 X94.764 Y92.493 E.12747
G3 X90.485 Y96.765 I-4.768 J-.497 E.19489
G1 X90.485 Y92.545 E.1257
; WIPE_START
G1 F6364.704
M204 S6000
G1 X92.485 Y92.521 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G17
G3 Z7.6 I1.217 J0 P1  F42000
;===================== date: 20250206 =====================

; don't support timelapse gcode in spiral_mode and by object sequence for I3 structure printer
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
G92 E0
G1 Z7.6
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
            G0 Z7.6 F4000
            G39.3 S1
            G0 Z7.6 F4000
            G392 S0
          
        M623
    
    M623
M623
; SKIPPABLE_END




G1 X91.269 Y93.269 F42000
G1 Z7.2
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F1200
M204 S6000
G1 X91.269 Y95.791 E.07511
G1 X91.922 Y95.511 E.02114
G2 X93.789 Y93.269 I-2.001 J-3.565 E.08887
G1 X91.329 Y93.269 E.07327
M204 S10000
G1 X91.646 Y93.646 F42000
G1 F1200
M204 S6000
G1 X91.646 Y95.224 E.04701
G1 X92.17 Y94.904 E.01828
G2 X93.224 Y93.646 I-2.328 J-3.021 E.04927
G1 X91.706 Y93.646 E.04521
M204 S10000
G1 X92.009 Y94.009 F42000
; LINE_WIDTH: 0.39159
G1 F1200
M204 S6000
G1 X92.009 Y94.567 E.01538
G2 X92.567 Y94.009 I-1.842 J-2.399 E.0218
G1 X92.069 Y94.009 E.01372
; WIPE_START
G1 F6883.299
G1 X92.567 Y94.009 E-.20489
G1 X92.315 Y94.298 E-.15785
G1 X92.009 Y94.567 E-.16759
G1 X92.009 Y94.009 E-.22968
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X89.123 Y92.877 Z7.6 F42000
G1 Z7.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F1200
M204 S6000
G1 X89.123 Y96.309 E.11035
G3 X85.691 Y92.877 I.895 J-4.327 E.1652
G1 X89.063 Y92.877 E.10842
M204 S250
G1 X89.515 Y92.485 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1200
M204 S5000
G1 X89.515 Y96.765 E.12749
G1 X89.506 Y96.764 E.00026
G3 X85.235 Y92.485 I.498 J-4.768 E.19488
G1 X89.455 Y92.485 E.1257
; WIPE_START
G1 F6364.704
M204 S6000
G1 X89.483 Y94.485 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X88.731 Y93.269 Z7.6 F42000
G1 Z7.2
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F1200
M204 S6000
G1 X86.209 Y93.269 E.0751
G1 X86.497 Y93.936 E.02164
G2 X88.731 Y95.791 I3.499 J-1.942 E.0885
G1 X88.731 Y93.329 E.07332
M204 S10000
G1 X88.354 Y93.646 F42000
G1 F1200
M204 S6000
G1 X86.777 Y93.646 E.04698
G1 X87.105 Y94.182 E.01873
G2 X88.354 Y95.224 I3.048 J-2.383 E.04881
G1 X88.354 Y93.706 E.04522
M204 S10000
G1 X87.991 Y94.009 F42000
; LINE_WIDTH: 0.39169
G1 F1200
M204 S6000
G1 X87.432 Y94.009 E.01541
M73 P95 R1
G2 X87.991 Y94.567 I2.391 J-1.837 E.02183
G1 X87.991 Y94.069 E.01372
; WIPE_START
G1 F6881.325
G1 X87.991 Y94.567 E-.20474
G1 X87.706 Y94.319 E-.15532
G1 X87.432 Y94.009 E-.17011
G1 X87.991 Y94.009 E-.22983
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X89.123 Y91.123 Z7.6 F42000
G1 Z7.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F1200
M204 S6000
G1 X85.691 Y91.123 E.11035
G3 X89.123 Y87.691 I4.327 J.895 E.1652
G1 X89.123 Y91.063 E.10842
M204 S250
G1 X89.515 Y91.515 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1200
M204 S5000
G1 X85.236 Y91.506 E.12747
G3 X89.515 Y87.235 I4.768 J.498 E.19488
G1 X89.515 Y91.455 E.1257
; WIPE_START
G1 F6364.704
M204 S6000
G1 X87.515 Y91.479 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X88.731 Y90.731 Z7.6 F42000
G1 Z7.2
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F1200
M204 S6000
G1 X88.731 Y88.21 E.07508
G1 X88.063 Y88.497 E.02165
G2 X86.21 Y90.731 I1.944 J3.498 E.08846
G1 X88.671 Y90.731 E.0733
M204 S10000
G1 X88.354 Y90.354 F42000
G1 F1200
M204 S6000
G1 X88.354 Y88.776 E.04699
G1 X87.83 Y89.096 E.01827
G2 X86.775 Y90.354 I2.372 J3.061 E.04929
G1 X88.294 Y90.354 E.04524
M204 S10000
G1 X87.991 Y89.991 F42000
; LINE_WIDTH: 0.3916
G1 F1200
M204 S6000
G1 X87.991 Y89.433 E.01537
G2 X87.433 Y89.991 I1.8 J2.359 E.02181
G1 X87.931 Y89.991 E.01372
; WIPE_START
G1 F6883.102
G1 X87.433 Y89.991 E-.20499
G1 X87.68 Y89.707 E-.15484
G1 X87.991 Y89.433 E-.1706
G1 X87.991 Y89.991 E-.22956
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X90.877 Y91.123 Z7.6 F42000
G1 Z7.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F1200
M204 S6000
G1 X90.877 Y87.691 E.11035
G1 X91.055 Y87.731 E.00588
G3 X94.309 Y91.123 I-1.06 J4.272 E.15943
G1 X90.937 Y91.123 E.10841
M204 S250
G1 X90.485 Y91.515 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1200
M204 S5000
G1 X90.493 Y87.235 E.12747
G3 X94.765 Y91.515 I-.51 J4.781 E.19478
G1 X90.545 Y91.515 E.1257
; WIPE_START
G1 F6364.704
M204 S6000
G1 X90.521 Y89.515 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X91.269 Y90.731 Z7.6 F42000
G1 Z7.2
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F1200
M204 S6000
G1 X93.79 Y90.731 E.07509
G2 X91.269 Y88.211 I-3.752 J1.233 E.11015
G1 X91.269 Y90.671 E.07327
M204 S10000
G1 X91.646 Y90.354 F42000
G1 F1200
M204 S6000
G1 X93.225 Y90.354 E.04702
G1 X92.904 Y89.83 E.0183
G2 X91.646 Y88.776 I-3.021 J2.328 E.04926
G1 X91.646 Y90.294 E.04521
M204 S10000
G1 X92.009 Y89.991 F42000
; LINE_WIDTH: 0.39159
G1 F1200
M204 S6000
G1 X92.567 Y89.991 E.01538
G2 X92.009 Y89.433 I-2.4 J1.843 E.0218
G1 X92.009 Y89.931 E.01372
; CHANGE_LAYER
; Z_HEIGHT: 7.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F6883.299
G1 X92.009 Y89.433 E-.20489
G1 X92.298 Y89.685 E-.15785
G1 X92.567 Y89.991 E-.16759
G1 X92.009 Y89.991 E-.22968
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 37/42
; update layer progress
M73 L37
M991 S0 P36 ;notify layer change
; OBJECT_ID: 15
M204 S10000
G17
G3 Z7.6 I-1.133 J-.444 P1  F42000
G1 X90.877 Y92.877 Z7.6
G1 Z7.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F1200
M204 S6000
G1 X94.309 Y92.877 E.11037
G1 X94.269 Y93.056 E.00588
G3 X90.877 Y96.309 I-4.274 J-1.061 E.15943
G1 X90.877 Y92.937 E.10843
M204 S250
G1 X90.485 Y92.485 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1200
M204 S5000
G1 X94.765 Y92.492 E.12748
G3 X90.485 Y96.765 I-4.782 J-.509 E.19483
G1 X90.485 Y92.545 E.1257
; WIPE_START
G1 F6364.704
M204 S6000
G1 X92.485 Y92.52 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G17
G3 Z7.8 I1.217 J0 P1  F42000
;===================== date: 20250206 =====================

; don't support timelapse gcode in spiral_mode and by object sequence for I3 structure printer
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
G92 E0
G1 Z7.8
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
            G0 Z7.8 F4000
            G39.3 S1
            G0 Z7.8 F4000
            G392 S0
          
        M623
    
    M623
M623
; SKIPPABLE_END




G1 X91.269 Y93.269 F42000
G1 Z7.4
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F1200
M204 S6000
G1 X91.269 Y95.792 E.07514
G1 X91.921 Y95.511 E.02114
G2 X93.789 Y93.269 I-2.009 J-3.573 E.08888
G1 X91.329 Y93.269 E.07327
M204 S10000
G1 X91.646 Y93.646 F42000
G1 F1200
M204 S6000
G1 X91.646 Y95.224 E.04699
G1 X92.171 Y94.904 E.0183
G2 X93.224 Y93.646 I-2.363 J-3.05 E.04923
G1 X91.706 Y93.646 E.04521
M204 S10000
G1 X92.009 Y94.009 F42000
; LINE_WIDTH: 0.39162
G1 F1200
M204 S6000
G1 X92.009 Y94.567 E.01538
G2 X92.568 Y94.009 I-1.877 J-2.44 E.02183
G1 X92.069 Y94.009 E.01375
; WIPE_START
G1 F6882.707
G1 X92.568 Y94.009 E-.20518
G1 X92.315 Y94.298 E-.15818
G1 X92.009 Y94.567 E-.16723
G1 X92.009 Y94.009 E-.22941
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X89.123 Y92.877 Z7.8 F42000
G1 Z7.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F1200
M204 S6000
G1 X89.123 Y96.315 E.11057
G3 X85.691 Y92.877 I.898 J-4.328 E.16539
G1 X89.063 Y92.877 E.10843
M204 S250
G1 X89.515 Y92.485 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1200
M204 S5000
G1 X89.515 Y96.765 E.12749
G3 X85.235 Y92.485 I.502 J-4.782 E.19502
G1 X89.455 Y92.485 E.1257
; WIPE_START
G1 F6364.704
M204 S6000
G1 X89.483 Y94.485 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X88.731 Y93.269 Z7.8 F42000
G1 Z7.4
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F1200
M204 S6000
G1 X86.21 Y93.269 E.07509
G1 X86.496 Y93.935 E.02158
G2 X88.731 Y95.792 I3.508 J-1.948 E.08857
G1 X88.731 Y93.329 E.07337
M204 S10000
G1 X88.354 Y93.646 F42000
G1 F1200
M204 S6000
G1 X86.776 Y93.646 E.047
G1 X87.105 Y94.183 E.01875
G2 X88.354 Y95.224 I3.012 J-2.342 E.04879
G1 X88.354 Y93.706 E.04521
M204 S10000
G1 X87.991 Y94.009 F42000
; LINE_WIDTH: 0.39165
G1 F1200
M204 S6000
G1 X87.432 Y94.009 E.01541
G2 X87.991 Y94.566 I2.356 J-1.806 E.02181
G1 X87.991 Y94.069 E.01369
; WIPE_START
G1 F6882.115
G1 X87.991 Y94.566 E-.20445
G1 X87.706 Y94.319 E-.15498
G1 X87.432 Y94.009 E-.17046
G1 X87.991 Y94.009 E-.2301
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X89.123 Y91.123 Z7.8 F42000
G1 Z7.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F1200
M204 S6000
G1 X85.685 Y91.123 E.11057
G3 X89.123 Y87.691 I4.328 J.898 E.16539
G1 X89.123 Y91.063 E.10843
M204 S250
G1 X89.515 Y91.515 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1200
M204 S5000
G1 X85.235 Y91.515 E.12749
G3 X89.515 Y87.235 I4.782 J.502 E.19502
G1 X89.515 Y91.455 E.1257
; WIPE_START
G1 F6364.704
M204 S6000
G1 X87.515 Y91.483 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X88.731 Y90.731 Z7.8 F42000
G1 Z7.4
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F1200
M204 S6000
G1 X88.731 Y88.21 E.07509
G1 X88.064 Y88.496 E.02161
G2 X86.208 Y90.731 I1.948 J3.507 E.08855
G1 X88.671 Y90.731 E.07337
M204 S10000
G1 X88.354 Y90.354 F42000
G1 F1200
M204 S6000
G1 X88.354 Y88.776 E.047
G1 X87.817 Y89.105 E.01875
G2 X86.776 Y90.354 I2.371 J3.036 E.04879
G1 X88.294 Y90.354 E.04521
M204 S10000
G1 X87.991 Y89.991 F42000
; LINE_WIDTH: 0.39165
G1 F1200
M204 S6000
G1 X87.991 Y89.432 E.01541
G2 X87.433 Y89.991 I1.842 J2.397 E.02183
G1 X87.931 Y89.991 E.01373
; WIPE_START
G1 F6882.115
G1 X87.433 Y89.991 E-.20478
G1 X87.679 Y89.707 E-.15462
G1 X87.991 Y89.432 E-.1708
G1 X87.991 Y89.991 E-.2298
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X90.877 Y91.123 Z7.8 F42000
G1 Z7.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F1200
M204 S6000
G1 X90.877 Y87.691 E.11036
G1 X91.037 Y87.726 E.00527
G3 X94.309 Y91.123 I-1.042 J4.278 E.16004
G1 X90.937 Y91.123 E.10843
M204 S250
G1 X90.485 Y91.515 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1200
M204 S5000
G1 X90.492 Y87.235 E.12748
G3 X94.765 Y91.515 I-.509 J4.781 E.19481
G1 X90.545 Y91.515 E.1257
; WIPE_START
G1 F6364.704
M204 S6000
G1 X90.52 Y89.515 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X91.269 Y90.731 Z7.8 F42000
G1 Z7.4
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F1200
M204 S6000
G1 X93.791 Y90.731 E.07511
G1 X93.733 Y90.551 E.00564
G2 X91.269 Y88.211 I-3.785 J1.519 E.10437
G1 X91.269 Y90.671 E.07326
M204 S10000
G1 X91.646 Y90.354 F42000
G1 F1200
M204 S6000
G1 X93.224 Y90.354 E.04701
G1 X92.914 Y89.843 E.0178
G2 X91.646 Y88.776 I-3.058 J2.346 E.04974
G1 X91.646 Y90.294 E.04521
M204 S10000
G1 X92.009 Y89.991 F42000
; LINE_WIDTH: 0.39164
G1 F1200
M204 S6000
G1 X92.566 Y89.991 E.01534
G2 X92.009 Y89.432 I-2.396 J1.829 E.0218
G1 X92.009 Y89.931 E.01375
; CHANGE_LAYER
; Z_HEIGHT: 7.6
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F6882.313
G1 X92.009 Y89.432 E-.20542
G1 X92.298 Y89.685 E-.15836
G1 X92.566 Y89.991 E-.16707
G1 X92.009 Y89.991 E-.22914
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 38/42
; update layer progress
M73 L38
M991 S0 P37 ;notify layer change
M106 S226.95
; OBJECT_ID: 15
M204 S10000
G17
G3 Z7.8 I-.444 J-1.133 P1  F42000
G1 X89.123 Y91.123 Z7.8
G1 Z7.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F1482
M204 S6000
G1 X85.664 Y91.123 E.11124
G1 X85.264 Y91.123 E.01286
M106 S229.5
G1 X85.127 Y91.123 E.00441
M106 S226.95
M106 S229.5
G3 X89.123 Y87.128 I4.907 J.913 E.19314
M106 S226.95
M106 S229.5
G1 X89.123 Y87.264 E.00436
M106 S226.95
G1 X89.123 Y87.664 E.01286
G1 X89.123 Y91.063 E.1093
M204 S250
G1 X89.515 Y91.515 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1482
M204 S5000
G1 X85.994 Y91.515 E.10489
G1 X85.594 Y91.515 E.01191
G1 X85.194 Y91.515 E.01191
M106 S229.5
G1 X84.823 Y91.515 E.01104
M106 S226.95
; FEATURE: Overhang wall
; LINE_WIDTH: 0.45
M106 S229.5
G1 F600
G1 X84.683 Y91.515 E.0045
G3 X89.515 Y86.683 I5.333 J.501 E.23829
G1 X89.515 Y86.823 E.00451
M106 S226.95
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
M106 S229.5
G1 F1482
G1 X89.515 Y87.194 E.01104
M106 S226.95
G1 X89.515 Y87.594 E.01191
G1 X89.515 Y87.994 E.01191
G1 X89.515 Y91.455 E.1031
; WIPE_START
G1 F6364.704
M204 S6000
G1 X87.515 Y91.489 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X89.123 Y92.877 Z8 F42000
G1 Z7.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F1482
M204 S6000
G1 X89.123 Y96.336 E.11124
G1 X89.123 Y96.736 E.01286
M106 S229.5
G1 X89.123 Y96.874 E.00442
M106 S226.95
M106 S229.5
G3 X85.128 Y92.877 I.914 J-4.908 E.19314
M106 S226.95
M106 S229.5
G1 X85.264 Y92.877 E.00436
M106 S226.95
G1 X85.664 Y92.877 E.01286
G1 X89.063 Y92.877 E.10929
M204 S250
G1 X89.515 Y92.485 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1482
M204 S5000
G1 X89.515 Y96.006 E.10489
G1 X89.515 Y96.406 E.01191
G1 X89.515 Y96.806 E.01191
M106 S229.5
G1 X89.515 Y97.177 E.01104
M106 S226.95
; FEATURE: Overhang wall
; LINE_WIDTH: 0.45
M106 S229.5
G1 F3000
G1 X89.515 Y97.317 E.0045
M106 S226.95
M106 S229.5
G1 F600
G3 X84.683 Y92.485 I.501 J-5.334 E.23829
G1 X84.823 Y92.485 E.00451
M106 S226.95
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
M106 S229.5
G1 F1482
G1 X85.194 Y92.485 E.01104
M106 S226.95
G1 X85.594 Y92.485 E.01191
G1 X85.994 Y92.485 E.01191
G1 X89.455 Y92.485 E.1031
; WIPE_START
G1 F6364.704
M204 S6000
G1 X89.489 Y94.485 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X90.877 Y92.877 Z8 F42000
G1 Z7.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F1482
M204 S6000
G1 X94.336 Y92.877 E.11122
G1 X94.736 Y92.877 E.01286
M106 S229.5
M73 P96 R1
G1 X94.873 Y92.877 E.00443
M106 S226.95
M106 S229.5
G1 X94.796 Y93.218 E.01124
M106 S226.95
M106 S229.5
G3 X90.877 Y96.872 I-4.808 J-1.228 E.18199
M106 S226.95
M106 S229.5
G1 X90.877 Y96.736 E.00436
M106 S226.95
G1 X90.877 Y96.336 E.01286
G1 X90.877 Y92.937 E.10929
M204 S250
G1 X90.485 Y92.485 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1482
M204 S5000
G1 X94.006 Y92.485 E.10489
G1 X94.406 Y92.485 E.01191
G1 X94.806 Y92.485 E.01191
M106 S229.5
G1 X95.177 Y92.485 E.01103
M106 S226.95
; FEATURE: Overhang wall
; LINE_WIDTH: 0.45
M106 S229.5
G1 F600
G1 X95.317 Y92.485 E.00451
G1 X95.313 Y92.535 E.0016
M106 S226.95
M106 S229.5

G3 X90.485 Y97.317 I-5.316 J-.539 E.23684
G1 X90.485 Y97.177 E.00451
M106 S226.95
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
M106 S229.5
G1 F1482
G1 X90.485 Y96.806 E.01104
M106 S226.95
G1 X90.485 Y96.406 E.01191
G1 X90.485 Y96.006 E.01191
G1 X90.485 Y92.545 E.1031
; WIPE_START
G1 F6364.704
M204 S6000
G1 X92.485 Y92.511 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X90.877 Y91.123 Z8 F42000
G1 Z7.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F1482
M204 S6000
G1 X90.877 Y87.664 E.11122
G1 X90.877 Y87.264 E.01286
M106 S229.5
G1 X90.877 Y87.127 E.00442
M106 S226.95
M106 S229.5
G1 X91.218 Y87.205 E.01125
M106 S226.95
M106 S229.5
G3 X94.872 Y91.123 I-1.228 J4.808 E.18198
M106 S226.95
M106 S229.5
G1 X94.736 Y91.123 E.00436
M106 S226.95
G1 X94.336 Y91.123 E.01286
G1 X90.937 Y91.123 E.10929
M204 S250
G1 X90.485 Y91.515 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1482
M204 S5000
G1 X90.485 Y87.994 E.10489
G1 X90.485 Y87.594 E.01191
G1 X90.485 Y87.194 E.01191
M106 S229.5
G1 X90.485 Y86.823 E.01103
M106 S226.95
; FEATURE: Overhang wall
; LINE_WIDTH: 0.45
M106 S229.5
G1 F600
G1 X90.485 Y86.683 E.00451
G1 X90.535 Y86.687 E.00161
M106 S226.95
M106 S229.5

G3 X95.318 Y91.515 I-.54 J5.318 E.23684
G1 X95.177 Y91.515 E.00453
M106 S226.95
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
M106 S229.5
G1 F1482
G1 X94.806 Y91.515 E.01104
M106 S226.95
G1 X94.406 Y91.515 E.01191
G1 X94.006 Y91.515 E.01191
G1 X90.545 Y91.515 E.1031
; WIPE_START
G1 F6364.704
M204 S6000
G1 X90.511 Y89.515 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G17
G3 Z8 I1.217 J0 P1  F42000
;===================== date: 20250206 =====================

; don't support timelapse gcode in spiral_mode and by object sequence for I3 structure printer
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
G92 E0
G1 Z8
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
            G0 Z8 F4000
            G39.3 S1
            G0 Z8 F4000
            G392 S0
          
        M623
    
    M623
M623
; SKIPPABLE_END




G1 X92.432 Y89.55 F42000
G1 Z7.6
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.4346
G1 F1482
M204 S6000
G1 X92.359 Y89.592 E.00262
G1 X92.423 Y89.629 E.00228
M204 S10000
G1 X92.023 Y89.977 F42000
; LINE_WIDTH: 0.41999
G1 F1482
M204 S6000
G1 X93.209 Y89.977 E.03531
G1 X92.836 Y89.475 E.01861
G2 X92.023 Y88.79 I-2.718 J2.4 E.03178
G1 X92.023 Y89.917 E.03355
M204 S10000
G1 X91.646 Y90.354 F42000
G1 F1482
M204 S6000
G1 X93.83 Y90.354 E.06505
G1 X93.498 Y89.722 E.02124
G2 X91.646 Y88.182 I-3.421 J2.231 E.07284
G1 X91.646 Y90.294 E.06289
M204 S10000
G1 X91.269 Y90.731 F42000
G1 F1482
M204 S6000
G1 X94.372 Y90.731 E.09243
G1 X94.362 Y90.69 E.00125
G2 X92.416 Y88.144 I-4.545 J1.458 E.09734
G1 X91.551 Y87.719 E.02872
G1 X91.269 Y87.634 E.00877
G1 X91.269 Y90.671 E.09047
; WIPE_START
G1 F6364.866
G1 X91.269 Y88.671 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X87.614 Y89.546 Z8 F42000
G1 Z7.6
G1 E.8 F1800
; LINE_WIDTH: 0.44058
G1 F1482
M204 S6000
G1 X87.54 Y89.589 E.0027
G1 X87.605 Y89.627 E.00238
M204 S10000
G1 X87.977 Y89.977 F42000
; LINE_WIDTH: 0.41999
G1 F1482
M204 S6000
G1 X87.977 Y88.797 E.03515
G1 X87.744 Y88.945 E.00823
G2 X86.798 Y89.977 I2.43 J3.176 E.04191
G1 X87.917 Y89.977 E.03332
M204 S10000
G1 X88.354 Y90.354 F42000
G1 F1482
M204 S6000
G1 X88.354 Y88.174 E.06493
G1 X88.025 Y88.321 E.01073
G2 X86.662 Y89.49 I2.304 J4.068 E.05383
G1 X86.319 Y90.025 E.01893
G1 X86.173 Y90.354 E.01071
G1 X88.294 Y90.354 E.06316
M204 S10000
G1 X88.731 Y90.731 F42000
G1 F1482
M204 S6000
G1 X88.731 Y87.631 E.09233
G1 X87.901 Y87.961 E.02661
G2 X86.404 Y89.212 I2.498 J4.512 E.05845
G1 X86.011 Y89.808 E.02129
G1 X85.718 Y90.449 E.02096
G1 X85.634 Y90.731 E.00878
G1 X88.671 Y90.731 E.09047
; WIPE_START
G1 F6364.866
G1 X86.671 Y90.731 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X87.614 Y94.368 Z8 F42000
G1 Z7.6
G1 E.8 F1800
; LINE_WIDTH: 0.44058
G1 F1482
M204 S6000
G1 X87.54 Y94.411 E.0027
G1 X87.605 Y94.449 E.00238
M204 S10000
G1 X87.977 Y94.023 F42000
; LINE_WIDTH: 0.41999
G1 F1482
M204 S6000
G1 X86.797 Y94.023 E.03514
G1 X86.952 Y94.266 E.00856
G2 X87.977 Y95.202 I3.168 J-2.439 E.04156
G1 X87.977 Y94.083 E.03332
M204 S10000
G1 X88.354 Y93.646 F42000
G1 F1482
M204 S6000
G1 X86.174 Y93.646 E.06492
G1 X86.321 Y93.975 E.01073
G2 X87.488 Y95.337 I4.061 J-2.299 E.05376
G1 X88.024 Y95.68 E.01893
G1 X88.354 Y95.827 E.01077
G1 X88.354 Y93.706 E.06318
M204 S10000
G1 X88.731 Y93.269 F42000
G1 F1482
M204 S6000
G1 X85.631 Y93.269 E.09234
G1 X85.961 Y94.098 E.02658
G2 X87.21 Y95.595 I4.504 J-2.49 E.05842
G1 X87.807 Y95.988 E.0213
G1 X88.432 Y96.275 E.02049
G1 X88.731 Y96.366 E.00929
G1 X88.731 Y93.329 E.09044
; WIPE_START
G1 F6364.866
G1 X88.731 Y95.329 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X92.432 Y94.365 Z8 F42000
G1 Z7.6
G1 E.8 F1800
; LINE_WIDTH: 0.43458
G1 F1482
M204 S6000
G1 X92.359 Y94.408 E.00262
G1 X92.423 Y94.445 E.00228
M204 S10000
G1 X92.023 Y94.023 F42000
; LINE_WIDTH: 0.41999
G1 F1482
M204 S6000
G1 X92.023 Y95.209 E.03531
G1 X92.525 Y94.836 E.01861
G2 X93.21 Y94.023 I-2.4 J-2.718 E.03178
G1 X92.083 Y94.023 E.03355
M204 S10000
G1 X91.646 Y93.646 F42000
G1 F1482
M204 S6000
G1 X91.646 Y95.83 E.06505
G1 X92.278 Y95.498 E.02124
G2 X93.834 Y93.646 I-2.3 J-3.512 E.07309
G1 X91.706 Y93.646 E.06337
M204 S10000
G1 X91.269 Y93.269 F42000
G1 F1482
M204 S6000
G1 X91.269 Y96.372 E.09243
G1 X91.907 Y96.134 E.02029
G2 X93.452 Y94.964 I-2.301 J-4.644 E.05807
G1 X93.872 Y94.394 E.02108
G2 X94.366 Y93.269 I-3.934 J-2.402 E.03671
G1 X91.329 Y93.269 E.09047
; CHANGE_LAYER
; Z_HEIGHT: 7.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F6364.866
G1 X93.329 Y93.269 E-.76
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 39/42
; update layer progress
M73 L39
M991 S0 P38 ;notify layer change
; OBJECT_ID: 15
M204 S10000
G17
G3 Z8 I.553 J-1.084 P1  F42000
G1 X89.123 Y91.123 Z8
G1 Z7.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F1222
M204 S6000
G1 X85.126 Y91.123 E.12851
G3 X89.123 Y87.128 I4.908 J.914 E.19313
G1 X89.123 Y91.063 E.12652
M204 S250
G1 X89.515 Y91.515 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1222
M204 S5000
G1 X84.683 Y91.515 E.14393
G3 X89.515 Y86.683 I5.335 J.502 E.22073
G1 X89.515 Y91.455 E.14215
; WIPE_START
G1 F6364.704
M204 S6000
G1 X87.515 Y91.48 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X90.877 Y91.123 Z8.2 F42000
G1 Z7.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F1222
M204 S6000
G1 X90.877 Y87.127 E.12851
G1 X91.218 Y87.204 E.01123
G3 X94.872 Y91.123 I-1.228 J4.808 E.18199
G1 X90.937 Y91.123 E.12652
M204 S250
G1 X90.485 Y91.515 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1222
M204 S5000
G1 X90.485 Y86.683 E.14393
G1 X90.535 Y86.687 E.00149
G3 X95.317 Y91.515 I-.54 J5.318 E.21937
G1 X90.545 Y91.515 E.14216
; WIPE_START
G1 F6364.704
M204 S6000
G1 X90.52 Y89.515 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X90.877 Y92.877 Z8.2 F42000
G1 Z7.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F1222
M204 S6000
G1 X94.874 Y92.877 E.12851
G1 X94.793 Y93.229 E.0116
G3 X90.877 Y96.872 I-4.805 J-1.239 E.18162
G1 X90.877 Y92.937 E.12652
M204 S250
G1 X90.485 Y92.485 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1222
M204 S5000
G1 X95.317 Y92.485 E.14393
G1 X95.313 Y92.535 E.00149
G3 X90.485 Y97.317 I-5.318 J-.54 E.21938
G1 X90.485 Y92.545 E.14216
; WIPE_START
G1 F6364.704
M204 S6000
G1 X92.485 Y92.52 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X89.123 Y92.877 Z8.2 F42000
G1 Z7.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F1222
M204 S6000
G1 X89.123 Y96.873 E.12851
G3 X85.128 Y92.877 I.916 J-4.911 E.19312
G1 X89.063 Y92.877 E.12652
M204 S250
G1 X89.515 Y92.485 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1222
M204 S5000
G1 X89.515 Y97.317 E.14393
G3 X84.682 Y92.485 I.504 J-5.337 E.22071
G1 X89.455 Y92.485 E.14216
; WIPE_START
G1 F6364.704
M204 S6000
G1 X89.48 Y94.485 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G17
G3 Z8.2 I1.217 J0 P1  F42000
;===================== date: 20250206 =====================

; don't support timelapse gcode in spiral_mode and by object sequence for I3 structure printer
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
G92 E0
G1 Z8.2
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
            G0 Z8.2 F4000
            G39.3 S1
            G0 Z8.2 F4000
            G392 S0
          
        M623
    
    M623
M623
; SKIPPABLE_END




G1 X87.614 Y94.368 F42000
G1 Z7.8
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.44072
G1 F1222
M204 S6000
G1 X87.54 Y94.411 E.00271
G1 X87.605 Y94.449 E.00238
M204 S10000
G1 X87.977 Y94.023 F42000
; LINE_WIDTH: 0.41999
G1 F1222
M204 S6000
G1 X86.797 Y94.023 E.03515
G1 X86.944 Y94.255 E.00818
G2 X87.977 Y95.203 I3.219 J-2.469 E.04197
G1 X87.977 Y94.083 E.03336
M204 S10000
G1 X88.354 Y93.646 F42000
G1 F1222
M204 S6000
G1 X86.174 Y93.646 E.06493
G1 X86.32 Y93.973 E.01065
G2 X88.354 Y95.827 I3.612 J-1.921 E.0836
G1 X88.354 Y93.706 E.06316
M204 S10000
G1 X88.731 Y93.269 F42000
G1 F1222
M204 S6000
G1 X85.631 Y93.269 E.09234
G1 X85.96 Y94.097 E.02653
G2 X87.222 Y95.604 I4.509 J-2.493 E.05893
G1 X87.788 Y95.978 E.02021
G1 X88.432 Y96.275 E.02111
G1 X88.731 Y96.366 E.0093
G1 X88.731 Y93.329 E.09045
; WIPE_START
G1 F6364.866
G1 X88.731 Y95.329 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X92.432 Y94.365 Z8.2 F42000
G1 Z7.8
G1 E.8 F1800
; LINE_WIDTH: 0.43426
G1 F1222
M204 S6000
G1 X92.359 Y94.407 E.00262
G1 X92.422 Y94.444 E.00228
M204 S10000
G1 X92.023 Y94.023 F42000
; LINE_WIDTH: 0.41999
G1 F1222
M204 S6000
G1 X92.023 Y95.209 E.03531
G1 X92.518 Y94.842 E.01834
G2 X93.21 Y94.023 I-2.391 J-2.724 E.03206
G1 X92.083 Y94.023 E.03356
M204 S10000
G1 X91.646 Y93.646 F42000
G1 F1222
M204 S6000
G1 X91.646 Y95.83 E.06504
G1 X92.278 Y95.498 E.02126
G2 X93.836 Y93.646 I-2.311 J-3.526 E.07312
G1 X91.706 Y93.646 E.06345
M204 S10000
G1 X91.269 Y93.269 F42000
G1 F1222
M204 S6000
G1 X91.269 Y96.373 E.09245
G1 X91.907 Y96.134 E.02029
G2 X93.454 Y94.962 I-2.286 J-4.624 E.05813
G1 X93.863 Y94.406 E.02058
G1 X94.186 Y93.791 E.02068
G2 X94.359 Y93.269 I-3.177 J-1.344 E.0164
G1 X91.329 Y93.269 E.09025
; WIPE_START
G1 F6364.866
G1 X93.329 Y93.269 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X92.432 Y89.55 Z8.2 F42000
G1 Z7.8
G1 E.8 F1800
; LINE_WIDTH: 0.43428
G1 F1222
M204 S6000
G1 X92.359 Y89.593 E.00262
G1 X92.422 Y89.629 E.00228
M204 S10000
G1 X92.023 Y89.977 F42000
; LINE_WIDTH: 0.41999
G1 F1222
M204 S6000
G1 X93.209 Y89.977 E.03531
G1 X92.842 Y89.482 E.01834
G2 X92.023 Y88.79 I-2.725 J2.392 E.03205
G1 X92.023 Y89.917 E.03357
M204 S10000
G1 X91.646 Y90.354 F42000
G1 F1222
M204 S6000
G1 X93.83 Y90.354 E.06504
G1 X93.498 Y89.722 E.02125
G2 X91.646 Y88.164 I-3.523 J2.308 E.07311
G1 X91.646 Y90.294 E.06343
M204 S10000
G1 X91.269 Y90.731 F42000
G1 F1222
M204 S6000
G1 X94.373 Y90.731 E.09245
G1 X94.366 Y90.7 E.00094
G2 X93.439 Y89.021 I-4.874 J1.595 E.05746
G1 X92.962 Y88.546 E.02003
G1 X92.409 Y88.138 E.02049
G1 X91.785 Y87.812 E.02096
G1 X91.269 Y87.641 E.01619
G1 X91.269 Y90.671 E.09025
; WIPE_START
G1 F6364.866
G1 X91.269 Y88.671 E-.76
; WIPE_END
M73 P97 R1
G1 E-.04 F1800
M204 S10000
G1 X87.614 Y89.546 Z8.2 F42000
G1 Z7.8
G1 E.8 F1800
; LINE_WIDTH: 0.44048
G1 F1222
M204 S6000
G1 X87.54 Y89.589 E.0027
G1 X87.605 Y89.627 E.00238
M204 S10000
G1 X87.977 Y89.977 F42000
; LINE_WIDTH: 0.41999
G1 F1222
M204 S6000
G1 X87.977 Y88.797 E.03515
G1 X87.745 Y88.944 E.00819
G2 X86.797 Y89.977 I2.464 J3.213 E.04196
G1 X87.917 Y89.977 E.03335
M204 S10000
G1 X88.354 Y90.354 F42000
G1 F1222
M204 S6000
G1 X88.354 Y88.174 E.06493
G1 X88.025 Y88.321 E.01072
G2 X86.173 Y90.354 I1.921 J3.61 E.08354
G1 X88.294 Y90.354 E.06317
M204 S10000
G1 X88.731 Y90.731 F42000
G1 F1222
M204 S6000
G1 X88.731 Y87.631 E.09233
G1 X87.901 Y87.961 E.0266
G2 X86.398 Y89.22 I2.492 J4.504 E.05875
G1 X86.018 Y89.796 E.02056
G1 X85.725 Y90.432 E.02087
G1 X85.634 Y90.731 E.0093
G1 X88.671 Y90.731 E.09045
; CHANGE_LAYER
; Z_HEIGHT: 8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F6364.866
G1 X86.671 Y90.731 E-.76
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 40/42
; update layer progress
M73 L40
M991 S0 P39 ;notify layer change
; OBJECT_ID: 15
M204 S10000
G17
G3 Z8.2 I-.192 J1.202 P1  F42000
G1 X89.123 Y91.123 Z8.2
G1 Z8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F1222
M204 S6000
G1 X85.126 Y91.123 E.12852
G3 X89.123 Y87.129 I4.91 J.916 E.19313
G1 X89.123 Y91.063 E.12652
M204 S250
G1 X89.515 Y91.515 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1222
M204 S5000
G1 X84.684 Y91.515 E.14391
G3 X89.515 Y86.682 I5.336 J.503 E.22072
G1 X89.515 Y91.455 E.14217
; WIPE_START
G1 F6364.704
M204 S6000
G1 X87.515 Y91.48 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
M73 P97 R0
G1 X90.877 Y91.123 Z8.4 F42000
G1 Z8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F1222
M204 S6000
G1 X90.877 Y87.127 E.12851
G1 X91.218 Y87.204 E.01124
G3 X94.872 Y91.123 I-1.228 J4.807 E.18198
G1 X90.937 Y91.123 E.12652
M204 S250
G1 X90.485 Y91.515 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1222
M204 S5000
G1 X90.485 Y86.683 E.14393
G1 X90.535 Y86.687 E.00148
G3 X95.318 Y91.515 I-.539 J5.318 E.21939
G1 X90.545 Y91.515 E.14217
; WIPE_START
G1 F6364.704
M204 S6000
G1 X90.52 Y89.515 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X90.877 Y92.877 Z8.4 F42000
G1 Z8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F1222
M204 S6000
G1 X94.874 Y92.877 E.12851
G1 X94.796 Y93.218 E.01124
G3 X90.877 Y96.871 I-4.808 J-1.228 E.18199
G1 X90.877 Y92.937 E.12652
M204 S250
G1 X90.485 Y92.485 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1222
M204 S5000
G1 X95.316 Y92.485 E.14391
G1 X95.311 Y92.558 E.00219
G3 X90.485 Y97.318 I-5.315 J-.563 E.21868
G1 X90.485 Y92.545 E.14217
; WIPE_START
G1 F6364.704
M204 S6000
G1 X92.485 Y92.52 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X89.123 Y92.877 Z8.4 F42000
G1 Z8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F1222
M204 S6000
G1 X89.123 Y96.874 E.12851
G3 X85.129 Y92.877 I.916 J-4.91 E.19312
G1 X89.063 Y92.877 E.12652
M204 S250
G1 X89.515 Y92.485 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1222
M204 S5000
G1 X89.515 Y97.316 E.14391
G3 X84.682 Y92.485 I.503 J-5.336 E.22072
G1 X89.455 Y92.485 E.14217
; WIPE_START
G1 F6364.704
M204 S6000
G1 X89.48 Y94.485 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G17
G3 Z8.4 I1.217 J0 P1  F42000
;===================== date: 20250206 =====================

; don't support timelapse gcode in spiral_mode and by object sequence for I3 structure printer
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
G92 E0
G1 Z8.4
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
            G0 Z8.4 F4000
            G39.3 S1
            G0 Z8.4 F4000
            G392 S0
          
        M623
    
    M623
M623
; SKIPPABLE_END




G1 X87.614 Y94.368 F42000
G1 Z8
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.44038
G1 F1222
M204 S6000
G1 X87.54 Y94.411 E.0027
G1 X87.605 Y94.448 E.00238
M204 S10000
G1 X87.977 Y94.023 F42000
; LINE_WIDTH: 0.41999
G1 F1222
M204 S6000
G1 X86.797 Y94.023 E.03515
G1 X86.944 Y94.255 E.00819
G2 X87.977 Y95.203 I3.239 J-2.491 E.04196
G1 X87.977 Y94.083 E.03336
M204 S10000
G1 X88.354 Y93.646 F42000
G1 F1222
M204 S6000
G1 X86.174 Y93.646 E.06493
G1 X86.321 Y93.975 E.01072
G2 X88.354 Y95.826 I3.607 J-1.918 E.08353
G1 X88.354 Y93.706 E.06314
M204 S10000
G1 X88.731 Y93.269 F42000
G1 F1222
M204 S6000
G1 X85.631 Y93.269 E.09233
G1 X85.961 Y94.099 E.0266
G2 X87.225 Y95.606 I4.495 J-2.485 E.05895
G1 X87.79 Y95.979 E.02017
G1 X88.448 Y96.282 E.02158
G1 X88.731 Y96.366 E.00879
G1 X88.731 Y93.329 E.09047
; WIPE_START
G1 F6364.866
G1 X88.731 Y95.329 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X92.432 Y94.365 Z8.4 F42000
G1 Z8
G1 E.8 F1800
; LINE_WIDTH: 0.43456
G1 F1222
M204 S6000
G1 X92.359 Y94.408 E.00262
G1 X92.423 Y94.445 E.00228
M204 S10000
G1 X92.023 Y94.023 F42000
; LINE_WIDTH: 0.41999
G1 F1222
M204 S6000
G1 X92.023 Y95.209 E.0353
G1 X92.52 Y94.84 E.01843
G2 X93.21 Y94.023 I-2.409 J-2.732 E.03195
G1 X92.083 Y94.023 E.03355
M204 S10000
G1 X91.646 Y93.646 F42000
G1 F1222
M204 S6000
G1 X91.646 Y95.831 E.06507
G1 X92.279 Y95.498 E.02128
G2 X93.834 Y93.646 I-2.293 J-3.505 E.07306
G1 X91.706 Y93.646 E.06337
M204 S10000
G1 X91.269 Y93.269 F42000
G1 F1222
M204 S6000
G1 X91.269 Y96.374 E.09247
G1 X91.891 Y96.141 E.01977
G2 X93.451 Y94.966 I-2.26 J-4.621 E.05854
G1 X93.872 Y94.394 E.02114
G2 X94.366 Y93.269 I-3.937 J-2.403 E.03671
G1 X91.329 Y93.269 E.09047
; WIPE_START
G1 F6364.866
G1 X93.329 Y93.269 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X92.432 Y89.55 Z8.4 F42000
G1 Z8
G1 E.8 F1800
; LINE_WIDTH: 0.4345
G1 F1222
M204 S6000
G1 X92.359 Y89.592 E.00262
G1 X92.422 Y89.629 E.00228
M204 S10000
G1 X92.023 Y89.977 F42000
; LINE_WIDTH: 0.41999
G1 F1222
M204 S6000
G1 X93.209 Y89.977 E.03531
G1 X92.837 Y89.476 E.01857
G2 X92.023 Y88.79 I-2.716 J2.395 E.03182
G1 X92.023 Y89.917 E.03356
M204 S10000
G1 X91.646 Y90.354 F42000
G1 F1222
M204 S6000
G1 X93.83 Y90.354 E.06505
G1 X93.497 Y89.719 E.02135
G2 X91.646 Y88.182 I-3.418 J2.233 E.07273
G1 X91.646 Y90.294 E.0629
M204 S10000
G1 X91.269 Y90.731 F42000
G1 F1222
M204 S6000
G1 X94.372 Y90.731 E.09243
G1 X94.362 Y90.69 E.00126
G2 X93.433 Y89.014 I-4.874 J1.608 E.0574
G1 X92.953 Y88.538 E.02014
G1 X92.416 Y88.144 E.01984
G1 X91.551 Y87.719 E.0287
G1 X91.269 Y87.634 E.00878
G1 X91.269 Y90.671 E.09047
; WIPE_START
G1 F6364.866
G1 X91.269 Y88.671 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X87.614 Y89.546 Z8.4 F42000
G1 Z8
G1 E.8 F1800
; LINE_WIDTH: 0.44038
G1 F1222
M204 S6000
G1 X87.54 Y89.589 E.0027
G1 X87.605 Y89.627 E.00238
M204 S10000
G1 X87.977 Y89.977 F42000
; LINE_WIDTH: 0.41999
G1 F1222
M204 S6000
G1 X87.977 Y88.797 E.03514
G1 X87.744 Y88.944 E.0082
G2 X86.797 Y89.977 I2.49 J3.237 E.04195
G1 X87.917 Y89.977 E.03336
M204 S10000
G1 X88.354 Y90.354 F42000
G1 F1222
M204 S6000
G1 X88.354 Y88.174 E.06493
G1 X88.027 Y88.32 E.01066
G2 X86.173 Y90.354 I1.92 J3.613 E.08361
G1 X88.294 Y90.354 E.06318
M204 S10000
G1 X88.731 Y90.731 F42000
G1 F1222
M204 S6000
G1 X88.731 Y87.631 E.09233
G1 X87.903 Y87.96 E.02654
G2 X86.394 Y89.225 I2.483 J4.495 E.05901
G1 X86.018 Y89.794 E.02032
G1 X85.726 Y90.428 E.02078
G1 X85.634 Y90.731 E.00943
G1 X88.671 Y90.731 E.09044
; CHANGE_LAYER
; Z_HEIGHT: 8.2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F6364.866
G1 X86.671 Y90.731 E-.76
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 41/42
; update layer progress
M73 L41
M991 S0 P40 ;notify layer change
M106 S229.5
; OBJECT_ID: 15
M204 S10000
G17
G3 Z8.4 I-.553 J1.084 P1  F42000
G1 X90.877 Y92.877 Z8.4
G1 Z8.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F1200
M204 S6000
G1 X94.309 Y92.877 E.11035
G1 X94.272 Y93.046 E.00555
G3 X90.877 Y96.315 I-4.31 J-1.077 E.15976
G1 X90.877 Y92.937 E.10863
M204 S250
G1 X90.485 Y92.485 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1200
M204 S5000
G1 X94.765 Y92.493 E.12747
G3 X90.485 Y96.765 I-4.768 J-.496 E.19491
G1 X90.485 Y92.545 E.1257
; WIPE_START
G1 F6364.704
M204 S6000
G1 X92.485 Y92.52 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G17
G3 Z8.6 I1.217 J0 P1  F42000
;===================== date: 20250206 =====================

; don't support timelapse gcode in spiral_mode and by object sequence for I3 structure printer
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
G92 E0
G1 Z8.6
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
            G0 Z8.6 F4000
            G39.3 S1
            G0 Z8.6 F4000
            G392 S0
          
        M623
    
    M623
M623
; SKIPPABLE_END




G1 X91.269 Y93.269 F42000
G1 Z8.2
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F1200
M204 S6000
G1 X91.269 Y95.792 E.07514
G1 X91.921 Y95.512 E.02113
G2 X93.79 Y93.269 I-2.007 J-3.573 E.0889
G1 X91.329 Y93.269 E.07329
M204 S10000
G1 X91.646 Y93.646 F42000
G1 F1200
M204 S6000
G1 X91.646 Y95.224 E.04701
G1 X92.171 Y94.903 E.01833
G2 X93.223 Y93.646 I-2.366 J-3.05 E.04921
G1 X91.706 Y93.646 E.04519
M204 S10000
G1 X92.009 Y94.009 F42000
; LINE_WIDTH: 0.3916
G1 F1200
M204 S6000
G1 X92.009 Y94.567 E.01538
G2 X92.568 Y94.009 I-1.861 J-2.42 E.02181
G1 X92.069 Y94.009 E.01373
; WIPE_START
G1 F6883.102
G1 X92.568 Y94.009 E-.205
G1 X92.315 Y94.298 E-.15797
G1 X92.009 Y94.567 E-.16744
G1 X92.009 Y94.009 E-.22959
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X89.123 Y92.877 Z8.6 F42000
G1 Z8.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F1200
M204 S6000
G1 X89.123 Y96.309 E.11035
G3 X85.691 Y92.877 I.896 J-4.328 E.16521
G1 X89.063 Y92.877 E.10842
M204 S250
G1 X89.515 Y92.485 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1200
M204 S5000
G1 X89.515 Y96.765 E.12749
G1 X89.507 Y96.765 E.00023
G3 X85.235 Y92.485 I.51 J-4.781 E.19479
G1 X89.455 Y92.485 E.1257
; WIPE_START
G1 F6364.704
M204 S6000
G1 X89.483 Y94.485 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X88.731 Y93.269 Z8.6 F42000
G1 Z8.2
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F1200
M204 S6000
G1 X86.21 Y93.269 E.0751
G1 X86.497 Y93.936 E.02163
G2 X88.731 Y95.791 I3.499 J-1.943 E.0885
G1 X88.731 Y93.329 E.07332
M204 S10000
G1 X88.354 Y93.646 F42000
G1 F1200
M204 S6000
G1 X86.776 Y93.646 E.04698
G1 X87.106 Y94.183 E.01876
G2 X88.354 Y95.224 I3.045 J-2.381 E.04878
G1 X88.354 Y93.706 E.04522
M204 S10000
G1 X87.991 Y94.009 F42000
; LINE_WIDTH: 0.39167
G1 F1200
M204 S6000
G1 X87.432 Y94.009 E.01541
G2 X87.991 Y94.567 I2.395 J-1.84 E.02183
G1 X87.991 Y94.069 E.01373
; WIPE_START
G1 F6881.721
G1 X87.991 Y94.567 E-.20476
G1 X87.706 Y94.32 E-.15489
G1 X87.432 Y94.009 E-.17053
G1 X87.991 Y94.009 E-.22982
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X89.123 Y91.123 Z8.6 F42000
G1 Z8.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F1200
M204 S6000
G1 X85.691 Y91.123 E.11035
G3 X89.123 Y87.692 I4.325 J.893 E.16521
G1 X89.123 Y91.063 E.10841
M204 S250
G1 X89.515 Y91.515 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1200
M204 S5000
G1 X85.235 Y91.515 E.1275
G3 X89.515 Y87.235 I4.78 J.5 E.19503
G1 X89.515 Y91.455 E.1257
; WIPE_START
G1 F6364.704
M204 S6000
G1 X87.515 Y91.483 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X88.731 Y90.731 Z8.6 F42000
G1 Z8.2
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F1200
M204 S6000
G1 X88.731 Y88.21 E.0751
G1 X88.064 Y88.497 E.02163
M73 P98 R0
G2 X86.209 Y90.731 I1.943 J3.5 E.0885
G1 X88.671 Y90.731 E.07333
M204 S10000
G1 X88.354 Y90.354 F42000
G1 F1200
M204 S6000
G1 X88.354 Y88.776 E.04698
G1 X87.817 Y89.106 E.01877
G2 X86.776 Y90.354 I2.352 J3.021 E.04878
G1 X88.294 Y90.354 E.04522
M204 S10000
G1 X87.991 Y89.991 F42000
; LINE_WIDTH: 0.39167
G1 F1200
M204 S6000
G1 X87.991 Y89.432 E.01541
G2 X87.434 Y89.991 I1.807 J2.356 E.02181
G1 X87.931 Y89.991 E.01369
; WIPE_START
G1 F6881.721
G1 X87.434 Y89.991 E-.20442
G1 X87.681 Y89.706 E-.15511
G1 X87.991 Y89.432 E-.17033
G1 X87.991 Y89.991 E-.23013
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X90.877 Y91.123 Z8.6 F42000
G1 Z8.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F1200
M204 S6000
G1 X90.877 Y87.691 E.11035
G1 X91.037 Y87.726 E.00528
G3 X94.308 Y91.123 I-1.041 J4.276 E.16003
G1 X90.937 Y91.123 E.10841
M204 S250
G1 X90.485 Y91.515 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1200
M204 S5000
G1 X90.493 Y87.235 E.12747
G3 X94.765 Y91.515 I-.496 J4.768 E.19491
G1 X90.545 Y91.515 E.1257
; WIPE_START
G1 F6364.704
M204 S6000
G1 X90.521 Y89.515 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X91.269 Y90.731 Z8.6 F42000
G1 Z8.2
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F1200
M204 S6000
G1 X93.791 Y90.731 E.07511
G1 X93.733 Y90.55 E.00567
G2 X91.269 Y88.211 I-3.786 J1.521 E.10435
G1 X91.269 Y90.671 E.07327
M204 S10000
G1 X91.646 Y90.354 F42000
G1 F1200
M204 S6000
G1 X93.224 Y90.354 E.04701
G1 X92.914 Y89.843 E.01779
G2 X91.646 Y88.776 I-3.052 J2.34 E.04975
G1 X91.646 Y90.294 E.0452
M204 S10000
G1 X92.009 Y89.991 F42000
; LINE_WIDTH: 0.39165
G1 F1200
M204 S6000
G1 X92.566 Y89.991 E.01534
G2 X92.009 Y89.432 I-2.394 J1.827 E.0218
G1 X92.009 Y89.931 E.01375
; CHANGE_LAYER
; Z_HEIGHT: 8.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F6882.115
G1 X92.009 Y89.432 E-.20542
G1 X92.298 Y89.685 E-.15837
G1 X92.566 Y89.991 E-.16707
G1 X92.009 Y89.991 E-.22914
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 42/42
; update layer progress
M73 L42
M991 S0 P41 ;notify layer change
; OBJECT_ID: 15
M204 S10000
G17
G3 Z8.6 I-1.038 J-.635 P1  F42000
G1 X90.485 Y92.485 Z8.6
G1 Z8.4
G1 E.8 F1800
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1200
M204 S5000
G1 X94.765 Y92.492 E.12747
G3 X90.485 Y96.765 I-4.768 J-.496 E.19493
G1 X90.485 Y92.545 E.1257
; WIPE_START
G1 F6364.704
M204 S6000
G1 X92.485 Y92.52 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G17
G3 Z8.8 I1.217 J0 P1  F42000
;===================== date: 20250206 =====================

; don't support timelapse gcode in spiral_mode and by object sequence for I3 structure printer
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
G92 E0
G1 Z8.8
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
            G0 Z8.8 F4000
            G39.3 S1
            G0 Z8.8 F4000
            G392 S0
          
        M623
    
    M623
M623
; SKIPPABLE_END




G1 X91.364 Y96.368 F42000
G1 Z8.4
G1 E.8 F1800
; FEATURE: Top surface
G1 F1200
M204 S2000
G1 X94.371 Y93.361 E.12668
G1 X94.5 Y92.699
G1 X90.692 Y96.507 E.16039
G1 X90.692 Y95.973
G1 X93.967 Y92.698 E.13796
G1 X93.435 Y92.697
G1 X90.692 Y95.44 E.11554
G1 X90.692 Y94.907
G1 X92.903 Y92.696 E.09311
G1 X92.37 Y92.696
G1 X90.692 Y94.374 E.07069
G1 X90.692 Y93.84
G1 X91.838 Y92.695 E.04826
G1 X91.306 Y92.694
G1 X90.692 Y93.307 E.02583
; WIPE_START
G1 F6364.704
M204 S6000
G1 X91.306 Y92.694 E-.32957
G1 X91.838 Y92.695 E-.2023
G1 X91.413 Y93.119 E-.22813
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X94.205 Y93.824 Z8.8 F42000
G1 Z8.4
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.131672
G1 F1200
M204 S6000
G1 X94.108 Y93.958 E.00116
; LINE_WIDTH: 0.175537
G1 X94.01 Y94.092 E.00174
; LINE_WIDTH: 0.219402
G1 X93.913 Y94.226 E.00231
; LINE_WIDTH: 0.263298
G1 X93.791 Y94.38 E.00341
; LINE_WIDTH: 0.307223
G1 X93.668 Y94.533 E.00409
; LINE_WIDTH: 0.34299
G1 X93.534 Y94.687 E.00484
; LINE_WIDTH: 0.388302
G3 X92.827 Y95.413 I-7.13 J-6.243 E.02767
; LINE_WIDTH: 0.368381
G1 X92.672 Y95.547 E.00525
; LINE_WIDTH: 0.339903
G1 X92.518 Y95.681 E.00479
; LINE_WIDTH: 0.303264
G1 X92.364 Y95.803 E.00403
; LINE_WIDTH: 0.258451
G1 X92.211 Y95.925 E.00334
; LINE_WIDTH: 0.213916
G1 X92.098 Y96.007 E.00189
; LINE_WIDTH: 0.169633
G1 X91.984 Y96.088 E.0014
; LINE_WIDTH: 0.12535
G1 X91.871 Y96.17 E.00091
; LINE_WIDTH: 0.0956858
G1 X91.823 Y96.201 E.00024
; WIPE_START
G1 F15000
G1 X91.871 Y96.17 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X89.515 Y92.485 Z8.8 F42000
G1 Z8.4
G1 E.8 F1800
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1200
M204 S5000
G1 X89.515 Y96.765 E.12749
G1 X89.507 Y96.765 E.00023
G3 X85.235 Y92.485 I.496 J-4.768 E.19491
G1 X89.455 Y92.485 E.1257
; WIPE_START
G1 F6364.704
M204 S6000
G1 X89.483 Y94.485 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X89.308 Y95.758 Z8.8 F42000
G1 Z8.4
G1 E.8 F1800
; FEATURE: Top surface
G1 F1200
M204 S2000
G1 X88.681 Y96.385 E.0264
G1 X88.291 Y96.242
G1 X89.308 Y95.225 E.04283
G1 X89.308 Y94.692
G1 X87.921 Y96.078 E.05841
G1 X87.58 Y95.886
G1 X89.308 Y94.159 E.07278
G1 X89.308 Y93.625
G1 X87.263 Y95.669 E.08611
G1 X86.969 Y95.431
G1 X89.308 Y93.092 E.09852
G1 X89.174 Y92.692
G1 X86.696 Y95.17 E.10438
G1 X86.445 Y94.888
G1 X88.641 Y92.692 E.09248
G1 X88.107 Y92.692
G1 X86.217 Y94.583 E.07966
G1 X86.011 Y94.255
G1 X87.574 Y92.692 E.06583
G1 X87.041 Y92.692
G1 X85.832 Y93.901 E.05092
G1 X85.686 Y93.514
G1 X86.508 Y92.692 E.03459
G1 X85.974 Y92.692
G1 X85.558 Y93.109 E.01754
; WIPE_START
G1 F6364.704
M204 S6000
G1 X85.974 Y92.692 E-.22372
G1 X86.508 Y92.692 E-.20264
G1 X85.887 Y93.313 E-.33364
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X89.515 Y91.515 Z8.8 F42000
G1 Z8.4
G1 E.8 F1800
; FEATURE: Outer wall
G1 F1200
M204 S5000
G1 X85.235 Y91.507 E.12747
G3 X89.515 Y87.235 I4.769 J.497 E.19491
G1 X89.515 Y91.455 E.1257
M204 S10000
G1 X88.959 Y91.308 F42000
; FEATURE: Top surface
G1 F1200
M204 S2000
G1 X89.308 Y90.959 E.01469
G1 X89.308 Y90.426
G1 X88.426 Y91.308 E.03715
G1 X87.892 Y91.308
G1 X89.308 Y89.892 E.05961
G1 X89.308 Y89.359
G1 X87.359 Y91.308 E.08208
G1 X86.826 Y91.308
G1 X89.308 Y88.826 E.10454
G1 X89.308 Y88.293
G1 X86.293 Y91.308 E.127
G1 X85.759 Y91.308
G1 X89.308 Y87.759 E.14947
G1 X89.003 Y87.531
G1 X85.531 Y91.003 E.14624
G1 X85.782 Y90.218
G1 X88.214 Y87.786 E.10245
; WIPE_START
G1 F6364.704
M204 S6000
G1 X86.8 Y89.2 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X85.659 Y91.13 Z8.8 F42000
G1 Z8.4
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.173473
G1 F1200
M204 S6000
G1 X85.559 Y91.138 E.00103
; LINE_WIDTH: 0.219206
G1 X85.559 Y91.236 E.00136
G1 X85.771 Y91.326 E.00322
; WIPE_START
G1 F13614.283
G1 X85.559 Y91.236 E-.53469
G1 X85.559 Y91.138 E-.22531
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X87.605 Y88.1 Z8.8 F42000
G1 Z8.4
G1 E.8 F1800
; LINE_WIDTH: 0.100821
G1 F1200
M204 S6000
G1 X87.509 Y88.177 E.00056
; LINE_WIDTH: 0.126111
G1 X87.413 Y88.253 E.00081
; LINE_WIDTH: 0.152846
G1 X87.256 Y88.39 E.00181
; LINE_WIDTH: 0.1991
G2 X86.514 Y89.113 I6.382 J7.288 E.01278
; LINE_WIDTH: 0.178853
G1 X86.378 Y89.27 E.00222
; LINE_WIDTH: 0.149999
G1 X86.243 Y89.426 E.00175
; LINE_WIDTH: 0.111858
G1 X86.115 Y89.591 E.00114
; WIPE_START
G1 F15000
G1 X86.243 Y89.426 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X90.485 Y91.515 Z8.8 F42000
G1 Z8.4
G1 E.8 F1800
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1200
M204 S5000
G1 X90.492 Y87.235 E.12748
G3 X94.765 Y91.515 I-.496 J4.768 E.19493
G1 X90.545 Y91.515 E.1257
; WIPE_START
G1 F6364.704
M204 S6000
G1 X90.52 Y89.515 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X93.758 Y91.308 Z8.8 F42000
G1 Z8.4
G1 E.8 F1800
; FEATURE: Top surface
G1 F1200
M204 S2000
G1 X94.386 Y90.68 E.02644
G1 X94.247 Y90.285
G1 X93.225 Y91.308 E.04307
G1 X92.692 Y91.308
G1 X94.079 Y89.92 E.05845
G1 X93.882 Y89.584
G1 X92.158 Y91.308 E.07261
G1 X91.625 Y91.308
G1 X93.67 Y89.263 E.08611
G1 X93.431 Y88.969
G1 X91.092 Y91.308 E.09852
G1 X90.693 Y91.173
G1 X93.17 Y88.696 E.10435
G1 X92.888 Y88.445
G1 X90.694 Y90.639 E.09242
G1 X90.695 Y90.105
G1 X92.583 Y88.217 E.07956
G1 X92.255 Y88.011
G1 X90.696 Y89.571 E.0657
G1 X90.697 Y89.037
G1 X91.901 Y87.832 E.05075
G1 X91.514 Y87.686
G1 X90.697 Y88.503 E.03438
G1 X90.698 Y87.969
G1 X91.109 Y87.558 E.01729
; close powerlost recovery
M1003 S0
; WIPE_START
G1 F6364.704
M204 S6000
G1 X90.698 Y87.969 E-.22054
G1 X90.697 Y88.503 E-.20298
G1 X91.324 Y87.877 E-.33648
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
G1 Z8.9 F900 ; lower z a little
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

    G1 Z108.4 F600
    G1 Z106.4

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

