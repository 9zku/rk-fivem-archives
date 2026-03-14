-- shared_script '@WaveShield/resource/include.lua'

fx_version 'cerulean'
game 'gta5'

files {
    'popcycle.dat'
}

data_file 'POPSCHED_FILE' 'popcycle.dat'

shared_scripts {
	'@ox_lib/init.lua', 
	'@es_extended/imports.lua'
}

server_scripts {
	'@oxmysql/lib/MySQL.lua',
	'src/server/*.lua',
}

client_scripts {
	'src/client/*.lua',
}

escrow_ignore {
	'config/*.lua'
}

files {
	'config/*.lua',
}

lua54 'true' 