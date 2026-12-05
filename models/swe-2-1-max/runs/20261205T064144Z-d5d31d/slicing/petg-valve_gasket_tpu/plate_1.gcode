; HEADER_BLOCK_START
; BambuStudio 02.05.00.66
; model printing time: 9m 53s; total estimated time: 17m 8s
; total layer number: 8
; total filament length [mm] : 1397.18
; total filament volume [cm^3] : 3360.62
; total filament weight [g] : 4.27
; filament_density: 1.27
; filament_diameter: 1.75
; max_z_height: 1.60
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
M73 P0 R17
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
M73 P8 R15
    G1 E50 F200
    M400
    M1002 set_filament_type:PETG
    M104 S270
    G92 E0
    G1 E50 F199.559
    M400
    M106 P1 S178
    G92 E0
M73 P10 R15
    G1 E5 F199.559
    M109 S235 ; drop nozzle temp, make filament shink a bit
    M104 S215
    G92 E0
M73 P11 R15
    G1 E-0.5 F300

    G1 X0 F30000
    G1 X-13.5 F3000
    G1 X0 F30000 ;wipe and shake
M73 P12 R15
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
M73 P37 R10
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
M73 P38 R10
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
    G29 A1 X56 Y56 I68 J68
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
    
M73 P39 R10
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
; layer num/total_layer_count: 1/8
; update layer progress
M73 L1
M991 S0 P0 ;notify layer change
M106 S0
; OBJECT_ID: 15
G1 X94.55 Y85.927 F42000
M204 S6000
G1 Z.4
M73 P40 R10
G1 Z.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.5
G1 F3000
M204 S500
G1 X94.909 Y86.367 E.02051
G3 X89.681 Y83.901 I-4.909 J3.632 E1.1679
G1 X89.997 Y83.893 E.01139
G3 X94.51 Y85.882 I.003 J6.106 E.18332
M204 S6000
M73 P41 R10
G1 X94.197 Y86.218 F42000
; FEATURE: Outer wall
G1 F3000
M204 S500
G3 X89.705 Y84.358 I-4.197 J3.782 E1.10012
G1 X89.997 Y84.35 E.01057
G3 X94.156 Y86.173 I.003 J5.649 E.16874
; WIPE_START
G1 X94.542 Y86.639 E-.22969
M73 P41 R9
G1 X94.842 Y87.088 E-.20519
G1 X95.101 Y87.57 E-.20797
G1 X95.219 Y87.855 E-.11714
; WIPE_END
G1 E-.04 F1800
M204 S6000
G1 X102.397 Y90.449 Z.6 F42000
G1 X119.707 Y96.707 Z.6
G1 Z.2
G1 E.8 F1800
; FEATURE: Inner wall
M73 P42 R9
G1 F3000
M204 S500
G1 X110.293 Y96.707 E.33991
G1 X110.293 Y83.293 E.48433
G1 X119.707 Y83.293 E.33991
G1 X119.707 Y96.647 E.48216
M204 S6000
G1 X119.25 Y96.25 F42000
; FEATURE: Outer wall
G1 F3000
M204 S500
G1 X110.75 Y96.25 E.3069
G1 X110.75 Y83.75 E.45133
G1 X119.25 Y83.75 E.3069
G1 X119.25 Y96.19 E.44916
; WIPE_START
G1 X117.25 Y96.204 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S6000
G1 X109.629 Y95.78 Z.6 F42000
G1 X63.111 Y93.189 Z.6
G1 Z.2
G1 E.8 F1800
; FEATURE: Inner wall
G1 F3000
M204 S500
G1 X63.093 Y93.178 E.00075
G3 X64.806 Y86.298 I1.907 J-3.178 E.3411
G1 X64.998 Y86.293 E.00695
G3 X63.419 Y93.352 I.002 J3.707 E.47948
G1 X63.164 Y93.217 E.01044
M204 S6000
G1 X63.369 Y92.809 F42000
; FEATURE: Outer wall
G1 F3000
M204 S500
G1 X63.328 Y92.786 E.00172
G3 X64.829 Y86.754 I1.672 J-2.786 E.29901
G1 X64.999 Y86.75 E.00612
G3 X63.614 Y92.939 I.001 J3.25 E.42032
G1 X63.422 Y92.837 E.00784
; WIPE_START
G1 X63.328 Y92.786 E-.04089
G1 X63.066 Y92.612 E-.11952
G1 X62.814 Y92.405 E-.12366
G1 X62.595 Y92.186 E-.11796
G1 X62.395 Y91.944 E-.11925
G1 X62.214 Y91.674 E-.12341
G1 X62.071 Y91.407 E-.1153
; WIPE_END
G1 E-.04 F1800
M204 S6000
G1 X64.116 Y98.76 Z.6 F42000
G1 X68.823 Y115.687 Z.6
G1 Z.2
G1 E.8 F1800
; FEATURE: Inner wall
G1 F3000
M204 S500
G3 X90.129 Y56.707 I21.179 J-25.688 E2.95219
G1 X90.873 Y56.719 E.02688
G3 X68.869 Y115.726 I-.872 J33.281 E4.57154
M204 S6000
G1 X68.533 Y116.041 F42000
; FEATURE: Outer wall
G1 F3000
M204 S500
G3 X90.131 Y56.25 I21.468 J-26.041 E2.99281
G1 X90.884 Y56.262 E.02718
G3 X68.579 Y116.079 I-.883 J33.738 E4.63431
; WIPE_START
G1 X67.199 Y114.883 E-.69392
G1 X67.074 Y114.763 E-.06608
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




G1 X115.849 Y69.325 F42000
G1 Z.2
G1 E.8 F1800
; FEATURE: Bottom surface
; LINE_WIDTH: 0.50302
G1 F5216.257
M204 S500
G1 X112.829 Y66.305 E.15523
G2 X109.041 Y63.167 I-22.499 J23.309 E.17895
G1 X116.809 Y70.935 E.39927
G1 X117.035 Y71.244 E.01392
G1 X117.904 Y72.562 E.05738
G1 X118.076 Y72.853 E.01226
G1 X107.155 Y61.932 E.5613
G2 X105.626 Y61.053 I-9.916 J15.488 E.06414
G1 X118.949 Y74.377 E.68482
G3 X119.629 Y75.707 I-12.967 J7.461 E.05429
G1 X104.295 Y60.374 E.78811
G2 X103.094 Y59.823 I-6.091 J11.696 E.04807
M73 P43 R9
G1 X120.191 Y76.921 E.87881
G1 X120.638 Y78.018 E.04307
G1 X101.973 Y59.353 E.95938
G1 X100.95 Y58.98 E.03958
G1 X121.018 Y79.049 E1.03151
G3 X121.355 Y80.036 I-10.549 J4.147 E.03792
G1 X99.97 Y58.651 E1.09916
G1 X99.03 Y58.361 E.03577
G1 X121.635 Y80.967 E1.16192
G3 X121.868 Y81.851 I-9.023 J2.849 E.03321
G1 X98.148 Y58.131 E1.21918
G2 X97.281 Y57.914 I-2.679 J8.879 E.03251
G1 X122.084 Y82.717 E1.27487
G3 X122.254 Y83.538 I-8.078 J2.1 E.03047
G1 X96.462 Y57.746 E1.32568
G2 X95.655 Y57.59 I-1.967 J8.003 E.02988
G1 X122.413 Y84.348 E1.37533
G3 X122.529 Y85.114 I-7.564 J1.53 E.02816
G1 X94.886 Y57.472 E1.42078
G2 X94.12 Y57.356 I-1.497 J7.298 E.0282
G1 X119.669 Y82.904 E1.31319
G1 X120.096 Y82.904 E.01552
G1 X120.096 Y83.331 E.01552
G1 X122.639 Y85.875 E.13072
G3 X122.722 Y86.609 I-7.589 J1.232 E.02685
G1 X120.096 Y83.982 E.135
G1 X120.096 Y84.633 E.02365
G1 X122.791 Y87.329 E.13856
G3 X122.836 Y88.024 I-7.208 J.812 E.02533
G1 X120.096 Y85.283 E.14086
M73 P44 R9
G1 X120.096 Y85.934 E.02365
G1 X122.869 Y88.707 E.14254
G3 X122.896 Y89.385 I-6.46 J.598 E.02466
G1 X120.096 Y86.585 E.14394
G1 X120.096 Y87.235 E.02365
G1 X122.893 Y90.033 E.14379
G1 X122.89 Y90.681 E.02355
G1 X120.096 Y87.886 E.14365
G1 X120.096 Y88.537 E.02365
G1 X122.873 Y91.314 E.14274
G1 X122.84 Y91.932 E.0225
G1 X120.096 Y89.188 E.14108
G1 X120.096 Y89.838 E.02365
G1 X122.803 Y92.546 E.13916
G1 X122.744 Y93.137 E.02159
G1 X120.096 Y90.489 E.1361
G1 X120.096 Y91.14 E.02365
G1 X122.684 Y93.728 E.13304
G3 X122.617 Y94.311 I-5.601 J-.349 E.02136
G1 X120.096 Y91.79 E.12959
G1 X120.096 Y92.441 E.02365
G1 X122.53 Y94.875 E.12513
G1 X122.443 Y95.439 E.02074
G1 X120.096 Y93.092 E.12066
G1 X120.096 Y93.742 E.02365
G1 X122.35 Y95.997 E.11588
G1 X122.239 Y96.537 E.02003
G1 X120.096 Y94.393 E.11018
G1 X120.096 Y95.044 E.02365
G1 X122.128 Y97.076 E.10448
G3 X122.008 Y97.607 I-5.586 J-.986 E.01978
G1 X120.096 Y95.694 E.0983
G1 X120.096 Y96.345 E.02365
G1 X121.875 Y98.125 E.09148
G1 X121.743 Y98.643 E.01944
G1 X120.096 Y96.996 E.08467
G1 X120.096 Y97.096 E.00363
G1 X119.545 Y97.096 E.02002
G1 X121.601 Y99.152 E.10569
G1 X121.448 Y99.649 E.01892
G1 X118.894 Y97.096 E.13126
G1 X118.243 Y97.096 E.02365
G1 X121.295 Y100.147 E.15682
G3 X121.133 Y100.636 I-5.173 J-1.432 E.01874
G1 X117.593 Y97.096 E.18198
G1 X116.942 Y97.096 E.02365
G1 X120.961 Y101.114 E.20654
G1 X120.788 Y101.592 E.01847
G1 X116.291 Y97.096 E.23111
G1 X115.641 Y97.096 E.02365
G1 X120.609 Y102.064 E.25538
G1 X120.418 Y102.523 E.01808
G1 X114.99 Y97.096 E.27899
G1 X114.339 Y97.096 E.02365
G1 X120.227 Y102.983 E.30259
G3 X120.033 Y103.44 I-4.667 J-1.71 E.01805
G1 X113.689 Y97.096 E.32608
G1 X113.038 Y97.096 E.02365
G1 X119.823 Y103.88 E.34872
G1 X119.612 Y104.321 E.01774
G1 X112.387 Y97.096 E.37137
G1 X111.737 Y97.096 E.02365
G1 X119.402 Y104.761 E.39401
G3 X119.182 Y105.191 I-4.589 J-2.081 E.01758
G1 X110.88 Y96.89 E.42669
; WIPE_START
G1 X112.294 Y98.304 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S6000
M73 P45 R9
G1 X115.461 Y91.36 Z.6 F42000
G1 X119.224 Y83.11 Z.6
G1 Z.2
G1 E.8 F1800
G1 F5216.257
M204 S500
G1 X93.396 Y57.283 E1.32751
G1 X92.673 Y57.21 E.02643
G1 X118.367 Y82.904 E1.32068
G1 X117.717 Y82.904 E.02365
G1 X91.975 Y57.163 E1.32309
G1 X91.29 Y57.129 E.02493
G1 X117.066 Y82.904 E1.32486
G1 X116.415 Y82.904 E.02365
G1 X90.617 Y57.106 E1.32599
G1 X89.965 Y57.105 E.0237
G1 X115.765 Y82.904 E1.32606
G1 X115.114 Y82.904 E.02365
G1 X89.313 Y57.104 E1.32614
G2 X88.691 Y57.132 I-.03 J6.204 E.02265
G1 X114.463 Y82.904 E1.32468
G1 X113.812 Y82.904 E.02365
G1 X88.07 Y57.162 E1.32315
G2 X87.454 Y57.197 I.054 J6.425 E.02243
G1 X113.162 Y82.904 E1.32136
G1 X112.511 Y82.904 E.02365
G1 X86.86 Y57.254 E1.31842
G1 X86.267 Y57.311 E.02167
G1 X111.86 Y82.904 E1.31548
G1 X111.21 Y82.904 E.02365
G1 X85.693 Y57.388 E1.31154
G1 X85.125 Y57.47 E.02087
G1 X110.559 Y82.904 E1.30731
G1 X109.908 Y82.904 E.02365
G1 X84.556 Y57.552 E1.30307
G2 X84.006 Y57.653 I.77 J5.76 E.02033
G1 X109.904 Y83.551 E1.33114
G1 X109.904 Y84.202 E.02365
G1 X83.462 Y57.759 E1.35913
G2 X82.92 Y57.869 I.867 J5.676 E.02007
G1 X109.904 Y84.852 E1.38695
G1 X109.904 Y85.503 E.02365
G1 X82.398 Y57.997 E1.41381
G1 X81.875 Y58.125 E.01956
G1 X109.904 Y86.154 E1.44068
G1 X109.904 Y86.805 E.02365
G1 X81.352 Y58.253 E1.46754
G2 X80.851 Y58.402 I1.236 J5.062 E.01902
G1 X109.904 Y87.455 E1.49331
G1 X109.904 Y88.106 E.02365
G1 X80.35 Y58.552 E1.51906
G1 X79.849 Y58.701 E.019
G1 X109.904 Y88.757 E1.5448
G1 X109.904 Y89.407 E.02365
G1 X79.367 Y58.87 E1.5696
G1 X78.886 Y59.039 E.01854
G1 X109.904 Y90.058 E1.59434
G1 X109.904 Y90.709 E.02365
M73 P46 R9
G1 X78.404 Y59.209 E1.61907
G2 X77.939 Y59.394 I1.696 J4.937 E.01821
G1 X109.904 Y91.359 E1.64299
G1 X109.904 Y92.01 E.02365
G1 X77.477 Y59.582 E1.66676
G1 X77.014 Y59.77 E.01815
G1 X109.904 Y92.661 E1.69053
G1 X109.904 Y93.311 E.02365
G1 X76.564 Y59.971 E1.71364
G1 X76.121 Y60.178 E.01779
G1 X109.904 Y93.962 E1.73645
G1 X109.904 Y94.613 E.02365
G1 X75.677 Y60.385 E1.75925
G2 X75.237 Y60.596 I1.888 J4.514 E.01774
G1 X109.904 Y95.263 E1.78188
G1 X109.904 Y95.914 E.02365
G1 X74.811 Y60.821 E1.80375
G1 X74.386 Y61.046 E.0175
G1 X109.904 Y96.565 E1.82563
G1 X109.904 Y97.096 E.01929
G1 X110.435 Y97.096 E.01929
G1 X118.954 Y105.615 E.43788
G1 X118.727 Y106.038 E.01746
G1 X73.96 Y61.271 E2.30097
G2 X73.55 Y61.512 I2.292 J4.379 E.01729
G1 X118.489 Y106.451 E2.30984
G1 X118.245 Y106.857 E.01723
G1 X73.141 Y61.754 E2.3183
G1 X72.732 Y61.995 E.01726
G1 X118.001 Y107.264 E2.32675
G1 X117.757 Y107.67 E.01723
G1 X72.334 Y62.248 E2.33469
M73 P47 R9
G1 X71.942 Y62.507 E.01707
G1 X117.495 Y108.059 E2.34136
G1 X117.233 Y108.448 E.01704
G1 X95.718 Y86.933 E1.10584
G2 X93.068 Y84.283 I-5.722 J3.071 E.13818
G1 X71.551 Y62.766 E1.10596
G1 X71.159 Y63.025 E.01706
G1 X91.944 Y83.81 E1.06831
G2 X91.084 Y83.601 I-1.467 J4.167 E.0322
G1 X70.783 Y63.299 E1.0435
G1 X70.407 Y63.574 E.01692
G1 X90.348 Y83.515 E1.02492
G1 X89.695 Y83.513 E.02374
G1 X70.032 Y63.85 E1.01065
G2 X69.669 Y64.138 I2.821 J3.924 E.01684
G1 X89.1 Y83.569 E.99874
M73 P47 R8
G2 X88.554 Y83.673 I.255 J2.83 E.02026
G1 X69.31 Y64.429 E.98912
G1 X68.95 Y64.72 E.01681
G1 X88.043 Y83.813 E.98135
G2 X87.565 Y83.985 I.655 J2.568 E.01851
G1 X68.593 Y65.013 E.97515
G1 X68.25 Y65.321 E.01675
G1 X87.114 Y84.185 E.96963
G1 X86.69 Y84.411 E.01749
G1 X67.907 Y65.628 E.96543
G1 X67.563 Y65.936 E.01675
G1 X86.298 Y84.67 E.96293
G2 X85.927 Y84.95 I1.206 J1.988 E.01692
M73 P48 R8
G1 X67.231 Y66.254 E.96093
G1 X66.904 Y66.578 E.01672
G1 X85.575 Y85.249 E.95969
G1 X85.25 Y85.575 E.01672
G1 X66.576 Y66.901 E.95983
G2 X66.252 Y67.227 I3.245 J3.543 E.01673
G1 X84.95 Y85.925 E.96105
G2 X84.671 Y86.297 I1.785 J1.634 E.01691
G1 X65.94 Y67.566 E.96271
G1 X65.629 Y67.905 E.01674
G1 X84.413 Y86.689 E.96548
G1 X84.186 Y87.113 E.01748
G1 X65.317 Y68.244 E.96986
G2 X65.018 Y68.596 I3.511 J3.287 E.01678
G1 X83.986 Y87.564 E.97492
G2 X83.813 Y88.042 I2.396 J1.134 E.01851
G1 X64.722 Y68.951 E.98128
G1 X64.426 Y69.305 E.01679
G1 X83.673 Y88.552 E.98929
G2 X83.569 Y89.099 I2.652 J.788 E.02026
G1 X64.136 Y69.666 E.99885
G1 X63.856 Y70.037 E.01689
G1 X83.511 Y89.692 E1.01024
G1 X83.515 Y90.346 E.02378
G1 X63.577 Y70.408 E1.02479
G1 X63.297 Y70.779 E.01689
G1 X83.599 Y91.081 E1.0435
G2 X83.808 Y91.941 I4.555 J-.651 E.03219
G1 X62.881 Y71.014 E1.07561
; WIPE_START
G1 X64.296 Y72.428 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S6000
G1 X71.164 Y75.757 Z.6 F42000
G1 X95.857 Y87.723 Z.6
G1 Z.2
G1 E.8 F1800
G1 F5216.257
M204 S500
M73 P49 R8
G1 X116.971 Y108.837 E1.08521
G3 X116.704 Y109.22 I-3.958 J-2.473 E.01699
G1 X96.399 Y88.915 E1.04365
G3 X96.485 Y89.652 I-3.619 J.798 E.02702
G1 X116.425 Y109.592 E1.02487
G1 X116.146 Y109.964 E.01689
G1 X96.489 Y90.307 E1.01035
G1 X96.431 Y90.899 E.02165
G1 X115.867 Y110.335 E.99899
G3 X115.574 Y110.693 I-3.873 J-2.879 E.01681
G1 X96.327 Y91.446 E.98925
G3 X96.187 Y91.957 I-2.659 J-.456 E.01927
G1 X115.279 Y111.049 E.98131
G1 X114.984 Y111.405 E.0168
G1 X96.015 Y92.435 E.97502
G3 X95.814 Y92.886 I-2.391 J-.794 E.01794
G1 X114.681 Y111.753 E.96975
G1 X114.37 Y112.092 E.01674
G1 X95.588 Y93.31 E.9654
G3 X95.329 Y93.702 I-2.081 J-1.091 E.0171
G1 X114.059 Y112.432 E.96269
G1 X113.748 Y112.771 E.01674
G1 X95.051 Y94.074 E.96102
G3 X94.751 Y94.425 I-1.97 J-1.377 E.0168
G1 X113.425 Y113.099 E.95983
G1 X113.099 Y113.423 E.01672
G1 X94.426 Y94.751 E.95975
G3 X94.074 Y95.05 I-1.696 J-1.638 E.0168
G1 X112.772 Y113.747 E.96103
G3 X112.435 Y114.061 I-3.451 J-3.359 E.01674
G1 X93.703 Y95.329 E.96281
G3 X93.311 Y95.588 I-1.512 J-1.861 E.01709
G1 X112.093 Y114.37 E.96535
G1 X111.751 Y114.678 E.01674
G1 X92.887 Y95.814 E.96959
G3 X92.436 Y96.014 I-1.262 J-2.234 E.01794
G1 X111.408 Y114.986 E.97514
G3 X111.051 Y115.28 I-3.097 J-3.411 E.01681
G1 X91.958 Y96.187 E.98136
G3 X91.447 Y96.327 I-.95 J-2.464 E.01928
G1 X110.692 Y115.571 E.98916
G1 X110.333 Y115.863 E.01681
G1 X90.902 Y96.432 E.99876
G1 X90.308 Y96.489 E.02168
G1 X109.967 Y116.147 E1.01044
G1 X109.591 Y116.423 E.01692
M73 P50 R8
G1 X89.654 Y96.485 E1.02476
G3 X88.918 Y96.4 I.066 J-3.774 E.02699
G1 X109.216 Y116.698 E1.04332
G1 X108.841 Y116.973 E.01692
G1 X87.726 Y95.859 E1.08527
; WIPE_START
G1 X89.14 Y97.273 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S6000
G1 X94.448 Y102.758 Z.6 F42000
G1 X108.601 Y117.384 Z.6
G1 Z.2
G1 E.8 F1800
G1 F5216.257
M204 S500
G1 X86.935 Y95.719 E1.11357
G3 X84.281 Y93.065 I3.056 J-5.71 E.13841
G1 X62.767 Y71.55 E1.10582
G1 X62.504 Y71.938 E.01703
G1 X108.06 Y117.494 E2.34153
G1 X107.668 Y117.752 E.01707
G1 X62.246 Y72.331 E2.33462
G1 X62 Y72.736 E.01722
G1 X107.269 Y118.004 E2.32673
G1 X106.86 Y118.246 E.01726
G1 X61.755 Y73.141 E2.31835
G1 X61.509 Y73.546 E.01722
G1 X106.451 Y118.488 E2.30997
G3 X106.041 Y118.728 I-2.709 J-4.15 E.01729
G1 X61.276 Y73.963 E2.30089
G1 X61.047 Y74.385 E.01745
G1 X105.615 Y118.953 E2.29075
G1 X105.19 Y119.179 E.0175
G1 X60.819 Y74.808 E2.2806
G2 X60.598 Y75.237 I4.35 J2.513 E.01756
G1 X104.764 Y119.404 E2.2701
G3 X104.324 Y119.614 I-2.326 J-4.297 E.01774
G1 X60.387 Y75.677 E2.25832
G1 X60.176 Y76.117 E.01773
G1 X103.88 Y119.821 E2.24636
G1 X103.437 Y120.028 E.01779
G1 X59.968 Y76.56 E2.23424
G1 X59.776 Y77.018 E.01807
G1 X102.987 Y120.229 E2.22101
G1 X102.524 Y120.417 E.01815
G1 X59.584 Y77.476 E2.20712
G1 X59.391 Y77.935 E.01807
G1 X102.062 Y120.606 E2.19323
G3 X101.597 Y120.791 I-2.162 J-4.735 E.0182
M73 P51 R8
G1 X59.213 Y78.407 E2.17851
G1 X59.04 Y78.885 E.01847
G1 X66.263 Y86.108 E.37126
G3 X68.893 Y88.738 I-1.269 J3.899 E.1403
G1 X101.116 Y120.961 E1.65622
G1 X100.634 Y121.13 E.01854
G1 X69.068 Y89.564 E1.62247
G3 X69.088 Y90.234 I-4.981 J.481 E.02439
G1 X100.152 Y121.298 E1.59667
G1 X99.652 Y121.449 E.01898
G1 X69.011 Y90.808 E1.57492
G3 X68.875 Y91.322 I-2.74 J-.45 E.01937
G1 X99.152 Y121.6 E1.55621
G3 X98.646 Y121.744 I-1.751 J-5.163 E.01913
G1 X68.686 Y91.784 E1.53992
G3 X68.451 Y92.2 I-2.229 J-.987 E.01738
G1 X98.125 Y121.874 E1.52523
G1 X97.604 Y122.004 E.01951
G1 X68.178 Y92.577 E1.5125
G3 X67.868 Y92.918 I-1.924 J-1.437 E.01677
G1 X97.082 Y122.132 E1.50156
G1 X96.538 Y122.239 E.02014
M73 P52 R8
G1 X67.522 Y93.223 E1.49141
G3 X67.139 Y93.491 I-1.521 J-1.767 E.01701
G1 X95.994 Y122.346 E1.48313
G3 X95.445 Y122.447 I-1.286 J-5.423 E.02031
G1 X66.716 Y93.718 E1.47667
G3 X66.245 Y93.898 I-1.168 J-2.351 E.01835
G1 X94.877 Y122.53 E1.47166
G1 X94.309 Y122.612 E.02087
G1 X65.724 Y94.028 E1.46923
G3 X65.136 Y94.091 I-.779 J-4.476 E.02149
G1 X93.734 Y122.689 E1.46991
G1 X93.14 Y122.745 E.02171
G1 X64.197 Y93.802 E1.48761
; WIPE_START
G1 X65.611 Y95.216 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S6000
G1 X65.667 Y87.584 Z.6 F42000
G1 X65.677 Y86.173 Z.6
G1 Z.2
G1 E.8 F1800
G1 F5216.257
M204 S500
G1 X58.867 Y79.363 E.35003
G2 X58.706 Y79.852 I5.007 J1.92 E.01874
G1 X64.765 Y85.911 E.31144
G2 X64.192 Y85.989 I.116 J3.011 E.02105
G1 X58.553 Y80.35 E.28986
G1 X58.399 Y80.847 E.01892
G1 X63.678 Y86.126 E.27132
G2 X63.216 Y86.315 I2.067 J5.717 E.01814
M73 P53 R8
G1 X58.258 Y81.356 E.25487
G1 X58.125 Y81.874 E.01944
G1 X62.8 Y86.549 E.2403
G2 X62.423 Y86.823 I1.192 J2.043 E.01696
G1 X57.992 Y82.392 E.22773
G2 X57.872 Y82.922 I5.468 J1.518 E.01978
G1 X62.082 Y87.132 E.21637
G2 X61.777 Y87.478 I1.604 J1.719 E.01678
G1 X57.761 Y83.462 E.20642
G1 X57.65 Y84.002 E.02003
G1 X61.509 Y87.861 E.19833
G2 X61.282 Y88.284 I7.035 J4.037 E.01747
M73 P53 R7
G1 X57.557 Y84.559 E.19146
G1 X57.47 Y85.123 E.02074
G1 X61.102 Y88.755 E.18666
G2 X60.972 Y89.276 I2.649 J.935 E.01955
G1 X57.383 Y85.687 E.18447
G2 X57.316 Y86.271 I5.535 J.934 E.02135
G1 X60.908 Y89.863 E.18464
G2 X60.943 Y90.548 I3.507 J.167 E.02498
G1 X57.257 Y86.862 E.18948
G1 X57.197 Y87.453 E.02159
G1 X61.158 Y91.414 E.20357
G2 X63.588 Y93.844 I3.866 J-1.436 E.12884
G1 X92.545 Y122.801 E1.48836
G3 X91.934 Y122.841 I-.722 J-6.331 E.02225
G1 X57.16 Y88.066 E1.78737
G1 X57.127 Y88.685 E.0225
G1 X91.312 Y122.869 E1.75706
G3 X90.688 Y122.896 I-.583 J-6.212 E.02269
G1 X57.109 Y89.317 E1.72595
G1 X57.105 Y89.964 E.0235
G1 X90.035 Y122.894 E1.69257
G1 X89.381 Y122.891 E.02375
G1 X57.102 Y90.611 E1.65913
G1 X57.132 Y91.292 E.02476
G1 X88.714 Y122.874 E1.62331
G1 X88.028 Y122.838 E.02499
G1 X57.162 Y91.972 E1.58648
G2 X57.211 Y92.673 I7.025 J-.146 E.02553
G1 X87.329 Y122.79 E1.54802
G1 X86.606 Y122.718 E.02643
G1 X57.279 Y93.391 E1.50736
G2 X57.361 Y94.124 I7.333 J-.449 E.0268
G1 X85.882 Y122.645 E1.46596
G3 X85.115 Y122.529 I.727 J-7.397 E.02819
G1 X57.471 Y94.885 E1.42088
G2 X57.586 Y95.65 I7.989 J-.807 E.02815
G1 X84.347 Y122.411 E1.37546
G3 X83.54 Y122.255 I1.158 J-8.155 E.02987
G1 X57.743 Y96.458 E1.32592
G2 X57.919 Y97.284 I8.69 J-1.412 E.0307
G1 X82.721 Y122.087 E1.27483
G3 X81.854 Y121.87 I1.812 J-9.1 E.0325
G1 X58.13 Y98.146 E1.21941
G2 X58.368 Y99.035 I8.965 J-1.926 E.03346
M73 P54 R7
G1 X80.973 Y121.639 E1.16187
G1 X80.032 Y121.35 E.03577
G1 X58.645 Y99.963 E1.09927
G2 X58.98 Y100.949 I10.434 J-2.998 E.03786
G1 X79.053 Y121.021 E1.0317
G1 X78.03 Y120.649 E.03956
G1 X59.362 Y101.981 E.95949
G1 X59.813 Y103.082 E.04324
G1 X76.914 Y120.184 E.87899
G3 X75.709 Y119.629 I5.172 J-12.828 E.04823
G1 X60.368 Y104.288 E.78849
G2 X61.049 Y105.62 I14.199 J-6.419 E.05436
G1 X74.378 Y118.949 E.68512
G3 X72.845 Y118.066 I8.025 J-15.713 E.06434
G1 X61.922 Y107.144 E.56141
G1 X62.096 Y107.437 E.0124
G1 X63.175 Y109.047 E.07045
G1 X70.968 Y116.84 E.40055
G3 X67.189 Y113.712 I21.066 J-29.294 E.17845
G1 X64.137 Y110.659 E.15688
; CHANGE_LAYER
; Z_HEIGHT: 0.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F5216.257
G1 X65.551 Y112.074 E-.76
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 2/8
; update layer progress
M73 L2
M991 S0 P1 ;notify layer change
; open powerlost recovery
M1003 S1
; OBJECT_ID: 15
M204 S10000
G17
G3 Z.6 I.796 J.921 P1  F42000
G1 X94.98 Y86.651 Z.6
G1 Z.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F5895.652
M204 S6000
G1 X94.99 Y86.666 E.00057
G3 X89.704 Y84.005 I-4.99 J3.333 E1.01353
G1 X89.992 Y83.998 E.00927
G3 X94.643 Y86.196 I.007 J6.001 E.17094
M73 P55 R7
G1 X94.944 Y86.603 E.01627
M204 S250
G1 X94.664 Y86.883 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6364.704
M204 S5000
G3 X89.723 Y84.397 I-4.664 J3.116 E.8775
G1 X89.993 Y84.39 E.00802
G3 X94.631 Y86.834 I.007 J5.609 E.16248
; WIPE_START
M204 S6000
G1 X94.942 Y87.345 E-.22732
G1 X95.183 Y87.853 E-.21377
G1 X95.365 Y88.36 E-.20462
G1 X95.438 Y88.651 E-.11429
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X102.688 Y91.037 Z.8 F42000
G1 X119.602 Y96.602 Z.8
G1 Z.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F5895.652
M204 S6000
G1 X110.398 Y96.602 E.29597
G1 X110.398 Y83.398 E.4246
G1 X119.602 Y83.398 E.29597
G1 X119.602 Y96.542 E.42267
M204 S250
G1 X119.21 Y96.21 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6364.704
M204 S5000
G1 X110.79 Y96.21 E.2508
G1 X110.79 Y83.79 E.36995
G1 X119.21 Y83.79 E.2508
G1 X119.21 Y96.15 E.36816
; WIPE_START
M204 S6000
G1 X117.21 Y96.164 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X109.59 Y95.732 Z.8 F42000
G1 X63.163 Y93.098 Z.8
G1 Z.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F5895.652
M204 S6000
G1 X63.148 Y93.088 E.00059
G3 X64.827 Y86.402 I1.852 J-3.089 E.29572
G1 X64.997 Y86.398 E.00547
G3 X63.463 Y93.257 I.003 J3.602 E.41501
G1 X63.216 Y93.126 E.00899
M204 S250
G1 X63.36 Y92.759 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6364.704
M204 S5000
G1 X63.349 Y92.752 E.00036
G3 X64.846 Y86.794 I1.651 J-2.753 E.2441
G1 X64.997 Y86.79 E.00451
G3 X63.631 Y92.902 I.003 J3.21 E.34257
G1 X63.413 Y92.787 E.00736
; WIPE_START
M204 S6000
G1 X63.349 Y92.752 E-.02736
G1 X63.09 Y92.58 E-.11815
G1 X62.842 Y92.376 E-.12225
G1 X62.624 Y92.158 E-.11704
G1 X62.426 Y91.918 E-.1181
G1 X62.248 Y91.653 E-.12132
G1 X62.098 Y91.372 E-.12135
G1 X62.083 Y91.337 E-.01443
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X64.216 Y98.665 Z.8 F42000
G1 X69.325 Y116.226 Z.8
G1 Z.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F5895.652
M204 S6000
G3 X90.1 Y56.602 I20.678 J-26.226 E2.65999
G1 X90.876 Y56.614 E.02496
G3 X69.372 Y116.263 I-.873 J33.386 E4.0609
M204 S250
G1 X69.082 Y116.534 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6364.704
M204 S5000
G3 X90.103 Y56.21 I20.921 J-26.534 E2.49292
G1 X90.885 Y56.222 E.02331
G3 X69.129 Y116.571 I-.882 J33.778 E3.80586
; WIPE_START
M204 S6000
G1 X67.832 Y115.501 E-.63904
G1 X67.596 Y115.287 E-.12096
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




