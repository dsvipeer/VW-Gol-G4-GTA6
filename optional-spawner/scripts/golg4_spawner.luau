-- Volkswagen Gol G4 spawn menu, by zVipeer
-- Open the menu with the key in lib\golg4_config.luau (comma by default) or with the "Gol G4" app on the
-- in-game phone, then choose Spawn. Needs VISE with Luau scripts, and the car itself (mods\golg4).

local DEFAULT_KEY = "COMMA"
local MODEL = "0x94F2B19ACF97833E" -- golg4
local ICON = "lib/golg4_icon.png"
local AHEAD_ON_FOOT = 6 -- metres in front of you
local AHEAD_DRIVING = 10
local LOAD_LIMIT = 20 -- seconds the car may take to load
local KEEP = 4 -- seconds the model stays loaded after the car was asked for
local CLEAR = 5 -- metres that must be free of another Gol
local APP_RETRY = 10 -- seconds between tries to add the phone app

local function log(text)
    vise.log("Gol G4 spawner: " .. text)
end

-- VISE stays silent about a key it does not know, so a slip in the config is caught here.
local KEY_NAMES = {
    "LEFT", "UP", "RIGHT", "DOWN", "INSERT", "DELETE", "HOME", "END", "PAGEUP", "PAGEDOWN", "PAUSE", "SPACE", "ENTER",
    "TAB", "BACKSPACE", "CAPSLOCK", "LSHIFT", "RSHIFT", "LCTRL", "RCTRL", "LALT", "RALT", "COMMA", "PERIOD", "SEMICOLON",
    "APOSTROPHE", "MINUS", "EQUALS", "SLASH", "BACKSLASH", "LBRACKET", "RBRACKET", "GRAVE", "MOUSE3", "MOUSE4", "MOUSE5",
    "MULTIPLY", "ADD", "SUBTRACT", "DECIMAL", "DIVIDE",
}
local function known_key(k)
    if type(k) == "number" then
        return k >= 1 and k <= 254 and k == math.floor(k)
    end
    if type(k) ~= "string" then
        return false
    end
    local name = string.upper(k)
    if #name == 1 then
        local code = string.byte(name)
        return (code >= 65 and code <= 90) or (code >= 48 and code <= 57) -- A to Z, 0 to 9
    end
    for i = 1, 24 do
        if name == "F" .. string.format("%d", i) then
            return true
        end
    end
    for i = 0, 9 do
        if name == "NUMPAD" .. string.format("%d", i) then
            return true
        end
    end
    for _, n in KEY_NAMES do
        if name == n then
            return true
        end
    end
    return false
end

local key, phone_on = DEFAULT_KEY, true
do
    local ok, config = pcall(require, "golg4_config")
    if ok and type(config) == "table" then
        if config.MENU_KEY ~= nil then
            key = config.MENU_KEY
        end
        phone_on = config.PHONE_APP ~= false
    else
        log("lib\\golg4_config.luau is missing or has a mistake, using the comma key: " .. tostring(config))
    end
    if key == "" or key == false then
        key = nil
    elseif not known_key(key) then
        log("MENU_KEY " .. tostring(key) .. " is not a key from the list, using the comma key.")
        key = DEFAULT_KEY
    end
end

local phase, waited = "idle", 0
local page = nil -- handle of the open menu
local app, next_app, tries = nil, 0, 0
local icon = nil
local generation = nil

local function call(name, sig, ...)
    local ok, a, b, c = pcall(vise.native.call, name, sig, ...)
    if not ok then
        log(name .. ": " .. tostring(a))
        return nil
    end
    return a, b, c
end

local function say(text)
    log(text)
    call("VISE::_SHOW_HINT", "buf,buf,f32,u32,u32,u32,u32->i32",
        buffer.fromstring("Gol G4\0"), buffer.fromstring(text .. "\0"), 4, 0, 0, 0, 0)
end

-- ------------------------------------------------------------ the car

local function finish()
    call("STREAMING::SET_MODEL_AS_NO_LONGER_NEEDED", "u64->", MODEL)
    phase = "idle"
end

local function spawn()
    if phase ~= "idle" then
        return
    end
    if call("STREAMING::IS_MODEL_VALID", "u64->b", MODEL) ~= true then
        say("The car is not in the game. Check s21carloader and mods\\golg4.")
        return
    end
    call("STREAMING::REQUEST_MODEL", "u64->", MODEL)
    phase = "loading"
    waited = 0
end

