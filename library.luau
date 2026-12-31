local Library = {}
local Input = game:GetService("UserInputService")
local Http = game:GetService("HttpService")
local windows = {}

local function gray(c) return Color3.fromRGB(c,c,c) end
local function rect(p,x,y,w,h,c,z,class)
    local f=Instance.new(class or "Frame")
    f.BorderSizePixel=0
    f.Size=UDim2.fromOffset(w,h)
    f.Position=UDim2.fromOffset(x,y)
    f.ZIndex=z
    if c then f.BackgroundColor3=gray(c) else f.BackgroundTransparency=1 end
    f.Parent=p
    return f
end
local font={    ["e"]={112,168,168,176},
    ["n"]={248,8,8,8,240},
    ["a"]={64,168,168,240},
    ["b"]={255,136,136,136,112},
    ["l"]={255},
    ["d"]={112,136,136,136,255},
    ["f"]={254,9,9},
    ["o"]={112,136,136,136,112},
    ["v"]={8,112,128,112,8},
    ["w"]={56,192,96,24,96,192,56},
    ["0"]={124,130,130,124},
    ["u"]={120,128,128,128,248},
    ["t"]={126,136},
    ["s"]={152,168,200},
    ["h"]={255,8,8,8,240},
    ["p"]={1016,136,136,136,112},
    ["r"]={248,16,8},
    ["j"]={520,506},
    ["c"]={112,136,136,136},
    ["i"]={250},
    ["m"]={248,8,8,240,8,8,240},
    ["x"]={136,112,112,136},
    ["k"]={255,32,48,72,128},
    ["g"]={112,648,648,648,504},
    ["y"]={8,624,384,112,8},
    [" "]={0,0,0},
    ["1"]={132,254,128},
    ["2"]={196,162,146,140},
    ["3"]={130,146,146,108},
    ["4"]={56,36,254,32},
    ["5"]={158,146,146,98},
    ["6"]={124,146,146,96},
    ["7"]={2,226,26,6},
    ["8"]={108,146,146,108},
    ["9"]={12,146,146,124},
    ["z"]={136,200,168,152},
    ["q"]={112,136,136,1016},
    [":"]={136},
    ["-"]={16,16,16},
    ["+"]={16,56,16},
    [utf8.char(1072)]={64,168,168,240},
    [utf8.char(1077)]={112,168,168,176},
    [utf8.char(1086)]={112,136,136,136,112},
    [utf8.char(1088)]={1016,136,136,136,112},
    [utf8.char(1089)]={112,136,136,136},
    [utf8.char(1091)]={8,624,384,112,8},
    [utf8.char(1093)]={136,112,112,136},
    [utf8.char(1073)]={124,148,146,98},
    [utf8.char(1074)]={248,168,168,80},
    [utf8.char(1075)]={248,8,8,8},
    [utf8.char(1076)]={384,192,184,136,248,384},
    [utf8.char(1105)]={114,168,170,176},
    [utf8.char(1078)]={136,80,32,248,32,80,136},
    [utf8.char(1079)]={136,168,168,80},
    [utf8.char(1080)]={248,64,32,16,248},
    [utf8.char(1081)]={248,66,36,18,248},
    [utf8.char(1082)]={248,32,80,136},
    [utf8.char(1083)]={128,120,8,248},
    [utf8.char(1084)]={248,16,32,16,248},
    [utf8.char(1085)]={248,32,32,32,248},
    [utf8.char(1087)]={248,8,8,8,248},
    [utf8.char(1090)]={8,8,248,8,8},
    [utf8.char(1092)]={112,136,136,136,1022,136,112},
    [utf8.char(1094)]={248,128,128,248,384},
    [utf8.char(1095)]={24,32,32,248},
    [utf8.char(1096)]={248,128,128,248,128,128,248},
    [utf8.char(1097)]={248,128,128,248,128,128,248,384},
    [utf8.char(1098)]={8,248,160,160,64},
    [utf8.char(1099)]={248,160,160,64,0,248},
    [utf8.char(1100)]={248,160,160,64},
    [utf8.char(1101)]={136,168,168,112},
    [utf8.char(1102)]={248,32,112,136,136,248},
    [utf8.char(1103)]={144,104,40,248},
    ["_"]={256,256,256,256,256},
    ["."]={192},
    ["A"]={252,18,18,18,252},
    ["B"]={254,146,146,146,108},
    ["C"]={124,130,130,130,130},
    ["D"]={254,130,130,130,124},
    ["E"]={254,146,146,130},
    ["F"]={254,18,18,2},
    ["G"]={124,130,146,146,242},
    ["H"]={254,16,16,16,254},
    ["I"]={130,254,130},
    ["J"]={64,130,130,126},
    ["K"]={254,16,40,68,130},
    ["L"]={254,128,128,128},
    ["M"]={254,4,24,4,254},
    ["N"]={254,12,16,96,254},
    ["O"]={124,130,130,130,124},
    ["P"]={254,18,18,18,12},
    ["Q"]={124,130,162,66,188},
    ["R"]={254,18,50,82,140},
    ["S"]={140,146,146,146,98},
    ["T"]={2,2,254,2,2},
    ["U"]={126,128,128,128,126},
    ["V"]={30,96,128,96,30},
    ["W"]={126,128,64,48,64,128,126},
    ["X"]={198,40,16,40,198},
    ["Y"]={6,8,240,8,6},
    ["Z"]={194,162,146,138,134},
    [utf8.char(1040)]={252,18,18,18,252},
    [utf8.char(1042)]={254,146,146,146,108},
    [utf8.char(1045)]={254,146,146,130},
    [utf8.char(1050)]={254,16,40,68,130},
    [utf8.char(1052)]={254,4,24,4,254},
    [utf8.char(1053)]={254,16,16,16,254},
    [utf8.char(1054)]={124,130,130,130,124},
    [utf8.char(1056)]={254,18,18,18,12},
    [utf8.char(1057)]={124,130,130,130,130},
    [utf8.char(1058)]={2,2,254,2,2},
    [utf8.char(1061)]={198,40,16,40,198},
    [utf8.char(1041)]={254,146,146,146,98},
    [utf8.char(1043)]={254,2,2,2},
    [utf8.char(1044)]={384,192,190,130,254,384},
    [utf8.char(1025)]={254,148,150,132},
    [utf8.char(1046)]={198,40,16,254,16,40,198},
    [utf8.char(1047)]={130,146,146,146,108},
    [utf8.char(1048)]={254,32,16,8,254},
    [utf8.char(1049)]={248,66,36,18,248},
    [utf8.char(1051)]={128,126,2,2,254},
    [utf8.char(1055)]={254,2,2,2,254},
    [utf8.char(1059)]={14,144,144,144,126},
    [utf8.char(1060)]={56,68,68,254,68,68,56},
    [utf8.char(1062)]={254,128,128,128,254,384},
    [utf8.char(1063)]={14,16,16,16,254},
    [utf8.char(1064)]={254,128,128,254,128,128,254},
    [utf8.char(1065)]={254,128,128,254,128,128,254,384},
    [utf8.char(1066)]={2,254,144,144,144,96},
    [utf8.char(1067)]={254,144,144,96,0,254},
    [utf8.char(1068)]={254,144,144,144,96},
    [utf8.char(1069)]={130,146,146,146,124},
    [utf8.char(1070)]={254,16,124,130,130,130,124},
    [utf8.char(1071)]={140,82,50,18,254},
}
font["?"]={4,2,162,10,4}
font["/"]={192,48,8,6}
font["!"]={190}
font["%"]={134,70,32,16,200,196}
font[","]={256,192}
local function width(s)
    local n=0
    for ch in s:gmatch(utf8.charpattern) do n=n+#(font[ch] or font["?"])+1 end
    return n-1