G1 X62.303 Y108.348 F42000
G1 Z.4
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.42073
G1 F6352.399
M204 S6000
G1 X108.226 Y62.424 E1.93826
G1 X107.907 Y62.209 E.01149
G1 X62.212 Y107.904 E1.92862
G1 X61.999 Y107.583 E.0115
G1 X107.58 Y62.002 E1.92381
G1 X107.247 Y61.801 E.01161
G1 X61.799 Y107.249 E1.91821
G1 X61.599 Y106.914 E.01163
G1 X106.914 Y61.599 E1.91257
G1 X106.581 Y61.398 E.01161
G1 X61.4 Y106.58 E1.90693
G3 X61.202 Y106.243 I3.344 J-2.195 E.01165
G1 X106.241 Y61.204 E1.90095
G1 X105.894 Y61.016 E.01177
G1 X61.016 Y105.894 E1.89413
G1 X60.831 Y105.546 E.01179
G1 X105.547 Y60.829 E1.88732
G1 X105.2 Y60.642 E.01177
M73 P56 R7
G1 X60.645 Y105.197 E1.88051
G1 X60.46 Y104.848 E.01179
G1 X104.847 Y60.461 E1.87342
G1 X104.486 Y60.287 E.01195
G1 X60.285 Y104.488 E1.86555
G1 X60.115 Y104.125 E.01199
G1 X104.125 Y60.114 E1.85751
G1 X103.764 Y59.941 E.01195
G1 X59.944 Y103.761 E1.84947
G1 X59.773 Y103.397 E.01199
G1 X103.395 Y59.775 E1.84112
G1 X103.02 Y59.616 E.01217
G1 X59.614 Y103.022 E1.83198
G1 X59.458 Y102.643 E.01222
G1 X102.644 Y59.458 E1.82269
G1 X102.268 Y59.299 E.01217
G1 X59.303 Y102.265 E1.81341
G1 X59.147 Y101.886 E.01222
G1 X101.883 Y59.15 E1.80373
G1 X101.492 Y59.007 E.01243
G1 X59.006 Y101.493 E1.79318
G1 X58.866 Y101.099 E.01249
G1 X66.23 Y93.735 E.3108
G3 X65.533 Y93.898 I-1.374 J-4.316 E.02138
G1 X58.726 Y100.704 E.28729
G1 X58.586 Y100.31 E.01249
G1 X64.965 Y93.931 E.26922
G3 X64.464 Y93.897 I-.079 J-2.556 E.015
G1 X58.46 Y99.902 E.25344
G1 X58.337 Y99.491 E.01282
G1 X64.018 Y93.81 E.23977
G3 X63.613 Y93.68 I.454 J-2.118 E.01271
G1 X58.214 Y99.079 E.22786
G3 X58.092 Y98.667 I4.242 J-1.475 E.01284
G1 X63.241 Y93.517 E.21733
G3 X62.9 Y93.325 I.807 J-1.831 E.01172
G1 X57.986 Y98.238 E.20738
G1 X57.881 Y97.81 E.01317
M73 P57 R7
G1 X62.586 Y93.104 E.1986
G3 X62.298 Y92.858 I1.109 J-1.588 E.01133
G1 X57.775 Y97.381 E.19091
G3 X57.677 Y96.944 I4.502 J-1.232 E.01337
G1 X62.036 Y92.585 E.18397
G3 X61.8 Y92.287 I1.396 J-1.346 E.01137
G1 X57.59 Y96.498 E.17772
G1 X57.502 Y96.051 E.01358
G1 X61.591 Y91.962 E.1726
G3 X61.411 Y91.608 I1.707 J-1.093 E.01187
G1 X57.414 Y95.605 E.16869
G3 X57.346 Y95.138 I4.75 J-.93 E.01407
G1 X61.263 Y91.222 E.1653
G3 X61.151 Y90.799 I2.087 J-.78 E.01306
G1 X57.278 Y94.672 E.16343
G1 X57.211 Y94.205 E.01407
G1 X61.083 Y90.333 E.16342
G3 X61.069 Y89.813 I6.165 J-.428 E.01553
G1 X57.15 Y93.731 E.16538
G1 X57.105 Y93.242 E.01466
G1 X61.152 Y89.195 E.1708
G3 X61.404 Y88.409 I4.013 J.852 E.02468
G1 X57.06 Y92.753 E.18334
G1 X57.015 Y92.264 E.01466
G1 X92.262 Y57.017 E1.48765
G3 X92.756 Y57.057 I-.153 J4.941 E.0148
G1 X63.409 Y86.404 E1.23861
G3 X64.195 Y86.152 I1.636 J3.751 E.02468
G1 X93.241 Y57.106 E1.22591
G1 X93.727 Y57.155 E.01456
G1 X64.813 Y86.069 E1.22034
G3 X65.333 Y86.083 I.188 J2.66 E.01556
G1 X94.21 Y57.205 E1.2188
G1 X94.674 Y57.276 E.014
G1 X65.799 Y86.151 E1.2187
G3 X66.222 Y86.263 I-.354 J2.189 E.01306
G1 X95.138 Y57.346 E1.22045
G1 X95.602 Y57.417 E.014
G1 X66.608 Y86.411 E1.22373
G3 X66.962 Y86.591 I-.738 J1.884 E.01187
G1 X96.052 Y57.501 E1.22779
G1 X96.496 Y57.591 E.01352
G1 X67.287 Y86.8 E1.23279
G3 X67.585 Y87.036 I-1.053 J1.634 E.01137
G1 X96.94 Y57.682 E1.23895
G1 X97.384 Y57.772 E.01352
G1 X67.858 Y87.298 E1.2462
G3 X68.104 Y87.586 I-1.336 J1.397 E.01133
G1 X97.812 Y57.879 E1.25383
G1 X98.237 Y57.988 E.0131
G1 X68.325 Y87.9 E1.26247
G3 X68.517 Y88.241 I-1.638 J1.148 E.01173
G1 X98.662 Y58.097 E1.2723
G3 X99.083 Y58.21 I-.936 J4.304 E.01301
G1 X68.681 Y88.613 E1.28317
G3 X68.81 Y89.018 I-1.991 J.859 E.01271
G1 X99.491 Y58.337 E1.29493
G1 X99.899 Y58.463 E.01274
G1 X68.897 Y89.464 E1.30845
G3 X68.931 Y89.965 I-2.518 J.423 E.01499
G1 X100.307 Y58.589 E1.32423
G3 X100.709 Y58.721 I-1.113 J4.086 E.01265
G1 X68.898 Y90.533 E1.34265
G3 X68.735 Y91.23 I-4.523 J-.689 E.02139
G1 X101.233 Y58.732 E1.37162
M204 S10000
G1 X64.266 Y68.983 F42000
G1 F6352.399
M204 S6000
G1 X66.383 Y66.866 E.08935
G3 X69.758 Y63.856 I26.396 J26.193 E.13504
G1 X70.398 Y63.386 E.02369
G1 X63.374 Y70.41 E.29647
G1 X63.081 Y70.8 E.01453
G1 X62.176 Y72.142 E.04833
G1 X72.128 Y62.19 E.42005
M73 P58 R7
G3 X73.501 Y61.352 I9.697 J14.338 E.048
G1 X61.345 Y73.507 E.51304
G1 X60.706 Y74.681 E.03989
G1 X74.671 Y60.715 E.58944
G3 X75.745 Y60.175 I5.911 J10.424 E.03589
G1 X60.177 Y75.744 E.65707
G2 X59.72 Y76.736 I10.094 J5.258 E.03261
G1 X76.745 Y59.71 E.71857
G1 X77.653 Y59.336 E.02931
G1 X59.33 Y77.66 E.77336
G2 X59.002 Y78.522 I8.68 J3.793 E.02753
G1 X78.525 Y58.999 E.82397
G1 X79.352 Y58.706 E.02619
G1 X58.694 Y79.364 E.87188
G2 X58.45 Y80.142 I7.639 J2.822 E.02435
G1 X80.148 Y58.445 E.91577
G1 X80.91 Y58.217 E.02373
G1 X58.21 Y80.916 E.95804
G2 X58.019 Y81.642 I7.234 J2.3 E.02243
G1 X81.646 Y58.015 E.99723
G1 X82.356 Y57.84 E.02181
G1 X57.834 Y82.361 E1.03495
G2 X57.685 Y83.045 I6.744 J1.835 E.02091
G1 X83.051 Y57.678 E1.07063
G1 X83.716 Y57.548 E.02023
G1 X57.548 Y83.716 E1.10446
G2 X57.42 Y84.379 I6.539 J1.613 E.02016
G1 X84.382 Y57.417 E1.13796
G3 X85.008 Y57.325 I1.225 J6.175 E.01889
G1 X57.324 Y85.009 E1.16842
G1 X57.228 Y85.639 E.01901
G1 X85.633 Y57.234 E1.19883
G3 X86.25 Y57.152 I1.171 J6.385 E.01859
G1 X57.157 Y86.244 E1.22789
G1 X57.096 Y86.84 E.01787
G1 X86.841 Y57.095 E1.25544
G1 X87.432 Y57.038 E.01773
G1 X57.036 Y87.434 E1.28291
G1 X57.005 Y87.999 E.01689
G1 X87.999 Y57.005 E1.30816
G1 X88.561 Y56.978 E.01677
G1 X56.974 Y88.564 E1.33315
G2 X56.95 Y89.123 I5.718 J.526 E.01669
G1 X89.122 Y56.951 E1.35785
G3 X89.663 Y56.944 I.337 J5.379 E.01615
G1 X56.947 Y89.66 E1.38081
G1 X56.944 Y90.197 E.01604
G1 X90.196 Y56.945 E1.40345
G1 X90.729 Y56.947 E.01591
G1 X56.946 Y90.73 E1.42586
G1 X56.968 Y91.242 E.01531
G1 X91.244 Y56.966 E1.44667
G1 X91.753 Y56.991 E.0152
G1 X56.827 Y91.917 E1.47409
M204 S10000
G1 X111.033 Y115.72 F42000
G1 F6352.399
M204 S6000
G1 X113.792 Y112.961 E.11645
G2 X116.609 Y109.61 I-25.089 J-23.949 E.13074
G1 X109.612 Y116.606 E.2953
G3 X107.879 Y117.805 I-12.809 J-16.668 E.0629
G1 X117.821 Y107.863 E.41959
M73 P59 R7
G1 X118.642 Y106.507 E.04732
G1 X106.504 Y118.646 E.51231
G3 X105.333 Y119.282 I-7.212 J-11.868 E.0398
G1 X119.288 Y105.327 E.58899
G2 X119.824 Y104.257 I-11.4 J-6.38 E.03574
G1 X104.261 Y119.82 E.65687
G1 X103.26 Y120.287 E.03297
G1 X120.279 Y103.268 E.71831
G1 X120.669 Y102.344 E.02994
G1 X102.348 Y120.664 E.77324
G3 X101.478 Y121 I-3.926 J-8.884 E.02783
G1 X120.995 Y101.483 E.82372
M73 P59 R6
G1 X121.301 Y100.643 E.02668
G1 X100.651 Y121.293 E.87154
G3 X99.855 Y121.554 I-3.005 J-7.797 E.02502
G1 X121.553 Y99.857 E.91579
G2 X121.791 Y99.084 I-7.965 J-2.881 E.02414
G1 X99.093 Y121.782 E.958
G3 X98.357 Y121.984 I-2.473 J-7.558 E.02281
G1 X121.978 Y98.363 E.99696
G1 X122.164 Y97.642 E.02222
G1 X97.647 Y122.16 E1.03477
G3 X96.951 Y122.321 I-2.032 J-7.171 E.02133
G1 X122.315 Y96.958 E1.0705
G1 X122.451 Y96.287 E.02043
G1 X96.286 Y122.452 E1.10433
G1 X95.621 Y122.583 E.02023
G1 X122.58 Y95.624 E1.13784
G1 X122.676 Y94.994 E.01901
G1 X94.995 Y122.675 E1.1683
G1 X94.37 Y122.765 E.01884
G1 X122.771 Y94.364 E1.19871
G2 X122.843 Y93.758 I-6.267 J-1.048 E.01822
G1 X93.753 Y122.848 E1.22776
G1 X93.165 Y122.902 E.01763
G1 X119.131 Y96.935 E1.09594
G1 X118.597 Y96.935 E.01595
G1 X92.577 Y122.956 E1.09822
G3 X91.997 Y123.001 I-.743 J-5.821 E.01735
G1 X118.063 Y96.935 E1.10012
G1 X117.528 Y96.935 E.01595
G1 X91.439 Y123.024 E1.10111
G1 X90.882 Y123.048 E.01666
G1 X116.994 Y96.935 E1.1021
G1 X116.46 Y96.935 E.01595
G1 X90.338 Y123.057 E1.10249
G1 X89.807 Y123.054 E.01585
G1 X115.925 Y96.935 E1.10236
G1 X115.391 Y96.935 E.01595
G1 X89.276 Y123.051 E1.10224
G3 X88.756 Y123.036 I-.111 J-5.337 E.01552
G1 X114.857 Y96.935 E1.10162
G1 X114.323 Y96.935 E.01595
G1 X88.249 Y123.009 E1.10046
G1 X87.743 Y122.981 E.01514
G1 X113.788 Y96.935 E1.09929
G1 X113.254 Y96.935 E.01595
G1 X87.243 Y122.946 E1.09781
G1 X86.759 Y122.896 E.01453
M73 P60 R6
G1 X112.72 Y96.935 E1.0957
G1 X112.185 Y96.935 E.01595
G1 X86.274 Y122.846 E1.0936
G3 X85.791 Y122.795 I.293 J-5.052 E.0145
G1 X111.651 Y96.935 E1.09143
G1 X111.117 Y96.935 E.01595
G1 X85.328 Y122.724 E1.08846
G1 X84.864 Y122.654 E.014
G1 X110.582 Y96.935 E1.08549
G1 X110.065 Y96.935 E.01545
G1 X110.065 Y96.919 E.0005
G1 X84.4 Y122.584 E1.08322
G3 X83.95 Y122.499 I.614 J-4.523 E.01367
G1 X110.065 Y96.384 E1.10222
G1 X110.065 Y95.85 E.01595
G1 X83.506 Y122.409 E1.12095
G1 X83.062 Y122.319 E.01352
G1 X110.065 Y95.316 E1.13969
G1 X110.065 Y94.781 E.01595
G1 X82.618 Y122.228 E1.15843
G3 X82.19 Y122.122 I.846 J-4.305 E.01316
G1 X110.065 Y94.247 E1.17648
G1 X110.065 Y93.713 E.01595
G1 X81.765 Y122.013 E1.19443
G1 X81.34 Y121.904 E.0131
G1 X110.065 Y93.179 E1.21238
G1 X110.065 Y92.644 E.01595
G1 X80.919 Y121.79 E1.23015
G1 X80.51 Y121.665 E.01276
G1 X110.065 Y92.11 E1.24739
G1 X110.065 Y91.576 E.01595
G1 X80.102 Y121.539 E1.26462
G1 X79.693 Y121.413 E.01276
G1 X110.065 Y91.041 E1.28186
G1 X110.065 Y90.507 E.01595
G1 X79.294 Y121.278 E1.29872
G1 X78.902 Y121.136 E.01244
G1 X110.065 Y89.973 E1.31526
G1 X110.065 Y89.438 E.01595
G1 X78.51 Y120.993 E1.33181
G1 X78.118 Y120.851 E.01244
G1 X110.065 Y88.904 E1.34835
G1 X110.065 Y88.37 E.01595
G1 X77.734 Y120.7 E1.36455
G1 X77.358 Y120.542 E.01218
G1 X110.065 Y87.836 E1.38042
G1 X110.065 Y87.301 E.01595
G1 X76.982 Y120.384 E1.39629
G1 X76.606 Y120.225 E.01218
G1 X110.065 Y86.767 E1.41216
G1 X110.065 Y86.233 E.01595
G1 X76.237 Y120.06 E1.42772
G1 X75.876 Y119.887 E.01196
G1 X110.065 Y85.698 E1.44299
G1 X110.065 Y85.164 E.01595
M73 P61 R6
G1 X75.514 Y119.715 E1.45826
G1 X75.152 Y119.542 E.01196
G1 X110.065 Y84.63 E1.47353
G1 X110.065 Y84.095 E.01595
G1 X74.803 Y119.358 E1.48828
G1 X74.454 Y119.171 E.01178
G1 X110.065 Y83.561 E1.50297
G1 X110.065 Y83.065 E.01482
G1 X110.561 Y83.065 E.01482
G1 X119.17 Y74.456 E.36335
G1 X118.985 Y74.107 E.01179
G1 X74.106 Y118.985 E1.89415
G1 X73.758 Y118.799 E.01178
G1 X118.799 Y73.758 E1.90101
G2 X118.601 Y73.422 I-3.598 J1.888 E.01165
G1 X73.423 Y118.6 E1.90682
G1 X73.089 Y118.4 E.01162
G1 X118.402 Y73.087 E1.9125
G1 X118.203 Y72.752 E.01163
G1 X72.755 Y118.199 E1.91817
G1 X72.421 Y117.999 E.01162
G1 X118.001 Y72.419 E1.92375
G1 X117.789 Y72.097 E.01151
G1 X72.094 Y117.792 E1.92862
G1 X71.774 Y117.577 E.01149
G1 X117.577 Y71.775 E1.93315
G1 X117.365 Y71.453 E.01151
G1 X71.454 Y117.363 E1.93769
G1 X71.135 Y117.148 E.01149
G1 X92.446 Y95.837 E.89948
G3 X91.629 Y96.12 I-1.869 J-4.072 E.02586
G1 X70.819 Y116.929 E.87828
G1 X70.513 Y116.701 E.01139
G1 X90.951 Y96.263 E.86258
G1 X90.356 Y96.324 E.01784
G1 X70.208 Y116.472 E.85039
G1 X69.902 Y116.244 E.01139
G1 X89.817 Y96.329 E.84055
G3 X89.319 Y96.292 I-.062 J-2.543 E.01491
G1 X69.596 Y116.015 E.83246
G3 X69.301 Y115.776 I2.229 J-3.055 E.01134
G1 X88.853 Y96.224 E.82523
G3 X88.411 Y96.132 I.245 J-2.28 E.0135
G1 X69.008 Y115.534 E.81891
G1 X68.716 Y115.292 E.01133
M73 P62 R6
G1 X88.002 Y96.007 E.81397
G3 X87.613 Y95.861 I.555 J-2.075 E.01241
G1 X68.424 Y115.05 E.80989
G3 X68.139 Y114.8 I2.46 J-3.089 E.0113
G1 X87.24 Y95.7 E.80616
G1 X86.891 Y95.514 E.01179
G1 X67.86 Y114.546 E.80325
G1 X67.58 Y114.291 E.01129
G1 X86.559 Y95.312 E.80102
G1 X86.239 Y95.098 E.0115
G1 X67.301 Y114.036 E.79929
G3 X67.027 Y113.775 I2.455 J-2.858 E.01128
G1 X85.945 Y94.858 E.79844
G3 X85.659 Y94.609 I1.123 J-1.576 E.01132
G1 X66.761 Y113.507 E.79761
G1 X66.495 Y113.239 E.01128
G1 X85.392 Y94.342 E.79756
G3 X85.143 Y94.057 I1.331 J-1.413 E.01132
G1 X66.229 Y112.97 E.79828
G1 X65.963 Y112.702 E.01128
G1 X84.903 Y93.762 E.79938
G1 X84.689 Y93.442 E.01149
G1 X65.708 Y112.423 E.8011
G1 X65.456 Y112.141 E.01129
G1 X84.487 Y93.11 E.80323
G1 X84.301 Y92.762 E.01178
G1 X65.203 Y111.859 E.80603
G1 X64.951 Y111.578 E.01129
G1 X84.14 Y92.388 E.80991
G3 X83.993 Y92 I1.882 J-.933 E.01239
G1 X64.706 Y111.288 E.81404
G1 X64.466 Y110.993 E.01134
G1 X83.87 Y91.59 E.81893
G3 X83.776 Y91.149 I2.228 J-.703 E.01347
G1 X64.227 Y110.698 E.8251
G1 X63.987 Y110.404 E.01133
G1 X83.709 Y90.682 E.83236
G3 X83.672 Y90.185 I2.51 J-.436 E.01491
G1 X63.753 Y110.103 E.84068
G1 X63.527 Y109.795 E.0114
G1 X83.676 Y89.646 E.85043
G1 X83.737 Y89.051 E.01783
G1 X63.3 Y109.488 E.86254
G1 X63.074 Y109.18 E.0114
G1 X83.879 Y88.374 E.87813
G3 X84.162 Y87.558 I4.383 J1.058 E.02583
G1 X62.851 Y108.868 E.89944
G1 X62.638 Y108.547 E.0115
G1 X108.545 Y62.64 E1.93758
G1 X108.864 Y62.855 E.01149
G1 X87.557 Y84.162 E.89929
G3 X88.374 Y83.879 I1.866 J4.071 E.02584
G1 X109.184 Y63.07 E.87828
G3 X109.49 Y63.298 I-2.119 J3.16 E.0114
M73 P63 R6
G1 X89.052 Y83.736 E.8626
G1 X89.646 Y83.676 E.01783
G1 X109.795 Y63.527 E.85039
G1 X110.1 Y63.756 E.01139
G1 X90.185 Y83.671 E.84054
G3 X90.682 Y83.708 I.061 J2.541 E.01491
G1 X110.405 Y63.985 E.83243
G3 X110.701 Y64.225 I-2.34 J3.187 E.01134
G1 X91.149 Y83.776 E.82521
G3 X91.591 Y83.869 I-.245 J2.275 E.01349
G1 X110.993 Y64.467 E.8189
G1 X111.285 Y64.709 E.01133
G1 X92 Y83.994 E.81395
G3 X92.389 Y84.139 I-.556 J2.077 E.01241
G1 X111.577 Y64.951 E.80988
G3 X111.862 Y65.201 I-2.456 J3.085 E.0113
G1 X92.762 Y84.301 E.80615
G1 X93.11 Y84.487 E.01179
G1 X112.141 Y65.455 E.80324
G1 X112.421 Y65.71 E.01129
G1 X93.442 Y84.689 E.80101
G1 X93.763 Y84.903 E.0115
G1 X112.7 Y65.965 E.79928
G3 X112.974 Y66.225 I-2.573 J2.986 E.01128
G1 X94.057 Y85.143 E.79843
G3 X94.342 Y85.392 I-1.124 J1.572 E.01132
G1 X113.241 Y66.493 E.79766
G1 X113.507 Y66.761 E.01128
G1 X94.609 Y85.659 E.79762
G3 X94.858 Y85.945 I-1.315 J1.398 E.01132
G1 X113.774 Y67.029 E.79837
G3 X114.038 Y67.299 I-2.561 J2.761 E.01128
G1 X95.098 Y86.239 E.79937
G1 X95.312 Y86.559 E.0115
G1 X114.291 Y67.58 E.80102
G1 X114.544 Y67.861 E.01129
G1 X95.514 Y86.891 E.80318
G1 X95.701 Y87.239 E.01178
G1 X114.797 Y68.143 E.80598
G1 X115.05 Y68.424 E.01129
G1 X95.861 Y87.613 E.80991
G3 X96.007 Y88.002 I-1.898 J.935 E.0124
G1 X115.295 Y68.714 E.81407
G1 X115.534 Y69.008 E.01133
G1 X96.132 Y88.411 E.81891
G3 X96.224 Y88.853 I-2.193 J.688 E.0135
G1 X115.774 Y69.303 E.82514
G1 X116.014 Y69.597 E.01133
G1 X96.292 Y89.319 E.83238
G3 X96.328 Y89.818 I-2.513 J.43 E.01495
G1 X116.247 Y69.898 E.84073
G1 X116.473 Y70.207 E.01141
G1 X96.323 Y90.356 E.85045
G1 X96.263 Y90.951 E.01783
G1 X116.699 Y70.515 E.86252
G1 X116.925 Y70.823 E.01141
G1 X96.12 Y91.629 E.87812
G3 X95.837 Y92.446 I-4.385 J-1.06 E.02585
G1 X117.273 Y71.01 E.90473
M204 S10000
G1 X110.926 Y83.234 F42000
G1 F6352.399
M204 S6000
G1 X119.356 Y74.805 E.35579
G1 X119.541 Y75.153 E.01179
G1 X111.63 Y83.065 E.33391
G1 X112.164 Y83.065 E.01595
G1 X119.715 Y75.514 E.3187
M73 P64 R6
G1 X119.885 Y75.878 E.012
G1 X112.698 Y83.065 E.30332
G1 X113.233 Y83.065 E.01595
G1 X120.055 Y76.242 E.28794
G1 X120.225 Y76.607 E.012
G1 X113.767 Y83.065 E.27256
G1 X114.301 Y83.065 E.01595
G1 X120.388 Y76.978 E.25692
G1 X120.544 Y77.357 E.01223
G1 X114.836 Y83.065 E.24091
G1 X115.37 Y83.065 E.01595
G1 X120.699 Y77.736 E.22491
G1 X120.854 Y78.115 E.01223
G1 X115.904 Y83.065 E.20891
G1 X116.438 Y83.065 E.01595
G1 X120.995 Y78.508 E.19231
G1 X121.135 Y78.903 E.01249
G1 X116.973 Y83.065 E.17566
G1 X117.507 Y83.065 E.01595
G1 X121.274 Y79.297 E.15901
G1 X121.414 Y79.692 E.01249
G1 X118.041 Y83.065 E.14235
G1 X118.576 Y83.065 E.01595
G1 X121.541 Y80.099 E.12515
G1 X121.664 Y80.511 E.01282
G1 X119.11 Y83.065 E.10778
G1 X119.644 Y83.065 E.01595
G1 X121.787 Y80.922 E.09042
G3 X121.908 Y81.335 I-4.256 J1.479 E.01284
G1 X119.935 Y83.308 E.08327
G1 X119.935 Y83.842 E.01595
G1 X122.014 Y81.764 E.08773
G1 X122.12 Y82.192 E.01317
G1 X119.935 Y84.377 E.0922
G1 X119.935 Y84.911 E.01595
G1 X122.226 Y82.621 E.09667
G3 X122.323 Y83.058 I-4.504 J1.232 E.01337
G1 X119.935 Y85.445 E.10077
G1 X119.935 Y85.979 E.01595
G1 X122.411 Y83.504 E.10448
G1 X122.499 Y83.951 E.01358
G1 X119.935 Y86.514 E.10818
G1 X119.935 Y87.048 E.01595
G1 X122.586 Y84.397 E.11189
G1 X122.654 Y84.864 E.01407
G1 X119.935 Y87.582 E.11475
G1 X119.935 Y88.117 E.01595
G1 X122.722 Y85.33 E.11761
G1 X122.789 Y85.797 E.01407
G1 X119.935 Y88.651 E.12046
G1 X119.935 Y89.185 E.01595
G1 X122.85 Y86.271 E.12301
G1 X122.895 Y86.76 E.01467
G1 X119.935 Y89.72 E.12491
G1 X119.935 Y90.254 E.01595
G1 X122.94 Y87.249 E.1268
G1 X122.985 Y87.739 E.01467
G1 X119.935 Y90.788 E.1287
G1 X119.935 Y91.323 E.01595
G1 X123.011 Y88.247 E.12981
G1 X123.033 Y88.76 E.01532
G1 X119.935 Y91.857 E.13072
G1 X119.935 Y92.391 E.01595
G1 X123.054 Y89.272 E.13163
G3 X123.056 Y89.805 I-5.552 J.287 E.01589
G1 X119.935 Y92.925 E.13172
G1 X119.935 Y93.46 E.01595
G1 X123.053 Y90.342 E.13159
G1 X123.05 Y90.879 E.01604
G1 X119.935 Y93.994 E.13145
G1 X119.935 Y94.528 E.01595
G1 X123.026 Y91.438 E.13043
G1 X122.995 Y92.003 E.01689
G1 X119.935 Y95.063 E.12913
G1 X119.935 Y95.597 E.01595
G1 X122.964 Y92.568 E.12783
G3 X122.904 Y93.162 I-6.199 J-.325 E.01783
G1 X119.766 Y96.301 E.13246
; CHANGE_LAYER
; Z_HEIGHT: 0.6
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F6352.399
G1 X121.18 Y94.887 E-.76
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 3/8
; update layer progress
M73 L3
M991 S0 P2 ;notify layer change
; OBJECT_ID: 15
M204 S10000
G17
G3 Z.8 I.365 J-1.161 P1  F42000
G1 X94.985 Y86.659 Z.8
G1 Z.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F5895.652
M204 S6000
G1 X95.28 Y87.148 E.01837
G3 X89.686 Y84.006 I-5.281 J2.851 E.99486
G1 X89.987 Y83.998 E.00966
G3 X94.952 Y86.609 I.013 J6.001 E.1877
M204 S250
G1 X94.65 Y86.863 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6364.704
M204 S5000
G3 X89.707 Y84.398 I-4.651 J3.136 E.87773
G1 X89.988 Y84.39 E.00838
G3 X94.617 Y86.814 I.012 J5.609 E.16189
; WIPE_START
M204 S6000
G1 X94.936 Y87.334 E-.232
G1 X95.174 Y87.831 E-.2092
G1 X95.365 Y88.36 E-.21377
G1 X95.433 Y88.627 E-.10503
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X102.681 Y91.019 Z1 F42000
G1 X119.602 Y96.602 Z1
G1 Z.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F5895.652
M204 S6000
G1 X110.398 Y96.602 E.29597
G1 X110.398 Y83.398 E.4246
G1 X119.602 Y83.398 E.29597
G1 X119.602 Y96.542 E.42267
M204 S250
G1 X119.21 Y96.21 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6364.704
M204 S5000
G1 X110.79 Y96.21 E.2508
G1 X110.79 Y83.79 E.36995
G1 X119.21 Y83.79 E.2508
G1 X119.21 Y96.15 E.36816
; WIPE_START
M204 S6000
G1 X117.21 Y96.164 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X109.59 Y95.73 Z1 F42000
G1 X63.143 Y93.086 Z1
G1 Z.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F5895.652
M204 S6000
G1 X62.858 Y92.895 E.01104
G3 X64.812 Y86.403 I2.142 J-2.895 E.28402
G1 X64.995 Y86.398 E.00588
G3 X63.195 Y93.116 I.005 J3.602 E.42483
M204 S250
G1 X63.328 Y92.739 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6364.704
M204 S5000
G1 X63.091 Y92.58 E.00851
G3 X64.832 Y86.794 I1.909 J-2.58 E.23444
G1 X64.995 Y86.79 E.00486
G3 X63.379 Y92.77 I.005 J3.21 E.35108
; WIPE_START
M204 S6000
G1 X63.091 Y92.58 E-.13133
G1 X62.842 Y92.376 E-.12227
G1 X62.618 Y92.151 E-.12059
G1 X62.42 Y91.909 E-.11883
G1 X62.249 Y91.653 E-.117
G1 X62.099 Y91.373 E-.12068
G1 X62.069 Y91.302 E-.02931
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X64.216 Y98.626 Z1 F42000
G1 X69.387 Y116.265 Z1
G1 Z.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F5895.652
M204 S6000
G1 X68.759 Y115.767 E.02578
G3 X90.073 Y56.602 I21.245 J-25.768 E2.63557
G1 X90.876 Y56.614 E.02582
G3 X70.02 Y116.756 I-.872 J33.385 E4.03465
G1 X69.434 Y116.302 E.02384
M204 S250
G1 X69.145 Y116.574 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6364.704
M204 S5000
G1 X68.509 Y116.07 E.02415
G3 X90.074 Y56.21 I21.494 J-26.071 E2.47004
G1 X90.885 Y56.222 E.02416
G3 X69.785 Y117.071 I-.882 J33.777 E3.7812
G1 X69.192 Y116.61 E.02237
; WIPE_START
M204 S6000
G1 X68.509 Y116.07 E-.33092
G1 X67.654 Y115.333 E-.42908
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




