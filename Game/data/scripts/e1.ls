update: {
    platform_range :: Vector2.{ 0, 3 };
    
    for left_platform, right_platform {
        cycle_lerp := cycle_over_random(time, 5, 8, true, true);
        set_next_offset(it, circle(cycle_lerp, 0) * platform_range);
    }
    
    // These fire bars behave like windshield wipers, very fun.
    for members_of(fire_bar) {
        it->min_time        := 2.0;
        it->max_time        := 4.0;
        it->travel          := 0.2;
        it->home            := 0.0;
        it->fireball_count  := 5;
        it->fireball_spread := 0.75;
        it->fireball_scale  := 1.0;
        
        cycle_lerp := cycle_over_random(time, it->min_time, it->max_time, true, true);
        offset := it->home.(float) + sin(cycle_lerp.(float) * TAU) * it->travel.(float);
        do_fire_bar(it.position, offset, it->fireball_count, it->fireball_spread, it->fireball_scale, it->fireball_spread);
    }
}