local function place()
    local me = call("PLAYER::PLAYER_PED_ID", "->h")
    if type(me) ~= "string" or not vise.native.handle_valid(me) then
        finish()
        return
    end
    local x, y, z = call("ENTITY::GET_ENTITY_COORDS", "h,b->v3", me, true)
    local fx, fy = call("ENTITY::GET_ENTITY_FORWARD_VECTOR", "h->v3", me)
    if type(x) ~= "number" or type(fx) ~= "number" then
        say("Could not read your position. Try again.")
        finish()
        return
    end
    local ahead = AHEAD_ON_FOOT
    if call("PED::IS_PED_IN_ANY_VEHICLE", "h,b->b", me, false) == true then
        ahead = AHEAD_DRIVING
    end
    local px, py, pz = x + fx * ahead, y + fy * ahead, z + 0.5
    local other = call("VEHICLE::GET_CLOSEST_VEHICLE", "v3,f32,u64,i32->h", px, py, pz, CLEAR, MODEL, 70)
    if type(other) == "string" and vise.native.handle_valid(other) then
        say("Another Gol is in the way. Move a little and try again.")
        finish()
        return
    end
    -- 1: the game took it, 0: busy, ask again on the next tick, anything else: refused
    local taken = call("VISE::_CREATE_VEHICLE", "u64,v3,f32->i32", MODEL, px, py, pz, math.atan2(-fx, fy))
    if taken == 0 and waited < LOAD_LIMIT then
        return
    end
    if taken == 1 then
        phase = "made"
        waited = 0
        log("car placed.")
        return
    end
    say("The game refused the car here. Try an open place.")
    finish()
end

local function step_car(dt)
    if phase == "idle" then
        return
    end
    waited += dt
    if phase == "made" then
        if waited > KEEP then
            finish()
        end
    elseif call("STREAMING::HAS_MODEL_LOADED", "u64->b", MODEL) == true then
        place()
    elseif waited > LOAD_LIMIT then
        say("The car took too long to load. Try again.")
        finish()
    end
end

-- ------------------------------------------------------------ the menu

local function close_menu()
    if page ~= nil then
        pcall(vise.gameui.page_close, page)
        page = nil
    end
end

local function open_menu()
    local ok, handle, why = pcall(vise.gameui.page, "Volkswagen Gol G4",
        "Spawn the car in front of you? Stand in an open place.", {"Spawn", "Close"}, 0, 6)
    if ok and type(handle) == "string" then
        page = handle
        return
    end
    -- the game would not show the menu: the player still gets the car
    log("menu not shown (" .. tostring(if ok then why else handle) .. "), spawning directly.")
    spawn()
end

local function step_menu()
    if page == nil then
        return
    end
    local ok, slot = pcall(vise.gameui.page_poll, page)
    if not ok or type(slot) ~= "number" then
        close_menu()
    elseif slot == 1 then
        close_menu()
        spawn()
    elseif slot > 1 then
        close_menu()
    end
end

local function key_pressed()
    if key == nil then
        return false
    end
    return vise.input.just_pressed(key) == true
end

-- ------------------------------------------------------------ the phone app

local function step_phone(dt)
    if not phone_on then
        return false
    end
    if app ~= nil then
        local ok, opened = pcall(vise.gameui.phone.app_poll, app)
        return ok and type(opened) == "number" and opened ~= 0
    end
    next_app -= dt
    if next_app > 0 then
        return false
    end
    next_app = APP_RETRY
    tries += 1
    if icon == nil then
        local ok, picture, why = pcall(vise.gameui.picture_load, ICON)
        if ok and type(picture) == "string" then
            icon = picture
        elseif tries == 1 then
            log("no icon: " .. tostring(if ok then why else picture))
        end
    end
    if icon ~= nil or tries >= 3 then
        local ok, id, why = pcall(vise.gameui.phone.app_add, "golg4_spawner", "Gol G4", icon)
        if ok and type(id) == "number" then
            app = id
            log("phone app ready.")
        elseif tries >= 6 then
            phone_on = false
            log("no phone app here: " .. tostring(if ok then why else id))
        end
    end
    return false
end

vise.on_tick(function(dt)
    if not vise.native.available() then
        return
    end
    local pressed = key_pressed()
    if type(vise.gameui) == "table" and vise.gameui.available() then
        local now = vise.gameui.generation()
        if now ~= generation then
            -- the game's screens started anew: old handles are worth nothing
            generation = now
            page, app, icon, next_app, tries = nil, nil, nil, 0, 0
        end
        local tapped = step_phone(dt)
        if page ~= nil and pressed then
            close_menu()
        elseif page == nil and phase == "idle" and (pressed or tapped) then
            open_menu()
        else
            step_menu()
        end
    elseif pressed then
        spawn()
    end
    step_car(dt)
end)

vise.on_unload(function(reason)
    if reason == "shutdown" then
        return
    end
    if type(vise.gameui) == "table" then
        close_menu()
        if app ~= nil then
            pcall(vise.gameui.phone.app_remove, app)
            app = nil
        end
    end
    if phase ~= "idle" and vise.native.available() then
        finish()
    end
end)