G1 X68.981 Y115.729 F42000
G1 Z.6
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.42072
G1 F6352.567
M204 S6000
G1 X66.864 Y113.612 E.08935
G3 X63.856 Y110.242 I25.786 J-26.046 E.13491
G1 X63.381 Y109.595 E.02393
G1 X70.425 Y116.639 E.29729
M73 P65 R6
G1 X70.8 Y116.919 E.01394
G1 X72.15 Y117.829 E.04861
G1 X62.182 Y107.862 E.42068
G3 X61.356 Y106.502 I13.785 J-9.301 E.04751
G1 X73.513 Y118.659 E.51309
M73 P65 R5
G1 X74.68 Y119.291 E.03959
G1 X60.714 Y105.325 E.58942
G3 X60.171 Y104.247 I10.464 J-5.952 E.03604
G1 X75.752 Y119.828 E.65761
G2 X76.74 Y120.282 I5.439 J-10.543 E.03245
G1 X59.709 Y103.251 E.7188
G3 X59.336 Y102.344 I9.23 J-4.32 E.02926
G1 X77.664 Y120.672 E.77352
G2 X78.524 Y120.998 I3.674 J-8.403 E.02745
G1 X58.993 Y101.466 E.82431
G1 X58.701 Y100.641 E.02613
G1 X79.364 Y121.303 E.87206
G2 X80.148 Y121.553 I2.879 J-7.686 E.02456
G1 X58.446 Y99.851 E.91593
G1 X58.217 Y99.088 E.02378
G1 X80.92 Y121.791 E.95818
G2 X81.646 Y121.982 I2.351 J-7.444 E.0224
G1 X58.014 Y98.351 E.99736
G1 X57.839 Y97.641 E.02181
G1 X82.364 Y122.166 E1.03508
G2 X83.048 Y122.316 I1.832 J-6.735 E.0209
G1 X57.678 Y96.946 E1.07075
G1 X57.547 Y96.281 E.02023
G1 X83.719 Y122.452 E1.10458
G2 X84.381 Y122.581 I1.612 J-6.543 E.02015
G1 X57.416 Y95.616 E1.13807
G3 X57.325 Y94.99 I6.183 J-1.225 E.01889
G1 X85.011 Y122.676 E1.16852
G1 X85.641 Y122.772 E.01901
G1 X57.234 Y94.365 E1.19893
G3 X57.152 Y93.749 I5.848 J-1.092 E.01856
G1 X86.247 Y122.843 E1.22795
G1 X86.842 Y122.905 E.01787
G1 X57.098 Y93.16 E1.25537
G1 X57.044 Y92.572 E.01763
G1 X87.436 Y122.964 E1.28272
G1 X88.001 Y122.994 E.01687
G1 X56.999 Y91.993 E1.30843
G1 X56.975 Y91.435 E.01667
G1 X88.565 Y123.025 E1.33326
G2 X89.126 Y123.051 I.555 J-5.723 E.01677
G1 X56.952 Y90.877 E1.35794
G3 X56.944 Y90.334 I5.652 J-.354 E.01619
G1 X89.663 Y123.054 E1.38092
G1 X90.2 Y123.056 E.01602
G1 X56.946 Y89.803 E1.40345
G1 X56.949 Y89.272 E.01586
G1 X90.732 Y123.055 E1.42581
G1 X91.245 Y123.033 E.01531
G1 X56.964 Y88.752 E1.44683
G1 X56.992 Y88.245 E.01514
G1 X91.92 Y123.174 E1.47417
M204 S10000
G1 X119.109 Y106.017 F42000
G1 F6352.567
M204 S6000
G1 X74.105 Y61.013 E1.89938
G2 X73.759 Y61.201 I1.787 J3.695 E.01176
G1 X118.797 Y106.239 E1.90081
G3 X118.603 Y106.579 I-3.488 J-1.767 E.01169
M73 P66 R5
G1 X73.424 Y61.4 E1.90678
G1 X73.088 Y61.599 E.01164
G1 X118.402 Y106.912 E1.91246
G1 X118.201 Y107.245 E.01161
G1 X72.753 Y61.797 E1.91813
G2 X72.42 Y61.999 I1.837 J3.417 E.01162
G1 X117.999 Y107.578 E1.9237
G3 X117.792 Y107.905 I-3.364 J-1.903 E.01156
G1 X72.098 Y62.211 E1.92852
G1 X71.777 Y62.424 E.01151
G1 X117.577 Y108.224 E1.933
G1 X117.362 Y108.544 E.01149
G1 X71.455 Y62.637 E1.93749
G1 X71.134 Y62.85 E.01151
G1 X92.449 Y84.165 E.89962
G2 X91.633 Y83.883 I-1.808 J3.913 E.02581
G1 X70.822 Y63.072 E.87834
G1 X70.514 Y63.299 E.0114
G1 X90.954 Y83.738 E.86265
G1 X90.357 Y83.677 E.01788
G1 X70.206 Y63.525 E.85048
G1 X69.899 Y63.752 E.0114
G1 X89.819 Y83.672 E.84074
G2 X89.32 Y83.708 I-.069 J2.548 E.01495
G1 X69.598 Y63.986 E.83237
G1 X69.303 Y64.225 E.01133
G1 X88.854 Y83.776 E.82513
G2 X88.412 Y83.868 I.24 J2.263 E.0135
G1 X69.009 Y64.465 E.8189
G1 X68.714 Y64.705 E.01133
G1 X88.003 Y83.993 E.81408
G2 X87.614 Y84.139 I.542 J2.045 E.01241
G1 X68.424 Y64.949 E.80989
G1 X68.143 Y65.202 E.01129
G1 X87.24 Y84.299 E.80599
G1 X86.893 Y84.486 E.01177
G1 X67.861 Y65.455 E.80322
G1 X67.58 Y65.708 E.01129
G1 X86.56 Y84.687 E.80103
G1 X86.241 Y84.903 E.01148
G1 X67.299 Y65.961 E.79947
M73 P67 R5
G2 X67.03 Y66.226 I2.642 J2.946 E.01128
G1 X85.945 Y85.141 E.79832
G2 X85.659 Y85.39 I1.146 J1.608 E.01132
G1 X66.761 Y66.492 E.79759
G1 X66.493 Y66.757 E.01128
G1 X85.393 Y85.658 E.7977
G2 X85.143 Y85.943 I1.319 J1.41 E.01132
G1 X66.224 Y67.023 E.7985
G2 X65.968 Y67.301 I2.702 J2.741 E.01129
G1 X84.904 Y86.237 E.79919
G2 X84.689 Y86.557 I1.522 J1.251 E.01151
G1 X65.712 Y67.58 E.80093
G1 X65.457 Y67.859 E.01129
G1 X84.487 Y86.889 E.80316
G1 X84.302 Y87.238 E.01179
G1 X65.202 Y68.138 E.80612
G2 X64.951 Y68.422 I2.706 J2.634 E.0113
G1 X84.141 Y87.611 E.80988
G2 X83.993 Y87.998 I1.865 J.935 E.01237
G1 X64.709 Y68.714 E.81386
G1 X64.467 Y69.006 E.01132
G1 X83.871 Y88.41 E.81892
G2 X83.777 Y88.85 I2.212 J.701 E.01346
G1 X64.225 Y69.299 E.82517
G2 X63.986 Y69.594 I2.956 J2.644 E.01134
G1 X83.708 Y89.316 E.83237
G2 X83.671 Y89.813 I2.505 J.439 E.01489
G1 X63.757 Y69.899 E.84046
G1 X63.528 Y70.204 E.01139
G1 X83.674 Y90.35 E.85026
G1 X83.736 Y90.947 E.01789
G1 X63.299 Y70.51 E.86255
G2 X63.071 Y70.816 I2.935 J2.428 E.0114
G1 X83.879 Y91.624 E.87821
G2 X84.161 Y92.44 I4.283 J-1.023 E.02581
G1 X62.855 Y71.135 E.89919
G1 X62.64 Y71.454 E.01149
G1 X108.55 Y117.363 E1.93761
G2 X108.871 Y117.15 I-1.975 J-3.321 E.01151
G1 X87.559 Y95.838 E.89947
G2 X88.374 Y96.119 I1.801 J-3.908 E.02576
G1 X109.179 Y116.924 E.87809
G1 X109.487 Y116.698 E.01141
G1 X89.051 Y96.262 E.86249
G1 X89.646 Y96.323 E.01785
G1 X109.795 Y116.472 E.85039
G1 X110.104 Y116.246 E.01141
G1 X90.185 Y96.327 E.84066
G2 X90.684 Y96.291 I.066 J-2.546 E.01493
G1 X110.404 Y116.012 E.83232
G1 X110.699 Y115.773 E.01133
G1 X91.151 Y96.224 E.82504
G2 X91.592 Y96.131 I-.251 J-2.283 E.01348
G1 X110.994 Y115.533 E.81885
G1 X111.288 Y115.293 E.01133
G1 X92 Y96.005 E.81405
G2 X92.39 Y95.86 I-.541 J-2.051 E.01242
G1 X111.578 Y115.049 E.80984
G1 X111.859 Y114.795 E.01129
G1 X92.763 Y95.7 E.80595
G1 X93.11 Y95.512 E.01177
G1 X112.14 Y114.542 E.80317
G1 X112.421 Y114.289 E.01129
G1 X93.443 Y95.311 E.80098
M73 P68 R5
G1 X93.762 Y95.095 E.01148
G1 X112.703 Y114.036 E.79941
G2 X112.974 Y113.773 I-2.606 J-2.952 E.01128
G1 X94.058 Y94.857 E.79835
G2 X94.343 Y94.608 I-1.148 J-1.607 E.01132
G1 X113.242 Y113.507 E.79762
G1 X113.51 Y113.241 E.01127
G1 X94.609 Y94.34 E.79772
G2 X94.859 Y94.055 I-1.32 J-1.409 E.01132
G1 X113.778 Y112.975 E.79851
G2 X114.034 Y112.696 I-2.824 J-2.851 E.01129
G1 X95.098 Y93.76 E.79919
G2 X95.312 Y93.44 I-1.516 J-1.245 E.01151
G1 X114.29 Y112.417 E.80094
G1 X114.545 Y112.139 E.01129
G1 X95.515 Y93.108 E.80318
G1 X95.7 Y92.759 E.01179
G1 X114.801 Y111.86 E.80615
G2 X115.051 Y111.576 I-2.706 J-2.634 E.0113
G1 X95.861 Y92.386 E.80992
G2 X96.008 Y91.999 I-1.867 J-.934 E.01237
G1 X115.293 Y111.283 E.8139
G1 X115.535 Y110.991 E.01132
G1 X96.13 Y91.587 E.81896
G2 X96.224 Y91.146 I-2.214 J-.7 E.01347
G1 X115.777 Y110.699 E.82523
G2 X116.016 Y110.404 I-2.952 J-2.638 E.01134
G1 X96.292 Y90.68 E.83244
G2 X96.329 Y90.183 I-2.507 J-.437 E.01491
G1 X116.245 Y110.098 E.84054
G1 X116.474 Y109.793 E.01139
G1 X96.325 Y89.645 E.85037
G1 X96.263 Y89.048 E.01789
G1 X116.703 Y109.488 E.86265
G2 X116.931 Y109.182 I-2.924 J-2.418 E.0114
G1 X96.119 Y88.37 E.87837
G2 X95.835 Y87.552 I-4.294 J1.031 E.02588
G1 X117.269 Y108.985 E.90459
M204 S10000
G1 X108.35 Y117.698 F42000
G1 F6352.567
M204 S6000
G1 X62.425 Y71.773 E1.93827
G1 X62.21 Y72.092 E.01149
G1 X107.905 Y117.787 E1.92859
G1 X107.583 Y118 E.01151
G1 X62.002 Y72.418 E1.92376
G1 X61.8 Y72.751 E.01161
G1 X107.25 Y118.201 E1.91822
G1 X106.915 Y118.4 E.01164
G1 X61.598 Y73.083 E1.91257
G1 X61.397 Y73.416 E.01161
G1 X106.579 Y118.598 E1.90692
G1 X106.243 Y118.797 E.01164
G1 X61.207 Y73.76 E1.90079
G1 X61.019 Y74.106 E.01176
G1 X105.897 Y118.985 E1.8941
G1 X105.547 Y119.169 E.01181
G1 X60.831 Y74.453 E1.88726
G1 X60.642 Y74.799 E.01176
G1 X105.197 Y119.353 E1.88042
G1 X104.847 Y119.538 E.01181
G1 X60.461 Y75.152 E1.87329
G1 X60.288 Y75.513 E.01196
G1 X104.491 Y119.716 E1.86559
G1 X104.127 Y119.886 E.012
G1 X60.116 Y75.875 E1.85749
G1 X59.943 Y76.236 E.01196
G1 X103.762 Y120.055 E1.84939
G1 X103.397 Y120.225 E.012
M73 P69 R5
G1 X59.774 Y76.602 E1.8411
G1 X59.616 Y76.978 E.01218
G1 X103.024 Y120.386 E1.83203
G1 X102.645 Y120.542 E.01222
G1 X59.458 Y77.354 E1.82272
G1 X59.3 Y77.731 E.01218
G1 X102.266 Y120.697 E1.81341
G1 X101.888 Y120.853 E.01222
G1 X59.151 Y78.116 E1.80371
G1 X59.008 Y78.508 E.01244
G1 X101.495 Y120.994 E1.79314
G1 X101.1 Y121.134 E.01249
G1 X68.735 Y88.768 E1.36598
G3 X68.897 Y89.465 I-4.386 J1.39 E.02137
G1 X100.706 Y121.273 E1.34247
G1 X100.311 Y121.413 E.01249
G1 X68.931 Y90.033 E1.32438
G3 X68.897 Y90.534 I-2.559 J.078 E.01499
G1 X99.904 Y121.54 E1.30862
G1 X99.492 Y121.663 E.01281
G1 X68.81 Y90.981 E1.29493
G3 X68.681 Y91.386 I-2.117 J-.455 E.0127
G1 X99.081 Y121.786 E1.28304
G3 X98.668 Y121.907 I-1.476 J-4.246 E.01284
G1 X68.518 Y91.757 E1.27249
G3 X68.326 Y92.099 I-1.829 J-.805 E.01173
G1 X98.24 Y122.013 E1.26253
G1 X97.811 Y122.119 E.01317
G1 X68.105 Y92.413 E1.25375
G3 X67.858 Y92.7 I-1.561 J-1.091 E.01133
G1 X97.383 Y122.225 E1.24608
G3 X96.946 Y122.322 I-1.232 J-4.5 E.01337
G1 X67.587 Y92.963 E1.23911
G3 X67.288 Y93.199 I-1.368 J-1.421 E.01137
G1 X96.499 Y122.41 E1.23285
M73 P70 R5
G1 X96.053 Y122.498 E.01358
G1 X66.963 Y93.408 E1.22773
G3 X66.609 Y93.588 I-1.092 J-1.706 E.01188
G1 X95.606 Y122.586 E1.22383
G3 X95.14 Y122.654 I-.922 J-4.688 E.01407
G1 X66.223 Y93.737 E1.22044
G3 X65.801 Y93.849 I-.781 J-2.087 E.01306
G1 X94.673 Y122.721 E1.21856
G1 X94.207 Y122.789 E.01407
G1 X65.335 Y93.917 E1.21853
G3 X64.814 Y93.931 I-.328 J-2.598 E.01557
G1 X93.733 Y122.849 E1.22051
G1 X93.244 Y122.894 E.01466
G1 X64.198 Y93.849 E1.22587
G3 X63.413 Y93.598 I.843 J-3.99 E.02465
G1 X92.754 Y122.939 E1.23837
G1 X92.265 Y122.984 E.01466
G1 X57.019 Y87.739 E1.48755
G3 X57.055 Y87.24 I5.209 J.118 E.01493
G1 X61.403 Y91.588 E.18351
G3 X61.152 Y90.802 I3.642 J-1.596 E.02464
G1 X57.104 Y86.755 E.17082
G1 X57.154 Y86.271 E.01453
G1 X61.069 Y90.185 E.16522
G3 X61.083 Y89.665 I2.594 J-.191 E.01556
G1 X57.206 Y85.788 E.16363
G1 X57.276 Y85.324 E.014
G1 X61.151 Y89.199 E.16355
G3 X61.263 Y88.777 I2.231 J.365 E.01306
G1 X57.347 Y84.86 E.1653
G1 X57.417 Y84.396 E.014
G1 X61.411 Y88.391 E.16859
G3 X61.592 Y88.037 I1.899 J.746 E.01187
G1 X57.501 Y83.946 E.17264
G1 X57.592 Y83.502 E.01352
G1 X61.801 Y87.712 E.17765
G3 X62.037 Y87.414 I1.63 J1.049 E.01137
G1 X57.682 Y83.058 E.18381
G1 X57.772 Y82.614 E.01352
G1 X62.299 Y87.142 E.19107
M73 P70 R4
G3 X62.587 Y86.895 I1.387 J1.326 E.01133
G1 X57.88 Y82.188 E.19867
G1 X57.99 Y81.763 E.01309
G1 X62.901 Y86.674 E.20728
M73 P71 R4
G3 X63.243 Y86.482 I1.147 J1.637 E.01173
G1 X58.099 Y81.339 E.21708
G1 X58.209 Y80.914 E.01309
G1 X63.614 Y86.319 E.22811
G3 X64.019 Y86.19 I.859 J1.995 E.01271
G1 X58.335 Y80.505 E.23991
G1 X58.461 Y80.098 E.01274
G1 X64.466 Y86.103 E.25344
G3 X64.967 Y86.069 I.422 J2.539 E.015
G1 X58.588 Y79.69 E.26923
G3 X58.723 Y79.291 I4.22 J1.211 E.01258
G1 X65.535 Y86.103 E.28748
G3 X66.232 Y86.266 I-.685 J4.496 E.0214
G1 X58.733 Y78.767 E.3165
M204 S10000
G1 X92.974 Y56.907 F42000
G1 F6352.567
M204 S6000
G1 X119.132 Y83.065 E1.10397
G1 X118.597 Y83.065 E.01595
G1 X92.569 Y57.037 E1.09851
G2 X92.004 Y57.005 I-.596 J5.612 E.01692
G1 X118.063 Y83.065 E1.09984
G1 X117.529 Y83.065 E.01595
G1 X91.44 Y56.976 E1.10106
G1 X90.877 Y56.947 E.01683
G1 X116.994 Y83.065 E1.10228
G1 X116.46 Y83.065 E.01595
G1 X90.341 Y56.946 E1.10235
G1 X89.806 Y56.945 E.01598
G1 X115.926 Y83.065 E1.1024
G1 X115.392 Y83.065 E.01595
G1 X89.271 Y56.944 E1.10244
G1 X88.761 Y56.968 E.01523
G1 X114.857 Y83.065 E1.10141
G1 X114.323 Y83.065 E.01595
G1 X88.251 Y56.993 E1.10037
G1 X87.741 Y57.017 E.01523
G1 X113.789 Y83.065 E1.09934
G1 X113.254 Y83.065 E.01595
G1 X87.245 Y57.056 E1.09771
G1 X86.758 Y57.103 E.01461
G1 X112.72 Y83.065 E1.09573
G1 X112.186 Y83.065 E.01595
G1 X86.271 Y57.15 E1.09375
G2 X85.797 Y57.21 I.397 J4.952 E.01425
G1 X111.651 Y83.065 E1.09118
G1 X111.117 Y83.065 E.01595
G1 X85.331 Y57.278 E1.08832
G1 X84.864 Y57.346 E.01407
G1 X110.583 Y83.065 E1.08547
G1 X110.065 Y83.065 E.01547
G1 X110.065 Y83.081 E.00048
G1 X84.398 Y57.414 E1.08328
G1 X83.951 Y57.501 E.01358
G1 X110.065 Y83.615 E1.10213
G1 X110.065 Y84.149 E.01595
G1 X83.505 Y57.589 E1.12097
G1 X83.058 Y57.677 E.01358
G1 X110.065 Y84.684 E1.13982
G1 X110.065 Y85.218 E.01595
G1 X82.621 Y57.774 E1.15826
G1 X82.193 Y57.88 E.01317
G1 X110.065 Y85.752 E1.17635
G1 X110.065 Y86.286 E.01595
G1 X81.764 Y57.986 E1.19443
G1 X81.336 Y58.092 E.01317
G1 X110.065 Y86.821 E1.21251
G1 X110.065 Y87.355 E.01595
G1 X80.923 Y58.213 E1.22993
G1 X80.511 Y58.336 E.01281
G1 X110.065 Y87.889 E1.2473
G1 X110.065 Y88.424 E.01595
G1 X80.1 Y58.459 E1.26466
G2 X79.692 Y58.585 I1.114 J4.312 E.01275
G1 X110.065 Y88.958 E1.28187
G1 X110.065 Y89.492 E.01595
G1 X79.297 Y58.724 E1.29855
G1 X78.902 Y58.864 E.0125
G1 X110.065 Y90.027 E1.31524
G1 X110.065 Y90.561 E.01595
G1 X78.506 Y59.003 E1.33192
G2 X78.118 Y59.148 I1.322 J4.114 E.01239
G1 X110.065 Y91.095 E1.34832
G1 X110.065 Y91.629 E.01595
M73 P72 R4
G1 X77.738 Y59.303 E1.36435
G1 X77.358 Y59.457 E.01224
G1 X110.065 Y92.164 E1.38038
G1 X110.065 Y92.698 E.01595
G1 X76.978 Y59.612 E1.39641
G2 X76.607 Y59.775 I1.44 J3.778 E.0121
G1 X110.065 Y93.232 E1.41207
G1 X110.065 Y93.767 E.01595
G1 X76.243 Y59.945 E1.42745
G1 X75.879 Y60.115 E.012
G1 X110.065 Y94.301 E1.44283
G1 X110.065 Y94.835 E.01595
G1 X75.514 Y60.285 E1.45821
G2 X75.154 Y60.459 I1.55 J3.672 E.01195
G1 X110.065 Y95.369 E1.47342
G1 X110.065 Y95.904 E.01595
G1 X74.804 Y60.643 E1.48816
G1 X74.455 Y60.828 E.0118
G1 X110.065 Y96.438 E1.50291
G1 X110.065 Y96.935 E.01484
G1 X110.562 Y96.935 E.01484
G1 X119.171 Y105.544 E.36332
G1 X119.357 Y105.196 E.01177
G1 X111.096 Y96.935 E.34865
G1 X111.631 Y96.935 E.01595
G1 X119.543 Y104.847 E.33393
G1 X119.715 Y104.486 E.01196
G1 X112.165 Y96.935 E.31866
G1 X112.699 Y96.935 E.01595
G1 X119.888 Y104.124 E.30339
G1 X120.06 Y103.762 E.01196
G1 X113.233 Y96.935 E.28813
G1 X113.768 Y96.935 E.01595
G1 X120.226 Y103.393 E.27256
G1 X120.384 Y103.018 E.01217
G1 X114.302 Y96.935 E.25671
G1 X114.836 Y96.935 E.01595
G1 X120.543 Y102.642 E.24085
G1 X120.701 Y102.266 E.01217
G1 X115.371 Y96.935 E.22499
G1 X115.905 Y96.935 E.01595
G1 X120.85 Y101.881 E.20872
G1 X120.993 Y101.489 E.01244
G1 X116.439 Y96.935 E.19219
G1 X116.974 Y96.935 E.01595
G1 X121.135 Y101.097 E.17566
G1 X121.278 Y100.706 E.01244
M73 P73 R4
G1 X117.508 Y96.935 E.15912
G1 X118.042 Y96.935 E.01595
G1 X121.413 Y100.306 E.14227
G1 X121.539 Y99.898 E.01275
G1 X118.576 Y96.935 E.12503
G1 X119.111 Y96.935 E.01595
G1 X121.665 Y99.489 E.10779
G1 X121.791 Y99.081 E.01275
G1 X119.645 Y96.935 E.09055
G1 X119.935 Y96.935 E.00867
G1 X119.935 Y96.691 E.00728
G1 X121.904 Y98.66 E.08307
G1 X122.012 Y98.234 E.01311
G1 X119.935 Y96.157 E.08765
G1 X119.935 Y95.623 E.01595
G1 X122.121 Y97.808 E.09224
G1 X122.229 Y97.383 E.01311
G1 X119.935 Y95.089 E.09682
G1 X119.935 Y94.554 E.01595
G1 X122.32 Y96.939 E.10064
G1 X122.41 Y96.494 E.01353
G1 X119.935 Y94.02 E.10444
G1 X119.935 Y93.486 E.01595
G1 X122.5 Y96.05 E.10823
G2 X122.584 Y95.6 I-4.543 J-1.08 E.01368
G1 X119.935 Y92.951 E.11178
G1 X119.935 Y92.417 E.01595
G1 X122.654 Y95.136 E.11475
G1 X122.725 Y94.672 E.014
G1 X119.935 Y91.883 E.11772
G1 X119.935 Y91.349 E.01595
G1 X122.795 Y94.208 E.12069
G2 X122.846 Y93.725 I-4.972 J-.773 E.0145
G1 X119.935 Y90.814 E.12285
G1 X119.935 Y90.28 E.01595
G1 X122.896 Y93.241 E.12496
G1 X122.946 Y92.756 E.01453
G1 X119.935 Y89.746 E.12706
G1 X119.935 Y89.211 E.01595
G1 X122.981 Y92.257 E.12854
G1 X123.009 Y91.75 E.01514
G1 X119.935 Y88.677 E.12971
G1 X119.935 Y88.143 E.01595
G1 X123.036 Y91.244 E.13088
G2 X123.051 Y90.724 I-5.277 J-.406 E.01553
G1 X119.935 Y87.608 E.13148
G1 X119.935 Y87.074 E.01595
G1 X123.054 Y90.192 E.13161
G1 X123.056 Y89.661 E.01586
G1 X119.935 Y86.54 E.13173
G1 X119.935 Y86.006 E.01595
G1 X123.048 Y89.119 E.13138
G1 X123.025 Y88.561 E.01667
G1 X119.935 Y85.471 E.13038
G1 X119.935 Y84.937 E.01595
G1 X123.001 Y88.002 E.12938
G2 X122.956 Y87.423 I-5.908 J.168 E.01735
G1 X119.935 Y84.403 E.12748
G1 X119.935 Y83.868 E.01595
G1 X122.902 Y86.835 E.12519
G1 X122.848 Y86.246 E.01763
G1 X93.759 Y57.158 E1.22769
G3 X94.365 Y57.229 I-.395 J5.935 E.01822
G1 X122.765 Y85.63 E1.19864
G1 X122.675 Y85.005 E.01884
G1 X94.996 Y57.327 E1.16816
G1 X95.628 Y57.424 E.01907
G1 X122.583 Y84.379 E1.13763
G1 X122.452 Y83.714 E.02023
G1 X96.284 Y57.546 E1.10442
G1 X96.956 Y57.684 E.02049
G1 X122.321 Y83.049 E1.07052
G2 X122.16 Y82.353 I-7.319 J1.333 E.02133
G1 X97.642 Y57.835 E1.03476
G1 X98.361 Y58.019 E.02213
G1 X121.984 Y81.643 E.99704
G2 X121.782 Y80.906 I-7.769 J1.738 E.02281
G1 X99.087 Y58.211 E.95785
G1 X99.859 Y58.449 E.02412
G1 X121.554 Y80.145 E.91566
G2 X121.293 Y79.349 I-8.062 J2.21 E.02502
G1 X100.643 Y58.699 E.8715
G1 X101.483 Y59.005 E.02668
G1 X121 Y78.521 E.82369
G2 X120.663 Y77.65 I-9.025 J2.988 E.02788
G1 X102.344 Y59.331 E.77317
G1 X103.266 Y59.719 E.02986
G1 X120.291 Y76.744 E.71853
G1 X119.826 Y75.745 E.03286
G1 X104.263 Y60.181 E.65687
G3 X105.326 Y60.71 I-4.613 J10.607 E.03545
G1 X119.285 Y74.669 E.58916
G2 X118.631 Y73.481 I-12.16 J5.918 E.04049
G1 X106.495 Y61.345 E.51223
G1 X107.864 Y62.18 E.04788
G1 X117.804 Y72.12 E.41953
G2 X116.606 Y70.388 I-17.862 J11.074 E.0629
G1 X109.598 Y63.38 E.29576
G3 X112.961 Y66.209 I-21.069 J28.462 E.13124
G1 X115.72 Y68.967 E.11641
; CHANGE_LAYER
; Z_HEIGHT: 0.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F6352.567
G1 X114.305 Y67.553 E-.76
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 4/8
; update layer progress
M73 L4
M991 S0 P3 ;notify layer change
M106 S102
; OBJECT_ID: 15
M204 S10000
G17
G3 Z1 I-.855 J-.866 P1  F42000
G1 X94.965 Y86.629 Z1
G1 Z.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F5895.652
M204 S6000
G1 X94.976 Y86.644 E.00058
G3 X89.686 Y84.006 I-4.976 J3.355 E1.01381
G1 X89.981 Y83.998 E.0095
G3 X94.62 Y86.168 I.019 J6.001 E.17013
G1 X94.929 Y86.581 E.01659
M204 S250
G1 X94.651 Y86.863 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6364.704
M204 S5000
G3 X89.707 Y84.398 I-4.651 J3.136 E.87773
G1 X89.983 Y84.39 E.00823
G3 X94.617 Y86.814 I.017 J5.609 E.16205
; WIPE_START
M204 S6000
G1 X94.934 Y87.33 E-.23015
G1 X95.174 Y87.831 E-.2111
G1 X95.365 Y88.359 E-.21365
G1 X95.433 Y88.627 E-.1051
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X102.681 Y91.019 Z1.2 F42000
G1 X119.602 Y96.602 Z1.2
G1 Z.8
M73 P74 R4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F5895.652
M204 S6000
G1 X110.398 Y96.602 E.29597
G1 X110.398 Y83.398 E.4246
G1 X119.602 Y83.398 E.29597
G1 X119.602 Y96.542 E.42267
M204 S250
G1 X119.21 Y96.21 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6364.704
M204 S5000
G1 X110.79 Y96.21 E.2508
G1 X110.79 Y83.79 E.36995
G1 X119.21 Y83.79 E.2508
G1 X119.21 Y96.15 E.36816
; WIPE_START
M204 S6000
G1 X117.21 Y96.164 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X109.59 Y95.729 Z1.2 F42000
G1 X63.124 Y93.074 Z1.2
G1 Z.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F5895.652
M204 S6000
G1 X62.846 Y92.886 E.0108
G3 X64.819 Y86.402 I2.155 J-2.886 E.28373
G1 X64.993 Y86.398 E.00562
G3 X63.175 Y93.105 I.007 J3.602 E.42562
M204 S250
G1 X63.293 Y92.716 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6364.704
M204 S5000
G1 X63.08 Y92.571 E.00765
G3 X64.838 Y86.794 I1.92 J-2.572 E.23422
G1 X64.994 Y86.79 E.00463
G3 X63.343 Y92.748 I.006 J3.21 E.35239
; WIPE_START
M204 S6000
G1 X63.08 Y92.571 E-.12039
G1 X62.842 Y92.376 E-.11716
G1 X62.619 Y92.153 E-.11994
G1 X62.42 Y91.909 E-.11941
G1 X62.245 Y91.647 E-.11994
G1 X62.097 Y91.369 E-.11949
G1 X62.053 Y91.263 E-.04368
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X69.646 Y90.491 Z1.2 F42000
G1 X123.037 Y85.061 Z1.2
G1 Z.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F5895.652
M204 S6000
G3 X90.045 Y56.602 I-33.03 J4.938 E5.22129
G1 X90.438 Y56.605 E.01263
G3 X123.028 Y85.002 I-.43 J33.394 E1.51178
M204 S250
G1 X123.425 Y85.004 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6364.704
M204 S5000
G3 X90.045 Y56.21 I-33.418 J4.995 E4.89325
G1 X90.443 Y56.213 E.01186
G3 X123.416 Y84.945 I-.436 J33.786 E1.41685
; WIPE_START
M204 S6000
G1 X123.62 Y86.615 E-.63928
G1 X123.644 Y86.932 E-.12072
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




