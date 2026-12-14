
return function(Commands)
    hl.on("hyprland.start", function () 
        for _, Command in pairs(Commands) do
            hl.exec_cmd(Command)
        end
    end)
end