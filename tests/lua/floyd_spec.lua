-- Fork checks (PATCHES.md): the convar bob74_ipl_floyd. Run from the resource folder: lua tests/lua/floyd_spec.lua

local failures = 0
local function check(name, cond)
    if cond then io.write('ok   ', name, '\n') else failures = failures + 1; io.write('FAIL ', name, '\n') end
end

-- The game, reduced to the entity sets of the house.
local convar, active, refreshed
_G.exports = function() end
_G.GetConvar = function(name, default)
    check('reads bob74_ipl_floyd', name == 'bob74_ipl_floyd' and default == 'normal')
    return convar or default
end
_G.RefreshInterior = function() refreshed = refreshed + 1 end
_G.SetIplPropState = function(_, sets, state)
    if type(sets) ~= 'table' then sets = { sets } end
    for _, set in pairs(sets) do
        if type(set) == 'table' then SetIplPropState(nil, set, state) else active[set:lower()] = state or nil end
    end
end
local warned = {}
_G.HrpLog = { warn = function(_, attrs) warned[#warned + 1] = attrs end }

dofile('gtav/floyd.lua')
dofile('hrp/floyd.lua')

-- The active sets after the resource loads the house, the house being clean before.
local function load(value)
    convar, active, refreshed = value, { swap_clean_apt = true, layer_torture = true }, 0
    Floyd.LoadDefault()
    local names = {}
    for name in pairs(active) do names[#names + 1] = name end
    table.sort(names)
    return table.concat(names, ' ')
end

local clean = 'layer_debra_pic layer_whiskey swap_clean_apt swap_mrjam_a swap_sofa_a'
check('unset: the clean furniture, as upstream', load(nil) == clean)
check('"normal": the clean furniture', load('normal') == clean)
check('no warning for known values', #warned == 0)
check('"bare": only the stains', load('bare') == 'layer_wade_shit swap_mrjam_a')
check('the interior is refreshed', refreshed == 1)
check('unknown value: the clean furniture', load('BARE') == clean)
check('unknown value: warned once', #warned == 1 and warned[1].value == 'BARE')

local manifest = io.open('fxmanifest.lua', 'r'):read('a')
check('hrp/floyd.lua in the manifest', manifest:find('\n%s*, "hrp/floyd%.lua"') ~= nil)

if failures > 0 then io.write(failures, ' failure(s)\n'); os.exit(1) end
