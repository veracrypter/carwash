# carwash 


[src](https://raw.githubusercontent.com/veracrypter/carwash/refs/heads/main/library.luau) · [example](https://raw.githubusercontent.com/veracrypter/carwash/refs/heads/main/example.luau)


# slider

```lua
local amount = general:Slider({
    Name = "amount",
    Flag = "amount",
    Min = 0,
    Max = 100,
    Step = 5,
    Default = 35,
    Suffix = "%",
    Callback = function(value)
        status:Set("amount "..value.."%")
    end
})
```

# dropdown

```lua
local mode = general:Dropdown({
    Name = "mode",
    Flag = "mode",
    Options = {"normal", "compact", "wide"},
    Default = "normal",
    Callback = function(value)
        status:Set("mode "..value)
    end
})
```

# keybind

click the key field and press a key, press esc to cance

```lua
local settings = window:CreateTab("settings")
local interface = settings:CreateSection("interface", "left")

interface:Keybind({
    Name = "menu key",
    Flag = "menu_key",
    Default = window.Key,
    Callback = function(name)
        window.Key = Enum.KeyCode[name]
    end
})
```

# read and update values

`Toggle`, `Slider`, `Dropdown`, and `Keybind` return controls with `Get` and `Set`. A callback runs when the value changes while initialization and silent updates skip it

```lua
print(enabled:Get())
enabled:Set(true)
amount:Set(50, true)
print(window.Flags.amount)
```

assign a unique string to each `Flag` you want to include in a snapshot

# save and restore settings

```lua
local snapshot = window:Export()
amount:Set(75)
window:Import(snapshot)
```

`Export()` returns json `Import(json)` restores recognized flags and runs callbacks for changed values, use `Import(json, true)` to skip callbacks


## window reference

| call | effect |
| --- | --- |
| `Library:CreateWindow(options)` | creates a window, reusing an id replaces the previous window |
| `window:CreateTab(name)` | adds a tab, the first tab opens automatically |
| `tab:Select()` | opens the tab |
| `tab:CreateSection(title, side)` | adds a section to `"left"` or `"right"` the default is `"left"` |
| `window:Toggle()` | toggles visibility pass `true` to show or `false` to hide |
| `window:Center()` | centers the window |
| `window:SetScale(number)` | sets the scale between 0.5 and 2 and centers the window |
| `window:SetAccent(color)` | updates the accent using a `Color3` value |
| `window:Destroy()` | removes the window and disconnects its input handlers |

# window options

| option | default | purpose |
| --- | --- | --- |
| `Title` | `"carwash"` | text in the top bar |
| `Id` | same as `Title` | unique window identifier |
| `Key` | `Enum.KeyCode.Insert` | visibility shortcut |
| `Accent` | `Color3.fromRGB(186, 186, 186)` | toggle and slider color |
| `Scale` | `1` | initial size multiplier |
| `Parent` | `gethui()` when available, otherwise `PlayerGui` | Parent for the ScreenGui |
