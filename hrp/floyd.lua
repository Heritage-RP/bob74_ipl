-- Fork patch (PATCHES.md): the look of Floyd's house (Vespucci beach) is the server's choice.
--
-- Replicated convar `bob74_ipl_floyd`: "normal" (default, as upstream: the clean furniture) or "bare"
-- (`setr bob74_ipl_floyd "bare"`: none of the game's furniture sets, only the stains on the walls and the floor). "bare"
-- is for a map that redecorates the house with its own v_int_61.ytyp: the game's clean sofa, toaster and vase would
-- otherwise stand in the middle of its decor.

HrpFloyd = {
    convar = "bob74_ipl_floyd",

    -- Entity sets shown in "bare" mode.
    bare = { "layer_wade_shit" },

    --- The look the server wants: "normal" (default, upstream) or "bare".
    --- @param getConvar fun(name: string, default: string): string
    --- @return "normal" | "bare"
    Mode = function(getConvar)
        local value = getConvar(HrpFloyd.convar, "normal")
        if value == "bare" then return "bare" end
        if value ~= "normal" and HrpLog then
            HrpLog.warn("unknown value of " .. HrpFloyd.convar .. ", the house keeps its clean furniture", { value = value })
        end
        return "normal"
    end,

    --- The entity sets of the house for client.lua: upstream's Floyd.Style.normal, or the bare ones.
    --- @param getConvar fun(name: string, default: string): string
    --- @param floyd table the Floyd object of gtav/floyd.lua
    --- @return string[]
    Style = function(getConvar, floyd)
        if HrpFloyd.Mode(getConvar) == "bare" then return HrpFloyd.bare end
        return floyd.Style.normal
    end,
}
