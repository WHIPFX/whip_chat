fx_version 'cerulean'
game 'gta5'
lua54 'yes'

name 'whip_chat'
author 'Whippy'
description 'whip-native chat. Drop-in replacement for the stock cfx `chat` resource.'
version '1.2.2'
whip_updates 'WHIPFX/whip_chat'   -- whip_core checks this repository's releases for a newer version

-- stands in for the stock chat resource: resources that need `chat` work with it unchanged
provide 'chat'

dependency 'whip_core'
whip_requires '1.3'   -- the whip_core it is built for: the setup report flags an older one

shared_scripts {
    '@whip_core/lib/satellite.lua',
    'shared/stock_exports.lua',   -- stock chat's exports answered as exports.chat too
}

client_scripts {
    'client/main.lua',
}

server_scripts {
    'server/main.lua',
}

ui_page 'html/index.html'

files {
    'html/index.html',
    'html/css/tokens.css',   -- whip's colours and font, before chat.css
    'html/css/chat.css',
    'html/js/chat.js',
    'html/fonts/*.woff2',    -- the chat's font (Barlow)
}

-- only this resource's own page may call its NUI callbacks
nui_callback_strict_mode 'true'
