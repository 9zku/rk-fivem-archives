return {
    enable = true,                             -- Enable or disable the job center
    
    location = vec3(-435.2392, 1098.4117, 328.7668),

    color = { r = 0, g = 150, b = 255, a = 200 }, -- Marker Color

    type = 1,                                     -- Marker Type

    blip = {
        sprite = 291,
        color = 3,
        scale = 0.8,
        name = 'City Hall - Job Center'
    },

    jobs = {
        { name = 'Unemployed', jobname = 'unemployed', description = 'Work ain\'t for everyone. Enjoy the freedom, figure things out, and choose your next move.', icon = 'briefcase' },
        { name = 'Construction', jobname = 'builder', description = 'Help build the city one brick at a time. Hard hat not optional.', icon = 'hammer' },
        { name = 'Package Deliver', jobname = 'deliverer', description = 'Pick up, drop off, repeat. The city runs on your hustle.', icon = 'truck' },
        { name = 'Garbage Man', jobname = 'garbage', description = 'Keep the streets clean and the city proud. Trash day is every day.', icon = 'trash' },
        { name = 'Treasure Hunter', jobname = 'treasure', description = 'Dig deep, search wide—gold and glory await the bold.', icon = 'gem' },
        { name = 'Electrician', jobname = 'electrician', description = 'Power the city and fix what’s fried. It’s shocking work.', icon = 'bolt' },
        { name = 'Gardener', jobname = 'gardener', description = 'Turn dirt into beauty. Plants, peace, and a little bit of sunshine.', icon = 'leaf' },
        { name = 'Trucker', jobname = 'trucker', description = 'Hit the road, haul the load, and keep the wheels turning across the country.', icon = 'truck' }
    }
}