G1 X123.093 Y92.97 F42000
G1 Z.8
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.42073
G1 F6352.399
M204 S6000
G1 X119.935 Y96.127 E.13327
G1 X119.935 Y95.593 E.01595
G1 X122.962 Y92.566 E.12775
G2 X122.996 Y91.998 I-5.707 J-.621 E.01698
G1 X119.935 Y95.059 E.12917
G1 X119.935 Y94.524 E.01595
G1 X123.023 Y91.437 E.13032
G1 X123.05 Y90.875 E.01678
G1 X119.935 Y93.99 E.13147
G1 X119.935 Y93.456 E.01595
G1 X123.055 Y90.336 E.13167
G1 X123.054 Y89.803 E.01592
G1 X119.935 Y92.921 E.13164
G1 X119.935 Y92.387 E.01595
G1 X123.053 Y89.269 E.1316
G2 X123.034 Y88.754 I-5.291 J-.06 E.01539
G1 X119.935 Y91.853 E.13079
G1 X119.935 Y91.319 E.01595
G1 X123.009 Y88.245 E.12971
G1 X122.983 Y87.737 E.0152
G1 X119.935 Y90.784 E.12863
G1 X119.935 Y90.25 E.01595
G1 X122.943 Y87.242 E.12693
G1 X122.894 Y86.757 E.01456
G1 X119.935 Y89.716 E.12487
G1 X119.935 Y89.181 E.01595
G1 X122.845 Y86.272 E.12281
G2 X122.794 Y85.788 I-4.924 J.272 E.01452
G1 X119.935 Y88.647 E.12066
G1 X119.935 Y88.113 E.01595
G1 X122.724 Y85.324 E.11771
G1 X122.654 Y84.86 E.01401
G1 X119.935 Y87.578 E.11475
G1 X119.935 Y87.044 E.01595
G1 X122.584 Y84.395 E.11179
G2 X122.499 Y83.946 I-4.962 J.702 E.01366
G1 X119.935 Y86.51 E.10821
G1 X119.935 Y85.975 E.01595
G1 X122.411 Y83.5 E.10448
G1 X122.323 Y83.054 E.01357
G1 X119.935 Y85.441 E.10075
G1 X119.935 Y84.907 E.01595
G1 X122.225 Y82.618 E.09662
G1 X122.118 Y82.19 E.01315
G1 X119.935 Y84.373 E.09212
G1 X119.935 Y83.838 E.01595
G1 X122.011 Y81.762 E.08762
G1 X121.905 Y81.335 E.01315
G1 X119.935 Y83.304 E.08312
G1 X119.935 Y83.065 E.00714
G1 X119.64 Y83.065 E.0088
G1 X121.787 Y80.918 E.09062
G1 X121.663 Y80.508 E.01279
G1 X119.106 Y83.065 E.10792
G1 X118.572 Y83.065 E.01595
M73 P75 R4
G1 X121.539 Y80.098 E.12522
G1 X121.414 Y79.688 E.01279
G1 X118.037 Y83.065 E.14252
G1 X117.503 Y83.065 E.01595
G1 X121.275 Y79.293 E.1592
G1 X121.134 Y78.899 E.01247
G1 X116.969 Y83.065 E.1758
G1 X116.434 Y83.065 E.01595
G1 X120.993 Y78.506 E.1924
G1 X120.852 Y78.113 E.01247
G1 X115.9 Y83.065 E.20901
G1 X115.366 Y83.065 E.01595
G1 X120.697 Y77.733 E.22503
G1 X120.541 Y77.356 E.0122
G1 X114.832 Y83.065 E.24095
G1 X114.297 Y83.065 E.01595
G1 X120.384 Y76.978 E.25688
G1 X120.227 Y76.601 E.0122
G1 X113.763 Y83.065 E.27281
G1 X113.229 Y83.065 E.01595
G1 X120.057 Y76.237 E.28818
G1 X119.885 Y75.874 E.01197
G1 X112.694 Y83.065 E.30348
G1 X112.16 Y83.065 E.01595
G1 X119.713 Y75.512 E.31878
G1 X119.541 Y75.149 E.01197
G1 X111.626 Y83.065 E.33407
G1 X111.091 Y83.065 E.01595
G1 X119.356 Y74.8 E.34882
G1 X119.17 Y74.452 E.01178
G1 X110.557 Y83.065 E.36352
G1 X110.065 Y83.065 E.0147
G1 X110.065 Y83.557 E.0147
G1 X74.452 Y119.17 E1.50308
G1 X74.8 Y119.356 E.01178
G1 X110.065 Y84.091 E1.48839
G1 X110.065 Y84.626 E.01595
G1 X75.149 Y119.541 E1.47364
G1 X75.512 Y119.712 E.01198
G1 X110.065 Y85.16 E1.45832
G1 X110.065 Y85.694 E.01595
G1 X75.875 Y119.884 E1.44301
G1 X76.238 Y120.055 E.01198
G1 X110.065 Y86.229 E1.42769
G1 X110.065 Y86.763 E.01595
G1 X76.601 Y120.227 E1.41238
G2 X76.977 Y120.384 I1.764 J-3.68 E.01219
G1 X110.065 Y87.297 E1.39649
G1 X110.065 Y87.832 E.01595
G1 X77.356 Y120.541 E1.38052
G1 X77.734 Y120.697 E.01221
G1 X110.065 Y88.366 E1.36456
G1 X110.065 Y88.9 E.01595
G1 X78.112 Y120.853 E1.34859
G2 X78.505 Y120.995 I1.651 J-3.948 E.01246
G1 X110.065 Y89.434 E1.33203
G1 X110.065 Y89.969 E.01595
G1 X78.898 Y121.135 E1.31541
G1 X79.292 Y121.275 E.01248
G1 X110.065 Y90.503 E1.29879
G1 X110.065 Y91.037 E.01595
G1 X79.688 Y121.414 E1.28209
G1 X80.098 Y121.539 E.01279
G1 X110.065 Y91.572 E1.26479
G1 X110.065 Y92.106 E.01595
G1 X80.508 Y121.663 E1.24749
G1 X80.918 Y121.787 E.01279
G1 X110.065 Y92.64 E1.23018
G1 X110.065 Y93.175 E.01595
G1 X81.335 Y121.905 E1.21259
G1 X81.762 Y122.011 E.01315
G1 X110.065 Y93.709 E1.19453
G1 X110.065 Y94.243 E.01595
G1 X82.19 Y122.118 E1.17648
G1 X82.618 Y122.225 E.01315
G1 X110.065 Y94.777 E1.15843
G1 X110.065 Y95.312 E.01595
G1 X83.054 Y122.323 E1.14002
G1 X83.499 Y122.411 E.01356
G1 X110.065 Y95.846 E1.12122
G1 X110.065 Y96.38 E.01595
G1 X83.945 Y122.5 E1.10241
G2 X84.396 Y122.583 I1.088 J-4.652 E.0137
G1 X110.065 Y96.915 E1.08336
G1 X110.065 Y96.935 E.00062
G1 X110.578 Y96.935 E.01533
G1 X84.861 Y122.652 E1.08542
G1 X85.326 Y122.722 E.01403
G1 X111.113 Y96.935 E1.08835
G1 X111.647 Y96.935 E.01595
G1 X85.791 Y122.791 E1.09128
G2 X86.269 Y122.848 I.8 J-4.736 E.01437
G1 X112.181 Y96.935 E1.09365
G1 X112.716 Y96.935 E.01595
G1 X86.755 Y122.895 E1.09568
G1 X87.242 Y122.943 E.01459
G1 X113.25 Y96.935 E1.0977
G1 X113.784 Y96.935 E.01595
G1 X87.737 Y122.983 E1.09936
G1 X88.246 Y123.008 E.01522
M73 P76 R4
G1 X114.319 Y96.935 E1.10041
G1 X114.853 Y96.935 E.01595
G1 X88.756 Y123.032 E1.10146
G2 X89.267 Y123.056 I.487 J-5.085 E.01528
G1 X115.387 Y96.935 E1.10243
G1 X115.921 Y96.935 E.01595
G1 X89.802 Y123.055 E1.1024
G1 X90.337 Y123.054 E.01597
G1 X116.456 Y96.935 E1.10237
G1 X116.99 Y96.935 E.01595
G1 X90.872 Y123.053 E1.10232
G1 X91.435 Y123.025 E.01681
G1 X117.524 Y96.935 E1.10113
G1 X118.059 Y96.935 E.01595
G1 X91.998 Y122.996 E1.09994
G2 X92.566 Y122.962 I-.058 J-5.675 E.01701
G1 X118.593 Y96.935 E1.09849
G1 X119.127 Y96.935 E.01595
G1 X93.16 Y122.902 E1.09596
G1 X93.755 Y122.842 E.01782
G1 X122.846 Y93.751 E1.22782
G3 X122.768 Y94.363 I-6.13 J-.464 E.0184
G1 X94.359 Y122.772 E1.19904
G1 X94.988 Y122.677 E.019
G1 X122.674 Y94.991 E1.16852
G1 X122.581 Y95.619 E.01895
G1 X95.618 Y122.582 E1.13799
G2 X96.279 Y122.455 I-1.061 J-7.292 E.02012
G1 X122.455 Y96.279 E1.10479
G1 X122.323 Y96.946 E.0203
G1 X96.946 Y122.323 E1.07106
G2 X97.643 Y122.159 I-1.325 J-7.238 E.02138
G1 X122.159 Y97.643 E1.03474
G1 X121.982 Y98.355 E.02189
G1 X98.355 Y121.982 E.99721
G2 X99.085 Y121.787 I-1.582 J-7.37 E.02255
G1 X121.787 Y99.085 E.95816
G1 X121.554 Y99.852 E.02392
G1 X99.852 Y121.554 E.91597
M73 P76 R3
G2 X100.64 Y121.299 I-2.253 J-8.332 E.02475
G1 X121.299 Y100.64 E.87194
G1 X121.003 Y101.471 E.02631
G1 X101.471 Y121.003 E.82439
G2 X102.346 Y120.663 I-2.954 J-8.885 E.02803
G1 X120.664 Y102.344 E.77316
G1 X120.289 Y103.254 E.02936
G1 X103.258 Y120.285 E.71883
G2 X104.252 Y119.825 I-4.09 J-10.142 E.03272
G1 X119.822 Y104.255 E.65715
G3 X119.293 Y105.319 I-10.997 J-4.811 E.03549
G1 X105.319 Y119.293 E.58978
G2 X106.497 Y118.648 I-5.822 J-12.051 E.0401
G1 X118.648 Y106.497 E.51285
G1 X117.829 Y107.851 E.04723
G1 X107.851 Y117.829 E.42112
M73 P77 R3
G2 X109.581 Y116.634 I-12.155 J-19.439 E.06276
G1 X116.627 Y109.587 E.29741
G3 X113.891 Y112.858 I-28.324 J-20.917 E.12733
G1 X111.02 Y115.728 E.12116
M204 S10000
G1 X101.23 Y58.731 F42000
G1 F6352.399
M204 S6000
G1 X68.737 Y91.224 E1.37142
G2 X68.899 Y90.528 I-4.625 J-1.443 E.02136
G1 X100.703 Y58.723 E1.34235
G2 X100.308 Y58.584 I-1.591 J3.91 E.01252
G1 X68.931 Y89.961 E1.32427
G2 X68.897 Y89.461 I-2.555 J-.075 E.01498
G1 X99.897 Y58.461 E1.3084
G1 X99.487 Y58.337 E.0128
G1 X68.809 Y89.014 E1.29479
G2 X68.679 Y88.61 I-2.119 J.457 E.0127
G1 X99.076 Y58.213 E1.28294
G2 X98.663 Y58.092 I-1.425 J4.115 E.01286
G1 X68.516 Y88.239 E1.27237
G2 X68.323 Y87.897 I-1.832 J.808 E.01172
G1 X98.235 Y57.986 E1.26244
G1 X97.807 Y57.88 E.01316
G1 X68.102 Y87.584 E1.2537
G2 X67.856 Y87.296 I-1.572 J1.098 E.01133
G1 X97.379 Y57.773 E1.24605
G2 X96.943 Y57.675 I-1.605 J6.077 E.01333
G1 X67.583 Y87.034 E1.23916
G2 X67.285 Y86.798 I-1.359 J1.412 E.01137
G1 X96.502 Y57.582 E1.23314
G2 X96.051 Y57.498 I-1.658 J7.732 E.01369
G1 X66.959 Y86.59 E1.22784
G2 X66.605 Y86.41 I-1.082 J1.688 E.01188
G1 X95.598 Y57.417 E1.22369
G2 X95.139 Y57.341 I-1.138 J5.489 E.01388
G1 X66.219 Y86.261 E1.22062
G2 X65.796 Y86.15 I-.784 J2.118 E.01307
G1 X94.67 Y57.276 E1.21866
G1 X94.201 Y57.211 E.01414
G1 X65.329 Y86.082 E1.21854
G2 X64.808 Y86.069 I-.327 J2.605 E.01558
G1 X93.731 Y57.147 E1.2207
G1 X93.242 Y57.101 E.01464
G1 X64.19 Y86.153 E1.22618
G2 X63.402 Y86.407 I.85 J3.99 E.02475
G1 X92.754 Y57.055 E1.23882
G2 X92.259 Y57.015 I-.779 J6.652 E.01482
G1 X57.016 Y92.258 E1.48747
G2 X57.056 Y92.753 I5.239 J-.178 E.0148
G1 X61.408 Y88.401 E.18365
G2 X61.153 Y89.19 I3.679 J1.623 E.02478
G1 X57.103 Y93.24 E.17094
G1 X57.15 Y93.728 E.01462
G1 X61.069 Y89.808 E.16544
G2 X61.082 Y90.329 I5.626 J.118 E.01556
G1 X57.21 Y94.201 E.16343
G1 X57.278 Y94.668 E.01407
G1 X61.15 Y90.796 E.16342
G2 X61.262 Y91.219 I2.199 J-.356 E.01306
G1 X57.346 Y95.135 E.16529
M73 P78 R3
G1 X57.413 Y95.601 E.01407
G1 X61.41 Y91.605 E.16867
G2 X61.59 Y91.959 I1.909 J-.747 E.01188
G1 X57.501 Y96.048 E.17256
G1 X57.589 Y96.494 E.01358
G1 X61.799 Y92.285 E.17767
G2 X62.034 Y92.583 I1.635 J-1.049 E.01137
G1 X57.677 Y96.941 E.18391
G2 X57.774 Y97.378 I4.598 J-.792 E.01337
G1 X62.296 Y92.856 E.19087
G2 X62.583 Y93.103 I1.41 J-1.349 E.01133
G1 X57.88 Y97.806 E.19852
G1 X57.986 Y98.235 E.01317
G1 X62.897 Y93.323 E.2073
G2 X63.238 Y93.516 I1.152 J-1.638 E.01172
G1 X58.091 Y98.663 E.21724
G2 X58.213 Y99.076 I4.211 J-1.022 E.01284
G1 X63.61 Y93.679 E.22776
G2 X64.014 Y93.809 I.846 J-1.946 E.0127
G1 X58.337 Y99.487 E.23963
G1 X58.46 Y99.898 E.0128
G1 X64.461 Y93.897 E.25326
G2 X64.961 Y93.931 I.422 J-2.495 E.01498
G1 X58.584 Y100.308 E.26916
G1 X58.724 Y100.703 E.01249
G1 X65.528 Y93.898 E.2872
G2 X66.224 Y93.737 I-.656 J-4.406 E.02134
G1 X58.864 Y101.097 E.31065
G1 X59.004 Y101.491 E.01248
G1 X101.491 Y59.004 E1.79321
G3 X101.884 Y59.146 I-1.261 J4.105 E.01246
G1 X59.146 Y101.884 E1.8038
G1 X59.302 Y102.262 E.01222
G1 X102.262 Y59.302 E1.81319
G1 X102.64 Y59.458 E.01221
G1 X59.457 Y102.641 E1.82258
G1 X59.613 Y103.019 E.01222
G1 X103.018 Y59.614 E1.83197
G3 X103.395 Y59.771 I-1.458 J4.015 E.01219
G1 X59.772 Y103.394 E1.84116
G1 X59.943 Y103.757 E.01198
G1 X103.759 Y59.942 E1.84927
G1 X104.122 Y60.113 E.01199
G1 X60.115 Y104.12 E1.85739
G1 X60.286 Y104.483 E.01198
G1 X104.486 Y60.284 E1.8655
G3 X104.845 Y60.458 I-1.581 J3.714 E.01194
G1 X60.457 Y104.847 E1.87346
G2 X60.642 Y105.196 I3.578 J-1.667 E.01181
G1 X105.194 Y60.644 E1.88039
G1 X105.543 Y60.829 E.01179
G1 X60.828 Y105.544 E1.88725
G1 X61.014 Y105.893 E.01178
G1 X105.892 Y61.015 E1.89412
G1 X106.241 Y61.2 E.01179
G1 X61.2 Y106.241 E1.90099
G2 X61.398 Y106.577 I3.598 J-1.897 E.01165
G1 X106.576 Y61.399 E1.90678
G1 X106.91 Y61.6 E.01162
G1 X61.598 Y106.911 E1.91243
G1 X61.798 Y107.245 E.01163
G1 X107.244 Y61.8 E1.91808
G1 X107.578 Y62.001 E.01162
G1 X61.998 Y107.58 E1.92373
G2 X62.21 Y107.903 I3.324 J-1.944 E.01152
G1 X107.905 Y62.207 E1.92864
G1 X108.225 Y62.421 E.01149
G1 X62.301 Y108.346 E1.93828
M204 S10000
G1 X71.008 Y117.271 F42000
G1 F6352.399
M204 S6000
G1 X92.439 Y95.84 E.90453
G3 X91.623 Y96.121 I-1.836 J-3.996 E.02581
G1 X70.819 Y116.925 E.87805
G1 X70.512 Y116.698 E.0114
G1 X90.946 Y96.264 E.86244
G1 X90.351 Y96.325 E.01787
M73 P79 R3
G1 X70.205 Y116.471 E.85027
G1 X69.898 Y116.244 E.0114
G1 X89.812 Y96.329 E.8405
G3 X89.315 Y96.292 I-.056 J-2.579 E.01489
G1 X69.593 Y116.014 E.83239
G1 X69.3 Y115.773 E.01133
G1 X88.85 Y96.223 E.82514
G3 X88.409 Y96.129 I.255 J-2.281 E.01346
G1 X69.006 Y115.532 E.81893
G1 X68.713 Y115.292 E.01133
G1 X87.997 Y96.007 E.81393
G3 X87.611 Y95.859 I.541 J-1.995 E.01237
G1 X68.419 Y115.051 E.81
G1 X68.139 Y114.796 E.01129
G1 X87.237 Y95.699 E.80605
G1 X86.888 Y95.513 E.01179
G1 X67.859 Y114.542 E.80314
G1 X67.579 Y114.288 E.01129
G1 X86.557 Y95.31 E.80097
G3 X86.237 Y95.096 I.929 J-1.739 E.01152
G1 X67.299 Y114.034 E.79927
G3 X67.025 Y113.774 I2.449 J-2.861 E.01128
G1 X85.942 Y94.856 E.79842
G3 X85.658 Y94.607 I1.136 J-1.58 E.01132
G1 X66.758 Y113.506 E.79767
G1 X66.492 Y113.238 E.01128
G1 X85.389 Y94.341 E.7976
G3 X85.141 Y94.054 I1.339 J-1.412 E.01132
G1 X66.225 Y112.97 E.79837
G3 X65.961 Y112.7 I2.679 J-2.877 E.01128
G1 X84.902 Y93.759 E.79942
G1 X84.687 Y93.44 E.01149
G1 X65.708 Y112.419 E.80105
G1 X65.454 Y112.139 E.01129
G1 X84.486 Y93.107 E.80326
G1 X84.299 Y92.76 E.01177
G1 X65.2 Y111.858 E.80607
M73 P80 R3
G3 X64.947 Y111.577 I2.809 J-2.792 E.01129
G1 X84.138 Y92.386 E.81
G3 X83.993 Y91.996 I1.921 J-.934 E.01243
G1 X64.706 Y111.284 E.81406
G1 X64.465 Y110.99 E.01133
G1 X83.867 Y91.588 E.8189
G3 X83.775 Y91.146 I2.193 J-.689 E.0135
G1 X64.224 Y110.697 E.82517
G1 X63.983 Y110.404 E.01133
G1 X83.708 Y90.678 E.83252
G3 X83.672 Y90.18 I2.51 J-.433 E.01493
G1 X63.753 Y110.099 E.84069
G1 X63.526 Y109.793 E.0114
G1 X83.678 Y89.64 E.85055
G3 X83.74 Y89.044 I3.056 J.015 E.01791
G1 X63.298 Y109.486 E.86277
G1 X63.07 Y109.18 E.0114
G1 X83.884 Y88.366 E.87848
G3 X84.165 Y87.55 I4.191 J.989 E.0258
G1 X62.852 Y108.864 E.89958
G1 X62.638 Y108.543 E.0115
G1 X108.545 Y62.636 E1.9376
G1 X108.866 Y62.85 E.01149
G1 X87.551 Y84.165 E.89962
G3 X88.368 Y83.881 I1.846 J4.005 E.02587
G1 X109.178 Y63.072 E.87829
G1 X109.485 Y63.299 E.0114
G1 X89.048 Y83.736 E.86258
G1 X89.643 Y83.675 E.01785
G1 X109.792 Y63.526 E.85041
G1 X110.099 Y63.754 E.0114
G1 X90.182 Y83.671 E.84063
G3 X90.679 Y83.708 I.061 J2.543 E.01491
G1 X110.404 Y63.983 E.8325
G1 X110.697 Y64.224 E.01133
G1 X91.146 Y83.776 E.82519
G3 X91.586 Y83.87 I-.257 J2.284 E.01346
G1 X110.99 Y64.465 E.81899
G1 X111.284 Y64.706 E.01133
G1 X91.997 Y83.992 E.81401
G3 X92.385 Y84.139 I-.533 J1.998 E.01239
G1 X111.577 Y64.947 E.81003
G3 X111.859 Y65.199 I-2.673 J3.272 E.0113
G1 X92.759 Y84.299 E.80616
G1 X93.108 Y84.485 E.01179
G1 X112.141 Y65.452 E.80332
G1 X112.423 Y65.704 E.01129
G1 X93.44 Y84.687 E.80122
G3 X93.76 Y84.901 I-.935 J1.751 E.01152
G1 X112.698 Y65.963 E.7993
G1 X112.968 Y66.227 E.01128
G1 X94.055 Y85.141 E.79827
G3 X94.339 Y85.391 I-1.134 J1.58 E.01132
G1 X113.238 Y66.492 E.79765
G1 X113.508 Y66.756 E.01128
G1 X94.608 Y85.656 E.79772
G3 X94.856 Y85.943 I-1.329 J1.404 E.01132
G1 X113.775 Y67.023 E.7985
G1 X114.035 Y67.298 E.01128
G1 X95.096 Y86.237 E.79937
G1 X95.311 Y86.556 E.01149
G1 X114.295 Y67.572 E.80124
G1 X114.547 Y67.855 E.01129
G1 X95.512 Y86.889 E.80338
G1 X95.699 Y87.236 E.01177
G1 X114.798 Y68.137 E.8061
M73 P81 R3
G1 X115.05 Y68.42 E.01129
G1 X95.86 Y87.61 E.80994
G3 X96.005 Y87.999 I-1.902 J.929 E.01242
G1 X115.292 Y68.712 E.81403
G1 X115.533 Y69.006 E.01133
G1 X96.131 Y88.408 E.81888
G3 X96.224 Y88.849 I-2.198 J.695 E.01348
G1 X115.773 Y69.3 E.8251
G1 X116.014 Y69.593 E.01133
G1 X96.291 Y89.316 E.83243
G3 X96.328 Y89.814 I-2.509 J.436 E.01491
G1 X116.244 Y69.897 E.84059
G1 X116.472 Y70.204 E.0114
G1 X96.323 Y90.353 E.85042
G1 X96.263 Y90.947 E.01782
G1 X116.7 Y70.51 E.86256
G1 X116.928 Y70.817 E.0114
G1 X96.119 Y91.626 E.87827
G3 X95.839 Y92.44 I-4.181 J-.982 E.02574
G1 X117.146 Y71.132 E.89932
G1 X117.361 Y71.452 E.01149
G1 X71.451 Y117.363 E1.93771
G1 X71.771 Y117.577 E.0115
G1 X117.576 Y71.772 E1.93325
G1 X117.79 Y72.091 E.01149
G1 X72.091 Y117.791 E1.92879
G2 X72.419 Y117.997 I2.312 J-3.304 E.01157
G1 X117.997 Y72.419 E1.92369
G1 X118.198 Y72.753 E.01162
G1 X72.753 Y118.198 E1.91807
G1 X73.086 Y118.398 E.01162
G1 X118.398 Y73.086 E1.91244
G1 X118.599 Y73.42 E.01162
G1 X73.42 Y118.599 E1.90682
G2 X73.755 Y118.798 I2.148 J-3.238 E.01164
G1 X118.798 Y73.755 E1.90107
G1 X118.984 Y74.104 E.01178
G1 X73.978 Y119.109 E1.89952
M204 S10000
G1 X56.829 Y91.911 F42000
G1 F6352.399
M204 S6000
G1 X91.754 Y56.987 E1.47401
G2 X91.246 Y56.96 I-.698 J8.255 E.01516
G1 X56.967 Y91.239 E1.4468
G3 X56.944 Y90.727 I5.314 J-.492 E.01529
G1 X90.726 Y56.946 E1.42578
G2 X90.197 Y56.941 I-.332 J7.135 E.0158
G1 X56.944 Y90.193 E1.40345
G1 X56.944 Y89.659 E.01595
G1 X89.656 Y56.947 E1.38065
G1 X89.116 Y56.953 E.01612
G1 X56.95 Y89.119 E1.35761
G1 X56.977 Y88.557 E.01678
G1 X88.565 Y56.969 E1.33321
G1 X88.004 Y56.996 E.01677
G1 X57.005 Y87.995 E1.30837
G3 X57.038 Y87.427 I5.736 J.056 E.01699
G1 X87.425 Y57.041 E1.2825
G1 X86.845 Y57.087 E.01736
G1 X57.097 Y86.835 E1.25556
G1 X57.155 Y86.242 E.01777
G1 X86.238 Y57.159 E1.22748
G1 X85.631 Y57.232 E.01826
G1 X57.233 Y85.63 E1.19856
G1 X57.327 Y85.002 E.01896
M73 P82 R3
G1 X85.011 Y57.318 E1.16843
G1 X84.371 Y57.424 E.01936
G1 X57.42 Y84.374 E1.13746
G3 X57.547 Y83.713 I6.845 J.965 E.02007
G1 X83.717 Y57.543 E1.10454
G1 X83.04 Y57.686 E.02063
G1 X57.68 Y83.046 E1.07036
G3 X57.841 Y82.351 I7.55 J1.379 E.0213
G1 X82.36 Y57.832 E1.03486
G1 X81.637 Y58.02 E.0223
G1 X58.017 Y81.64 E.99689
G3 X58.219 Y80.904 I7.542 J1.672 E.02279
G1 X80.914 Y58.209 E.95786
G2 X80.151 Y58.437 I2.718 J10.464 E.02377
G1 X58.45 Y80.139 E.91592
G3 X58.704 Y79.35 I8.078 J2.168 E.02473
G1 X79.353 Y58.701 E.87151
G2 X78.522 Y58.998 I3.577 J11.338 E.02633
G1 X59 Y78.52 E.82395
M73 P82 R2
G3 X59.34 Y77.646 I9.142 J3.052 E.02801
G1 X77.658 Y59.328 E.77313
G1 X76.725 Y59.726 E.03026
G1 X59.715 Y76.736 E.71794
G3 X60.178 Y75.739 I10.645 J4.337 E.03284
G1 X75.743 Y60.174 E.65692
G2 X74.668 Y60.714 I5.652 J12.582 E.0359
G1 X60.72 Y74.663 E.58872
G3 X61.359 Y73.489 I11.994 J5.772 E.03989
G1 X73.488 Y61.36 E.51192
G1 X72.132 Y62.182 E.04732
G1 X62.193 Y72.121 E.41948
G3 X63.397 Y70.383 I17.939 J11.138 E.06312
G1 X70.383 Y63.397 E.29484
G1 X69.678 Y63.918 E.02613
G2 X66.958 Y66.288 I21.302 J27.2 E.10773
G1 X64.289 Y68.956 E.11263
; CHANGE_LAYER
; Z_HEIGHT: 1
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F6352.399
G1 X65.704 Y67.542 E-.76
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 5/8
; update layer progress
M73 L5
M991 S0 P4 ;notify layer change
; OBJECT_ID: 15
M204 S10000
G17
G3 Z1.2 I-.676 J1.012 P1  F42000
G1 X94.652 Y86.865 Z1.2
M73 P83 R2
G1 Z1
G1 E.8 F1800
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6364.704
M204 S5000
G3 X89.709 Y84.398 I-4.652 J3.134 E.87771
G1 X89.978 Y84.39 E.00802
G3 X94.618 Y86.816 I.022 J5.609 E.16226
; WIPE_START
M204 S6000
G1 X94.931 Y87.325 E-.22739
G1 X95.174 Y87.83 E-.21279
G1 X95.365 Y88.359 E-.21378
G1 X95.433 Y88.63 E-.10605
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X102.705 Y90.948 Z1.4 F42000
G1 X119.21 Y96.21 Z1.4
G1 Z1
G1 E.8 F1800
G1 F6364.704
M204 S5000
G1 X110.79 Y96.21 E.2508
G1 X110.79 Y83.79 E.36995
G1 X119.21 Y83.79 E.2508
G1 X119.21 Y96.15 E.36816
; WIPE_START
M204 S6000
G1 X117.21 Y96.164 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X109.593 Y95.674 Z1.4 F42000
G1 X63.254 Y92.692 Z1.4
G1 Z1
G1 E.8 F1800
G1 F6364.704
M204 S5000
G1 X63.228 Y92.676 E.00092
G3 X64.832 Y86.794 I1.771 J-2.676 E.23945
G1 X64.992 Y86.79 E.00476
G3 X63.493 Y92.834 I.008 J3.21 E.34729
G1 X63.306 Y92.723 E.00648
; WIPE_START
M204 S6000
G1 X63.228 Y92.676 E-.03447
G1 X62.969 Y92.486 E-.12226
G1 X62.74 Y92.28 E-.11707
G1 X62.528 Y92.048 E-.1192
G1 X62.339 Y91.795 E-.12017
G1 X62.179 Y91.532 E-.11707
G1 X62.04 Y91.242 E-.12224
G1 X62.033 Y91.223 E-.00751
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X69.627 Y90.454 Z1.4 F42000
G1 X123.421 Y85.006 Z1.4
G1 Z1
G1 E.8 F1800
G1 F6364.704
M204 S5000
G3 X90.015 Y56.21 I-33.418 J4.993 E4.89247
G1 X90.443 Y56.213 E.01274
G3 X123.412 Y84.946 I-.44 J33.786 E1.41677
; WIPE_START
M204 S6000
G1 X123.622 Y86.63 E-.64474
G1 X123.644 Y86.932 E-.11526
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




