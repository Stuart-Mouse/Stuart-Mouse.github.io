update: {
    chain_palette := palette_id("wood");
    
    for members_of(spinners) {
        it->radius := 3.0;
        // if ui_append_to(it) {
        //     ui_range_handle(ui_id("radius"), it->radius.(float), true);
        //     ui_pop();
        // }
        
        it->cycle_time_min := 2.0;
        it->cycle_time_max := 4.0;
        it->direction      := -1;
        
        cycle_lerp := cycle_over_random(time, it->cycle_time_min, it->cycle_time_max, true, true);
        
        // 1 = clockwise only, 0 = counter-clockwise only, -1 = randomize
        direction := it->direction.(int);
        do_reverse := ifx (direction == -1) then random_bool() else direction.(bool);
        if do_reverse then cycle_lerp = 1.0 - cycle_lerp;
        
        do_movement_visualizer_chain(it.root_offset, it.offset, chain_palette, .{0.25,0.25,0.25,1});
        
        set_next_offset(it, .{sin(cycle_lerp * TAU), cos(cycle_lerp * TAU)} * it->radius.(float));
    } 
}