end
local function label(p,x,y,w,h,s,z)
    local base=rect(p,x,y+math.floor((h-10)/2),w,10,nil,z or 9)
    base.Name="Caption"
    local pool={}
    local last
    local function write(str)
        str=tostring(str)
        if width(str)>w then
            local used,bytes=width("..."),0
            for ch in str:gmatch(utf8.charpattern) do
                used=used+#(font[ch] or font["?"])+1
                if used>w then break end
                bytes=bytes+#ch
            end
            str=str:sub(1,bytes).."..."
        end
        if str==last then return end
        last=str
        local count,offset=0,0
        for ch in str:gmatch(utf8.charpattern) do
            local glyph=font[ch] or font["?"]
            for i,bits in ipairs(glyph) do
                local j=0
                while bits>0 do
                    if bits%2==1 then
                        local start=j
                        repeat bits=math.floor(bits/2) j=j+1 until bits%2==0
                        count=count+1
                        local pair=pool[count]
                        if not pair then
                            pair={rect(base,0,0,1,1,0,z or 9),rect(base,0,0,1,1,186,(z or 9)+1)}
                            pool[count]=pair
                        end
                        for k,f in ipairs(pair) do
                            local d=2-k
                            f.Position=UDim2.fromOffset(offset+i-1+d,start+d)
                            f.Size=UDim2.fromOffset(1,j-start)
                            f.Visible=true
                        end
                    else bits=math.floor(bits/2) j=j+1 end
                end
            end
            offset=offset+#glyph+1
        end
        for i=count+1,#pool do
            pool[i][1].Visible=false
            pool[i][2].Visible=false
        end
    end
    write(s)
    return write,base