G1 X119.432 Y86.932 F42000
G1 Z1
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.105179
G1 F15000
M204 S6000
G1 X119.432 Y96.432 E.04672
G1 X110.568 Y96.432 E.04359
G1 X110.568 Y83.568 E.06326
G1 X119.432 Y83.568 E.04359
G1 X119.432 Y86.872 E.01625
; WIPE_START
G1 X119.432 Y88.872 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X116.987 Y81.642 Z1.4 F42000
G1 X110.934 Y63.741 Z1.4
G1 Z1
G1 E.8 F1800
; FEATURE: Top surface
; LINE_WIDTH: 0.42
G1 F6364.704
M204 S2000
G1 X116.257 Y69.064 E.22422
; WIPE_START
M204 S6000
G1 X114.843 Y67.65 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X117.756 Y71.096 Z1.4 F42000
G1 Z1
G1 E.8 F1800
G1 F6364.704
M204 S2000
G1 X108.904 Y62.244 E.37286
; WIPE_START
M204 S6000
G1 X110.319 Y63.659 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X107.41 Y61.284 Z1.4 F42000
G1 Z1
G1 E.8 F1800
G1 F6364.704
M204 S2000
G1 X118.715 Y72.588 E.47619
; WIPE_START
M204 S6000
G1 X117.3 Y71.174 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X119.445 Y73.852 Z1.4 F42000
G1 Z1
G1 E.8 F1800
G1 F6364.704
M204 S2000
G1 X106.148 Y60.555 E.56014
; WIPE_START
M204 S6000
G1 X107.562 Y61.969 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X105.028 Y59.968 Z1.4 F42000
G1 Z1
G1 E.8 F1800
G1 F6364.704
M204 S2000
G1 X120.032 Y74.972 E.63204
G1 X120.523 Y75.996
G1 X104.004 Y59.477 E.69585
G1 X103.054 Y59.06
G1 X120.94 Y76.946 E.75344
G1 X121.305 Y77.844
G1 X102.156 Y58.695 E.80665
G1 X101.305 Y58.378
G1 X121.622 Y78.695 E.85586
G1 X121.901 Y79.507
G1 X100.493 Y58.099 E.90181
G1 X99.714 Y57.853
G1 X122.146 Y80.286 E.94496
G1 X122.364 Y81.037
M73 P84 R2
G1 X98.963 Y57.636 E.98577
G1 X98.238 Y57.444
G1 X122.556 Y81.762 E1.02437
G1 X122.725 Y82.464
G1 X97.535 Y57.274 E1.0611
G1 X96.854 Y57.126
G1 X122.876 Y83.148 E1.09615
G1 X123.007 Y83.813
G1 X96.187 Y56.993 E1.1298
G1 X95.54 Y56.879
G1 X123.121 Y84.46 E1.16185
G1 X123.222 Y85.094
G1 X94.906 Y56.778 E1.19279
G1 X94.287 Y56.693
G1 X123.307 Y85.712 E1.22245
G1 X123.378 Y86.317
G1 X93.682 Y56.62 E1.25094
G1 X93.088 Y56.56
G1 X123.44 Y86.912 E1.27853
G1 X123.489 Y87.494
G1 X92.506 Y56.511 E1.30514
G1 X91.936 Y56.475
G1 X118.967 Y83.505 E1.13865
G1 X118.434 Y83.505
G1 X91.374 Y56.446 E1.13987
G1 X90.823 Y56.428
G1 X117.9 Y83.505 E1.14063
G1 X117.367 Y83.505
G1 X90.281 Y56.419 E1.14099
G1 X89.749 Y56.42
G1 X116.834 Y83.505 E1.14094
G1 X116.301 Y83.505
G1 X89.222 Y56.427 E1.14067
G1 X88.705 Y56.443
G1 X115.767 Y83.505 E1.13999
G1 X115.234 Y83.505
G1 X88.195 Y56.467 E1.13899
G1 X87.693 Y56.497
G1 X114.701 Y83.505 E1.13769
G1 X114.168 Y83.505
G1 X87.199 Y56.536 E1.13605
G1 X86.708 Y56.579
G1 X113.634 Y83.505 E1.13424
G1 X113.101 Y83.505
G1 X86.226 Y56.631 E1.13208
G1 X85.751 Y56.689
G1 X112.568 Y83.505 E1.12963
G1 X112.034 Y83.505
G1 X85.281 Y56.752 E1.12699
G1 X84.816 Y56.82
G1 X111.501 Y83.505 E1.12409
G1 X110.968 Y83.505
G1 X84.358 Y56.895 E1.12095
G1 X83.905 Y56.975
G1 X110.505 Y83.576 E1.12054
G1 X110.505 Y84.109
G1 X83.457 Y57.061 E1.13939
G1 X83.015 Y57.152
G1 X110.505 Y84.642 E1.15802
G1 X110.505 Y85.176
G1 X82.578 Y57.248 E1.17643
G1 X82.147 Y57.351
G1 X110.505 Y85.709 E1.19458
G1 X110.505 Y86.242
G1 X81.718 Y57.455 E1.21264
G1 X81.296 Y57.566
G1 X110.505 Y86.775 E1.23044
G1 X110.505 Y87.309
G1 X80.878 Y57.681 E1.24806
G1 X80.464 Y57.8
G1 X110.505 Y87.842 E1.26548
M73 P85 R2
G1 X110.505 Y88.375
G1 X80.055 Y57.925 E1.2827
G1 X79.65 Y58.054
G1 X110.505 Y88.908 E1.29975
G1 X110.505 Y89.442
G1 X79.249 Y58.186 E1.31665
G1 X78.853 Y58.322
G1 X110.505 Y89.975 E1.33336
G1 X110.505 Y90.508
G1 X78.46 Y58.463 E1.34989
G1 X78.072 Y58.608
G1 X110.505 Y91.041 E1.36625
G1 X110.505 Y91.575
G1 X77.688 Y58.757 E1.38242
G1 X77.307 Y58.91
G1 X110.505 Y92.108 E1.39845
G1 X110.505 Y92.641
G1 X76.931 Y59.067 E1.41431
G1 X76.557 Y59.226
G1 X110.505 Y93.174 E1.43005
G1 X110.505 Y93.708
G1 X76.188 Y59.39 E1.44562
G1 X75.822 Y59.558
G1 X110.505 Y94.241 E1.46102
G1 X110.505 Y94.774
G1 X75.461 Y59.73 E1.47623
G1 X75.102 Y59.904
G1 X110.505 Y95.308 E1.49136
G1 X110.505 Y95.841
G1 X74.747 Y60.082 E1.50632
G1 X74.395 Y60.264
G1 X110.505 Y96.374 E1.52112
; WIPE_START
M204 S6000
G1 X109.091 Y94.96 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X114.354 Y89.432 Z1.4 F42000
G1 X119.495 Y84.033 Z1.4
G1 Z1
G1 E.8 F1800
G1 F6364.704
M204 S2000
G1 X123.526 Y88.065 E.16983
G1 X123.553 Y88.624
G1 X119.495 Y84.566 E.17094
G1 X119.495 Y85.1
G1 X123.572 Y89.177 E.17176
G1 X123.581 Y89.719
G1 X119.495 Y85.633 E.17212
M73 P86 R2
G1 X119.495 Y86.166
G1 X123.58 Y90.251 E.17208
G1 X123.573 Y90.778
G1 X119.495 Y86.699 E.17181
G1 X119.495 Y87.233
G1 X123.557 Y91.295 E.17112
G1 X123.533 Y91.805
G1 X119.495 Y87.766 E.17013
G1 X119.495 Y88.299
G1 X123.503 Y92.307 E.16883
G1 X123.464 Y92.801
G1 X119.495 Y88.832 E.16719
G1 X119.495 Y89.366
G1 X123.421 Y93.292 E.16537
G1 X123.369 Y93.774
G1 X119.495 Y89.899 E.16322
G1 X119.495 Y90.432
G1 X123.311 Y94.249 E.16077
G1 X123.248 Y94.719
G1 X119.495 Y90.966 E.15812
G1 X119.495 Y91.499
G1 X123.18 Y95.184 E.15523
G1 X123.105 Y95.642
G1 X119.495 Y92.032 E.15208
G1 X119.495 Y92.565
G1 X123.025 Y96.095 E.1487
G1 X122.939 Y96.543
G1 X119.495 Y93.099 E.14509
G1 X119.495 Y93.632
G1 X122.846 Y96.984 E.14119
G1 X122.752 Y97.422
G1 X119.495 Y94.165 E.13719
G1 X119.495 Y94.698
G1 X122.651 Y97.854 E.13294
G1 X122.545 Y98.282
G1 X119.495 Y95.232 E.12848
G1 X119.495 Y95.765
G1 X122.434 Y98.704 E.12383
G1 X122.319 Y99.122
G1 X119.495 Y96.298 E.11895
G1 X119.158 Y96.495
G1 X122.199 Y99.536 E.1281
G1 X122.076 Y99.945
G1 X118.625 Y96.495 E.14536
G1 X118.092 Y96.495
G1 X121.947 Y100.35 E.16241
G1 X121.814 Y100.75
G1 X117.558 Y96.495 E.17925
G1 X117.025 Y96.495
G1 X121.678 Y101.147 E.19599
G1 X121.537 Y101.54
G1 X116.492 Y96.495 E.21253
G1 X115.959 Y96.495
G1 X121.392 Y101.928 E.22889
G1 X121.243 Y102.313
G1 X115.425 Y96.495 E.24508
G1 X114.892 Y96.495
G1 X121.091 Y102.693 E.26111
G1 X120.934 Y103.07
G1 X114.359 Y96.495 E.27698
G1 X113.826 Y96.495
G1 X120.774 Y103.443 E.29269
G1 X120.609 Y103.812
G1 X113.292 Y96.495 E.30823
G1 X112.759 Y96.495
G1 X120.442 Y104.177 E.32363
G1 X120.271 Y104.54
G1 X112.226 Y96.495 E.3389
G1 X111.692 Y96.495
G1 X120.096 Y104.898 E.354
G1 X119.918 Y105.253
G1 X111.159 Y96.495 E.36896
G1 X110.626 Y96.495
G1 X119.736 Y105.605 E.38376
G1 X119.551 Y105.953
G1 X74.047 Y60.449 E1.91682
G1 X73.703 Y60.638
G1 X119.361 Y106.296 E1.92335
G1 X119.17 Y106.639
G1 X73.361 Y60.83 E1.92969
G1 X73.023 Y61.025
G1 X118.975 Y106.977 E1.9357
G1 X118.777 Y107.312
G1 X72.688 Y61.223 E1.94144
G1 X72.357 Y61.425
G1 X118.573 Y107.642 E1.94684
G1 X118.369 Y107.971
G1 X72.029 Y61.631 E1.95206
G1 X71.705 Y61.84
G1 X118.161 Y108.296 E1.95692
M73 P87 R2
G1 X117.949 Y108.617
G1 X71.383 Y62.051 E1.9616
G1 X71.064 Y62.266
G1 X117.734 Y108.936 E1.96596
G1 X117.516 Y109.251
G1 X70.749 Y62.484 E1.97005
G1 X70.438 Y62.705
G1 X92.461 Y84.729 E.92772
G1 X91.609 Y84.41
G1 X70.128 Y62.929 E.90489
G1 X69.822 Y63.156
G1 X90.923 Y84.258 E.88889
G1 X90.325 Y84.193
G1 X69.519 Y63.387 E.87646
G1 X69.22 Y63.62
G1 X89.787 Y84.188 E.8664
G1 X89.293 Y84.227
G1 X68.923 Y63.857 E.85809
G1 X68.629 Y64.096
G1 X88.833 Y84.301 E.85112
G1 X88.406 Y84.407
G1 X68.338 Y64.339 E.84537
G1 X68.05 Y64.584
G1 X88.002 Y84.536 E.84048
G1 X87.625 Y84.692
G1 X67.767 Y64.834 E.8365
G1 X67.484 Y65.084
G1 X87.266 Y84.866 E.8333
G1 X86.928 Y85.061
G1 X67.205 Y65.339 E.83081
G1 X66.93 Y65.597
G1 X86.608 Y85.275 E.82896
G1 X86.306 Y85.506
G1 X66.657 Y65.857 E.82771
G1 X66.388 Y66.121
G1 X86.023 Y85.756 E.82712
G1 X85.756 Y86.023
G1 X66.121 Y66.388 E.82713
G1 X65.857 Y66.657
G1 X85.506 Y86.306 E.8277
G1 X85.275 Y86.608
G1 X65.597 Y66.93 E.82895
G1 X65.34 Y67.207
G1 X85.062 Y86.928 E.83076
G1 X84.865 Y87.265
G1 X65.084 Y67.484 E.83327
G1 X64.832 Y67.765
G1 X84.691 Y87.624 E.83655
G1 X84.537 Y88.004
G1 X64.584 Y68.05 E.84053
M73 P88 R2
G1 X64.338 Y68.338
G1 X84.406 Y88.406 E.84535
G1 X84.302 Y88.834
G1 X64.096 Y68.629 E.85115
G1 X63.856 Y68.923
G1 X84.227 Y89.293 E.85812
G1 X84.187 Y89.786
G1 X63.62 Y69.219 E.86639
G1 X63.387 Y69.519
G1 X84.192 Y90.324 E.87639
G1 X84.257 Y90.923
G1 X63.157 Y69.823 E.88883
G1 X62.929 Y70.128
G1 X84.411 Y91.61 E.90493
G1 X84.731 Y92.463
G1 X62.705 Y70.438 E.9278
; WIPE_START
M204 S6000
G1 X64.12 Y71.852 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X70.937 Y75.285 Z1.4 F42000
G1 X95.27 Y87.537 Z1.4
G1 Z1
G1 E.8 F1800
G1 F6364.704
M204 S2000
G1 X117.295 Y109.563 E.92782
M73 P88 R1
G1 X117.071 Y109.872
G1 X95.589 Y88.39 E.90494
G1 X95.743 Y89.077
G1 X116.844 Y110.178 E.88885
G1 X116.613 Y110.48
G1 X95.808 Y89.676 E.87637
G1 X95.813 Y90.214
G1 X116.38 Y110.781 E.86639
G1 X116.144 Y111.078
G1 X95.773 Y90.707 E.85813
G1 X95.698 Y91.166
G1 X115.904 Y111.372 E.85117
G1 X115.662 Y111.662
G1 X95.594 Y91.594 E.84536
G1 X95.463 Y91.996
G1 X115.416 Y111.95 E.84052
G1 X115.166 Y112.233
G1 X95.309 Y92.376 E.83649
G1 X95.134 Y92.735
G1 X114.915 Y112.516 E.83326
G1 X114.661 Y112.795
G1 X94.938 Y93.072 E.8308
G1 X94.725 Y93.392
G1 X114.403 Y113.07 E.82894
G1 X114.142 Y113.342
G1 X94.494 Y93.694 E.82768
G1 X94.244 Y93.977
G1 X113.878 Y113.612 E.82711
G1 X113.612 Y113.878
G1 X93.977 Y94.244 E.82709
G1 X93.694 Y94.494
G1 X113.342 Y114.142 E.82769
G1 X113.07 Y114.403
G1 X93.391 Y94.725 E.82895
G1 X93.072 Y94.939
G1 X112.794 Y114.661 E.83079
G1 X112.516 Y114.915
G1 X92.734 Y95.134 E.83329
G1 X92.375 Y95.308
G1 X112.233 Y115.166 E.83651
M73 P89 R1
G1 X111.95 Y115.416
G1 X91.997 Y95.464 E.84048
G1 X91.594 Y95.593
G1 X111.662 Y115.662 E.84538
G1 X111.372 Y115.904
G1 X91.166 Y95.699 E.85114
G1 X90.707 Y95.773
G1 X111.078 Y116.144 E.85811
G1 X110.781 Y116.38
G1 X90.213 Y95.812 E.86643
G1 X89.675 Y95.807
G1 X110.481 Y116.613 E.87646
G1 X110.178 Y116.844
G1 X89.076 Y95.742 E.88889
G1 X88.39 Y95.589
G1 X109.872 Y117.071 E.90489
G1 X109.562 Y117.295
G1 X87.539 Y95.271 E.92772
; WIPE_START
M204 S6000
G1 X88.953 Y96.685 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X94.28 Y102.152 Z1.4 F42000
G1 X109.251 Y117.516 Z1.4
G1 Z1
G1 E.8 F1800
G1 F6364.704
M204 S2000
G1 X62.484 Y70.749 E1.97005
G1 X62.266 Y71.064
G1 X108.936 Y117.734 E1.96596
G1 X108.617 Y117.949
G1 X62.051 Y71.383 E1.9616
G1 X61.839 Y71.704
G1 X108.296 Y118.161 E1.95698
G1 X107.971 Y118.369
G1 X61.631 Y72.029 E1.95206
G1 X61.426 Y72.357
G1 X107.642 Y118.573 E1.94682
G1 X107.311 Y118.777
G1 X61.224 Y72.689 E1.94143
G1 X61.025 Y73.024
G1 X106.977 Y118.975 E1.93569
G1 X106.639 Y119.17
G1 X60.83 Y73.361 E1.92968
G1 X60.638 Y73.703
G1 X106.297 Y119.362 E1.92337
G1 X105.953 Y119.551
G1 X60.45 Y74.048 E1.91679
G1 X60.264 Y74.395
G1 X105.605 Y119.736 E1.90997
G1 X105.253 Y119.918
G1 X60.082 Y74.747 E1.90282
G1 X59.904 Y75.102
G1 X104.898 Y120.096 E1.89536
G1 X104.539 Y120.27
G1 X59.73 Y75.461 E1.88757
G1 X59.558 Y75.822
G1 X104.178 Y120.442 E1.87961
G1 X103.812 Y120.61
G1 X59.39 Y76.188 E1.87127
G1 X59.226 Y76.557
G1 X103.443 Y120.774 E1.8626
G1 X103.069 Y120.933
G1 X59.067 Y76.931 E1.85358
G1 X58.909 Y77.307
G1 X102.693 Y121.091 E1.84438
M73 P90 R1
G1 X102.313 Y121.243
G1 X58.757 Y77.687 E1.83478
G1 X58.608 Y78.072
G1 X101.928 Y121.392 E1.82484
G1 X101.539 Y121.536
G1 X58.463 Y78.46 E1.81457
G1 X58.322 Y78.853
G1 X66.181 Y86.711 E.33104
G1 X65.475 Y86.539
G1 X58.186 Y79.25 E.30703
G1 X58.053 Y79.65
G1 X64.911 Y86.508 E.28888
G1 X64.424 Y86.554
G1 X57.924 Y80.055 E.2738
G1 X57.8 Y80.464
G1 X63.991 Y86.655 E.26078
G1 X63.602 Y86.799
G1 X57.681 Y80.878 E.24942
G1 X57.566 Y81.296
G1 X63.247 Y86.977 E.23932
G1 X62.925 Y87.188
G1 X57.456 Y81.719 E.23039
G1 X57.35 Y82.147
G1 X62.633 Y87.43 E.22254
G1 X62.37 Y87.7
G1 X57.248 Y82.578 E.21578
G1 X57.152 Y83.015
G1 X62.136 Y87.999 E.20996
G1 X61.932 Y88.328
G1 X57.061 Y83.457 E.20518
M73 P91 R1
G1 X56.975 Y83.905
G1 X61.761 Y88.691 E.2016
G1 X61.627 Y89.09
G1 X56.895 Y84.358 E.19933
G1 X56.82 Y84.816
G1 X61.538 Y89.534 E.19872
G1 X61.507 Y90.036
G1 X56.752 Y85.281 E.2003
G1 X56.689 Y85.751
G1 X61.563 Y90.625 E.20532
G1 X61.796 Y91.391
G1 X56.631 Y86.227 E.21757
; WIPE_START
M204 S6000
G1 X58.045 Y87.641 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X65.627 Y88.513 Z1.4 F42000
G1 X68.288 Y88.818 Z1.4
G1 Z1
G1 E.8 F1800
G1 F6364.704
M204 S2000
G1 X101.147 Y121.678 E1.38419
G1 X100.751 Y121.815
G1 X68.461 Y89.525 E1.36017
G1 X68.492 Y90.089
G1 X100.349 Y121.946 E1.34198
G1 X99.945 Y122.075
G1 X68.446 Y90.576 E1.32688
G1 X68.345 Y91.009
G1 X99.536 Y122.2 E1.3139
G1 X99.122 Y122.319
G1 X68.202 Y91.398 E1.30253
G1 X68.022 Y91.752
G1 X98.704 Y122.434 E1.29246
G1 X98.282 Y122.545
G1 X67.811 Y92.075 E1.28354
G1 X67.57 Y92.367
G1 X97.853 Y122.65 E1.27564
G1 X97.422 Y122.752
G1 X67.3 Y92.63 E1.26888
G1 X67.001 Y92.864
G1 X96.985 Y122.848 E1.26308
G1 X96.543 Y122.939
G1 X66.671 Y93.068 E1.25832
G1 X66.31 Y93.239
G1 X96.095 Y123.025 E1.2547
G1 X95.642 Y123.105
G1 X65.91 Y93.373 E1.25245
G1 X65.466 Y93.463
G1 X95.183 Y123.179 E1.25178
G1 X94.719 Y123.249
G1 X64.964 Y93.494 E1.25341
G1 X64.374 Y93.437
G1 X94.249 Y123.312 E1.25847
G1 X93.772 Y123.368
G1 X63.609 Y93.205 E1.27062
; WIPE_START
M204 S6000
G1 X65.023 Y94.619 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X59.453 Y89.401 Z1.4 F42000
G1 X56.579 Y86.709 Z1.4
G1 Z1
G1 E.8 F1800
G1 F6364.704
M204 S2000
G1 X93.291 Y123.421 E1.54648
G1 X92.803 Y123.465
G1 X56.536 Y87.199 E1.5277
G1 X56.497 Y87.693
G1 X92.307 Y123.503 E1.50846
G1 X91.804 Y123.533
G1 X56.467 Y88.196 E1.48859
G1 X56.443 Y88.705
M73 P92 R1
G1 X91.293 Y123.556 E1.46807
G1 X90.778 Y123.573
G1 X56.427 Y89.222 E1.44703
G1 X56.42 Y89.749
G1 X90.252 Y123.581 E1.42517
G1 X89.718 Y123.58
G1 X56.42 Y90.282 E1.40263
G1 X56.428 Y90.823
G1 X89.177 Y123.572 E1.37953
G1 X88.625 Y123.554
G1 X56.446 Y91.375 E1.35553
G1 X56.474 Y91.935
G1 X88.065 Y123.526 E1.33075
G1 X87.494 Y123.489
G1 X56.511 Y92.506 E1.30513
G1 X56.56 Y93.089
G1 X86.911 Y123.439 E1.2785
G1 X86.319 Y123.38
G1 X56.622 Y93.684 E1.25095
G1 X56.693 Y94.288
G1 X85.711 Y123.306 E1.22238
G1 X85.094 Y123.222
G1 X56.778 Y94.906 E1.1928
G1 X56.879 Y95.54
G1 X84.461 Y123.122 E1.16188
G1 X83.813 Y123.007
G1 X56.993 Y96.187 E1.12979
G1 X57.125 Y96.852
G1 X83.146 Y122.874 E1.09614
G1 X82.465 Y122.726
G1 X57.275 Y97.536 E1.06109
G1 X57.444 Y98.238
G1 X81.762 Y122.556 E1.02436
G1 X81.037 Y122.364
G1 X57.636 Y98.963 E.98576
G1 X57.854 Y99.714
G1 X80.286 Y122.147 E.94495
G1 X79.507 Y121.901
G1 X58.099 Y100.493 E.9018
G1 X58.378 Y101.305
G1 X78.695 Y121.622 E.85585
G1 X77.844 Y121.305
G1 X58.695 Y102.156 E.80664
G1 X59.06 Y103.054
G1 X76.948 Y120.942 E.75351
G1 X75.993 Y120.52
G1 X59.477 Y104.004 E.6957
M73 P93 R1
G1 X59.968 Y105.028
G1 X74.971 Y120.032 E.63201
; WIPE_START
M204 S6000
G1 X73.557 Y118.617 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X73.847 Y119.44 Z1.4 F42000
G1 Z1
G1 E.8 F1800
G1 F6364.704
M204 S2000
G1 X60.555 Y106.148 E.55992
; WIPE_START
M204 S6000
G1 X61.969 Y107.563 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X61.284 Y107.411 Z1.4 F42000
G1 Z1
G1 E.8 F1800
G1 F6364.704
M204 S2000
G1 X72.589 Y118.716 E.47624
; WIPE_START
M204 S6000
G1 X71.175 Y117.302 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X71.095 Y117.755 Z1.4 F42000
G1 Z1
G1 E.8 F1800
G1 F6364.704
M204 S2000
G1 X62.245 Y108.905 E.37283
; WIPE_START
M204 S6000
G1 X63.659 Y110.319 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X63.753 Y110.946 Z1.4 F42000
G1 Z1
G1 E.8 F1800
G1 F6364.704
M204 S2000
G1 X69.063 Y116.257 E.2237
; WIPE_START
M204 S6000
G1 X67.649 Y114.842 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X74.669 Y111.846 Z1.4 F42000
G1 X110.621 Y96.5 Z1.4
G1 Z1
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.161241
G1 F15000
M204 S6000
G1 X110.493 Y96.534 E.00124
G1 X110.466 Y96.507 E.00036
G1 X110.5 Y96.379 E.00124
; WIPE_START
G1 X110.466 Y96.507 E-.33211
G1 X110.493 Y96.534 E-.09581
G1 X110.621 Y96.5 E-.33209
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X116.353 Y91.461 Z1.4 F42000
G1 X123.267 Y85.383 Z1.4
G1 Z1
G1 E.8 F1800
; LINE_WIDTH: 0.0998623
G1 F15000
M204 S6000
G1 X123.155 Y85.161 E.00112
; WIPE_START
G1 X123.267 Y85.383 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X122.016 Y79.864 Z1.4 F42000
G1 Z1
G1 E.8 F1800
; LINE_WIDTH: 0.195359
G1 F15000
M204 S6000
G1 X121.837 Y79.571 E.00414
; WIPE_START
G1 X122.016 Y79.864 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X121.455 Y78.232 Z1.4 F42000
G1 Z1
G1 E.8 F1800
; LINE_WIDTH: 0.206171
G1 F14701.337
M204 S6000
G1 X121.242 Y77.907 E.00502
; WIPE_START
G1 X121.455 Y78.232 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X120.721 Y76.434 Z1.4 F42000
G1 Z1
G1 E.8 F1800
; LINE_WIDTH: 0.109156
G1 F15000
M204 S6000
G1 X120.651 Y76.332 E.00065
; LINE_WIDTH: 0.15112
G1 X120.581 Y76.231 E.00105
; LINE_WIDTH: 0.193116
G1 X120.511 Y76.129 E.00146
G1 X120.538 Y75.983 E.00176
; WIPE_START
G1 X120.511 Y76.129 E-.41538
G1 X120.581 Y76.231 E-.34462
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X119.721 Y74.367 Z1.4 F42000
G1 Z1
G1 E.8 F1800
; LINE_WIDTH: 0.107567
G1 F15000
M204 S6000
G1 X119.631 Y74.245 E.00077
; LINE_WIDTH: 0.150377
G1 X119.508 Y74.079 E.00176
; LINE_WIDTH: 0.197204
G1 X119.384 Y73.913 E.00252
M204 S10000
G1 X119.062 Y73.173 F42000
; LINE_WIDTH: 0.110064
G1 F15000
M204 S6000
G1 X118.95 Y73.029 E.00097
; LINE_WIDTH: 0.154349
G1 X118.838 Y72.884 E.00161
; LINE_WIDTH: 0.208326
G1 F14509.827
G2 X118.654 Y72.649 I-11.854 J9.06 E.00391
M204 S10000
G1 X118.219 Y71.797 F42000
; LINE_WIDTH: 0.105753
G1 F15000
M204 S6000
G1 X118.105 Y71.656 E.0009
; LINE_WIDTH: 0.141418
G1 X117.99 Y71.516 E.00141
; LINE_WIDTH: 0.177082
G1 X117.876 Y71.375 E.00192
; LINE_WIDTH: 0.212852
G1 F14123.356
G1 X117.695 Y71.156 E.00381
; WIPE_START
G1 X117.876 Y71.375 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X117.026 Y70.07 Z1.4 F42000
M73 P94 R1
G1 Z1
G1 E.8 F1800
; LINE_WIDTH: 0.104816
G1 F15000
M204 S6000
G1 X116.864 Y69.883 E.00121
; LINE_WIDTH: 0.138805
G1 X116.702 Y69.695 E.00188
; LINE_WIDTH: 0.169888
G1 X116.557 Y69.53 E.0022
; LINE_WIDTH: 0.198116
G1 X116.412 Y69.366 E.00269
; LINE_WIDTH: 0.22527
G1 F13161.547
G1 X116.197 Y69.124 E.00466
; WIPE_START
G1 X116.412 Y69.366 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X111.028 Y63.956 Z1.4 F42000
G1 X110.874 Y63.801 Z1.4
G1 Z1
G1 E.8 F1800
; LINE_WIDTH: 0.216997
G1 F13787.011
M204 S6000
G1 X110.537 Y63.502 E.0062
; LINE_WIDTH: 0.178884
G1 F15000
G1 X110.348 Y63.338 E.00268
; LINE_WIDTH: 0.144653
G1 X110.16 Y63.173 E.00201
; LINE_WIDTH: 0.106877
G2 X109.93 Y62.974 I-9.153 J10.313 E.00154
; WIPE_START
G1 X110.16 Y63.173 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X108.844 Y62.305 Z1.4 F42000
G1 Z1
G1 E.8 F1800
; LINE_WIDTH: 0.213024
G1 F14109.063
M204 S6000
G1 X108.627 Y62.125 E.00379
; LINE_WIDTH: 0.177398
G1 F15000
G1 X108.487 Y62.012 E.00191
; LINE_WIDTH: 0.141703
G1 X108.347 Y61.898 E.00141
; LINE_WIDTH: 0.106008
G1 X108.207 Y61.785 E.0009
M204 S10000
G1 X107.35 Y61.344 F42000
; LINE_WIDTH: 0.223318
G1 F13303.917
M204 S6000
G1 X107.26 Y61.274 E.00162
; LINE_WIDTH: 0.202263
G1 F15000
G1 X107.143 Y61.183 E.00186
; LINE_WIDTH: 0.165306
G1 X107.027 Y61.093 E.00143
; LINE_WIDTH: 0.128349
G1 X106.91 Y61.002 E.001
; LINE_WIDTH: 0.0990184
G1 X106.827 Y60.939 E.00047
M204 S10000
G1 X106.087 Y60.616 F42000
; LINE_WIDTH: 0.197191
G1 F15000
M204 S6000
G1 X105.921 Y60.492 E.00252
; LINE_WIDTH: 0.15037
G1 X105.755 Y60.369 E.00176
; LINE_WIDTH: 0.107566
G1 X105.633 Y60.279 E.00077
M204 S10000
G1 X104.967 Y60.029 F42000
; LINE_WIDTH: 0.195479
G1 F15000
M204 S6000
G1 X104.831 Y59.933 E.002
; LINE_WIDTH: 0.152558
G1 X104.696 Y59.837 E.00144
; LINE_WIDTH: 0.109637
G1 X104.561 Y59.74 E.00088
; WIPE_START
G1 X104.696 Y59.837 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X102.992 Y59.122 Z1.4 F42000
G1 Z1
G1 E.8 F1800
; LINE_WIDTH: 0.191347
G1 F15000
M204 S6000
G1 X102.641 Y58.885 E.00497
; WIPE_START
G1 X102.992 Y59.122 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X97.517 Y64.441 Z1.4 F42000
G1 X58.758 Y102.093 Z1.4
G1 Z1
G1 E.8 F1800
; LINE_WIDTH: 0.206081
G1 F14709.425
M204 S6000
G1 X58.545 Y101.768 E.00501
; WIPE_START
G1 X58.758 Y102.093 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X59.539 Y103.942 Z1.4 F42000
G1 Z1
G1 E.8 F1800
; LINE_WIDTH: 0.192418
G1 F15000
M204 S6000
G1 X59.453 Y103.817 E.0018
; LINE_WIDTH: 0.150698
G1 X59.366 Y103.692 E.0013
; LINE_WIDTH: 0.108979
G1 X59.279 Y103.566 E.00079
; WIPE_START
G1 X59.366 Y103.692 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X60.616 Y106.087 Z1.4 F42000
G1 Z1
G1 E.8 F1800
; LINE_WIDTH: 0.197189
G1 F15000
M204 S6000
G1 X60.492 Y105.921 E.00252
; LINE_WIDTH: 0.15032
G1 X60.369 Y105.755 E.00176
; LINE_WIDTH: 0.107531
G1 X60.279 Y105.634 E.00077
; WIPE_START
G1 X60.369 Y105.755 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X61.345 Y107.35 Z1.4 F42000
G1 Z1
G1 E.8 F1800
; LINE_WIDTH: 0.223323
G1 F13303.561
M204 S6000
G1 X61.274 Y107.26 E.00162
; LINE_WIDTH: 0.198605
G1 F15000
G1 X61.162 Y107.116 E.00225
; LINE_WIDTH: 0.154331
G1 X61.051 Y106.971 E.00161
; LINE_WIDTH: 0.110058
G1 X60.939 Y106.827 E.00097
; WIPE_START
G1 X61.051 Y106.971 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X62.305 Y108.844 Z1.4 F42000
G1 Z1
G1 E.8 F1800
; LINE_WIDTH: 0.21301
G1 F14110.191
M204 S6000
G1 X62.126 Y108.627 E.00379
; LINE_WIDTH: 0.177401
G1 F15000
G1 X62.012 Y108.487 E.00191
; LINE_WIDTH: 0.141711
G1 X61.899 Y108.347 E.00141
; LINE_WIDTH: 0.10602
G1 X61.785 Y108.208 E.0009
; WIPE_START
G1 X61.899 Y108.347 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X63.813 Y110.886 Z1.4 F42000
G1 Z1
G1 E.8 F1800
; LINE_WIDTH: 0.22541
G1 F13151.407
M204 S6000
G1 X63.588 Y110.634 E.00487
; LINE_WIDTH: 0.197974
G1 F15000
G1 X63.443 Y110.469 E.00269
; LINE_WIDTH: 0.169756
G1 X63.298 Y110.305 E.0022
; LINE_WIDTH: 0.138688
G1 X63.136 Y110.118 E.00187
; LINE_WIDTH: 0.104777
G1 X62.974 Y109.931 E.00121
; WIPE_START
G1 X63.136 Y110.118 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X68.543 Y115.505 Z1.4 F42000
G1 X70.068 Y117.024 Z1.4
G1 Z1
G1 E.8 F1800
; LINE_WIDTH: 0.10138
G1 F15000
M204 S6000
G1 X69.917 Y116.895 E.00092
; LINE_WIDTH: 0.139013
G1 X69.641 Y116.653 E.00279
; LINE_WIDTH: 0.18786
G1 X69.365 Y116.411 E.00421
; LINE_WIDTH: 0.225297
G1 F13159.554
G1 X69.123 Y116.196 E.00465
; WIPE_START
G1 X69.365 Y116.411 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X71.793 Y118.215 Z1.4 F42000
G1 Z1
G1 E.8 F1800
; LINE_WIDTH: 0.106013
G1 F15000
M204 S6000
G1 X71.653 Y118.101 E.0009
; LINE_WIDTH: 0.141717
G1 X71.513 Y117.988 E.00141
; LINE_WIDTH: 0.177422
G1 X71.373 Y117.874 E.00191
; LINE_WIDTH: 0.213024
G1 F14109.063
G1 X71.156 Y117.695 E.00379
; WIPE_START
G1 X71.373 Y117.874 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X73.173 Y119.061 Z1.4 F42000
G1 Z1
G1 E.8 F1800
; LINE_WIDTH: 0.110038
G1 F15000
M204 S6000
G1 X73.029 Y118.95 E.00097
; LINE_WIDTH: 0.154274
G1 X72.884 Y118.838 E.00161
; LINE_WIDTH: 0.208045
G1 F14534.46
G3 X72.65 Y118.655 I11.121 J-14.517 E.00387
; WIPE_START
G1 X72.884 Y118.838 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X74.366 Y119.72 Z1.4 F42000
G1 Z1
G1 E.8 F1800
; LINE_WIDTH: 0.108624
G1 F15000
M204 S6000
G1 X74.246 Y119.632 E.00077
; LINE_WIDTH: 0.149552
G1 X74.127 Y119.544 E.00125
; LINE_WIDTH: 0.182881
G1 X74.017 Y119.461 E.00151
; LINE_WIDTH: 0.208632
G1 F14483.006
G1 X73.908 Y119.379 E.00179
; WIPE_START
G1 X74.017 Y119.461 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X75.442 Y120.262 Z1.4 F42000
G1 Z1
G1 E.8 F1800
; LINE_WIDTH: 0.101678
G1 F15000
M204 S6000
G1 X75.367 Y120.209 E.00043
; LINE_WIDTH: 0.128688
M73 P94 R0
G1 X75.292 Y120.156 E.00062
; LINE_WIDTH: 0.160924
G1 X75.163 Y120.063 E.00149
; LINE_WIDTH: 0.198364
G1 X75.033 Y119.97 E.00196
; WIPE_START
G1 X75.163 Y120.063 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X77.359 Y121.114 Z1.4 F42000
G1 Z1
G1 E.8 F1800
; LINE_WIDTH: 0.191199
G1 F15000
M204 S6000
G1 X77.01 Y120.879 E.00493
; WIPE_START
G1 X77.359 Y121.114 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X80.148 Y114.009 Z1.4 F42000
G1 X87.477 Y95.333 Z1.4
G1 Z1
G1 E.8 F1800
; LINE_WIDTH: 0.202125
G1 F15000
M204 S6000
G1 X87.365 Y95.252 E.00174
; LINE_WIDTH: 0.171447
G1 X87.25 Y95.169 E.00144
; LINE_WIDTH: 0.138843
G1 X87.142 Y95.087 E.00103
; LINE_WIDTH: 0.105051
G1 X87.034 Y95.005 E.00067
; WIPE_START
G1 X87.142 Y95.087 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X88.324 Y95.656 Z1.4 F42000
G1 Z1
G1 E.8 F1800
; LINE_WIDTH: 0.0996472
G1 F15000
M204 S6000
G3 X88.032 Y95.472 I6.3 J-10.324 E.00154
M204 S10000
G1 X88.404 Y95.576 F42000
; LINE_WIDTH: 0.107328
G1 F15000
M204 S6000
G1 X88.169 Y95.634 E.00124
; WIPE_START
G1 X88.404 Y95.576 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X89.605 Y95.877 Z1.4 F42000
G1 Z1
G1 E.8 F1800
; LINE_WIDTH: 0.111922
G1 F15000
M204 S6000
G3 X89.405 Y95.782 I3.428 J-7.497 E.00121
; WIPE_START
G1 X89.605 Y95.877 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X93.904 Y89.57 Z1.4 F42000
G1 X95.332 Y87.475 Z1.4
G1 Z1
G1 E.8 F1800
; LINE_WIDTH: 0.197631
G1 F15000
M204 S6000
G1 X95.237 Y87.344 E.00198
; LINE_WIDTH: 0.160382
G1 X95.14 Y87.211 E.00153
; LINE_WIDTH: 0.128145
G1 X95.072 Y87.122 E.00076
; LINE_WIDTH: 0.101499
G1 X95.003 Y87.033 E.00052
; WIPE_START
G1 X95.072 Y87.122 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X92.966 Y84.995 Z1.4 F42000
G1 Z1
G1 E.8 F1800
; LINE_WIDTH: 0.105035
G1 F15000
M204 S6000
G1 X92.858 Y84.913 E.00066
; LINE_WIDTH: 0.139132
G1 X92.748 Y84.829 E.00105
; LINE_WIDTH: 0.171691
G1 X92.635 Y84.748 E.00141
; LINE_WIDTH: 0.2021
G1 X92.522 Y84.667 E.00174
; WIPE_START
G1 X92.635 Y84.748 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X91.227 Y84.316 Z1.4 F42000
G1 Z1
G1 E.8 F1800
; LINE_WIDTH: 0.146321
G1 F15000
M204 S6000
G1 X90.991 Y84.19 E.00219
M204 S10000
G1 X90.066 Y84.201 F42000
; LINE_WIDTH: 0.11735
G1 F15000
M204 S6000
G1 X89.859 Y84.116 E.00132
; WIPE_START
G1 X90.066 Y84.201 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X84.524 Y88.043 Z1.4 F42000
G1 Z1
G1 E.8 F1800
; LINE_WIDTH: 0.0947825
G1 F15000
M204 S6000
G1 X84.441 Y88.173 E.00063
; WIPE_START
G1 X84.524 Y88.043 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X84.316 Y91.227 Z1.4 F42000
G1 Z1
G1 E.8 F1800
; LINE_WIDTH: 0.11557
G1 F15000
M204 S6000
G1 X84.19 Y90.99 E.00154
; WIPE_START
G1 X84.316 Y91.227 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X84.997 Y92.968 Z1.4 F42000
G1 Z1
G1 E.8 F1800
; LINE_WIDTH: 0.102957
G1 F15000
M204 S6000
G1 X84.923 Y92.871 E.00058
; LINE_WIDTH: 0.13284
G1 X84.846 Y92.771 E.00089
; LINE_WIDTH: 0.165077
G1 X84.757 Y92.648 E.00146
; LINE_WIDTH: 0.199068
G1 X84.668 Y92.525 E.00187
; WIPE_START
G1 X84.757 Y92.648 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X77.331 Y90.886 Z1.4 F42000
G1 X68.351 Y88.756 Z1.4
G1 Z1
G1 E.8 F1800
; LINE_WIDTH: 0.20002
G1 F15000
M204 S6000
G1 X68.285 Y88.654 E.0015
; LINE_WIDTH: 0.174603
G1 X68.232 Y88.577 E.00097
; LINE_WIDTH: 0.139764
G1 X68.178 Y88.498 E.00073
; LINE_WIDTH: 0.105198
G1 X68.103 Y88.394 E.00064
M204 S10000
G1 X68.529 Y89.457 F42000
; LINE_WIDTH: 0.141587
G1 F15000
M204 S6000
G1 X68.405 Y89.223 E.00207
; WIPE_START
G1 X68.529 Y89.457 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X64.306 Y93.505 Z1.4 F42000
G1 Z1
G1 E.8 F1800
; LINE_WIDTH: 0.11371
G1 F15000
M204 S6000
G1 X64.056 Y93.363 E.00161
M204 S10000
G1 X64.388 Y93.423 F42000
; LINE_WIDTH: 0.135136
G1 F15000
M204 S6000
G1 X64.161 Y93.49 E.00173
M204 S10000
G1 X63.547 Y93.267 F42000
; LINE_WIDTH: 0.20944
G1 F14412.735
M204 S6000
G1 X63.455 Y93.203 E.00146
; LINE_WIDTH: 0.191197
G1 F15000
G1 X63.386 Y93.153 E.001
; LINE_WIDTH: 0.164114
G1 X63.315 Y93.101 E.00085
; LINE_WIDTH: 0.128106
G1 X63.18 Y92.998 E.00114
; LINE_WIDTH: 0.0969907
G1 X63.099 Y92.932 E.00045
M204 S10000
G1 X62.068 Y91.902 F42000
; LINE_WIDTH: 0.102981
G1 F15000
M204 S6000
G1 X61.972 Y91.781 E.00073
; LINE_WIDTH: 0.141424
G1 X61.869 Y91.645 E.00133
; LINE_WIDTH: 0.186916
G1 X61.783 Y91.525 E.00169
G1 X61.808 Y91.379 E.00168
; WIPE_START
G1 X61.783 Y91.525 E-.37879
G1 X61.869 Y91.645 E-.38121
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X66.606 Y86.897 Z1.4 F42000
G1 Z1
G1 E.8 F1800
; LINE_WIDTH: 0.100263
G1 F15000
M204 S6000
G1 X66.525 Y86.838 E.00046
; LINE_WIDTH: 0.129336
G1 X66.448 Y86.785 E.00064
; LINE_WIDTH: 0.173808
G2 X66.245 Y86.647 I-5.074 J7.267 E.00254
M204 S10000
G1 X66.19 Y86.777 F42000
; LINE_WIDTH: 0.104749
G1 F15000
M204 S6000
G1 X66.494 Y86.905 E.00161
G3 X61.568 Y90.181 I-1.494 J3.094 E.07065
G1 X61.563 Y90.014 E.00082
G3 X66.134 Y86.756 I3.436 J-.014 E.03208
; CHANGE_LAYER
; Z_HEIGHT: 1.2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15000
G1 X66.494 Y86.905 E-.14793
G1 X66.783 Y87.062 E-.12493
G1 X67.056 Y87.246 E-.12531
G1 X67.323 Y87.467 E-.13147
G1 X67.554 Y87.7 E-.12473
G1 X67.729 Y87.916 E-.10563
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 6/8
; update layer progress
M73 L6
M991 S0 P5 ;notify layer change
M106 S229.5
; OBJECT_ID: 15
M204 S10000
G17
G3 Z1.4 I-.194 J1.201 P1  F42000
G1 X119.21 Y96.21 Z1.4
G1 Z1.2
G1 E.8 F1800
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1200
M204 S5000
G1 X110.79 Y96.21 E.2508
G1 X110.79 Y83.79 E.36995
G1 X119.21 Y83.79 E.2508
G1 X119.21 Y96.15 E.36816
; WIPE_START
G1 F6364.704
M204 S6000
G1 X117.21 Y96.164 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X118.852 Y88.71 Z1.6 F42000
G1 X120.14 Y82.86 Z1.6
G1 Z1.2
G1 E.8 F1800
G1 F1200
M204 S5000
G1 X120.14 Y97.14 E.42535
G1 X109.86 Y97.14 E.30621
G1 X109.86 Y82.86 E.42535
G1 X120.08 Y82.86 E.30442
; WIPE_START
G1 F6364.704
M204 S6000
G1 X120.088 Y84.86 E-.76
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




