-- name: HomesChatGUI
-- version: 1.0.0

local MAX_HOMES = 10

local homesMenu = ui.screen({
    title = "Homes (10 Slots)",
    init = function(s)
        local startX = math.floor((s.width - 230) / 2)
        local startY = 32

        for i = 1, MAX_HOMES do
            local rowY = startY + (i - 1) * 19

            s:button({
                text = "Home #" .. i .. " [Teleport]",
                x = startX,
                y = rowY,
                width = 120,
                height = 17,
                onClick = function()
                    chat.command("trigger home set " .. i)
                    s:close()
                end
            })

            s:button({
                text = "Set",
                x = startX + 124,
                y = rowY,
                width = 45,
                height = 17,
                onClick = function()
                    chat.command("trigger sethome set " .. i)
                    s:close()
                end
            })

            s:button({
                text = "Delete",
                x = startX + 173,
                y = rowY,
                width = 55,
                height = 17,
                onClick = function()
                    chat.command("trigger delhome set " .. i)
                    s:close()
                end
            })
        end
    end
})

commands.register("home", function(args, raw)
    local slot = tonumber(args[1])
    if slot and slot >= 1 and slot <= MAX_HOMES then
        chat.command("trigger home set " .. slot)
    else
        ui.open(homesMenu)
    end
end, "Open Homes GUI or teleport to home 1-10")

commands.register("sethome", function(args, raw)
    local slot = tonumber(args[1]) or 1
    if slot >= 1 and slot <= MAX_HOMES then
        chat.command("trigger sethome set " .. slot)
    else
        chat.print("Usage: /sethome <1-10>")
    end
end, "Set a home in slot 1-10")

commands.register("delhome", function(args, raw)
    local slot = tonumber(args[1]) or 1
    if slot >= 1 and slot <= MAX_HOMES then
        chat.command("trigger delhome set " .. slot)
    else
        chat.print("Usage: /delhome <1-10>")
    end
end, "Delete a home in slot 1-10")