end
local function button(p,name,x,y,w,h,fn,z)
    local b=rect(p,x,y,w,h,nil,z or 10,"TextButton")
    b.Name=name
    b.AutoButtonColor=false
    b.Text=""
    if fn then b.Activated:Connect(fn) end
    return b
end
local function parentGui()
    if type(gethui)=="function" then
        local ok,p=pcall(gethui)
        if ok and typeof(p)=="Instance" then return p end
    end
    local players=game:GetService("Players")
    while not players.LocalPlayer do players:GetPropertyChangedSignal("LocalPlayer"):Wait() end
    return players.LocalPlayer:WaitForChild("PlayerGui")
end

function Library:CreateWindow(options)
    options=options or {}
    local title=options.Title or "carwash"
    local id="carwash.library."..(options.Id or title)
    local parent=options.Parent or parentGui()
    if windows[id] then windows[id]:Destroy() end
    local old=parent:FindFirstChild(id)
    if old and old:GetAttribute("CarwashLibrary") then old:Destroy() end
    local gui=Instance.new("ScreenGui")
    gui.Name=id
    gui:SetAttribute("CarwashLibrary",true)
    gui.IgnoreGuiInset=true
    gui.ResetOnSpawn=false
    gui.DisplayOrder=5010
    gui.ZIndexBehavior=Enum.ZIndexBehavior.Global
    gui.Parent=parent
    local window={Gui=gui,Flags={},Controls={},Key=options.Key or Enum.KeyCode.Insert}
    windows[id]=window
    local connections,tabs,marks={},{},{}
    local drag,expanded,capture
    local function on(signal,fn)
        table.insert(connections,signal:Connect(fn))
    end
    local function cleanup()
        for _,c in ipairs(connections) do c:Disconnect() end
        table.clear(connections)
        if windows[id]==window then windows[id]=nil end
        drag,expanded,capture=nil,nil,nil
    end
    function window:Destroy()
        cleanup()
        gui:Destroy()
    end
    gui.Destroying:Connect(cleanup)
    local accent=options.Accent or gray(186)
    local function tint(f)
        f.BackgroundColor3=accent
        table.insert(marks,f)
        return f
    end
    function window:SetAccent(c)
        accent=c
        for _,f in ipairs(marks) do f.BackgroundColor3=c end
    end
    local win=rect(gui,0,0,390,340,0,1)
    win.Name="Window"
    win.Active=true
    local scale=Instance.new("UIScale")
    scale.Parent=win
    rect(win,1,1,388,338,29,2)
    rect(win,5,20,380,315,0,3)
    rect(win,6,21,378,313,35,4)
    local tw=math.min(width(title),100)
    label(win,380-tw,4,tw,12,title,7)
    local function place(x,y)
        local size=gui.AbsoluteSize
        win.Position=UDim2.fromOffset(math.clamp(math.round(x),0,math.max(0,size.X-390*scale.Scale)),math.clamp(math.round(y),0,math.max(0,size.Y-340*scale.Scale)))
    end
    function window:Center()
        local size=gui.AbsoluteSize
        place((size.X-390*scale.Scale)/2,(size.Y-340*scale.Scale)/2)
    end
    function window:SetScale(n)
        scale.Scale=math.clamp(n,0.5,2)
        self:Center()
    end
    window:SetScale(options.Scale or 1)
    local function dismiss()
        if expanded then expanded(false) end
        if capture then capture(nil) end
    end
    function window:Toggle(visible)
        dismiss()
        drag=nil
        if visible==nil then visible=not gui.Enabled end
        gui.Enabled=visible
    end
    local function press(b,start)
        b.InputBegan:Connect(function(o)
            local t=o.UserInputType
            if t==Enum.UserInputType.MouseButton1 or t==Enum.UserInputType.Touch then
                dismiss()
                drag={input=o,move=start(o.Position)}
            end
        end)
    end
    local handle=button(win,"Move",1,1,388,19,nil,6)
    press(handle,function(start)
        local origin=win.AbsolutePosition-gui.AbsolutePosition
        return function(pos) place(origin.X+pos.X-start.X,origin.Y+pos.Y-start.Y) end
    end)
    on(gui:GetPropertyChangedSignal("AbsoluteSize"),function() place(win.Position.X.Offset,win.Position.Y.Offset) end)
    on(Input.InputChanged,function(o)
        if drag and (o==drag.input or (drag.input.UserInputType==Enum.UserInputType.MouseButton1 and o.UserInputType==Enum.UserInputType.MouseMovement)) then drag.move(o.Position) end
    end)
    on(Input.InputEnded,function(o)
        if drag and (o==drag.input or o.UserInputType==Enum.UserInputType.MouseButton1) then drag=nil end
    end)
    on(Input.WindowFocusReleased,function() drag=nil dismiss() end)
    on(Input.InputBegan,function(o)
        if not gui.Parent then cleanup() return end
        if Input:GetFocusedTextBox() or o.UserInputType~=Enum.UserInputType.Keyboard then return end
        if capture then capture(o.KeyCode)
        elseif o.KeyCode==window.Key then window:Toggle()
        elseif o.KeyCode==Enum.KeyCode.Escape then dismiss() end
    end)
    function window:Export()
        return Http:JSONEncode(self.Flags)
    end
    function window:Import(json,silent)
        local data=Http:JSONDecode(json)
        assert(type(data)=="table","Expected a JSON object")
        local validated={}
        for key,value in pairs(data) do
            local control=self.Controls[key]
            if control then validated[key]=control.normalize(value) end
        end
        for key,value in pairs(validated) do self.Controls[key]:Set(value,silent) end
    end
    local function control(o,initial,normalize,paint)
        local value
        local c={normalize=normalize}
        if o.Flag then
            assert(not window.Controls[o.Flag],"Duplicate flag: "..o.Flag)
            window.Controls[o.Flag]=c
        end
        function c:Get() return value end
        function c:Set(v,silent)
            local nextValue=normalize(v)
            local changed=value~=nextValue
            value=nextValue
            if o.Flag then window.Flags[o.Flag]=value end
            paint(value)
            if changed and not silent and o.Callback then o.Callback(value) end
        end
        if o.Default~=nil then initial=o.Default end
        c:Set(initial,true)
        return c
    end
    local tabX=5
    function window:CreateTab(name)
        local w=width(name)+18
        assert(tabX+w<371-tw,"Not enough space for this tab")
        local tab={columns={}}
        table.insert(tabs,tab)
        rect(win,tabX,1,w+1,19,0,5)
        tab.bg=rect(win,tabX+1,1,w-1,19,29,6)
        local _,caption=label(win,tabX+9,4,w-16,12,name,7)
        tab.caption=caption
        tab.page=rect(win,6,21,378,313,nil,5)
        tab.page.Name=name.." page"
        tab.page.Visible=false
        function tab:Select()
            dismiss()
            window.ActiveTab=name
            for _,other in ipairs(tabs) do
                local active=other==self
                other.page.Visible=active
                other.bg.BackgroundColor3=gray(active and 24 or 29)
                for _,f in ipairs(other.caption:GetChildren()) do
                    if f.ZIndex==8 then f.BackgroundColor3=gray(active and 186 or 126) end
                end
            end
        end
        button(win,name,tabX,1,w,19,function() tab:Select() end,14)
        tabX=tabX+w
        for i,side in ipairs({"left","right"}) do
            local sc=rect(tab.page,5+(i-1)*183,1,184,311,nil,5,"ScrollingFrame")
            sc.Name=side
            sc.ScrollBarThickness=2
            sc.ScrollBarImageColor3=gray(95)
            sc.ScrollingDirection=Enum.ScrollingDirection.Y
            sc.CanvasSize=UDim2.fromOffset(0,0)
            sc.ClipsDescendants=true
            tab.columns[side]={frame=sc,sections={}}
        end
        if #tabs==1 then tab:Select() end
        function tab:CreateSection(title,side)
            local column=assert(self.columns[side or "left"],"Use left or right")
            local section={rows={}}
            table.insert(column.sections,section)
            local group=rect(column.frame,2,0,180,30,26,6)
            section.frame=group
            group.Name=title
            for i,c in ipairs({57,35,29}) do
                local edge=rect(group,i,i,180-2*i,1,c,6+i)
                edge.Size=UDim2.new(1,-2*i,1,-2*i)
            end
            local w=math.min(160,width(title))
            local left=math.floor((180-w)/2)
            rect(group,left-3,0,w+7,2,40,10)
            label(group,left,-5,w,10,title,11)
            local function layout()
                local top=9
                for _,s in ipairs(column.sections) do
                    local y=10
                    for _,r in ipairs(s.rows) do
                        r.Position=UDim2.fromOffset(9,y)
                        y=y+r.Size.Y.Offset
                    end
                    s.frame.Position=UDim2.fromOffset(2,top)
                    s.frame.Size=UDim2.fromOffset(180,y+8)
                    top=top+y+19
                end
                column.frame.CanvasSize=UDim2.fromOffset(0,top)
            end
            local function row(name,h)
                local r=rect(group,9,0,162,h,nil,10)
                r.Name=name.." row"
                table.insert(section.rows,r)
                layout()
                return r
            end
            local function field(p,x,y,w,h)
                rect(p,x,y,w,h,0,10)
                return rect(p,x+1,y+1,w-2,h-2,41,11)
            end
            local function hit(p,name,x,y,w,h,fn)
                return button(p,name,x,y,w,h,fn,16)
            end
            function section:Label(text)
                local write=label(row("label",17),0,0,162,15,text,12)
                return {Set=function(_,s) write(s) end}
            end
            function section:Toggle(o)
                local r=row(o.Name,17)
                local bg=field(r,0,4,8,8)
                local mark=tint(rect(bg,1,1,4,4,186,12))
                label(r,20,0,142,16,o.Name,12)
                local c=control(o,false,function(v)
                    assert(type(v)=="boolean","Expected a boolean")
                    return v
                end,function(v) mark.Visible=v end)
                hit(r,o.Name,0,0,162,16,function() c:Set(not c:Get()) end)
                return c
            end
            function section:Button(o)
                local r=row(o.Name,21)
                local bg=field(r,0,1,162,15)
                label(r,6,1,150,15,o.Name,12)
                local b=hit(r,o.Name,0,1,162,15,assert(o.Callback,"Button needs Callback"))
                b.MouseEnter:Connect(function() bg.BackgroundColor3=gray(57) end)
                b.MouseLeave:Connect(function() bg.BackgroundColor3=gray(41) end)
                return b
            end
            function section:Slider(o)
                local low,high,step=o.Min or 0,o.Max or 100,o.Step or 1
                assert(high>low and step>0,"Invalid slider range")
                local r=row(o.Name,31)
                local caption=label(r,0,0,162,14,"",12)
                local track=field(r,12,17,138,7)
                local fill=tint(rect(track,0,0,0,5,186,12))
                label(r,1,13,9,15,"-",12)
                label(r,155,13,7,15,"+",12)
                local c=control(o,low,function(v)
                    assert(type(v)=="number","Expected a number")
                    if v>=high then return high end
                    return math.clamp(low+math.round((v-low)/step)*step,low,high)
                end,function(v)
                    caption(o.Name.." "..string.format("%.6g",v)..(o.Suffix or ""))
                    fill.Size=UDim2.fromOffset(math.round(136*(v-low)/(high-low)),5)
                end)
                hit(r,o.Name.." -",0,13,12,15,function() c:Set(c:Get()-step) end)
                hit(r,o.Name.." +",150,13,12,15,function() c:Set(c:Get()+step) end)
                press(hit(r,o.Name,12,13,138,15),function(pos)
                    local function update(v)
                        c:Set(low+(high-low)*(v.X-track.AbsolutePosition.X)/track.AbsoluteSize.X)
                    end
                    update(pos)
                    return update
                end)
                return c
            end
            function section:Dropdown(o)
                local list=assert(o.Options,"Dropdown needs Options")
                assert(#list>0,"Empty dropdown")
                local r=row(o.Name,35)
                label(r,0,0,162,14,o.Name,12)
                field(r,0,15,162,14)
                local write=label(r,6,15,137,14,"",12)
                for i=0,2 do rect(r,149,20+i*2,6,1,0,13) end
                local items=rect(r,0,29,162,#list*15+1,0,11)
                items.Visible=false
                local function open(show)
                    items.Visible=show
                    r.Size=UDim2.fromOffset(162,35+(show and #list*15+1 or 0))
                    expanded=show and open or nil
                    layout()
                end
                local c=control(o,list[1],function(v)
                    assert(table.find(list,v),"Invalid dropdown option")
                    return v
                end,write)
                for i,v in ipairs(list) do
                    local y=(i-1)*15
                    local bg=rect(items,1,y,160,15,41,12)
                    label(items,6,y,148,15,v,13)
                    local b=hit(items,v,1,y,160,15,function() open(false) c:Set(v) end)
                    b.MouseEnter:Connect(function() bg.BackgroundColor3=gray(57) end)
                    b.MouseLeave:Connect(function() bg.BackgroundColor3=gray(41) end)
                end
                hit(r,o.Name,0,15,162,14,function()
                    local show=not items.Visible
                    dismiss()
                    if show then open(true) end
                end)
                return c
            end
            function section:Keybind(o)
                local r=row(o.Name,21)
                label(r,0,0,84,16,o.Name,12)
                field(r,85,1,77,15)
                local write=label(r,90,1,67,15,"",12)
                local c=control(o,"Insert",function(v)
                    if typeof(v)=="EnumItem" then v=v.Name end
                    assert(Enum.KeyCode[v] and v~="Unknown","Invalid key")
                    return v
                end,function(v) write(v:lower()) end)
                hit(r,o.Name,85,1,77,15,function()
                    dismiss()
                    write("...")
                    capture=function(key)
                        capture=nil
                        if key and key~=Enum.KeyCode.Escape and key~=Enum.KeyCode.Unknown then c:Set(key)
                        else write(c:Get():lower()) end
                    end
                end)
                return c
            end
            layout()
            return section
        end
        return tab
    end
    return window
end
return Library