G1 X119.675 Y84.86 F42000
G1 Z1.2
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.58086
G1 F1200
M204 S6000
G1 X119.675 Y96.406 E.49063
; LINE_WIDTH: 0.634699
G1 X119.629 Y96.629 E.01064
G1 X119.517 Y96.652 E.00532
; LINE_WIDTH: 0.603935
G1 X119.406 Y96.675 E.00504
; LINE_WIDTH: 0.58086
G1 X110.594 Y96.675 E.37445
; LINE_WIDTH: 0.634699
G1 X110.371 Y96.629 E.01064
G1 X110.348 Y96.517 E.00532
; LINE_WIDTH: 0.603935
G1 X110.325 Y96.406 E.00504
; LINE_WIDTH: 0.581063
G1 X110.325 Y83.594 E.54463
G1 X110.348 Y83.483 E.00484
; LINE_WIDTH: 0.650078
G1 X110.371 Y83.371 E.00546
; LINE_WIDTH: 0.650085
G1 X110.483 Y83.348 E.00546
; LINE_WIDTH: 0.603935
G1 X110.594 Y83.325 E.00504
; LINE_WIDTH: 0.58086
G1 X119.406 Y83.325 E.37445
; LINE_WIDTH: 0.634699
G1 X119.629 Y83.371 E.01064
G1 X119.652 Y83.483 E.00532
; LINE_WIDTH: 0.603935
G1 X119.675 Y83.594 E.00504
; LINE_WIDTH: 0.58086
G1 X119.675 Y84.8 E.05125
; WIPE_START
G1 F4461.464
G1 X119.675 Y86.8 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X112.083 Y87.589 Z1.6 F42000
G1 X63.219 Y92.67 Z1.6
G1 Z1.2
G1 E.8 F1800
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1200
M204 S5000
M73 P95 R0
G1 X62.98 Y92.494 E.00883
G3 X64.832 Y86.794 I2.02 J-2.494 E.23026
G1 X64.99 Y86.79 E.0047
G3 X63.269 Y92.702 I.01 J3.21 E.3551
M204 S250
G1 X62.686 Y93.431 F42000
G1 F1200
M204 S5000
G3 X65.015 Y85.86 I2.314 J-3.432 E.31463
G1 X65.217 Y85.866 E.00602
G3 X62.736 Y93.464 I-.217 J4.134 E.45224
M204 S10000
G1 X62.974 Y93.065 F42000
; FEATURE: Gap infill
; LINE_WIDTH: 0.580458
G1 F1200
M204 S6000
G1 X62.966 Y93.06 E.00038
G3 X61.326 Y90.023 I2.034 J-3.06 E.15259
G1 X61.325 Y90.01 E.00057
G1 X61.329 Y89.846 E.00694
G3 X63.273 Y93.243 I3.671 J.154 E.80509
G1 X63.025 Y93.096 E.01225
; CHANGE_LAYER
; Z_HEIGHT: 1.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F4464.804
G1 X62.966 Y93.06 E-.02617
G1 X62.682 Y92.851 E-.13423
G1 X62.408 Y92.605 E-.13975
G1 X62.167 Y92.341 E-.13584
G1 X61.95 Y92.049 E-.13825
G1 X61.76 Y91.734 E-.13988
G1 X61.708 Y91.625 E-.04588
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 7/8
; update layer progress
M73 L7
M991 S0 P6 ;notify layer change
; OBJECT_ID: 15
M204 S10000
G17
G3 Z1.6 I-.097 J1.213 P1  F42000
G1 X119.21 Y96.21 Z1.6
G1 Z1.4
G1 E.8 F1800
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1200
M204 S5000
G1 X110.79 Y96.21 E.2508
G1 X110.79 Y83.79 E.36995
G1 X119.21 Y83.79 E.2508
G1 X119.21 Y96.15 E.36816
; WIPE_START
G1 F6364.704
M204 S6000
G1 X117.21 Y96.164 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X118.852 Y88.71 Z1.8 F42000
G1 X120.14 Y82.86 Z1.8
G1 Z1.4
G1 E.8 F1800
G1 F1200
M204 S5000
G1 X120.14 Y97.14 E.42535
G1 X109.86 Y97.14 E.30621
G1 X109.86 Y82.86 E.42535
G1 X120.08 Y82.86 E.30442
; WIPE_START
G1 F6364.704
M204 S6000
G1 X120.088 Y84.86 E-.76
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




