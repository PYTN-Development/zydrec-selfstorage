fx_version 'cerulean'
games {'gta5'}
this_is_a_map 'yes'

author 'Zydrec (original creator) & PYTN (fork author and maintainer)'
version '3.0.0'
description 'Vinewood Self Storage'

shared_script 'config.lua'

server_scripts {
    'server.lua',
    'version_check.lua'
}

client_script 'client.lua'
