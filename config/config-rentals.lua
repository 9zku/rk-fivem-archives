return {
    enable = true,  -- Enable or disable the rentals feature
    
    pedModel = 'a_m_m_business_01',
    
    pedLocation = vec4(196.7984, -847.1013, 30.8265, 345.3519),

    spawnLocation = vec4(205.1577, -847.3022, 30.4925, 250.4305),

    blip = {
        sprite = 326,
        color = 3,
        scale = 0.6,
        name = 'Rentals'
    },

    rentals = {
        {
            name = 'BMX',
            model = 'bmx',
            price = 200,
        }
    }
}