G1 X119.675 Y84.86 F42000
G1 Z1.4
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.58086
G1 F1200
M204 S6000
G1 X119.675 Y96.406 E.49063
; LINE_WIDTH: 0.634699
G1 X119.629 Y96.629 E.01064
G1 X119.517 Y96.652 E.00532
; LINE_WIDTH: 0.603935
G1 X119.406 Y96.675 E.00504
; LINE_WIDTH: 0.58086
G1 X110.594 Y96.675 E.37445
; LINE_WIDTH: 0.634699
G1 X110.371 Y96.629 E.01064
G1 X110.348 Y96.517 E.00532
; LINE_WIDTH: 0.603935
G1 X110.325 Y96.406 E.00504
; LINE_WIDTH: 0.581063
G1 X110.325 Y83.594 E.54463
G1 X110.348 Y83.483 E.00484
; LINE_WIDTH: 0.650078
G1 X110.371 Y83.371 E.00546
; LINE_WIDTH: 0.650085
G1 X110.483 Y83.348 E.00546
; LINE_WIDTH: 0.603935
G1 X110.594 Y83.325 E.00504
; LINE_WIDTH: 0.58086
G1 X119.406 Y83.325 E.37445
; LINE_WIDTH: 0.634699
G1 X119.629 Y83.371 E.01064
G1 X119.652 Y83.483 E.00532
; LINE_WIDTH: 0.603935
G1 X119.675 Y83.594 E.00504
; LINE_WIDTH: 0.58086
G1 X119.675 Y84.8 E.05125
; WIPE_START
G1 F4461.464
G1 X119.675 Y86.8 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
M73 P96 R0
G1 X112.083 Y87.586 Z1.8 F42000
G1 X63.188 Y92.647 Z1.8
G1 Z1.4
G1 E.8 F1800
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1200
M204 S5000
G1 X62.97 Y92.485 E.00808
G3 X64.832 Y86.794 I2.03 J-2.486 E.22985
G1 X64.988 Y86.79 E.00465
G3 X63.237 Y92.681 I.012 J3.21 E.3563
; WIPE_START
G1 F6364.704
M204 S6000
G1 X62.97 Y92.485 E-.12588
G1 X62.74 Y92.28 E-.11716
G1 X62.532 Y92.053 E-.11699
G1 X62.34 Y91.797 E-.12148
G1 X62.102 Y91.38 E-.18248
G1 X62.004 Y91.147 E-.09602
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X63.235 Y93.743 Z1.8 F42000
G1 Z1.4
G1 E.8 F1800
G1 F1200
M204 S5000
G3 X65.008 Y85.86 I1.766 J-3.744 E.33325
G1 X65.217 Y85.866 E.00622
G3 X63.289 Y93.768 I-.217 J4.134 E.43344
M204 S10000
G1 X63.488 Y93.345 F42000
; FEATURE: Gap infill
; LINE_WIDTH: 0.580459
G1 F1200
M204 S6000
G1 X63.275 Y93.245 E.01003
G1 X62.958 Y93.055 E.01566
G1 X62.662 Y92.835 E.01564
G1 X62.401 Y92.598 E.01497
G1 X62.165 Y92.338 E.01495
G1 X61.945 Y92.042 E.01567
G1 X61.763 Y91.739 E.01499
G1 X61.605 Y91.406 E.01567
G1 X61.484 Y91.068 E.01524
G1 X61.398 Y90.726 E.01497
G1 X61.343 Y90.359 E.01572
G1 X61.325 Y90.007 E.01498
G1 X61.342 Y89.648 E.01525
G1 X61.396 Y89.283 E.01568
G1 X61.483 Y88.934 E.01527
G1 X61.605 Y88.594 E.01532
G1 X61.763 Y88.261 E.01568
G1 X61.945 Y87.958 E.01498
G1 X62.165 Y87.662 E.01566
G1 X62.401 Y87.402 E.01494
G1 X62.675 Y87.154 E.01569
G1 X62.958 Y86.945 E.01496
G1 X63.267 Y86.76 E.01528
G1 X63.594 Y86.605 E.01536
G1 X63.925 Y86.486 E.01493
G1 X64.283 Y86.396 E.01568
G1 X64.648 Y86.342 E.01568
G1 X65.007 Y86.325 E.01526
G1 X65.368 Y86.344 E.01535
G1 X65.717 Y86.396 E.01496
G1 X66.075 Y86.486 E.01571
G1 X66.406 Y86.605 E.01492
G1 X66.732 Y86.759 E.01529
G1 X67.041 Y86.944 E.01533
G1 X67.337 Y87.165 E.01567
G1 X67.598 Y87.402 E.01497
G1 X67.835 Y87.662 E.01495
G1 X68.056 Y87.959 E.01568
G1 X68.241 Y88.269 E.01535
G1 X68.395 Y88.594 E.01528
G1 X68.514 Y88.925 E.01492
G1 X68.604 Y89.283 E.01569
G1 X68.658 Y89.648 E.01566
G1 X68.675 Y90 E.01496
G1 X68.658 Y90.352 E.01497
G1 X68.604 Y90.717 E.01566
G1 X68.516 Y91.068 E.01534
G1 X68.395 Y91.405 E.01524
G1 X68.237 Y91.739 E.01569
G1 X68.056 Y92.042 E.01498
G1 X67.841 Y92.331 E.01529
G1 X67.599 Y92.598 E.01533
G1 X67.332 Y92.84 E.01529
G1 X67.042 Y93.055 E.01534
G1 X66.734 Y93.24 E.01525
G1 X66.406 Y93.395 E.01538
G1 X66.058 Y93.519 E.0157
G1 X65.717 Y93.604 E.01495
G1 X65.359 Y93.657 E.01534
G1 X65 Y93.675 E.01528
G1 X64.641 Y93.657 E.01528
G1 X64.283 Y93.604 E.01535
G1 X63.925 Y93.514 E.01569
G1 X63.594 Y93.395 E.01495
G1 X63.543 Y93.371 E.00239
; CHANGE_LAYER
; Z_HEIGHT: 1.6
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F4464.794
G1 X63.275 Y93.245 E-.1126
G1 X62.958 Y93.055 E-.14015
G1 X62.662 Y92.835 E-.14001
G1 X62.401 Y92.598 E-.13397
G1 X62.165 Y92.338 E-.13379
G1 X62.009 Y92.128 E-.09949
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 8/8
; update layer progress
M73 L8
M991 S0 P7 ;notify layer change
; OBJECT_ID: 15
M204 S10000
G17
G3 Z1.8 I-.087 J1.214 P1  F42000
G1 X119.21 Y96.21 Z1.8
G1 Z1.6
G1 E.8 F1800
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1200
M204 S5000
G1 X110.79 Y96.21 E.2508
G1 X110.79 Y83.79 E.36995
G1 X119.21 Y83.79 E.2508
G1 X119.21 Y96.15 E.36816
; WIPE_START
G1 F6364.704
M204 S6000
G1 X117.21 Y96.164 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X118.852 Y88.71 Z2 F42000
G1 X120.14 Y82.86 Z2
G1 Z1.6
G1 E.8 F1800
G1 F1200
M204 S5000
G1 X120.14 Y97.14 E.42535
G1 X109.86 Y97.14 E.30621
G1 X109.86 Y82.86 E.42535
G1 X120.08 Y82.86 E.30442
; WIPE_START
G1 F6364.704
M204 S6000
G1 X120.088 Y84.86 E-.76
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




