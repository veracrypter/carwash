local Library = assert(loadstring(game:HttpGet(https://raw.githubusercontent.com/veracrypter/carwash/refs/heads/main/library.luau)))()

local window = Library:CreateWindow({
    Title = "carwash",
    Id = "demo",
    Key = Enum.KeyCode.Home,
    Accent = Color3.fromRGB(105, 236, 179)
})

local main = window:CreateTab("main")
local settings = window:CreateTab("settings")
local general = main:CreateSection("general", "left")
local actions = main:CreateSection("actions", "right")
local info = main:CreateSection("values", "right")

local status = info:Label("ready")

local enabled = general:Toggle({
    Name = "enabled",
    Flag = "enabled",
    Default = true,
    Callback = function(value)
        status:Set(value and "enabled" or "disabled")
    end
})

local amount = general:Slider({
    Name = "amount",
    Flag = "amount",
    Min = 0,
    Max = 100,
    Default = 35,
    Suffix = "%",
    Callback = function(value)
        status:Set("amount "..value)
    end
})

local mode = general:Dropdown({
    Name = "mode",
    Flag = "mode",
    Options = {"normal", "compact", "wide"},
    Default = "normal",
    Callback = function(value)
        status:Set("mode "..value)
    end
})

actions:Button({
    Name = "show values",
    Callback = function()
        status:Set((enabled:Get() and "on" or "off").." / "..amount:Get().." / "..mode:Get())
    end
})

actions:Button({
    Name = "reset",
    Callback = function()
        enabled:Set(true)
        amount:Set(35)
        mode:Set("normal")
        status:Set("reset")
    end
})

local interface = settings:CreateSection("interface", "left")
interface:Keybind({
    Name = "menu key",
    Flag = "key",
    Default = window.Key,
    Callback = function(name)
        window.Key = Enum.KeyCode[name]
    end
})

interface:Toggle({
    Name = "double size",
    Flag = "large",
    Callback = function(value)
        window:SetScale(value and 2 or 1)
    end
})

interface:Button({
    Name = "center window",
    Callback = function()
        window:Center()
    end
})

local presets = settings:CreateSection("session", "right")
local state = presets:Label("no snapshot")
local snapshot

presets:Button({
    Name = "save snapshot",
    Callback = function()
        snapshot = window:Export()
        state:Set("saved")
    end
})

presets:Button({
    Name = "load snapshot",
    Callback = function()
        if snapshot then
            window:Import(snapshot)
            state:Set("loaded")
        end
    end
})

return window