G1 X119.675 Y84.86 F42000
G1 Z1.6
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.58086
G1 F1200
M204 S6000
G1 X119.675 Y96.406 E.49063
; LINE_WIDTH: 0.634699
G1 X119.629 Y96.629 E.01064
G1 X119.517 Y96.652 E.00532
; LINE_WIDTH: 0.603935
G1 X119.406 Y96.675 E.00504
; LINE_WIDTH: 0.58086
G1 X110.594 Y96.675 E.37445
; LINE_WIDTH: 0.634699
G1 X110.371 Y96.629 E.01064
M73 P97 R0
G1 X110.348 Y96.517 E.00532
; LINE_WIDTH: 0.603935
G1 X110.325 Y96.406 E.00504
; LINE_WIDTH: 0.581063
G1 X110.325 Y83.594 E.54463
G1 X110.348 Y83.483 E.00484
; LINE_WIDTH: 0.650078
G1 X110.371 Y83.371 E.00546
; LINE_WIDTH: 0.650085
G1 X110.483 Y83.348 E.00546
; LINE_WIDTH: 0.603935
G1 X110.594 Y83.325 E.00504
; LINE_WIDTH: 0.58086
G1 X119.406 Y83.325 E.37445
; LINE_WIDTH: 0.634699
G1 X119.629 Y83.371 E.01064
G1 X119.652 Y83.483 E.00532
; LINE_WIDTH: 0.603935
G1 X119.675 Y83.594 E.00504
; LINE_WIDTH: 0.58086
G1 X119.675 Y84.8 E.05125
; WIPE_START
G1 F4461.464
G1 X119.675 Y86.8 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X112.083 Y87.583 Z2 F42000
G1 X63.16 Y92.627 Z2
G1 Z1.6
G1 E.8 F1800
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1200
M204 S5000
G1 X63.102 Y92.588 E.00207
G3 X64.832 Y86.794 I1.897 J-2.589 E.23487
G1 X64.986 Y86.79 E.0046
G3 X63.359 Y92.758 I.014 J3.209 E.35204
G1 X63.21 Y92.66 E.00531
M204 S250
G1 X62.522 Y93.315 F42000
G1 F1200
M204 S5000
G3 X65.018 Y85.86 I2.478 J-3.316 E.30876
G1 X65.217 Y85.866 E.00593
G3 X62.57 Y93.351 I-.217 J4.134 E.45822
M204 S10000
G1 X62.831 Y92.964 F42000
; FEATURE: Gap infill
; LINE_WIDTH: 0.580458
G1 F1200
M204 S6000
G1 X62.8 Y92.943 E.0016
G3 X61.44 Y90.911 I2.199 J-2.943 E.10586
G1 X61.363 Y90.526 E.01664
G1 X61.325 Y90.01 E.02201
G3 X63.094 Y93.141 I3.674 J-.01 E.82068
G1 X62.881 Y92.998 E.0109
; close powerlost recovery
M1003 S0
; WIPE_START
G1 F4464.801
G1 X62.8 Y92.943 E-.03709
G1 X62.529 Y92.72 E-.13362
G1 X62.268 Y92.458 E-.14044
G1 X62.036 Y92.172 E-.13964
G1 X61.842 Y91.879 E-.13379
G1 X61.669 Y91.552 E-.1404
G1 X61.635 Y91.467 E-.03502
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
G1 Z2.1 F900 ; lower z a little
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

    G1 Z101.6 F600
    G1 Z99.6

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

