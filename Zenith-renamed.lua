if not LPH_OBFUSCATED then
    LPH_OBFUSCATED = false

    LPH_NO_VIRTUALIZE = function(...)
        return ...
    end

    LRM_INIT_SCRIPT = function(Closure)
        return Closure()
    end

    LRM_SecondsLeft = math.huge
    LRM_TotalExecutions = 0
    LRM_ScriptVersion = "001"
    LRM_UserNote = "Developer"
    LRM_LinkedDiscordID = "1540803408976675016"
    LRM_ScriptName = "South Bronx Multi Farm"

    script_key = "Zenith"
end

LRM_INIT_SCRIPT(function()
    if getgenv().Zenith_South_Bronx_Multi_Farm then
        return task.wait(9e9)
    end

    getgenv().Zenith_South_Bronx_Multi_Farm = true

    local PlaceIds = {
        15124180230,
        14413475235,
        13643807539,
    }

    if not table.find(PlaceIds, game.PlaceId) then
        LocalPlayer:Kick("Zenith | This game is not supported! please join 'South Bronx : The Trenches'.")
        return task.wait(9e9)
    end

    getrenv().gcinfo = newcclosure(function()
        return 0
    end)
end)

if getfenv().script_key then
    writefile("Zenith South Bronx Multi Farm Key.txt", getfenv().script_key)
end

local queue_on_teleport = queue_on_teleport or queueonteleport

repeat task.wait() until game:IsLoaded()

local Services = setmetatable({}, {
    __index = function(Self, Service)
        return cloneref(game:GetService(Service))
    end
})

local Players = Services.Players
local RunService = Services.RunService

local LocalPlayer = Players.LocalPlayer

local South_Bronx, Garbage = {}, getgc(true)

South_Bronx.Threads = {}; local Threads = South_Bronx.Threads
South_Bronx.Connections = {}; local Connections = South_Bronx.Connections

South_Bronx.Bypass = (function(Debug)
    local Closures = {
        filtergc("function", {
            StartLine = 2582,
            IgnoreExecutor = true,
        }, true),
        filtergc("function", {
            StartLine = 2247,
            IgnoreExecutor = true,
        }, true),
        filtergc("function", {
            StartLine = 1503,
            IgnoreExecutor = true,
        }, true),
    }

    if #Closures ~= 3 then
        LocalPlayer:Kick("Zenith | Hyphon has updated!")
        return task.wait(9e9)
    end

    local Closure_2582, Closure_2247, Closure_1503 = table.unpack(Closures)

    if debug.info(Closure_2582, "l") ~= 2582 then
        LocalPlayer:Kick("Zenith | Bypass failed! Exit Code: 0")
        return task.wait(9e9)
    end

    if debug.info(Closure_2247, "l") ~= 2247 then
        LocalPlayer:Kick("Zenith | Bypass failed! Exit Code: 1")
        return task.wait(9e9)
    end

    if debug.info(Closure_1503, "l") ~= 1503 then
        LocalPlayer:Kick("Zenith | Bypass failed! Exit Code: 2")
        return task.wait(9e9)
    end

    local Table = debug.getupvalues(Closure_2247)[2]

    if not Table or type(Table) ~= "table" then
        LocalPlayer:Kick("Zenith | Bypass failed! Exit Code: 3")
        return task.wait(9e9)
    end

    if rawget(Table, 1) then
        LocalPlayer:Kick("Zenith | Bypass failed! Exit Code: ALREADY DETECTED")
        return task.wait(9e9)
    end

    setmetatable(Table, {
        __newindex = LPH_NO_VIRTUALIZE(function(Self, Index, Value)
            return rawset(Self, Index, nil)
        end)
    })

    local Closure = newcclosure(function(...) 
        if Debug then
            warn(...)
        end
    end)

    hookfunction(Closure_2582, Closure)
    hookfunction(Closure_1503, Closure)

    local Random, Value = Random.new(), 5000

    table.insert(Connections, RunService.RenderStepped:Connect(LPH_NO_VIRTUALIZE(function()
        Value = Random:NextInteger(5000, 10000)
    end)))

    getrenv().gcinfo = newcclosure(function()
        return Value
    end)

    if Debug then
        warn("[Zenith] : Bypass Finished")
    end
end)

South_Bronx.Bypass(false)

local Workspace = Services.Workspace
local GuiService = Services.GuiService
local LogService = Services.LogService
local HttpService = Services.HttpService
local VirtualUser = Services.VirtualUser
local UserInputService = Services.UserInputService
local ReplicatedStorage = Services.ReplicatedStorage
local VirtualInputManager = Services.VirtualInputManager

local CurrentCamera = Workspace.CurrentCamera
local RemoteEvents = ReplicatedStorage:WaitForChild("RemoteEvents")

local Script_Loaded = false
local Accent_Color = Color3.fromRGB(255, 255, 255)
local Accent_Color_Hex = "#" .. Accent_Color:ToHex()

South_Bronx.Config = {
    ["Main Settings"] = {
        ["Autofarming"] = false,
        ["Auto Rob Casino"] = true,
        ["Auto Rob Cars"] = true,
        ["Auto Rob Stores"] = true,
        ["Auto Rejoiner"] = true,
        ["Performance Saver"] = false,
        ["Performance Saver Color"] = Color3.fromRGB(0, 0, 0),
        ["Money Break Method"] = "Rejoin",
    };

    ["Goal Settings"] = {
        ["Enabled"] = false,
        ["Target Amount"] = 250000,
    };

    ["Statistics"] = {
        ["Current Cash"] = 0,
        ["Cash Made Offset"] = 0,

        ["Times Rejoined"] = 0,
        ["Runtime"] = 0,
        ["Cash Made"] = 0,
        ["Casinos Robbed"] = 0,
        ["Cars Robbed"] = 0,
        ["Stores Robbed"] = 0,
        ["Chips Fed"] = 0,
        ["Cards Swiped"] = 0,
        ["Marshmallows Sold"] = 0,
    };

    ["Money Sender"] = {
        ["Enabled"] = false,
        ["Target Username"] = "loganemulator67",
        ["Send Amount"] = 10000,
    },

    ["Webhook Settings"] = {
        ["Send Webhooks"] = false,
        ["Webhook Intervals"] = 5,
        ["Webhook URL"] = "",
    };
}; local Config = South_Bronx.Config

do -- Globals
    local Old_fireproximityprompt = getgenv().fireproximityprompt
    getgenv().fireproximityprompt = function(ProximityPrompt, Bypass)
        if Bypass or ProximityPrompt.HoldDuration == 0 then
            return Old_fireproximityprompt(ProximityPrompt)
        end

        if not ProximityPrompt.Enabled then
            local Latest, Timeout = tick(), 2

            repeat task.wait() until ProximityPrompt.Enabled or (tick() - Latest) > Timeout

            if not ProximityPrompt.Enabled and (tick() - Latest) > Timeout then
                return
            end
        end

        local Table = {}

        pcall(function()
            for Index, Character in pairs(Workspace.Characters:GetChildren()) do
                for Index, Object in pairs(Character:GetDescendants()) do
                    if Object:IsA("Part") or Object:IsA("BasePart") then
                        Table[Object] = Object.CanQuery
                        Object.CanQuery = false
                    end
                end
            end
        end)

        local Original_HoldDuration, Orignal_RequiresLineOfSight, Original_Exclusivity, Original_MaxActiviationDistance = ProximityPrompt.HoldDuration, ProximityPrompt.RequiresLineOfSight, ProximityPrompt.Exclusivity, ProximityPrompt.MaxActivationDistance

        ProximityPrompt.HoldDuration = Original_HoldDuration * .75
        ProximityPrompt.RequiresLineOfSight = false
        ProximityPrompt.Exclusivity = Enum.ProximityPromptExclusivity.AlwaysShow
        ProximityPrompt.MaxActivationDistance = 9e9

        local Original_CameraMaxZoomDistance = LocalPlayer.CameraMaxZoomDistance

        LocalPlayer.CameraMaxZoomDistance = 5

        for Index = 1, 5 do
            xpcall(function()
                CurrentCamera.CFrame = CFrame.new(CurrentCamera.CFrame.Position, ProximityPrompt.Parent.WorldPosition)
            end, function()
                CurrentCamera.CFrame = CFrame.new(CurrentCamera.CFrame.Position, ProximityPrompt.Parent.Position)
            end); task.wait()
        end

        ProximityPrompt:InputHoldBegin()
        task.wait(ProximityPrompt.HoldDuration + .05)
        ProximityPrompt:InputHoldEnd()

        ProximityPrompt.HoldDuration = Original_HoldDuration
        ProximityPrompt.RequiresLineOfSight = Orignal_RequiresLineOfSight
        ProximityPrompt.Exclusivity = Original_Exclusivity
        ProximityPrompt.MaxActivationDistance = Original_MaxActiviationDistance

        LocalPlayer.CameraMaxZoomDistance = Original_CameraMaxZoomDistance

        pcall(function()
            for Object, CanQuery in next, Table do
                Object.CanQuery = CanQuery
            end
        end)

        return true
    end
end

do -- Functions
    South_Bronx.Unload = function(Self)
        for Index, Thread in next, Threads do
            pcall(task.cancel, Thread)
        end

        for Index, Connection in next, Connections do
            pcall(function() Connection:Disconnect() end)
        end
    end

    South_Bronx.SendData = function(Self, Reliable, Unknown, Buffer, ...)
        require(LocalPlayer:WaitForChild("PlayerScripts")["Client.Initializer"].SharedModules.Networking.Network):SendData(Reliable, Unknown, Buffer, ...)
    end

    South_Bronx.AddData = function(Self, Reliable, Unknown, Buffer, ...)
        require(LocalPlayer:WaitForChild("PlayerScripts")["Client.Initializer"].SharedModules.Networking.Network):AddData(Reliable, Unknown, Buffer, ...)
    end

    South_Bronx.Join_Console_Servers = function(Self, Joining_New_Server)
        if South_Bronx.Joining_Console_Servers then
            return
        end

        South_Bronx.Joining_Console_Servers = true

        if Joining_New_Server then
            local _Players = {}

            for Index, Player in pairs(Players:GetPlayers()) do
                if LocalPlayer:IsFriendsWith(Player.UserId) or Player == LocalPlayer then
                    continue
                end

                table.insert(_Players, Player)
            end

            pcall(function()
                Services.StarterGui:SetCore("PromptBlockPlayer", _Players[math.random(1, #_Players)])
                
                task.wait(1)

                local BlockingModalScreen = (function()
                    for Index, Object in next, Services.CoreGui:GetDescendants() do
                        if Object.Name ~= "BlockingModalScreen" or not Object:IsA("Frame") then
                            continue
                        end

                        return Object
                    end
                end)()

                Services.GuiService.SelectedCoreObject = BlockingModalScreen.BlockingModalContainerWrapper.BlockingModal.AlertModal.AlertContents.Footer.Buttons["3"]
                
                task.wait(.25)

                VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.Return, false, game)
                VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.BackSlash, false, game)

                task.wait(.05)

                VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.Return, false, game)
                VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.BackSlash, false, game)

                task.wait(1)
            end)
        end

        queue_on_teleport([[
            local queue_on_teleport = queue_on_teleport or queueonteleport

            queue_on_teleport([=[
                if game.PlaceId ~= 15124180230 then
                    return
                end

                local Original_getgc = getgenv().getgc
                getgenv().getgc = function(Include_Tables)
                    local Garbage = Original_getgc(Include_Tables)

                    for Index, Object in next, Garbage do
                        if typeof(Object) ~= "function" then
                            continue
                        end

                        if debug.info(Object, "n") == "IsTenFootInterface" then
                            table.remove(Garbage, Index)
                        end
                    end

                    return Garbage
                end

                local Game_Metatable = getrawmetatable(game)

                setreadonly(Game_Metatable, false)

                local __namecall = Game_Metatable.__namecall
                Game_Metatable.__namecall = newcclosure(function(Self, ...)
                    local Method = getnamecallmethod()

                    if Method == "IsTenFootInterface" then
                        return true
                    end

                    return __namecall(Self, ...)
                end)

                setreadonly(Game_Metatable, true)

                repeat task.wait() until game:IsLoaded()

                task.wait(.5)

                setreadonly(Game_Metatable, false)
                Game_Metatable.__namecall = __namecall
                setreadonly(Game_Metatable, true)

                hookfunction(game:GetService("GuiService").IsTenFootInterface, function()
                    return true
                end)
            ]=])

            local Original_Bit32; Original_Bit32 = hookfunction(bit32.bxor, newcclosure(function(...)
                if checkcaller() then
                    return Original_Bit32(...)
                end

                return task.wait(9e9)
            end))

            local __namecall; __namecall = hookmetamethod(game, "__namecall", newcclosure(function(Self, ...)
                local Method = getnamecallmethod()

                if Method == "IsTenFootInterface" then
                    return true
                end

                return __namecall(Self, ...)
            end))
        ]])

        Services.TeleportService:Teleport(10179538382)
    end

    South_Bronx.Rejoin = function(Self, Skip_Statistics, Block_Someone)
        if South_Bronx.Rejoining then
            return
        end

        South_Bronx.Rejoining = true

        Config["Statistics"]["Times Rejoined"] += 1

        do -- Save Farming Data
            if not Skip_Statistics then
                if not isfolder("Zenith South Bronx Multi Farm Files") then
                    makefolder("Zenith South Bronx Multi Farm Files")
                end

                for Index, Table in next, Config do
                    if typeof(Table) ~= "table" then
                        continue
                    end

                    local Flag = Index

                    for Index, Value in next, Table do
                        if typeof(Value) == "Color3" then
                            writefile(string.format("Zenith South Bronx Multi Farm Files/%s.%s", Flag, Index), string.format("return Color3.new(%s)", tostring(Value)))
                            continue
                        end

                        writefile(string.format("Zenith South Bronx Multi Farm Files/%s.%s", Flag, Index), tostring(Value))
                    end
                end
            end
        end

        if Auto_Join_Console_Servers and Auto_Block_On_Start then
            queue_on_teleport([[
                local queue_on_teleport = queue_on_teleport or queueonteleport

                queue_on_teleport([=[
                    getgenv().Auto_Block_On_Start = true

                    task.wait(30)

                    getrenv().gcinfo = newcclosure(function()
                        return 0
                    end)

                    script_key = readfile("Zenith South Bronx Multi Farm Key.txt")
                    loadstring(game:HttpGet("https://api.luarmor.net/files/v4/loaders/c0195510cb38a00edfe05d3c8a2c283d.lua"))()
                ]=])
            ]])
        else
            queue_on_teleport([[
                local queue_on_teleport = queue_on_teleport or queueonteleport

                queue_on_teleport([=[
                    shared.Zenith_Auto_Rejoiner = true

                    task.wait(30)

                    getrenv().gcinfo = newcclosure(function()
                        return 0
                    end)

                    script_key = readfile("Zenith South Bronx Multi Farm Key.txt")
                    loadstring(game:HttpGet("https://api.luarmor.net/files/v4/loaders/c0195510cb38a00edfe05d3c8a2c283d.lua"))()
                ]=])
            ]])
        end

        South_Bronx:Join_Console_Servers(Block_Someone)
    end
    
    South_Bronx.Play_Invisible_Track = function(Self, Stopping)
        if Stopping then
            if South_Bronx.Invisible_Track then
                South_Bronx.Invisible_Track:Stop()
                South_Bronx.Invisible_Track = nil
            end

            return
        end

        if South_Bronx.Invisible_Track then
            South_Bronx.Invisible_Track:Stop()
            South_Bronx.Invisible_Track = nil
        end
        
        local Invisible_Animation = Instance.new("Animation")
        Invisible_Animation.AnimationId = "rbxassetid://126995783634131"

        local Invisible_Track = LocalPlayer.Character:FindFirstChild("Humanoid"):FindFirstChild("Animator"):LoadAnimation(Invisible_Animation)
        Invisible_Track.Priority = Enum.AnimationPriority.Action4
        Invisible_Track:Play()

        South_Bronx.Invisible_Track = Invisible_Track
    end

    South_Bronx.Play_Classic_Notification = LPH_NO_VIRTUALIZE(function(Self, Message)
        local ReliableRemoteEvent, Buffer_Memory = RemoteEvents:WaitForChild("ReliableRemoteEvent"), buffer.create(6 + #Message)

        buffer.writeu8(Buffer_Memory, 0, 1)
        buffer.writeu8(Buffer_Memory, 1, 1)
        buffer.writeu8(Buffer_Memory, 2, 3)
        buffer.writeu8(Buffer_Memory, 3, 255)
        buffer.writeu8(Buffer_Memory, 4, 0)
        buffer.writeu8(Buffer_Memory, 5, 0)
        buffer.writestring(Buffer_Memory, 6, Message)

        firesignal(ReliableRemoteEvent.OnClientEvent, Buffer_Memory)
    end)
end

if getfenv().Auto_Join_Console_Servers and game.PlaceId ~= 15124180230 then
    return South_Bronx:Rejoin(true)
end

if getgenv().Auto_Block_On_Start then
    return South_Bronx:Rejoin(true, true)
end

local function Format_Time(Seconds)
    local hours = math.floor(Seconds / 3600)
    local minutes = math.floor((Seconds % 3600) / 60)
    local seconds = math.floor(Seconds % 60)

    return string.format("%02d:%02d:%02d", hours, minutes, seconds)
end

local function Comma_Value(Number)
    local Formatted, Replaced = tostring(Number), nil

    while true do
        Formatted, Replaced = string.gsub(Formatted, "^(-?%d+)(%d%d%d)", '%1,%2')

        if Replaced == 0 then
            break
        end
    end

    return Formatted
end

local Character = LPH_NO_VIRTUALIZE(function()
    return LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
end)

local Backpack = LPH_NO_VIRTUALIZE(function()
    return LocalPlayer:WaitForChild("Backpack")
end)

local PlayerGui = LPH_NO_VIRTUALIZE(function()
    return LocalPlayer:WaitForChild("PlayerGui")
end)

local PlayerScripts = LPH_NO_VIRTUALIZE(function()
    return LocalPlayer:WaitForChild("PlayerScripts")
end)

local ClassicNotification = LPH_NO_VIRTUALIZE(function()
    return PlayerGui():WaitForChild("PlayerUI").Notifications.Classic
end)

local TaskUpdate = LPH_NO_VIRTUALIZE(function()
    return PlayerGui():WaitForChild("PlayerUI").Notifications.TaskUpdate.TextLabel
end)

local Money = LPH_NO_VIRTUALIZE(function()
    local Cash = PlayerGui():WaitForChild("PlayerUI").Money.Amount.Text:match("%$([%d,]+)") or "0"
    Cash = Cash:gsub(",", "")
    Cash = tonumber(Cash) or 0

    return Cash
end)

if shared.Zenith_Auto_Rejoiner then
    pcall(function()
        for Index, Connection in pairs(getconnections(PlayerGui().IntroUI.SurfaceGui.Frame.Play.MouseButton1Click)) do
            Connection:Fire()
        end

        task.wait(5)
    end)

    if isfolder("Zenith South Bronx Multi Farm Files") then
        for Index, Real_File in pairs(listfiles("Zenith South Bronx Multi Farm Files")) do
            local File, Target_Index, Holder, Flag = Real_File:gsub("Zenith South Bronx Multi Farm Files\\", ""), nil, nil, nil

            for Index = 1, File:len() do
                local Character = File:sub(Index, Index)

                if Character == "." then
                    Target_Index = Index + 1
                    break
                end
            end

            Holder = File:sub(1, Target_Index - 2)
            Flag = File:sub(Target_Index, File:len())

            local Data = readfile(Real_File)
            
            if Data:find("return") then
                Config[Holder][Flag] = loadfile(Real_File)()
            elseif Data:find("true") or Data:find("false") then
                Config[Holder][Flag] = (Data == "true")
            elseif tonumber(Data) then
                Config[Holder][Flag] = tonumber(Data)
            else 
                Config[Holder][Flag] = Data
            end
        end
    end
end

do -- Body (Main)
    local Items = Instance.new("ScreenGui", gethui())
    Items.Name = "\000"
    Items.DisplayOrder = 5
    Items.ResetOnSpawn = false
    Items.IgnoreGuiInset = true

    for Index, Value in next, Garbage do 
        if typeof(Value) ~= "table" then
            continue
        end

        local Homeless = rawget(Value, "Homeless") and typeof(rawget(Value, "Homeless")) == "table"

        if not Homeless then
            continue
        end

        if not rawget(Value.Homeless, "MaxDistance") then
            continue
        end

        Value.Homeless.MaxDistance = 9e9
        Value.NPCs.MaxDistance = 9e9
    end

    do -- Anti Idle
        table.insert(Connections, LocalPlayer.Idled:Connect(function()
            VirtualUser:CaptureController()
            VirtualUser:ClickButton2(Vector2.new())
        end))
    end

    do -- Auto Safezone and Anti Seat
        table.insert(Connections, RunService.RenderStepped:Connect(LPH_NO_VIRTUALIZE(function()
            if not Config["Main Settings"].Autofarming then
                South_Bronx.Healing = false
                return
            end

            pcall(function()
                local Humanoid = Character():FindFirstChild("Humanoid")

                if Humanoid.Sit then
                    Humanoid.Sit = false
                end

                if Humanoid.Health <= 75 then
                    Character():PivotTo(CFrame.new(-788, 23, 595))
                    South_Bronx.Healing = true
                else
                    South_Bronx.Healing = false
                end
            end)
        end)))
    end

    do -- Auto Rejoiner
        table.insert(Threads, task.spawn(function()
            local Timer, Old_Cash = 0, Config.Statistics["Cash Made"]

            while task.wait(1) do
                if not Config["Main Settings"].Autofarming then
                    continue
                end

                Timer += 1

                if Timer % 240 ~= 0 then
                    continue
                end

                if Config.Statistics["Cash Made"] > Old_Cash then
                    Old_Cash = Config.Statistics["Cash Made"]
                    continue
                end

                LocalPlayer:Kick("Zenith | No cash gained in 4 minutes, rejoining.")
                pcall(South_Bronx.Send_Alert_Webhook, "Rejoining", "No cash gained in 4 minutes.")
                South_Bronx:Rejoin(false, true)
                
                return
            end
        end))
        
        table.insert(Connections, LogService.MessageOut:Connect(function(Message, MessageType)
            if MessageType ~= Enum.MessageType.MessageError then
                return
            end

            if not Config["Main Settings"].Autofarming then
                return
            end

            if not Config["Main Settings"]["Auto Rejoiner"] then
                return
            end

            if Message:lower():find("kick") then
                pcall(South_Bronx.Send_Alert_Webhook, "Rejoining", "You got kicked by the server.")
                South_Bronx:Rejoin()
            end
        end))
    end

    do -- Performance Saver
        local Frame, TextLabel, FPS_Set = Instance.new("Frame", Items), Instance.new("TextLabel", Items), true

        Frame.Name = "\000"
        Frame.Size = UDim2.new(1, 0, 1, 0)
        Frame.Position = UDim2.new(0, 0, 0, 0)
        Frame.BackgroundColor3 = Color3.fromRGB(0,0,0)
        Frame.BackgroundTransparency = 0
        Frame.ZIndex = 0

        TextLabel.Name = "TextLabel"
        TextLabel.Parent = Frame
        TextLabel.Size = UDim2.new(.2, 0, .1, 0)
        TextLabel.AnchorPoint = Vector2.new(.5, .5)
        TextLabel.Position = UDim2.new(.5, 0, .5, 0)
        TextLabel.Font = Enum.Font.SourceSansBold
        TextLabel.RichText = true
        TextLabel.BackgroundTransparency = 1
        TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
        TextLabel.TextSize = 34
        TextLabel.Text = "Zenith performance saver."
        TextLabel.TextXAlignment = Enum.TextXAlignment.Center
        TextLabel.ZIndex = 0

        table.insert(Connections, RunService.RenderStepped:Connect(LPH_NO_VIRTUALIZE(function()
            if ZenithLibrary and ZenithLibrary.Preset and ZenithLibrary.Preset.Accent and ZenithLibrary.Preset.Accent ~= Accent_Color then
                Accent_Color = ZenithLibrary.Preset.Accent
                Accent_Color_Hex = "#" .. ZenithLibrary.Preset.Accent:ToHex()
            end

            Frame.Visible = Config["Main Settings"]["Performance Saver"]
            Frame.BackgroundColor3 = Config["Main Settings"]["Performance Saver Color"]

            if Config["Main Settings"]["Performance Saver"] then
                setfpscap(30)
                FPS_Set = false
            elseif not FPS_Set then
                setfpscap(9e9)
                FPS_Set = true
            end

            TextLabel.Text = "<font color='" .. Accent_Color_Hex .. "'>Zenith</font>\nperformance saver"
        end)))
    end

    do -- Statistics
        local Old_Money, Money_Offset, Extra_Cash, Sent_Webhook = Money(), 0, Config.Statistics["Cash Made"] or 0, false

        table.insert(Threads, task.spawn(function()
            while task.wait(1) do
                if not Config["Main Settings"].Autofarming then
                    continue
                end

                Config.Statistics.Runtime += 1
            end
        end))

        table.insert(Threads, task.spawn(LPH_NO_VIRTUALIZE(function()
            while task.wait() do
                repeat task.wait() until Character():WaitForChild("Humanoid"):GetState() == Enum.HumanoidStateType.Dead

                if not Config["Main Settings"]["Autofarming"] then
                    continue
                end

                if not Config["Main Settings"]["Auto Rejoiner"] then
                    continue
                end

                LocalPlayer:Kick("Zenith | You died during the Multi Farm, rejoining.")
                pcall(South_Bronx.Send_Alert_Webhook, "Rejoining", "Died during the Multi Farm.")
                South_Bronx:Rejoin(false, true)

                return
            end
        end)))

        table.insert(Connections, RunService.RenderStepped:Connect(LPH_NO_VIRTUALIZE(function()
            local Success, Current_Money = pcall(Money)

            if not Success or Current_Money == 0 then
                return
            end

            Config.Statistics["Current Cash"] = Current_Money

            if Config["Main Settings"].Autofarming then
                Config.Statistics["Cash Made"] = Current_Money - (Old_Money) - Money_Offset + Extra_Cash
            else
                Money_Offset = Current_Money - Old_Money
            end

            if Config["Main Settings"].Autofarming and Config["Goal Settings"]["Enabled"] and Current_Money >= Config["Goal Settings"]["Target Amount"] then
                LocalPlayer:Kick(string.format("Zenith | You have reached your goal of $%s.", Comma_Value(Config["Goal Settings"]["Target Amount"])))

                if not Sent_Webhook then
                    Sent_Webhook = true
                    pcall(South_Bronx.Send_Alert_Webhook, "Goal Reached", string.format("You have reached your goal of $%s.", Comma_Value(Config["Goal Settings"]["Target Amount"])))
                end

                Config["Main Settings"].Autofarming = false
            end
        end)))
    end

    do -- Money Sender
        South_Bronx.Send_Money = function()
            if not Config["Money Sender"]["Target Username"] then
                return ZenithLibrary:Notify({
                    Title = "Zenith | Send Money",
                    Description = "Please enter a Target Username!",
                    Duration = 5
                })
            end

            local Target_Player = (function()
                for Index, Player in pairs(Players:GetPlayers()) do
                    if not Player.Name:match(Config["Money Sender"]["Target Username"]) then
                        continue
                    end

                    return Player
                end
            end)()

            if not Target_Player then
                return ZenithLibrary:Notify({
                    Title = "Zenith | Send Money",
                    Description = "Player not found!",
                    Duration = 5
                })
            end

            if Target_Player == LocalPlayer then
                return ZenithLibrary:Notify({
                    Title = "Zenith | Send Money",
                    Description = "You can't send money to yourself!",
                    Duration = 5
                })
            end

            local Buffer_Memory, Original_Identity = buffer.create(4), getthreadidentity()
            buffer.writeu8(Buffer_Memory, 0, 30)
            buffer.writeu8(Buffer_Memory, 1, Target_Player:GetAttribute("ID"))
            buffer.writeu16(Buffer_Memory, 2, math.clamp(Config["Money Sender"]["Send Amount"], 0, 65535))

            setthreadidentity(7)
            South_Bronx:AddData(true, nil, Buffer_Memory)
            setthreadidentity(Original_Identity)

            return true
        end

        table.insert(Threads, task.spawn(function()
            while task.wait(1) do
                if not Config["Money Sender"]["Enabled"] then
                    continue
                end

                local Result = South_Bronx.Send_Money()

                if not Result then
                    continue
                end

                for Index = 1, 2 do
                    South_Bronx.Send_Money()
                    task.wait(.05)
                end

                repeat task.wait() until ClassicNotification().TextTransparency == 0

                local String, Minutes, Seconds = ClassicNotification().Text, 0, 0

                if String:find("do not have") then
                    ZenithLibrary:Notify({
                        Title = "Zenith | Send Money",
                        Description = "You do not have enough money!",
                        Duration = 5
                    })

                    continue
                end

                if String:find("$100,000") then
                    ZenithLibrary:Notify({
                        Title = "Zenith | Send Money",
                        Description = "You have reached the max amount you can send!",
                        Duration = 5
                    })
                    
                    continue
                end

                String = String:gsub("You must wait ", "")
                String = String:gsub(" before you can pay again!", "")

                Minutes = tonumber(string.sub(String, 1, 1))
                Seconds = tonumber(string.sub(String, 3, 4))

                task.wait((Minutes * 60) + Seconds)
            end
        end))
    end

    do -- Webhooks
        South_Bronx.Send_Statistics_Webhook = function()
            if not tostring(Config["Webhook Settings"]["Webhook URL"]):find("discord") then
                return ZenithLibrary:Notify({
                    Title = "Zenith | Send Statistics Webhook",
                    Description = "Please enter a Webhook URL!",
                    Duration = 5
                })
            end

            local Estimated_Time_Until_Goal, Hourly_Rate = "N/A", (Config.Statistics["Cash Made"] / (Config.Statistics.Runtime / 3600))

            if Config["Goal Settings"].Enabled then
                Estimated_Time_Until_Goal = Format_Time(((Config["Goal Settings"]["Target Amount"] - Money()) / Hourly_Rate) * 3600)
            end

            local Webhook_Data = {
                ["embeds"] = {{
                    ["title"] = string.format("Statistics Webhook for %s (@||%s||)", LocalPlayer:GetAttribute("FullName"), LocalPlayer.Name),
                    ["color"] = (function()
                        local Color = ZenithLibrary.Preset.Accent
                        return (((Color.R * 255) * 65536) + ((Color.G * 255) * 256) + (Color.B * 255))
                    end)(),
                    ["fields"] = {
                        {
                            ["name"] = "🔄️ | Times Rejoined",
                            ["value"] = tostring(Config.Statistics["Times Rejoined"]),
                            ["inline"] = true
                        },
                        {
                            ["name"] = "💰 | Cash Made",
                            ["value"] = (function()
                                if Config.Statistics["Cash Made"] >= 0 then
                                    return "$"
                                else
                                    return "-$"
                                end
                            end)() .. Comma_Value(math.abs(Config.Statistics["Cash Made"])),
                            ["inline"] = true
                        },
                        {
                            ["name"] = "💸 | Current Cash",
                            ["value"] = tostring(PlayerGui():WaitForChild("PlayerUI").Money.Amount.Text),
                            ["inline"] = true
                        },
                        {
                            ["name"] = "♠️ | Casinos Robbed",
                            ["value"] = tostring(Config.Statistics["Casinos Robbed"]),
                            ["inline"] = true
                        },
                        {
                            ["name"] = "🚗 | Cars Robbed",
                            ["value"] = tostring(Config.Statistics["Cars Robbed"]),
                            ["inline"] = true
                        },
                        {
                            ["name"] = "🛒 | Stores Robbed",
                            ["value"] = tostring(Config.Statistics["Stores Robbed"]),
                            ["inline"] = true
                        },
                        {
                            ["name"] = "💳 | Cards Swiped",
                            ["value"] = tostring(Config.Statistics["Cards Swiped"]),
                            ["inline"] = true
                        },
                        {
                            ["name"] = "🍟 | Chips Fed",
                            ["value"] = tostring(Config.Statistics["Chips Fed"]),
                            ["inline"] = true
                        },
                        {
                            ["name"] = "🍬 | Marshmallows Sold",
                            ["value"] = tostring(Config.Statistics["Marshmallows Sold"]),
                            ["inline"] = true
                        },
                        {
                            ["name"] = "🕐 | Autofarm Runtime",
                            ["value"] = tostring(Format_Time(Config.Statistics.Runtime)),
                            ["inline"] = true
                        },
                        {
                            ["name"] = "⌛ | Estimated Time Until Goal",
                            ["value"] = tostring(Estimated_Time_Until_Goal),
                            ["inline"] = true
                        },
                    }
                }},
            }

            local Response = request({
                Url = Config["Webhook Settings"]["Webhook URL"],
                Method = "POST",
                Headers = {["Content-Type"] = "application/json"},
                Body = HttpService:JSONEncode(Webhook_Data)
            })
        end

        South_Bronx.Send_Alert_Webhook = function(Alert_Type, Alert_Message)
            if not Config["Webhook Settings"]["Send Webhooks"] or not tostring(Config["Webhook Settings"]["Webhook URL"]):find("discord") then
                return
            end

            local Webhook_Data = {
                ["content"] = string.format("<@%s>", LRM_LinkedDiscordID),
                ["embeds"] = {{
                    ["title"] = string.format("Alert Webhook for %s (@||%s||)", LocalPlayer:GetAttribute("FullName"), LocalPlayer.Name),
                    ["color"] = 16776960,
                    ["fields"] = {
                        {
                            ["name"] = "Alert Type",
                            ["value"] = Alert_Type,
                            ["inline"] = true
                        },
                        {
                            ["name"] = "Alert Message",
                            ["value"] = Alert_Message,
                            ["inline"] = true
                        },
                    }
                }},
            }

            local Response = request({
                Url = Config["Webhook Settings"]["Webhook URL"],
                Method = "POST",
                Headers = {["Content-Type"] = "application/json"},
                Body = HttpService:JSONEncode(Webhook_Data)
            })
        end

        table.insert(Threads, task.spawn(function()
            while task.wait(1) do
                if not Config["Main Settings"].Autofarming then
                    continue
                end

                if Config.Statistics.Runtime == 0 or Config.Statistics.Runtime % (Config["Webhook Settings"]["Webhook Intervals"] * 60) ~= 0 then
                    continue
                end

                if not Config["Webhook Settings"]["Send Webhooks"] then
                    continue
                end

                South_Bronx.Send_Statistics_Webhook()
            end
        end))
    end

    do -- Main Farm
        local Farming_Data = {
            Current_Apartment = nil,
            Apartment_Pot = nil,
            Apartment_Pot_Timer = nil,

            Chips_Pot = nil,
            Chips_Pot_Timer = nil,

            Casino_Debounce = false,
            Mask_Debounce = false,

            Robbable_Stores = (function()
                repeat
                    VirtualUser:CaptureController()
                    VirtualUser:ClickButton2(Vector2.new())
                    Workspace.CurrentCamera.CFrame *= CFrame.Angles(0, .01, 0)
                    task.wait(.05)
                until #Workspace.Folders.NPCs:GetChildren() >= 38

                local Table = {}

                for Index, NPC in pairs(Workspace.Folders.NPCs:GetChildren()) do
                    if not NPC:FindFirstChild("BrownBag") then
                        continue
                    end

                    local BrownBag = NPC:FindFirstChild("BrownBag")

                    Table[NPC] = {
                        Robbable = true,
                        Last_Robbed = tick() - 600,
                        BrownBag = BrownBag,
                    }

                    table.insert(Threads, task.spawn(LPH_NO_VIRTUALIZE(function()
                        while task.wait(.1) do
                            Table[NPC].Robbable = (tick() - Table[NPC].Last_Robbed) >= 600

                            if BrownBag.Transparency == 1 then
                                continue
                            end

                            repeat task.wait() until BrownBag.Transparency == 1

                            Table[NPC].Last_Robbed = tick()
                        end
                    end)))
                end

                return Table
            end)(),
        }

        local Teleport_Tick = tick()

        local function Teleport_Handler(Target_Pos, Tween)
            if game.PlaceId == 15124180230 then
                --Character():FindFirstChild("Humanoid").Sit = true; task.wait(.05)
                Character():PivotTo(CFrame.new(Target_Pos)); task.wait(.05)
                --Character():FindFirstChild("Humanoid").Sit = false
                return true
            end

            LocalPlayer:Kick("Zenith | You are not in a Console Server!")
        end

        local function Fetch_Item(Item)
            local Table = {}

            if (Character():FindFirstChild(Item)) then
                table.insert(Table, Character():FindFirstChild(Item))
            end

            for Index, Object in pairs(Backpack():GetChildren()) do
                if (Object.Name == Item) then
                    table.insert(Table, Object)
                end
            end

            return Table
        end

        local function Fetch_Apartment()
            local Apartments = {
                Workspace:FindFirstChild("Map").Apartments,
                Workspace:FindFirstChild("Map").Locations.DealerAPTs.Apartments,
                Workspace:FindFirstChild("Map").Locations["Large Apartments"].Apartments,
                Workspace:FindFirstChild("Map").Locations.NewGunAPTS.Apartments,
                Workspace:FindFirstChild("Map").Locations["Melrose Apartments"].Units.Unit1.Interior.Apartments,
            }
            
            local Target_Apartment, Closest_Distance = nil, math.huge

            for Index, Object in next, Apartments do
                for Index, Object in next, Object:GetChildren() do
                    if not Object:IsA("Folder") or not Object:FindFirstChild("Apartment") then
                        continue
                    end

                    local Apartment = Object:FindFirstChild("Apartment")

                    local Board = Apartment:FindFirstChild("Board")
                    local Occupation = Board:FindFirstChild("SurfaceGui").Occupation
                    local Magnitude = (CurrentCamera.CFrame.Position - Board.Position).Magnitude

                    if not Apartment:FindFirstChild("Interior"):FindFirstChild("Cooking Pot") then
                        continue
                    end

                    if Occupation.Text == LocalPlayer.Name then
                        return Apartment
                    end

                    if not Occupation.Text:match("VACANT") then
                        continue
                    end

                    if Magnitude < Closest_Distance and Apartment:FindFirstChild("Interior"):FindFirstChild("Cooking Pot") or Apartment:FindFirstChild("Interior"):FindFirstChild("Cooking Pot1") or Apartment:FindFirstChild("Interior"):FindFirstChild("Kitchen") and (Apartment:FindFirstChild("Interior"):FindFirstChild("Kitchen"):FindFirstChild("Cooking Pot") or Apartment:FindFirstChild("Interior"):FindFirstChild("Kitchen"):FindFirstChild("Cooking Pot1")) then
                        Closest_Distance = Magnitude
                        Target_Apartment = Apartment
                    end
                end
            end

            return Target_Apartment
        end

        local function Fetch_Homeless_Person()
            local HomelessPeople = Workspace:FindFirstChild("Folders").CornerSitters
            local Closest_Homeless_Person = nil
            local Closest_Distance = math.huge

            for Index, Homeless_Person in pairs(HomelessPeople:GetChildren()) do
                local RightLowerLeg = Homeless_Person:FindFirstChild("RightLowerLeg")
                local HRP_Self = Character():FindFirstChild("HumanoidRootPart")

                if (math.floor(RightLowerLeg.Rotation.X) ~= 90) then
                    continue
                end

                local Magnitude = (RightLowerLeg.Position - HRP_Self.Position).Magnitude

                if (Magnitude < Closest_Distance) then
                    Closest_Distance = Magnitude
                    Closest_Homeless_Person = Homeless_Person
                end
            end

            return Closest_Homeless_Person
        end

        local function Fetch_Available_ATM()
            local ATMS_Folder = Workspace:FindFirstChild("Map"):FindFirstChild("ATMS")
            local Closest_ATM = nil
            local Closest_Distance = math.huge

            for Index, ATM in pairs(ATMS_Folder:GetChildren()) do
                local ATMScreen = ATM:FindFirstChild("ATMScreen")
                local HRP_Self = Character():FindFirstChild("HumanoidRootPart")

                if (ATMScreen.Transparency ~= 0) then
                    continue
                end

                local Magnitude = (ATM.Position - HRP_Self.Position).Magnitude

                if (Magnitude < Closest_Distance) then
                    Closest_Distance = Magnitude
                    Closest_ATM = ATM
                end
            end

            return Closest_ATM
        end

        local function Fetch_Available_Car()
            local RobbableCars = Workspace:FindFirstChild("Folders").RobbableCars

            local RobbableCar = nil
            local Closest_Distance = math.huge
            
            for Index, Object in pairs(RobbableCars:GetChildren()) do
                local Magnitude = (Object.WorldPivot.Position - Character():FindFirstChild("HumanoidRootPart").Position).Magnitude
                local WindowBreak = Object:FindFirstChild("WindowBreak")
                local WindowBreak_Prompt = WindowBreak:FindFirstChild("Attachment").ProximityPrompt

                if (WindowBreak.Transparency ~= 1) then
                    if (Magnitude < Closest_Distance) then
                        RobbableCar = Object
                        Closest_Distance = Magnitude
                    end
                end
            end

            return RobbableCar
        end

        Init_Functions = {
            Mask = function()
                if Farming_Data.Mask_Debounce then
                    return
                end

                if not Character():FindFirstChild("White Ski Mask") and not Backpack():FindFirstChild("White Ski Mask") then
                    if South_Bronx.Healing then
                        repeat task.wait() until not South_Bronx.Healing
                    end

                    Teleport_Handler(Vector3.new(-367, 4, -321))

                    task.wait(.25)

                    local Buffer_Memory = buffer.create(3)

                    buffer.writeu8(Buffer_Memory, 0, 24)
                    buffer.writeu8(Buffer_Memory, 1, 28)
                    buffer.writeu8(Buffer_Memory, 2, 9)

                    South_Bronx:AddData(true, nil, Buffer_Memory)

                    task.wait(.5)

                    return Init_Functions.Mask()
                end
                
                if not Character():FindFirstChild("White Ski Mask") then
                    Character():FindFirstChild("Humanoid"):EquipTool(Backpack():FindFirstChild("White Ski Mask"))
                    task.wait(.25)
                end

                local Buffer_Memory = buffer.create(2)

                buffer.writeu8(Buffer_Memory, 0, 19)
                buffer.writeu8(Buffer_Memory, 1, 1)

                South_Bronx:AddData(true, nil, Buffer_Memory)

                task.wait(.5)

                Character():FindFirstChild("Humanoid"):UnequipTools(); Farming_Data.Mask_Debounce = true
            end,

            Backpack = function()
                local BackpacksUIHandler = require(PlayerScripts()["Client.Initializer"].Modules.Gameplay.NPCInteractions.BackpacksUIHandler)
                local GetStat = RemoteEvents:WaitForChild("GetStat")

                local Closet = GetStat:InvokeServer(
                    "Character",
                    "Closet"
                )

                if not Character():FindFirstChild("Backpack") then
                    if #Closet["Backpacks"] < 1 then
                        if South_Bronx.Healing then
                            repeat task.wait() until not South_Bronx.Healing
                        end

                        Teleport_Handler(Vector3.new(996, 5, 425))

                        task.wait(.5)

                        local Buffer_Memory = buffer.create(4)

                        buffer.writeu8(Buffer_Memory, 0, 29)
                        buffer.writeu8(Buffer_Memory, 1, 1)
                        buffer.writeu8(Buffer_Memory, 2, 9)
                        buffer.writeu8(Buffer_Memory, 3, BackpacksUIHandler.DisplayItems["BronxsBacks"][4].ID)

                        South_Bronx:AddData(true, nil, Buffer_Memory); task.wait(.5)

                        task.wait(.5)

                        return Init_Functions.Backpack()
                    end

                    local Dresser = (function()
                        local Apartments = {
                            Workspace:FindFirstChild("Map").Apartments,
                            Workspace:FindFirstChild("Map").Locations.DealerAPTs.Apartments,
                            Workspace:FindFirstChild("Map").Locations["Large Apartments"].Apartments,
                            Workspace:FindFirstChild("Map").Locations.NewGunAPTS.Apartments,
                            Workspace:FindFirstChild("Map").Locations["Melrose Apartments"].Units.Unit1.Interior.Apartments,
                        }
                        local Closest_Dresser, Closest_Distance = nil, 9e9

                        for Index, Object in next, Apartments do
                            for Index, Object in pairs(Object:GetChildren()) do
                                if not Object:IsA("Folder") or not Object:FindFirstChild("Apartment") then
                                    continue
                                end

                                local Interior = Object:FindFirstChild("Apartment").Interior
                                local Box = Object:FindFirstChild("Box", true)
                                local Dresser = Box and Object:FindFirstChild("Box", true).Parent

                                if not Dresser then
                                    continue
                                end

                                local Magnitude = (CurrentCamera.CFrame.Position - Box.Position).Magnitude

                                if Magnitude < Closest_Distance then
                                    Closest_Distance = Magnitude; Closest_Dresser = Dresser
                                end
                            end
                        end

                        return Closest_Dresser
                    end)()

                    if South_Bronx.Healing then
                        repeat task.wait() until not South_Bronx.Healing
                    end

                    Teleport_Handler(Dresser:FindFirstChild("Box").Position + Vector3.new(0, 3, 0))

                    task.wait(.5)

                    local Target_ID = (function()
                        for Index, Value in next, BackpacksUIHandler.DisplayItems["BronxsBacks"] do
                            if table.find(Closet.Backpacks, Value.Name) then
                                return Value.ID
                            end
                        end
                    end)()

                    local Buffer_Memory = buffer.create(4)

                    buffer.writeu8(Buffer_Memory, 0, 29)
                    buffer.writeu8(Buffer_Memory, 1, 2)
                    buffer.writeu8(Buffer_Memory, 2, 9)
                    buffer.writeu8(Buffer_Memory, 3, Target_ID)

                    South_Bronx:AddData(true, nil, Buffer_Memory)

                    task.wait(2)

                    return Init_Functions.Backpack()
                end
            end,
            
            Crowbar = function()
                local Crowbar_Pos = Vector3.new(1004, 6, -324)
                local PromptPurchases = Workspace:FindFirstChild("Folders").PromptPurchases

                if not Character():FindFirstChild("Crowbar") and not LocalPlayer:WaitForChild("Backpack"):FindFirstChild("Crowbar") then
                    if South_Bronx.Healing then
                        repeat task.wait() until not South_Bronx.Healing
                    end

                    Teleport_Handler(Crowbar_Pos)

                    repeat task.wait() until PromptPurchases:FindFirstChild("Crowbar")

                    local Crowbar = PromptPurchases:FindFirstChild("Crowbar")
                    local Crowbar_Prompt = Crowbar:FindFirstChild("proxprompt").ProximityPrompt

                    for Index, Object in pairs(PromptPurchases:GetChildren()) do
                        if Object.Name == "Crowbar" then
                            continue
                        end

                        Object:FindFirstChild("proxprompt"):FindFirstChildOfClass("ProximityPrompt").Enabled = false
                    end; task.wait(.05)

                    fireproximityprompt(Crowbar_Prompt)

                    task.wait(1)

                    for Index, Object in pairs(PromptPurchases:GetChildren()) do
                        if Object.Name == "Crowbar" then
                            continue
                        end
                        
                        Object:FindFirstChild("proxprompt"):FindFirstChildOfClass("ProximityPrompt").Enabled = true
                    end

                    return Init_Functions.Crowbar()
                end
            end,

            Gun = function()
                if not Character():FindFirstChild("Ammo", true) and not Backpack():FindFirstChild("Ammo", true) then
                    if South_Bronx.Healing then
                        repeat task.wait() until not South_Bronx.Healing
                    end

                    Teleport_Handler(Vector3.new(184, 8, -190))

                    local TP9_Elite = Workspace.Folders.PromptPurchases:WaitForChild("TP9 Elite")
                    local TP9_Elite_Prompt = TP9_Elite.proxprompt:FindFirstChildOfClass("ProximityPrompt")
                    
                    for Index, Object in pairs(Workspace.Folders.PromptPurchases:GetChildren()) do
                        if Object.Name == "TP9 Elite" then
                            continue
                        end
                        
                        Object:FindFirstChild("proxprompt"):FindFirstChildOfClass("ProximityPrompt").Enabled = false
                    end

                    task.wait(.05)

                    fireproximityprompt(TP9_Elite_Prompt)

                    task.wait(1)

                    for Index, Object in pairs(Workspace.Folders.PromptPurchases:GetChildren()) do
                        if Object.Name == "TP9 Elite" then
                            continue
                        end
                        
                        Object:FindFirstChild("proxprompt"):FindFirstChildOfClass("ProximityPrompt").Enabled = true
                    end

                    return Init_Functions.Gun()
                end
            end,

            Apartment = function()
                local Apartment = Fetch_Apartment()

                if not Apartment then
                    Teleport_Handler(Vector3.new(-788, 23, 595))
                    
                    repeat
                        Apartment = Fetch_Apartment()
                        task.wait(.5)
                    until Apartment
                end


                local Board = Apartment:FindFirstChild("Board")
                local Board_Prompt = Board:FindFirstChildOfClass("ProximityPrompt")
                local Occupation = Board:FindFirstChild("SurfaceGui").Occupation

                if Occupation.Text ~= LocalPlayer.Name then
                    repeat
                        if South_Bronx.Healing then
                            repeat task.wait() until not South_Bronx.Healing
                        end

                        Teleport_Handler(Board.Position)

                        task.wait(.5)

                        fireproximityprompt(Board_Prompt)

                        task.wait(1.25)
                    until Occupation.Text ~= "VACANT"

                    task.wait(.5)

                    return Init_Functions.Apartment()
                end

                Farming_Data.Current_Apartment = Apartment
                Farming_Data.Apartment_Pot = Apartment:FindFirstChild("Interior"):FindFirstChild("Cooking Pot") or Apartment:FindFirstChild("Interior"):FindFirstChild("Cooking Pot1") or Apartment:FindFirstChild("Interior"):FindFirstChild("Kitchen") and (Apartment:FindFirstChild("Interior"):FindFirstChild("Kitchen"):FindFirstChild("Cooking Pot") or Apartment:FindFirstChild("Interior"):FindFirstChild("Kitchen"):FindFirstChild("Cooking Pot1"))
                Farming_Data.Apartment_Pot_Timer = Farming_Data.Apartment_Pot:FindFirstChild("Timer").TextLabel

                local Door = Apartment:FindFirstChild("Doors").Door
                local DoorLock_Prompt = Door:FindFirstChild("LockAttachment") and Door:FindFirstChild("LockAttachment"):FindFirstChildOfClass("ProximityPrompt") or Door:FindFirstChild("LockAttach"):FindFirstChildOfClass("ProximityPrompt")
                local Interact = Door:FindFirstChild("Interact")
                local Interact_Prompt = Interact and Interact:FindFirstChild("DoorAttachment") and Interact:FindFirstChild("DoorAttachment"):FindFirstChildOfClass("ProximityPrompt") or Door:FindFirstChild("DoorAttach"):FindFirstChildOfClass("ProximityPrompt")

                if not Interact then Interact = Door end

                if DoorLock_Prompt.ActionText ~= "Unlock" 
                or math.floor(Door.Rotation.Y) % 90 ~= 0 then
                    if South_Bronx.Healing then
                        repeat task.wait() until not South_Bronx.Healing
                    end

                    if math.floor(Door.Rotation.Y) % 90 ~= 0 then
                        Teleport_Handler(Door.Position)

                        task.wait(.25)

                        fireproximityprompt(Interact_Prompt)

                        task.wait(.75)
                    end

                    if South_Bronx.Healing then
                        repeat task.wait() until not South_Bronx.Healing
                    end

                    if DoorLock_Prompt.ActionText ~= "Unlock" then
                        Teleport_Handler(Door.Position)

                        task.wait(.25)

                        fireproximityprompt(DoorLock_Prompt)

                        task.wait(.75)
                    end

                    return Init_Functions.Apartment()
                end; task.wait(.5)

                if Apartment:FindFirstChild("Doors"):FindFirstChild("BackDoor") then
                    local BackDoor = Apartment:FindFirstChild("Doors").BackDoor
                    local DoorLock_Prompt = BackDoor:FindFirstChild("LockAttachment") and BackDoor:FindFirstChild("LockAttachment"):FindFirstChildOfClass("ProximityPrompt") or BackDoor:FindFirstChild("LockAttach"):FindFirstChildOfClass("ProximityPrompt")
                    local Interact = BackDoor:FindFirstChild("Interact")
                    local Interact_Prompt = Interact and Interact:FindFirstChild("DoorAttachment") and Interact:FindFirstChild("DoorAttachment"):FindFirstChildOfClass("ProximityPrompt") or BackDoor:FindFirstChild("DoorAttach"):FindFirstChildOfClass("ProximityPrompt")

                    if not Interact then Interact = BackDoor end

                    if DoorLock_Prompt.ActionText ~= "Unlock" 
                    or math.floor(BackDoor.Rotation.Y) % 90 ~= 0 then
                        if South_Bronx.Healing then
                            repeat task.wait() until not South_Bronx.Healing
                        end

                        if math.floor(BackDoor.Rotation.Y) % 90 ~= 0 then
                            Teleport_Handler(BackDoor.Position)

                            task.wait(.25)

                            fireproximityprompt(Interact_Prompt)

                            task.wait(.75)
                        end

                        if South_Bronx.Healing then
                            repeat task.wait() until not South_Bronx.Healing
                        end

                        if DoorLock_Prompt.ActionText ~= "Unlock" then
                            Teleport_Handler(BackDoor.Position)

                            task.wait(.25)

                            fireproximityprompt(DoorLock_Prompt)

                            task.wait(.75)
                        end

                        return Init_Functions.Apartment()
                    end
                end
            end,

            Box_Farm = function(Itterations)
                if Itterations == 0 then
                    local Darrian_Johnson = Workspace:FindFirstChild("Folders").NPCs:WaitForChild("Darrian Johnson")

                    if South_Bronx.Healing then
                        repeat task.wait() until not South_Bronx.Healing
                    end

                    Teleport_Handler(Darrian_Johnson.WorldPivot.Position + Vector3.new(0, 2, 0), true)

                    task.wait(.5)

                    if South_Bronx.Healing then
                        repeat task.wait() until not South_Bronx.Healing
                    end

                    local Buffer_Memory = buffer.create(3)

                    buffer.writeu8(Buffer_Memory, 0, 22)
                    buffer.writeu8(Buffer_Memory, 1, 1)
                    buffer.writeu8(Buffer_Memory, 2, 2)

                    South_Bronx:AddData(true, nil, Buffer_Memory); task.wait(.5)

                    task.wait(.5)

                    return
                end

                local PlaceHere = Workspace:FindFirstChild("Interactions").PlaceHere
                local PlaceHere_Prompt = PlaceHere:FindFirstChild("Attachment").ProximityPrompt

                if not (Character():FindFirstChild("Crate"))
                and not (Backpack():FindFirstChild("Crate")) then
                    if South_Bronx.Healing then
                        repeat task.wait() until not South_Bronx.Healing
                    end

                    Teleport_Handler(PlaceHere.Position + Vector3.new(0, 4, 0), true)

                    task.wait(.5)

                    repeat
                        if South_Bronx.Healing then
                            repeat task.wait() until not South_Bronx.Healing
                        end

                        Teleport_Handler(PlaceHere.Position + Vector3.new(0, 4, 0))

                        fireproximityprompt(PlaceHere_Prompt)

                        task.wait(1)
                    until (Character():FindFirstChild("Crate") or Backpack():FindFirstChild("Crate") or ClassicNotification().Text:match("You do not have an active job session!") and ClassicNotification().TextTransparency == 0)

                    if (ClassicNotification().Text:match("You do not have an active job session!") and ClassicNotification().TextTransparency == 0) then
                        local Darrian_Johnson = Workspace:FindFirstChild("Folders").NPCs:WaitForChild("Darrian Johnson")

                        if South_Bronx.Healing then
                            repeat task.wait() until not South_Bronx.Healing
                        end

                        Teleport_Handler(Darrian_Johnson.WorldPivot.Position + Vector3.new(0, 2, 0), true)

                        task.wait(.5)

                        if South_Bronx.Healing then
                            repeat task.wait() until not South_Bronx.Healing
                        end

                        local Buffer_Memory = buffer.create(3)

                        buffer.writeu8(Buffer_Memory, 0, 22)
                        buffer.writeu8(Buffer_Memory, 1, 1)
                        buffer.writeu8(Buffer_Memory, 2, 1)

                        South_Bronx:AddData(true, nil, Buffer_Memory); task.wait(.5)

                        task.wait(.5)

                        repeat task.wait() until ClassicNotification().TextTransparency == 1
                    end

                    return Init_Functions.Box_Farm(Itterations)
                end
                
                local function Emulate_Movements()
                    for i = 1, 8 do
                        VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.W, false, nil)
                        task.wait(.2)
                        VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.W, false, nil)
                        VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.A, false, nil)
                        task.wait(.2)
                        VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.A, false, nil)
                        VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.S, false, nil)
                        task.wait(.2)
                        VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.S, false, nil)
                        VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.D, false, nil)
                        task.wait(.2)
                        VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.D, false, nil)
                    end
                end

                Emulate_Movements()

                task.wait(.5)

                if South_Bronx.Healing then
                    repeat task.wait() until not South_Bronx.Healing
                end

                local ClickBox = Workspace:FindFirstChild("Interactions").CrateTruck.Model.ClickBox
                local ClickBox_Prompt = ClickBox:FindFirstChild("Attachment").ProximityPrompt

                Teleport_Handler(Vector3.new(-401, 3, -74), true)
                
                task.wait(.5)

                Emulate_Movements()

                task.wait(.5)

                repeat
                    if South_Bronx.Healing then
                        repeat task.wait() until not South_Bronx.Healing
                    end

                    Teleport_Handler(ClickBox.Position)

                    task.wait(.5)

                    if South_Bronx.Healing then
                        repeat task.wait() until not South_Bronx.Healing
                    end

                    if not (Character():FindFirstChild("Crate")) then
                        Character():FindFirstChild("Humanoid"):EquipTool(Backpack():FindFirstChild("Crate"))
                        task.wait(.5)
                    end

                    if South_Bronx.Healing then
                        repeat task.wait() until not South_Bronx.Healing
                    end

                    fireproximityprompt(ClickBox_Prompt)

                    task.wait(.5)
                until not Character():FindFirstChild("Crate") and not Backpack():FindFirstChild("Crate")

                task.wait(.5)

                Emulate_Movements()

                return Init_Functions.Box_Farm(Itterations - 1)
            end,
        }
        
        Farming_Functions = {
            Purchase_Marshmallow_Ingredients = function()
                if South_Bronx.Healing then
                    repeat task.wait() until not South_Bronx.Healing
                end

                local Water = Fetch_Item("Water")
                local Sugar_Block_Bag = Fetch_Item("Sugar Block Bag")
                local Gelatin = Fetch_Item("Gelatin")

                if #Water == 0
                or #Sugar_Block_Bag == 0
                or #Gelatin == 0 then
                    local Lamont_Bell = Workspace:FindFirstChild("Folders").NPCs:WaitForChild("Lamont Bell")

                    if South_Bronx.Healing then
                        repeat task.wait() until not South_Bronx.Healing
                    end

                    Teleport_Handler(Lamont_Bell.WorldPivot.Position + Vector3.new(2, 0, 0))

                    task.wait(.25)

                    if (#Water == 0) then
                        local Buffer_Memory = buffer.create(3)

                        buffer.writeu8(Buffer_Memory, 0, 24)
                        buffer.writeu8(Buffer_Memory, 1, Lamont_Bell:GetAttribute("ID") or 255)
                        buffer.writeu8(Buffer_Memory, 2, 3)

                        South_Bronx:AddData(true, nil, Buffer_Memory)

                        task.wait(.4)
                    end

                    if (#Sugar_Block_Bag == 0) then
                        local Buffer_Memory = buffer.create(3)

                        buffer.writeu8(Buffer_Memory, 0, 24)
                        buffer.writeu8(Buffer_Memory, 1, Lamont_Bell:GetAttribute("ID") or 255)
                        buffer.writeu8(Buffer_Memory, 2, 2)

                        South_Bronx:AddData(true, nil, Buffer_Memory)

                        task.wait(.4)
                    end

                    if (#Gelatin == 0) then
                        local Buffer_Memory = buffer.create(3)

                        buffer.writeu8(Buffer_Memory, 0, 24)
                        buffer.writeu8(Buffer_Memory, 1, Lamont_Bell:GetAttribute("ID") or 255)
                        buffer.writeu8(Buffer_Memory, 2, 1)

                        South_Bronx:AddData(true, nil, Buffer_Memory)

                        task.wait(.4)
                    end

                    return Farming_Functions.Purchase_Marshmallow_Ingredients()
                end
            end,

            Pour_Water = function()
                local Cooking_Pot = Farming_Data.Apartment_Pot
                local Cooking_Pot_Prompt = Cooking_Pot:FindFirstChild("Attachment").ProximityPrompt

                if not (Character():FindFirstChild("Water")) then
                    Character():FindFirstChild("Humanoid"):EquipTool(Backpack():FindFirstChild("Water"))
                    task.wait(.25)
                end

                repeat
                    if South_Bronx.Healing then
                        repeat task.wait() until not South_Bronx.Healing
                    end

                    Teleport_Handler(Cooking_Pot.Position + Vector3.new(0, 2, 0))

                    task.wait(.5)

                    fireproximityprompt(Cooking_Pot_Prompt)

                    task.wait(1.3)
                until (TaskUpdate().Text:match("Wait") and not Character():FindFirstChild("Water")) or (ClassicNotification().Text == "You do not have permission to cook in this apartment." and ClassicNotification().TextTransparency == 0)

                if (ClassicNotification().Text == "You do not have permission to cook in this apartment." and ClassicNotification().TextTransparency == 0) then
                    Init_Functions.Apartment(); task.wait(.25)
                    return Farming_Functions.Pour_Water()
                end
            end,

            Add_Gelatin_And_Sugar_Block_Bag = function()
                local Cooking_Pot = Farming_Data.Apartment_Pot
                local Cooking_Pot_Prompt = Cooking_Pot:FindFirstChild("Attachment").ProximityPrompt

                if not (Character():FindFirstChild("Sugar Block Bag")) then
                    Character():FindFirstChild("Humanoid"):EquipTool(Backpack():FindFirstChild("Sugar Block Bag"))
                    task.wait(.25)
                end

                repeat
                    if South_Bronx.Healing then
                        repeat task.wait() until not South_Bronx.Healing
                    end

                    Teleport_Handler(Cooking_Pot.Position + Vector3.new(0, 2, 0))

                    task.wait(.5)

                    fireproximityprompt(Cooking_Pot_Prompt)

                    task.wait(1.3)
                until (TaskUpdate().Text:match("Pour")) and not (Character():FindFirstChild("Sugar Block Bag"))
                

                if not (Character():FindFirstChild("Gelatin")) then
                    Character():FindFirstChild("Humanoid"):EquipTool(Backpack():FindFirstChild("Gelatin"))
                    task.wait(.25)
                end

                repeat
                    if South_Bronx.Healing then
                        repeat task.wait() until not South_Bronx.Healing
                    end

                    Teleport_Handler(Cooking_Pot.Position + Vector3.new(0, 2, 0))

                    task.wait(.5)

                    fireproximityprompt(Cooking_Pot_Prompt)

                    task.wait(1.3)
                until (TaskUpdate().Text:match("Let")) and not (Character():FindFirstChild("Gelatin"))
            end,

            Bag_Marshmallow_And_Sell = function()
                if South_Bronx.Healing then
                    repeat task.wait() until not South_Bronx.Healing
                end

                local Cooking_Pot = Farming_Data.Apartment_Pot
                local Cooking_Pot_Prompt = Cooking_Pot:FindFirstChild("Attachment").ProximityPrompt

                if not (Character():FindFirstChild("Empty Bag")) then
                    Character():FindFirstChild("Humanoid"):EquipTool(Backpack():FindFirstChild("Empty Bag"))
                    task.wait(.25)
                end

                repeat
                    if South_Bronx.Healing then
                        repeat task.wait() until not South_Bronx.Healing
                    end

                    Teleport_Handler(Cooking_Pot.Position + Vector3.new(0, 2, 0))

                    task.wait(.25)

                    fireproximityprompt(Cooking_Pot_Prompt)

                    task.wait(.25)
                until (Character():FindFirstChild("Small Marshmallow Bag") or Character():FindFirstChild("Medium Marshmallow Bag") or Character():FindFirstChild("Large Marshmallow Bag"))

                local Lamont_Bell = Workspace:FindFirstChild("Folders").NPCs:WaitForChild("Lamont Bell")
                local Lamont_Bell_Prompt = Lamont_Bell:FindFirstChild("UpperTorso").ProximityPrompt

                if South_Bronx.Healing then
                    repeat task.wait() until not South_Bronx.Healing
                end

                Teleport_Handler(Lamont_Bell.WorldPivot.Position + Vector3.new(0, 2, 0))

                task.wait(.25)

                if South_Bronx.Healing then
                    repeat task.wait() until not South_Bronx.Healing
                end

                local Old_Count_S = Fetch_Item("Small Marshmallow Bag")
                local Old_Count_M = Fetch_Item("Medium Marshmallow Bag")
                local Old_Count_L = Fetch_Item("Large Marshmallow Bag")

                for Index = 1, 3 do
                    Character():FindFirstChild("Humanoid"):UnequipTools()

                    if PlayerGui():FindFirstChild("DialogueUI") then
                        local MainFrame = PlayerGui():FindFirstChild("DialogueUI").MainFrame

                        pcall(function()
                            getconnections(MainFrame.ResponseFrame.List["2"].MouseButton1Click)[1]:Fire()
                        end); repeat task.wait() until not PlayerGui():FindFirstChild("DialogueUI")
                    end

                    for Index, Object in pairs(Backpack():GetChildren()) do
                        if (Object.Name:find("Marshmallow")) then
                            Character():FindFirstChild("Humanoid"):EquipTool(Object)

                            task.wait(.1)
                            
                            fireproximityprompt(Lamont_Bell_Prompt)

                            task.wait(.4)
                        end
                    end; Character():FindFirstChild("Humanoid"):UnequipTools()
                end

                if PlayerGui():FindFirstChild("DialogueUI") then
                    local MainFrame = PlayerGui():FindFirstChild("DialogueUI").MainFrame

                    pcall(function()
                        getconnections(MainFrame.ResponseFrame.List["2"].MouseButton1Click)[1]:Fire()
                    end); repeat task.wait() until not PlayerGui():FindFirstChild("DialogueUI")
                end

                local New_Count_S = Fetch_Item("Small Marshmallow Bag")
                local New_Count_M = Fetch_Item("Medium Marshmallow Bag")
                local New_Count_L = Fetch_Item("Large Marshmallow Bag")

                local Final = ((#New_Count_S - #Old_Count_S) + (#New_Count_M - #Old_Count_M) + (#New_Count_L - #Old_Count_L))
                Config.Statistics["Marshmallows Sold"] -= Final; task.wait(.25)
            end,

            Purchase_Fake_ID = function()
                local FakeIDSeller = Workspace:FindFirstChild("Folders").NPCs:WaitForChild("FakeIDSeller")
                local FakeIDSeller_Prompt = FakeIDSeller:FindFirstChild("UpperTorso").Attachment.ProximityPrompt
                
                if not (Character():FindFirstChild("Fake ID")) and not (Backpack():FindFirstChild("Fake ID")) then
                    if South_Bronx.Healing then
                        repeat task.wait() until not South_Bronx.Healing
                    end

                    Teleport_Handler(FakeIDSeller:FindFirstChild("UpperTorso").Position + Vector3.new(0, 1, 0))

                    task.wait(.25)

                    fireproximityprompt(FakeIDSeller_Prompt)

                    task.wait(1.1)

                    return Farming_Functions.Purchase_Fake_ID()
                end
            end,

            Apply_For_Card = function()            
                local Bank_Teller = Workspace:FindFirstChild("Folders").NPCs:WaitForChild("Bank Teller")
                local Bank_Teller_Head = Bank_Teller:FindFirstChild("Head")
                local Bank_Teller_Prompt = Bank_Teller:FindFirstChild("UpperTorso").Attachment.ProximityPrompt

                if South_Bronx.Healing then
                    repeat task.wait() until not South_Bronx.Healing
                end

                Teleport_Handler(Vector3.new(-49, 4, -311))
                
                task.wait(.25)

                repeat task.wait() until math.floor(Bank_Teller_Head.Rotation.X) == 0

                local Safety_Counter = 0

                repeat
                    if not (Character():FindFirstChild("Fake ID")) then
                        Character():FindFirstChild("Humanoid"):EquipTool(Backpack():FindFirstChild("Fake ID"))
                        task.wait(.25)
                    end

                    Teleport_Handler(Vector3.new(-49, 4, -311))

                    task.wait(.1)

                    --[[Bank_Teller_Prompt:InputHoldBegin()
                    task.wait(Bank_Teller_Prompt.HoldDuration + .1)
                    Bank_Teller_Prompt:InputHoldEnd()]]

                    local Result, Latest, Timeout = nil, tick(), 2

                    table.insert(Threads, task.spawn(function()
                        Result = fireproximityprompt(Bank_Teller_Prompt)
                    end))

                    repeat task.wait() until Result or (tick() - Latest) > Timeout

                    Safety_Counter += 1

                    task.wait(1)
                until not (Character():FindFirstChild("Fake ID")) and not (Backpack():FindFirstChild("Fake ID")) or Safety_Counter >= 5

                if (Safety_Counter >= 5 and (Character():FindFirstChild("Fake ID") or Backpack():FindFirstChild("Fake ID"))) then
                    repeat task.wait() until (ClassicNotification().TextTransparency == 1)

                    local CardPickup = Workspace:FindFirstChild("CardPickup")

                    if not CardPickup then
                        repeat
                            CardPickup = Workspace:FindFirstChild("CardPickup")
                            task.wait()
                        until CardPickup
                    end

                    local CardPickup_Prompt = CardPickup:FindFirstChild("Attachment").ProximityPrompt

                    Teleport_Handler(CardPickup.Position + Vector3.new(0, 2, 0))
                    
                    task.wait(.25)

                    repeat
                        fireproximityprompt(CardPickup_Prompt)
                        task.wait(.25)
                    until (ClassicNotification().TextTransparency ~= 1)

                    return Farming_Functions.Apply_For_Card()
                end
            end,

            Pickup_Card_And_Swipe_Card = function()
                local CardPickup = Workspace:FindFirstChild("Interactions").CardPickup
                local CardPickup_Prompt = CardPickup:FindFirstChild("Attachment").ProximityPrompt

                if South_Bronx.Healing then
                    repeat task.wait() until not South_Bronx.Healing
                end

                Teleport_Handler(CardPickup.Position + Vector3.new(0, 2, 0))

                task.wait(.25)

                local Old_Cards = #Fetch_Item("Card")
                local New_Cards = #Fetch_Item("Card")

                repeat
                    fireproximityprompt(CardPickup_Prompt)

                    task.wait(.1)

                    New_Cards = #Fetch_Item("Card")
                until (ClassicNotification().TextTransparency ~= 1) or (New_Cards - Old_Cards) >= 1
                
                task.wait(.25)

                while (Character():FindFirstChild("Card") or Backpack():FindFirstChild("Card")) do
                    local Available_ATM = Fetch_Available_ATM()

                    if (Available_ATM) then
                        local ATM_Prompt = Available_ATM:FindFirstChild("Attachment").ProximityPrompt

                        if South_Bronx.Healing then
                            repeat task.wait() until not South_Bronx.Healing
                        end

                        Teleport_Handler(Available_ATM.Position)

                        task.wait(.25)

                        repeat
                            if South_Bronx.Healing then
                                repeat task.wait() until not South_Bronx.Healing
                            end

                            Teleport_Handler(Available_ATM.Position)

                            task.wait(.25)

                            fireproximityprompt(ATM_Prompt)

                            task.wait(.25)
                        until (PlayerGui():FindFirstChild("ATM")) or Available_ATM:FindFirstChild("ATMScreen").Transparency == 1

                        if Available_ATM:FindFirstChild("ATMScreen").Transparency == 1 then
                            continue
                        end

                        local ATM_Gui = PlayerGui():FindFirstChild("ATM")
                        local SwipeButton = ATM_Gui and ATM_Gui:FindFirstChild("Frame").Swipe

                        repeat
                            if South_Bronx.Healing then
                                repeat task.wait() until not South_Bronx.Healing
                            end

                            Teleport_Handler(Available_ATM.Position)

                            if not (Character():FindFirstChild("Card")) then
                                Character():FindFirstChild("Humanoid"):EquipTool(Backpack():FindFirstChild("Card"))
                                task.wait(.25)
                            end

                            if not (PlayerGui():FindFirstChild("ATM")) then
                                fireproximityprompt(ATM_Prompt)
                                
                                task.wait(.25)

                                ATM_Gui = PlayerGui():FindFirstChild("ATM")
                                SwipeButton = ATM_Gui and ATM_Gui:FindFirstChild("Frame").Swipe
                            end

                            pcall(function()
                                SwipeButton.Size = UDim2.new(10, 0, 10, 0)
                                SwipeButton.Position = UDim2.new(-5, 0, -2, 0)
                            end)

                            pcall(function()
                                GuiService.SelectedObject = ATM_Gui:FindFirstChild("Frame").Swipe

                                task.wait(.25)

                                VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.Return, false, game)
                                task.wait(.05)
                                VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.BackSlash, false, game)
                                task.wait(0.05)
                                VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.Return, false, game)
                                task.wait(.05)
                                VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.BackSlash, false, game)
                                task.wait(0.05)
                            end)

                            pcall(function()
                                replicatesignal(ATM_Gui:FindFirstChild("Frame").Swipe.MouseButton1Click, LocalPlayer)
                                task.wait(.5)
                            end)

                            if (Character():FindFirstChild("Card")) then
                                pcall(function()
                                    mousemoveabs(CurrentCamera.ViewportSize.X * .725, CurrentCamera.ViewportSize.Y * .6); task.wait(.25)
                                    mouse1click(); task.wait(.5)
                                end)
                            end

                            task.wait(.25)
                        until not (Character():FindFirstChild("Card")) or (Available_ATM:FindFirstChild("ATMScreen").Transparency == 1)

                        Config.Statistics["Cards Swiped"] += 1

                        repeat task.wait() until (Available_ATM:FindFirstChild("ATMScreen").Transparency == 1); task.wait(.25)
                    else
                        break
                    end
                end
            end,

            Purchase_Chip_Ingredients = function()
                local LuciaVillanueva = Workspace:FindFirstChild("Folders").NPCs:WaitForChild("LuciaVillanueva")
                local Potato = Fetch_Item("Potato")
                local Flour = Fetch_Item("Flour")

                if (#Potato == 0)
                or (#Flour == 0) then
                    if South_Bronx.Healing then
                        repeat task.wait() until not South_Bronx.Healing
                    end

                    Teleport_Handler(Vector3.new(-760, 4, -196))

                    task.wait(.25)

                    if (#Potato == 0) then
                        local Buffer_Memory = buffer.create(3)

                        buffer.writeu8(Buffer_Memory, 0, 24)
                        buffer.writeu8(Buffer_Memory, 1, LuciaVillanueva:GetAttribute("ID") or 255)
                        buffer.writeu8(Buffer_Memory, 2, 2)

                        South_Bronx:AddData(true, nil, Buffer_Memory)
                        
                        task.wait(.4)
                    end

                    if (#Flour == 0) then
                        local Buffer_Memory = buffer.create(3)

                        buffer.writeu8(Buffer_Memory, 0, 24)
                        buffer.writeu8(Buffer_Memory, 1, LuciaVillanueva:GetAttribute("ID") or 255)
                        buffer.writeu8(Buffer_Memory, 2, 1)

                        South_Bronx:AddData(true, nil, Buffer_Memory)

                        task.wait(.4)
                    end

                    return Farming_Functions.Purchase_Chip_Ingredients()
                end
            end,

            Claim_Task_For_Chips = function()
                local Labaratory = Workspace:FindFirstChild("Map").Locations:FindFirstChild("The Laboratory")
                local Clipboard = Labaratory:FindFirstChild("Prompts").Clipboard
                local Clipboard_Prompt = Clipboard:FindFirstChild("ProximityPrompt")

                repeat
                    if South_Bronx.Healing then
                        repeat task.wait() until not South_Bronx.Healing
                    end

                    Teleport_Handler(Clipboard.Position)

                    task.wait(.25)

                    fireproximityprompt(Clipboard_Prompt)

                    task.wait(.25)
                until (TaskUpdate().Text:match("Task"))
            end,

            Cut_Potato = function()
                local Labaratory = Workspace:FindFirstChild("Map").Locations:FindFirstChild("The Laboratory")
                local Potato_Cutter = Labaratory:FindFirstChild("Cutting Boards"):FindFirstChild("Potato Cutter")
                local Potato_Cutter_Prompt = Potato_Cutter:FindFirstChild("Model").Union.Attachment.ProximityPrompt

                if not (Character():FindFirstChild("Potato")) then
                    Character():FindFirstChild("Humanoid"):EquipTool(Backpack():FindFirstChild("Potato"))
                    task.wait(.25)
                end

                local Latest, Timeout = tick(), 4

                repeat
                    if South_Bronx.Healing then
                        repeat task.wait() until not South_Bronx.Healing
                    end

                    Teleport_Handler(Potato_Cutter.WorldPivot.Position + Vector3.new(0, 2, 0))

                    task.wait(.25)

                    fireproximityprompt(Potato_Cutter_Prompt)

                    task.wait(.25)
                until CurrentCamera.CameraType == Enum.CameraType.Scriptable or TaskUpdate().Text:match("Grab a plastic") or (not Character():FindFirstChild("Potato") and not Backpack():FindFirstChild("Potato")) -- or (Latest - tick()) > Timeout

                repeat task.wait() until CurrentCamera.CameraType ~= Enum.CameraType.Scriptable
            end,

            Bag_Cut_Potato = function()
                local Labaratory = Workspace:FindFirstChild("Map").Locations:FindFirstChild("The Laboratory")
                local Plastic_Bag = Labaratory:FindFirstChild("Prompts"):FindFirstChild("Plastic Bag")
                local Plastic_Bag_Prompt = Plastic_Bag:FindFirstChild("Attachment").ProximityPrompt

                local Latest, Timeout = tick(), 4

                repeat
                    if South_Bronx.Healing then
                        repeat task.wait() until not South_Bronx.Healing
                    end

                    Teleport_Handler(Plastic_Bag.Position + Vector3.new(0, 2, 0))

                    task.wait(.25)

                    fireproximityprompt(Plastic_Bag_Prompt)

                    task.wait(.25)
                until CurrentCamera.CameraType == Enum.CameraType.Scriptable or TaskUpdate().Text:match("Head to the") -- or (Latest - tick()) > Timeout

                repeat task.wait() until CurrentCamera.CameraType ~= Enum.CameraType.Scriptable
            end,

            Mix_Flour_And_Potato = function()
                local Labaratory = Workspace:FindFirstChild("Map").Locations:FindFirstChild("The Laboratory")
                local Bowl = Labaratory:FindFirstChild("Bowls"):FindFirstChildOfClass("UnionOperation")
                local Bowl_Prompt = Bowl:FindFirstChild("ProximityPrompt")

                if not (Character():FindFirstChild("Flour")) then
                    Character():FindFirstChild("Humanoid"):EquipTool(Backpack():FindFirstChild("Flour"))
                    task.wait(.25)
                end

                local Latest, Timeout = tick(), 4

                repeat
                    if South_Bronx.Healing then
                        repeat task.wait() until not South_Bronx.Healing
                    end

                    Teleport_Handler(Bowl.Position + Vector3.new(0, 3, 0))

                    task.wait(.25)

                    fireproximityprompt(Bowl_Prompt)

                    task.wait(.25)
                until CurrentCamera.CameraType == Enum.CameraType.Scriptable or TaskUpdate().Text:match("Pour the") or (not Character():FindFirstChild("Flour") and not Backpack():FindFirstChild("Flour"))  -- or (Latest - tick()) > Timeout

                repeat task.wait() until CurrentCamera.CameraType ~= Enum.CameraType.Scriptable
            end,

            Pour_Potato_Chips_Into_Pot = function()
                local Labaratory = Workspace:FindFirstChild("Map").Locations:FindFirstChild("The Laboratory")
                local Pots = Labaratory:FindFirstChild("Pots"):GetChildren()

                for Index = 1, #Pots do
                    local Pot = Pots[math.random(1, #Pots)]

                    repeat
                        if South_Bronx.Healing then
                            repeat task.wait() until not South_Bronx.Healing
                        end

                        Teleport_Handler(Pot.Position + Vector3.new(0, 2, 0))

                        task.wait(.25)

                        fireproximityprompt(Pot:FindFirstChild("ProximityPrompt"))

                        task.wait(.5)
                    until (ClassicNotification().Text == "This pot is in use."
                    or ClassicNotification().Text == "You have 120 seconds to retrieve your product out of the pot when its done."
                    or ClassicNotification().Text == "Your product is not ready.")
                    and ClassicNotification().TextTransparency == 0

                    if (ClassicNotification().Text == "This pot is in use.") then
                        task.wait(.25)
                        table.remove(Pots, table.find(Pots, Pot))
                        repeat task.wait() until (ClassicNotification().TextTransparency == 1)
                    else
                        Farming_Data.Chips_Pot = Pot
                        Farming_Data.Chips_Pot_Timer = Pot:FindFirstChild("Timer").TextLabel
                        break
                    end
                end
            end,

            Grab_And_Sell_Chips = function()
                local Pot = Farming_Data.Chips_Pot
                local Pot_Prompt = Pot:FindFirstChild("ProximityPrompt")
                local Pot_Timer = Farming_Data.Chips_Pot_Timer

                local Old_Count = Fetch_Item("Potato Chips")
                local New_Count = Fetch_Item("Potato Chips")

                repeat
                    if South_Bronx.Healing then
                        repeat task.wait() until not South_Bronx.Healing
                    end

                    Teleport_Handler(Pot.Position + Vector3.new(0, 2, 0))

                    task.wait(.25)

                    fireproximityprompt(Pot_Prompt)

                    task.wait(.25)

                    New_Count = Fetch_Item("Potato Chips")

                    task.wait(.1)
                until (#New_Count - #Old_Count >= 1)

                local Poor_Guy = workspace:FindFirstChild("Folders").NPCs:FindFirstChild("Poor Guy")
                local Poor_Guy_Prompt = Poor_Guy:FindFirstChild("UpperTorso").ProximityPrompt

                Old_Count = Fetch_Item("Hot Chips")
                New_Count = Fetch_Item("Hot Chips")

                repeat
                    if South_Bronx.Healing then
                        repeat task.wait() until not South_Bronx.Healing
                    end

                    Teleport_Handler(Vector3.new(-41, 3, -25))

                    task.wait(.25)

                    fireproximityprompt(Poor_Guy_Prompt)

                    task.wait(.25)

                    New_Count = Fetch_Item("Hot Chips")

                    task.wait(.1)
                until (#New_Count - #Old_Count >= 1)

                task.wait(.5)

                while (Character():FindFirstChild("Hot Chips") or Backpack():FindFirstChild("Hot Chips")) do
                    local Available_Homeless_Person = Fetch_Homeless_Person()

                    if (Available_Homeless_Person) then
                        local Available_Homeless_Person_Prompt = Available_Homeless_Person:FindFirstChild("UpperTorso").ProximityPrompt

                        if South_Bronx.Healing then
                            repeat task.wait() until not South_Bronx.Healing
                        end

                        Teleport_Handler(Available_Homeless_Person:FindFirstChild("Head").Position)

                        task.wait(.25)

                        local Counter = 0

                        repeat
                            if not (Character():FindFirstChild("Hot Chips")) then
                                Character():FindFirstChild("Humanoid"):EquipTool(Backpack():FindFirstChild("Hot Chips"))
                                task.wait(.25)
                            end

                            if South_Bronx.Healing then
                                repeat task.wait() until not South_Bronx.Healing
                            end

                            Teleport_Handler(Available_Homeless_Person:FindFirstChild("Head").Position)

                            task.wait(.25)

                            fireproximityprompt(Available_Homeless_Person_Prompt)
                            Counter += 1

                            task.wait(.25)
                        until not (Character():FindFirstChild("Hot Chips")) or Counter >= 2

                        if not (Character():FindFirstChild("Hot Chips")) then
                            Config.Statistics["Chips Fed"] += 1
                        end

                        Counter = 0

                        repeat task.wait(); Counter += 1 until (math.floor(Available_Homeless_Person:FindFirstChild("RightLowerLeg").Rotation.X) ~= 90) or (Counter >= 120)
                    else
                        break
                    end
                end
            end,

            Rob_Casino = function()
                local Casino = Workspace:FindFirstChild("Map").Locations.Casino
                local Cash = Casino:FindFirstChild("Robbery").Cash
                local Lights = Casino:FindFirstChild("Robbery").Lights
                local Door = Casino:FindFirstChild("Robbery").Door
                local Door_Prompt = Door:FindFirstChild("Part").Attachment.ProximityPrompt

                if not Lights:FindFirstChildOfClass("MeshPart").SpotLight.Enabled or not Door_Prompt.Enabled then
                    Farming_Data.Casino_Debounce = false
                    return
                end

                if (os.time() - LocalPlayer:GetAttribute("JoinTime") < 600) then
                    return
                end

                if (Farming_Data.Casino_Debounce) then
                    return
                end

                local PromptPurchases = Workspace:FindFirstChild("Folders").PromptPurchases

                if not (Character():FindFirstChild("Lockpick")) and not (Backpack():FindFirstChild("Lockpick"))
                and (math.floor(Door:FindFirstChild("Part").Rotation.Y) == 0) then
                    if South_Bronx.Healing then
                        repeat task.wait() until not South_Bronx.Healing
                    end

                    Teleport_Handler(Vector3.new(1004, 6, -324))

                    task.wait(.25)

                    repeat task.wait() until (PromptPurchases:FindFirstChild("Lockpick"))

                    local Lockpick = PromptPurchases:FindFirstChild("Lockpick")
                    local Lockpick_Prompt = Lockpick:FindFirstChild("proxprompt").ProximityPrompt

                    for Index, Object in pairs(PromptPurchases:GetChildren()) do
                        if Object.Name == "Lockpick" then
                            continue
                        end
                        
                        Object:FindFirstChild("proxprompt"):FindFirstChildOfClass("ProximityPrompt").Enabled = false
                    end; task.wait(.05)

                    fireproximityprompt(Lockpick_Prompt)

                    task.wait(1)

                    for Index, Object in pairs(PromptPurchases:GetChildren()) do
                        if Object.Name == "Lockpick" then
                            continue
                        end
                        
                        Object:FindFirstChild("proxprompt"):FindFirstChildOfClass("ProximityPrompt").Enabled = true
                    end

                    return Farming_Functions.Rob_Casino()
                end

                if not (Character():FindFirstChild("Duffel Bag")) then
                    if South_Bronx.Healing then
                        repeat task.wait() until not South_Bronx.Healing
                    end

                    Teleport_Handler(Vector3.new(1004, 6, -324))
                    
                    task.wait(.25)

                    repeat task.wait() until (PromptPurchases:FindFirstChild("Duffel Bag"))

                    local Duffel_Bag = PromptPurchases:FindFirstChild("Duffel Bag")
                    local Duffel_Bag_Prompt = Duffel_Bag:FindFirstChild("proxprompt").ProximityPrompt
                    
                    for Index, Object in pairs(PromptPurchases:GetChildren()) do
                        if Object.Name == "Duffel Bag" then
                            continue
                        end
                        
                        Object:FindFirstChild("proxprompt"):FindFirstChildOfClass("ProximityPrompt").Enabled = false
                    end; task.wait(.05)

                    fireproximityprompt(Duffel_Bag_Prompt)

                    task.wait(.5)

                    for Index, Object in pairs(PromptPurchases:GetChildren()) do
                        if Object.Name == "Duffel Bag" then
                            continue
                        end
                        
                        Object:FindFirstChild("proxprompt"):FindFirstChildOfClass("ProximityPrompt").Enabled = false
                    end

                    if ClassicNotification().Text:find("Please") and ClassicNotification().TextTransparency == 0 then
                        local RobberyManager = Workspace:FindFirstChild("Folders").NPCs:WaitForChild("RobberyManager")
                        local RobberyManager_Prompt = RobberyManager:FindFirstChild("UpperTorso").ProximityPrompt

                        local Latest, Timeout, OG_Cash = tick(), 3, Config.Statistics["Cash Made"]

                        repeat
                            if South_Bronx.Healing then
                                repeat task.wait() until not South_Bronx.Healing
                            end

                            Teleport_Handler(Vector3.new(1014, 5, -349))

                            task.wait(.25)

                            fireproximityprompt(RobberyManager_Prompt)

                            task.wait(.5)
                        until math.abs(OG_Cash - Config.Statistics["Cash Made"]) >= 250 or (tick() - Latest) > Timeout
                    end

                    return Farming_Functions.Rob_Casino()
                end

                task.wait(.25)

                if ((math.floor(Door:FindFirstChild("Part").Rotation.Y) == 0)) then
                    if South_Bronx.Healing then
                        repeat task.wait() until not South_Bronx.Healing
                    end

                    Teleport_Handler(Vector3.new(1151, 20, -25))

                    task.wait(.25)

                    if not (Character():FindFirstChild("Lockpick")) then
                        Character():FindFirstChild("Humanoid"):EquipTool(Backpack():FindFirstChild("Lockpick"))
                        task.wait(.25)
                    end

                    fireproximityprompt(Door_Prompt)

                    task.wait(3)

                    local Buffer_Memory = buffer.create(2)

                    buffer.writeu8(Buffer_Memory, 0, 20)
                    buffer.writeu8(Buffer_Memory, 1, 1)

                    South_Bronx:AddData(true, nil, Buffer_Memory)

                    repeat task.wait() until ((math.floor(Door:FindFirstChild("Part").Rotation.Y) ~= 0))

                    task.wait(1)
                end

                Farming_Data.Casino_Debounce = true

                for Index, Money in pairs(Cash:GetChildren()) do
                    if (Money:FindFirstChild("ProximityPrompt").Enabled and Money.Transparency == 0) then
                        if South_Bronx.Healing then
                            repeat task.wait() until not South_Bronx.Healing
                        end

                        Teleport_Handler(Money.Position)

                        task.wait(.25)

                        fireproximityprompt(Money:FindFirstChildOfClass("ProximityPrompt"))

                        task.wait(.25)

                        if PlayerGui():FindFirstChild("DuffelBag") then
                            local DuffelBag = PlayerGui():FindFirstChild("DuffelBag")
                            local Bar_Text = DuffelBag:FindFirstChild("Bar").TextLabel.Text; Bar_Text = Bar_Text:gsub("BAG: ", "")
                            local Minimum, Maximum = Bar_Text:sub(1, 1), Bar_Text:sub(5, 5)

                            if tonumber(Minimum) == tonumber(Maximum) then
                                break
                            end
                        end
                    end
                end

                task.wait(1)

                local RobberyManager = Workspace:FindFirstChild("Folders").NPCs:WaitForChild("RobberyManager")
                local RobberyManager_Prompt = RobberyManager:FindFirstChild("UpperTorso").ProximityPrompt

                local Latest, Timeout = tick(), 3

                repeat
                    if South_Bronx.Healing then
                        repeat task.wait() until not South_Bronx.Healing
                    end

                    Teleport_Handler(Vector3.new(1014, 5, -349))

                    task.wait(.25)

                    fireproximityprompt(RobberyManager_Prompt)

                    task.wait(.5)
                until not (Character():FindFirstChild("Duffel Bag")) or (tick() - Latest) > Timeout

                Config.Statistics["Casinos Robbed"] += 1
            end,

            Rob_Car_0 = function()
                local Cash = 0

                pcall(function()
                    local PlayerUI = PlayerGui():WaitForChild("PlayerUI")
                    local Amount = PlayerUI and PlayerUI:FindFirstChild("Money").Amount.Text:match("%$([%d,]+)") or "0"
                    Amount = Amount:gsub(",", "")
                    Cash = tonumber(Amount)
                end)

                if Cash < 2000 then
                    return
                end

                Init_Functions.Backpack()
                Init_Functions.Crowbar()

                local RobbableCar = Fetch_Available_Car()

                if (RobbableCar) then
                    local WindowBreak = RobbableCar:FindFirstChild("WindowBreak")
                    local WindowBreak_Prompt = WindowBreak:FindFirstChild("Attachment").ProximityPrompt

                    if South_Bronx.Healing then
                        repeat task.wait() until not South_Bronx.Healing
                    end

                    task.wait(.25)

                    if not (Character():FindFirstChild("Crowbar")) then
                        Character():FindFirstChild("Humanoid"):EquipTool(Backpack():FindFirstChild("Crowbar"))
                        task.wait(.25)
                    end
                    
                    South_Bronx:Play_Invisible_Track()

                    Teleport_Handler(Vector3.new(WindowBreak.Position.X, 0, WindowBreak.Position.Z))

                    local Safety_Counter = 0

                    repeat
                        fireproximityprompt(WindowBreak_Prompt)
                        
                        Teleport_Handler(Vector3.new(WindowBreak.Position.X, 0, WindowBreak.Position.Z))

                        Safety_Counter += 1

                        task.wait(.75)
                    until (WindowBreak.Transparency > .75) or (Safety_Counter >= 20) or (ClassicNotification().Text:find("Your backpack is full") and ClassicNotification().TextTransparency == 0)

                    if (Safety_Counter >= 20 and WindowBreak.Transparency <= .75) then
                        South_Bronx:Play_Invisible_Track(true)
                        Character():FindFirstChild("Humanoid"):UnequipTools()
                        return
                    end

                    if (ClassicNotification().Text == "Your backpack is full! Return to the robbery manager to claim your money.") then
                        local RobberyManager = Workspace:FindFirstChild("Folders").NPCs:WaitForChild("RobberyManager")
                        local RobberyManager_Prompt = RobberyManager:FindFirstChild("UpperTorso").ProximityPrompt

                        task.wait(1)

                        South_Bronx:Play_Invisible_Track(true)

                        local OG_Cash = Config.Statistics["Cash Made"]
                        local Latest, Timeout = tick(), 3

                        repeat
                            if South_Bronx.Healing then
                                repeat task.wait() until not South_Bronx.Healing
                            end

                            Teleport_Handler(Vector3.new(1014, 5, -349))

                            task.wait(.25)

                            fireproximityprompt(RobberyManager_Prompt)

                            task.wait(.5)
                        until math.abs(OG_Cash - Config.Statistics["Cash Made"]) > 250 or (tick() - Latest) > Timeout

                        return South_Bronx:Play_Invisible_Track(true)
                    end
                end

                return tick()
            end,

            Rob_Car_1 = function(Rob_Tick)
                repeat task.wait() until ClassicNotification().TextTransparency == 0 or (tick() - Rob_Tick) >= 25

                if ClassicNotification().TextTransparency == 1 and (tick() - Rob_Tick) >= 30 then
                    return
                end

                Config.Statistics["Cars Robbed"] += 1

                task.wait(1)

                local RobberyManager = Workspace:FindFirstChild("Folders").NPCs:WaitForChild("RobberyManager")
                local RobberyManager_Prompt = RobberyManager:FindFirstChild("UpperTorso").ProximityPrompt

                task.wait(1)

                South_Bronx:Play_Invisible_Track(true)

                local OG_Cash = Config.Statistics["Cash Made"]
                local Latest, Timeout = tick(), 3

                repeat
                    if South_Bronx.Healing then
                        repeat task.wait() until not South_Bronx.Healing
                    end

                    Teleport_Handler(Vector3.new(1014, 5, -349))

                    task.wait(.25)

                    fireproximityprompt(RobberyManager_Prompt)

                    task.wait(.5)
                until math.abs(OG_Cash - Config.Statistics["Cash Made"]) > 250 or (tick() - Latest) > Timeout

                South_Bronx:Play_Invisible_Track(true)
            end,

            Rob_Store_0 = function()
                if Money() < 850 then
                    return false
                end

                Init_Functions.Gun()

                for Index = 1, 2 do
                    repeat task.wait() until ClassicNotification().TextTransparency == 1
                    
                    local Target_NPC, NPC_Table = (function()
                        for NPC, Table in next, Farming_Data.Robbable_Stores do
                            if not Table.Robbable then
                                continue
                            end

                            return NPC, Table
                        end
                    end)()

                    if not Target_NPC or not NPC_Table then
                        return false
                    end

                    if South_Bronx.Healing then
                        repeat task.wait() until not South_Bronx.Healing
                    end

                    Teleport_Handler(Target_NPC:FindFirstChild("Head").Position + (Target_NPC:FindFirstChild("Head").CFrame.LookVector * 4))

                    task.wait(.25)

                    if not Character():FindFirstChild("Ammo", true) then
                        Character():FindFirstChildOfClass("Humanoid"):EquipTool(Backpack():FindFirstChild("Ammo", true).Parent)
                    end

                    local Latest, Timeout = tick(), 2

                    task.spawn(function()
                        for Index = 1, 2 do
                            VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.W, false, nil)
                            task.wait(.1)
                            VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.W, false, nil)
                        end
                        for Index = 1, 2 do
                            VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.S, false, nil)
                            task.wait(.1)
                            VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.S, false, nil)
                        end
                    end)

                    repeat task.wait() until Target_NPC:GetAttribute("AnimationState") == "Robbery" or (ClassicNotification().TextTransparency ~= 1 and ClassicNotification().Text:find("This store is")) or (tick() - Latest) > Timeout
                
                    if (tick() - Latest) > Timeout and Target_NPC:GetAttribute("AnimationState") ~= "Robbing" then
                        Farming_Data.Robbable_Stores[Target_NPC].Last_Robbed = tick()

                        task.wait(.15)
                        
                        continue
                    end

                    if (ClassicNotification().TextTransparency ~= 1 and ClassicNotification().Text:find("This store is")) then
                        local String = ClassicNotification().Text

                        String = String:gsub("This store is on cooldown for ", "")
                        String = String:gsub(" seconds.", "")

                        Farming_Data.Robbable_Stores[Target_NPC].Last_Robbed = tick() - (600 - tonumber(String))

                        Character():FindFirstChild("Humanoid"):UnequipTools()

                        task.wait(.25)

                        Teleport_Handler(Vector3.new(-788, 23, 595))

                        continue
                    end

                    Character():FindFirstChild("Humanoid"):UnequipTools()

                    return NPC_Table, tick()
                end

                Character():FindFirstChild("Humanoid"):UnequipTools()
            end,

            Rob_Store_1 = function(NPC_Table)
                local BrownBag = NPC_Table.BrownBag
                local BrownBag_Prompt = BrownBag:FindFirstChildOfClass("ProximityPrompt")

                if BrownBag.Transparency == 1 then
                    return
                end

                if South_Bronx.Healing then
                    repeat task.wait() until not South_Bronx.Healing
                end

                South_Bronx:Play_Invisible_Track()

                Teleport_Handler(BrownBag.Position + Vector3.new(0, 1, 0))

                task.wait(.5)

                Character().HumanoidRootPart.Anchored = true

                fireproximityprompt(BrownBag_Prompt)

                Character().HumanoidRootPart.Anchored = false
                
                South_Bronx:Play_Invisible_Track(true)

                Config.Statistics["Stores Robbed"] += 1
            end,
        }

        local Cycle = 0

        South_Bronx.Init_Main = function()
            if not Config["Main Settings"].Autofarming then
                return
            end

            if Config.Statistics["Cash Made"] - Config.Statistics["Cash Made Offset"] >= 300000 then
                Config.Statistics["Break Needed"] = true; Config.Statistics["Cash Made Offset"] += 300000
            end

            if Config.Statistics["Break Needed"] then
                if Config["Main Settings"]["Money Break Method"] == "Rejoin" then
                    Config.Statistics["Break Needed"] = false
                    pcall(South_Bronx.Send_Alert_Webhook, "Rejoining", "Money Break Method is set to rejoin.")
                    South_Bronx:Rejoin()
                else
                    local Hourly_Rate = (Config.Statistics["Cash Made"] / (Config.Statistics.Runtime / 3600))

                    if Hourly_Rate > 150000 then
                        if South_Bronx.Healing then
                            repeat task.wait() until not South_Bronx.Healing
                        end

                        Teleport_Handler(Vector3.new(-788, 23, 595))

                        pcall(South_Bronx.Send_Alert_Webhook, "Yielding", "Money Break Method is set to waiting a long time.")

                        repeat
                            Hourly_Rate = (Config.Statistics["Cash Made"] / (Config.Statistics["Runtime"] / 3600))
                            task.wait()
                        until Hourly_Rate <= 150000

                        pcall(South_Bronx.Send_Alert_Webhook, "Resuming", "Money Break Method is set to waiting a long time.")
                    end

                    Config.Statistics["Break Needed"] = false
                end
            end

            local Card_Amount = 0

            if Config.Statistics["Current Cash"] < 1500 then
                if Config.Statistics["Current Cash"] < 153 then
                    Init_Functions.Box_Farm(3)
                    task.wait(.25)
                end

                Farming_Functions.Purchase_Chip_Ingredients()
                Farming_Functions.Claim_Task_For_Chips()
                Farming_Functions.Cut_Potato()
                Farming_Functions.Bag_Cut_Potato()
                Farming_Functions.Mix_Flour_And_Potato()
                Farming_Functions.Pour_Potato_Chips_Into_Pot()
                repeat task.wait() until Farming_Data.Chips_Pot_Timer.Text == "0" or tonumber(Farming_Data.Chips_Pot_Timer.Text) and tonumber(Farming_Data.Chips_Pot_Timer.Text) <= 0
                Farming_Functions.Grab_And_Sell_Chips()
                return South_Bronx.Init_Main()
            end

            do
                --[[if (game.PlaceId == 15124180230) then
                    local Animation = Instance.new('Animation')
                    Animation.AnimationId = "rbxassetid://126995783634131"
                    local Track = game.Players.LocalPlayer.Character:FindFirstChild('Humanoid'):FindFirstChild('Animator'):LoadAnimation(Animation)
                    Track.Priority = Enum.AnimationPriority.Action4
                    Track:Play()
                end]]

                Init_Functions.Mask()

                if Cycle == 0 then task.wait(.25) end

                Init_Functions.Apartment()

                if Cycle == 0 then task.wait(.25) end

                if Cycle == 0 then
                    --Teleport_Handler(Vector3.new(-788, 23, 595))
                    --task.wait(2)
                end
            end
            
            Cycle += 1

            local Card_Tick = nil

            Farming_Functions.Purchase_Marshmallow_Ingredients()
            Farming_Functions.Pour_Water()
            Farming_Functions.Purchase_Chip_Ingredients()
            Farming_Functions.Claim_Task_For_Chips()
            Farming_Functions.Cut_Potato()
            Farming_Functions.Bag_Cut_Potato()
            Farming_Functions.Mix_Flour_And_Potato()
            Farming_Functions.Pour_Potato_Chips_Into_Pot()
            Farming_Functions.Purchase_Fake_ID()
            Farming_Functions.Apply_For_Card()
            Farming_Functions.Add_Gelatin_And_Sugar_Block_Bag()

            local function Wait()
                Teleport_Handler(Vector3.new(-788, 23, 595))
                repeat task.wait() until (ClassicNotification().Text == "Your application was successful. Please allow 30 seconds for the bank to prepare your card."
                or ClassicNotification().Text == "Your application was unsuccessful.")
                and ClassicNotification().TextTransparency == 0

                if (ClassicNotification().Text == "Your application was unsuccessful.") then
                    Card_Amount += 1
                    Farming_Functions.Purchase_Fake_ID()
                    task.wait(.75)
                    Farming_Functions.Apply_For_Card()
                    Wait()
                end
                Card_Tick = tick()
            end

            Wait()

            if (Card_Amount >= 1) then
                Teleport_Handler(Vector3.new(-788, 23, 595))
                repeat task.wait() until Farming_Data.Apartment_Pot_Timer.Text == "0" or TaskUpdate().Text:match("Bag")
                Farming_Functions.Bag_Marshmallow_And_Sell()
                Teleport_Handler(Vector3.new(-788, 23, 595))
                repeat task.wait() until Farming_Data.Chips_Pot_Timer.Text == "0" or tonumber(Farming_Data.Chips_Pot_Timer.Text) and tonumber(Farming_Data.Chips_Pot_Timer.Text) <= 0
                Farming_Functions.Grab_And_Sell_Chips()
                Teleport_Handler(Vector3.new(-788, 23, 595))
                repeat task.wait() until (tick() - Card_Tick) >= 30.5
                Farming_Functions.Pickup_Card_And_Swipe_Card()
            else
                local Rob_Tick, NPC_Table, Store_Tick = nil, nil, nil
                
                if Config["Main Settings"]["Auto Rob Stores"] then
                    NPC_Table, Store_Tick = Farming_Functions.Rob_Store_0()
                end
                if Config["Main Settings"]["Auto Rob Cars"] then
                    Rob_Tick = Farming_Functions.Rob_Car_0()
                end
                Teleport_Handler(Vector3.new(-788, 23, 595))
                if NPC_Table then
                    repeat task.wait() until (tick() - Store_Tick) >= 10
                    Farming_Functions.Rob_Store_1(NPC_Table)
                    Teleport_Handler(Vector3.new(-788, 23, 595))
                end
                if Rob_Tick then
                    Farming_Functions.Rob_Car_1(Rob_Tick)
                    Teleport_Handler(Vector3.new(-788, 23, 595))
                end
                repeat task.wait() until (tick() - Card_Tick) >= 30.5
                Farming_Functions.Pickup_Card_And_Swipe_Card()
                Teleport_Handler(Vector3.new(-788, 23, 595))
                repeat task.wait() until Farming_Data.Apartment_Pot_Timer.Text == "0" or TaskUpdate().Text:match("Bag")
                Farming_Functions.Bag_Marshmallow_And_Sell()
                Teleport_Handler(Vector3.new(-788, 23, 595))
                repeat task.wait() until Farming_Data.Chips_Pot_Timer.Text == "0" or tonumber(Farming_Data.Chips_Pot_Timer.Text) and tonumber(Farming_Data.Chips_Pot_Timer.Text) <= 0
                Farming_Functions.Grab_And_Sell_Chips()
            end

            if Config["Main Settings"]["Auto Rob Casino"] then
                Farming_Functions.Rob_Casino()
            end

            task.wait(.25)

            return South_Bronx.Init_Main()
        end
    end
end

local Initiate_Library = LPH_NO_VIRTUALIZE(function()
    if getgenv().ZenithLibrary then
        pcall(function() getgenv().ZenithLibrary:Unload() end)
    end

local Library do
    -- Services
    local Workspace = game:GetService("Workspace")
    local UserInputService = game:GetService("UserInputService")
    local Players = game:GetService("Players")
    local HttpService = game:GetService("HttpService")
    local RunService = game:GetService("RunService")
    local CoreGui = cloneref and cloneref(game:GetService("CoreGui")) or game:GetService("CoreGui")
    local TweenService = game:GetService("TweenService")

    gethui = gethui or function()
        return CoreGui
    end

    -- Variables
    local LocalPlayer = Players.LocalPlayer
    local Camera = Workspace.CurrentCamera
    local Mouse = cloneref(LocalPlayer:GetMouse())

    -- Globals
    local FromRGB = Color3.fromRGB
    local FromHSV = Color3.fromHSV
    local FromHex = Color3.fromHex

    local RGBSequence = ColorSequence.new
    local RGBSequenceKeypoint = ColorSequenceKeypoint.new
    local NumSequence = NumberSequence.new
    local NumSequenceKeypoint = NumberSequenceKeypoint.new

    local UDim2New = UDim2.new
    local UDimNew = UDim.new
    local Vector2New = Vector2.new

    local MathClamp = math.clamp
    local MathFloor = math.floor
    local MathAbs = math.abs
    local MathSin = math.sin

    local TableInsert = table.insert
    local TableFind = table.find
    local TableRemove = table.remove
    local TableConcat = table.concat
    local TableClone = table.clone
    local TableUnpack = table.unpack

    local StringFormat = string.format
    local StringFind = string.find
    local StringGSub = string.gsub
    local StringLower = string.lower
    local StringSub = string.sub
    local StringLen = string.len

    local InstanceNew = Instance.new

    local RectNew = Rect.new

    local IsMobile = UserInputService.TouchEnabled or false

    Library = {
        Theme =  { },

        MenuKeybind = tostring(Enum.KeyCode.Z),
        Flags = { },

        FadeSpeed = 0.3,

        Tween = {
            Time = 0.3,
            Style = Enum.EasingStyle.Cubic,
            Direction = Enum.EasingDirection.Out
        },

        Folders = {
            Directory = "kagihub",
            Configs = "kagihub/Configs",
            Assets = "kagihub/Assets",
        },

        Images = {
            ["Saturation"] = {"Saturation.png", "https://github.com/sametexe001/images/blob/main/saturation.png?raw=true" },
            ["Value"] = { "Value.png", "https://github.com/sametexe001/images/blob/main/value.png?raw=true" },
            ["Hue"] = { "Hue.png", "https://github.com/sametexe001/images/blob/main/horizontalhue.png?raw=true" },
            ["Checkers"] = { "Checkers.png", "https://github.com/sametexe001/images/blob/main/checkers.png?raw=true" },
        },

        Pages = { },
        Sections = { },

        Connections = { },
        Threads = { },

        ThemeMap = { },
        ThemeItems = { },

        OpenFrames = { },

        SetFlags = { },

        UnnamedConnections = 0,
        UnnamedFlags = 0,

        Colorpickers = { },

        Holder = nil,
        NotifHolder = nil,
        UnusedHolder = nil,

        CopiedColor = false,

        Font = nil
    }

    Library.__index = Library 
    Library.Pages.__index = Library.Pages
    Library.Sections.__index = Library.Sections

    local Themes = {
        ["Default"] = {
            ["Background"] = FromRGB(0, 0, 0),
            ["Inline"] = FromRGB(18, 18, 18),
            ["Text"] = FromRGB(255, 255, 255),
            ["Element"] = FromRGB(28, 28, 28),
            ["Accent"] = FromRGB(255, 255, 255),
            ["Image"] = FromRGB(255, 255, 255),
            ["Gradient"] = FromRGB(200, 200, 200)
        }
    }

    Library.Theme = TableClone(Themes["Default"])

    local Keys = {
        ["Unknown"]           = "Unknown",
        ["Backspace"]         = "Back",
        ["Tab"]               = "Tab",
        ["Clear"]             = "Clear",
        ["Return"]            = "Return",
        ["Pause"]             = "Pause",
        ["Escape"]            = "Escape",
        ["Space"]             = "Space",
        ["QuotedDouble"]      = '"',
        ["Hash"]              = "#",
        ["Dollar"]            = "$",
        ["Percent"]           = "%",
        ["Ampersand"]         = "&",
        ["Quote"]             = "'",
        ["LeftParenthesis"]   = "(",
        ["RightParenthesis"]  = " )",
        ["Asterisk"]          = "*",
        ["Plus"]              = "+",
        ["Comma"]             = ",",
        ["Minus"]             = "-",
        ["Period"]            = ".",
        ["Slash"]             = "`",
        ["Three"]             = "3",
        ["Seven"]             = "7",
        ["Eight"]             = "8",
        ["Colon"]             = ":",
        ["Semicolon"]         = ";",
        ["LessThan"]          = "<",
        ["GreaterThan"]       = ">",
        ["Question"]          = "?",
        ["Equals"]            = "=",
        ["At"]                = "@",
        ["LeftBracket"]       = "LeftBracket",
        ["RightBracket"]      = "RightBracked",
        ["BackSlash"]         = "BackSlash",
        ["Caret"]             = "^",
        ["Underscore"]        = "_",
        ["Backquote"]         = "`",
        ["LeftCurly"]         = "{",
        ["Pipe"]              = "|",
        ["RightCurly"]        = "}",
        ["Tilde"]             = "~",
        ["Delete"]            = "Delete",
        ["End"]               = "End",
        ["KeypadZero"]        = "Keypad0",
        ["KeypadOne"]         = "Keypad1",
        ["KeypadTwo"]         = "Keypad2",
        ["KeypadThree"]       = "Keypad3",
        ["KeypadFour"]        = "Keypad4",
        ["KeypadFive"]        = "Keypad5",
        ["KeypadSix"]         = "Keypad6",
        ["KeypadSeven"]       = "Keypad7",
        ["KeypadEight"]       = "Keypad8",
        ["KeypadNine"]        = "Keypad9",
        ["KeypadPeriod"]      = "KeypadP",
        ["KeypadDivide"]      = "KeypadD",
        ["KeypadMultiply"]    = "KeypadM",
        ["KeypadMinus"]       = "KeypadM",
        ["KeypadPlus"]        = "KeypadP",
        ["KeypadEnter"]       = "KeypadE",
        ["KeypadEquals"]      = "KeypadE",
        ["Insert"]            = "Insert",
        ["Home"]              = "Home",
        ["PageUp"]            = "PageUp",
        ["PageDown"]          = "PageDown",
        ["RightShift"]        = "RightShift",
        ["LeftShift"]         = "LeftShift",
        ["RightControl"]      = "RightControl",
        ["LeftControl"]       = "LeftControl",
        ["LeftAlt"]           = "LeftAlt",
        ["RightAlt"]          = "RightAlt"
    }

    -- Folders
    for Index, Value in Library.Folders do 
        if not isfolder(Value) then
            makefolder(Value)
        end
    end

    -- Images
    for Index, Value in Library.Images do 
        local ImageData = Value

        local ImageName = ImageData[1]
        local ImageLink = ImageData[2]
        
        if not isfile(Library.Folders.Assets .. "/" .. ImageName) then
            writefile(Library.Folders.Assets .. "/" .. ImageName, game:HttpGet(ImageLink))
        end
    end

    -- Tweening
    local Tween = { } do
        Tween.__index = Tween

        Tween.Create = function(self, Item, Info, Goal, IsRawItem)
            Item = IsRawItem and Item or Item.Instance
            Info = Info or TweenInfo.new(Library.Tween.Time, Library.Tween.Style, Library.Tween.Direction)

            local NewTween = {
                Tween = TweenService:Create(Item, Info, Goal),
                Info = Info,
                Goal = Goal,
                Item = Item
            }

            NewTween.Tween:Play()

            setmetatable(NewTween, Tween)

            return NewTween
        end

        Tween.GetProperty = function(self, Item)
            Item = Item or self.Item 

            if Item:IsA("Frame") then
                return { "BackgroundTransparency" }
            elseif Item:IsA("TextLabel") or Item:IsA("TextButton") then
                return { "TextTransparency", "BackgroundTransparency" }
            elseif Item:IsA("ImageLabel") or Item:IsA("ImageButton") then
                return { "BackgroundTransparency", "ImageTransparency" }
            elseif Item:IsA("ScrollingFrame") then
                return { "BackgroundTransparency", "ScrollBarImageTransparency" }
            elseif Item:IsA("TextBox") then
                return { "TextTransparency", "BackgroundTransparency" }
            elseif Item:IsA("UIStroke") then 
                return { "Transparency" }
            end
        end

        Tween.FadeItem = function(self, Item, Property, Visibility, Speed)
            local Item = Item or self.Item 

            local OldTransparency = Item[Property]
            Item[Property] = Visibility and 1 or OldTransparency

            local NewTween = Tween:Create(Item, TweenInfo.new(Speed or Library.FadeSpeed, Library.Tween.Style, Library.Tween.Direction), {
                [Property] = Visibility and OldTransparency or 1
            }, true)

            Library:Connect(NewTween.Tween.Completed, function()
                if not Visibility then 
                    task.wait()
                    Item[Property] = OldTransparency
                end
            end)

            return NewTween
        end

        Tween.Get = function(self)
            if not self.Tween then 
                return
            end

            return self.Tween, self.Info, self.Goal
        end

        Tween.Pause = function(self)
            if not self.Tween then 
                return
            end

            self.Tween:Pause()
        end

        Tween.Play = function(self)
            if not self.Tween then 
                return
            end

            self.Tween:Play()
        end

        Tween.Clean = function(self)
            if not self.Tween then 
                return
            end

            Tween:Pause()
            self = nil
        end
    end

    -- Instances
    local Instances = { } do
        Instances.__index = Instances

        Instances.Create = function(self, Class, Properties)
            local NewItem = {
                Instance = InstanceNew(Class),
                Properties = Properties,
                Class = Class
            }

            setmetatable(NewItem, Instances)

            for Property, Value in NewItem.Properties do
                NewItem.Instance[Property] = Value
            end

            return NewItem
        end

        Instances.AddToTheme = function(self, Properties)
            if not self.Instance then 
                return
            end

            Library:AddToTheme(self, Properties)
        end

        Instances.ChangeItemTheme = function(self, Properties)
            if not self.Instance then 
                return
            end

            Library:ChangeItemTheme(self, Properties)
        end

        Instances.Set = function(self, Property, Value)
            if not self.Instance then
                return
            end

            if not self.Instance[Property] then
                return
            end

            self.Instance[Property] = Value
        end

        Instances.Connect = function(self, Event, Callback, Name)
            if not self.Instance then 
                return
            end

            if not self.Instance[Event] then 
                return
            end

            if IsMobile then
                if Event == "MouseButton1Down" or Event == "MouseButton1Click" then
                    Event = "TouchTap"
                elseif Event == "MouseButton2Down" or Event == "MouseButton2Click" then
                    Event = "TouchLongPress"
                end
            end

            return Library:Connect(self.Instance[Event], Callback, Name)
        end

        Instances.Tween = function(self, Info, Goal)
            if not self.Instance then 
                return
            end

            return Tween:Create(self, Info, Goal)
        end

        Instances.Disconnect = function(self, Name)
            if not self.Instance then 
                return
            end

            return Library:Disconnect(Name)
        end

        Instances.Clean = function(self)
            if not self.Instance then 
                return
            end

            self.Instance:Destroy()
            self = nil
        end

        Instances.MakeDraggable = function(self)
            if not self.Instance then 
                return
            end

            local Gui = self.Instance

            local Dragging = false 
            local DragStart
            local StartPosition 

            local InputChanged

            local Set = function(Input)
                local DragDelta = Input.Position - DragStart
                self:Tween(TweenInfo.new(0.16, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {Position = UDim2New(StartPosition.X.Scale, StartPosition.X.Offset + DragDelta.X, StartPosition.Y.Scale, StartPosition.Y.Offset + DragDelta.Y)})
            end

            self:Connect("InputBegan", function(Input)
                if Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch then
                    Dragging = true

                    DragStart = Input.Position
                    StartPosition = Gui.Position

                    if InputChanged then
                        return
                    end

                    InputChanged = Input.Changed:Connect(function()
                        if Input.UserInputState == Enum.UserInputState.End then
                            Dragging = false

                            if InputChanged then
                                InputChanged:Disconnect()
                                InputChanged = nil
                            end
                        end
                    end)
                end
            end)

            Library:Connect(UserInputService.InputChanged, function(Input)
                if Input.UserInputType == Enum.UserInputType.MouseMovement or Input.UserInputType == Enum.UserInputType.Touch then
                    if Dragging then
                        Set(Input)
                    end
                end
            end)

            return Dragging
        end

        Instances.MakeResizeable = function(self, Minimum, Maximum)
            if not self.Instance then 
                return
            end

            local Gui = self.Instance

            local Resizing = false 
            local Start = UDim2New()
            local Delta = UDim2New()
            local ResizeMax = Gui.Parent.AbsoluteSize - Gui.AbsoluteSize
            local InputChanged

            local ResizeButton = Instances:Create("ImageButton", {
				Parent = Gui,
                Image = "rbxassetid://7368471234",
				AnchorPoint = Vector2New(1, 1),
				BorderColor3 = FromRGB(0, 0, 0),
				Size = UDim2New(0, 7, 0, 7),
				Position = UDim2New(1, -3, 1, -3),
                Name = "\0",
				BorderSizePixel = 0,
				BackgroundTransparency = 1,
                ZIndex = 5,
				AutoButtonColor = false,
                Visible = true,
			})  ResizeButton:AddToTheme({ImageColor3 = "Accent"})

            ResizeButton:Connect("InputBegan", function(Input)
                if Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch then
                    Resizing = true

                    Start = Gui.Size - UDim2New(0, Input.Position.X, 0, Input.Position.Y)

                    if InputChanged then
                        return
                    end

                    Input.Changed:Connect(function()
                        if Input.UserInputState == Enum.UserInputState.End then
                            Resizing = false

                            if InputChanged then
                                InputChanged:Disconnect()
                                InputChanged = nil
                            end
                        end
                    end)
                end
            end)

            Library:Connect(UserInputService.InputChanged, function(Input)
                if Input.UserInputType == Enum.UserInputType.MouseMovement or Input.UserInputType == Enum.UserInputType.Touch then
                    if Resizing then
                        ResizeMax = Maximum or Gui.Parent.AbsoluteSize - Gui.AbsoluteSize

                        Delta = Start + UDim2New(0, Input.Position.X, 0, Input.Position.Y)
                        Delta = UDim2New(0, math.clamp(Delta.X.Offset, Minimum.X, ResizeMax.X), 0, math.clamp(Delta.Y.Offset, Minimum.Y, ResizeMax.Y))

                        Tween:Create(Gui, TweenInfo.new(0.17, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {Size = Delta}, true)
                    end
                end
            end)

            return ResizeButton
        end

        Instances.OnHover = function(self, Function)
            if not self.Instance then 
                return
            end
            
            return Library:Connect(self.Instance.MouseEnter, Function)
        end

        Instances.OnHoverLeave = function(self, Function)
            if not self.Instance then 
                return
            end
            
            return Library:Connect(self.Instance.MouseLeave, Function)
        end
    end

    -- Custom font
    local CustomFont = { } do
        function CustomFont:New(Name, Weight, Style, Data)
            if isfile(Library.Folders.Assets .. "/" .. Name .. ".json") then
                return Font.new(getcustomasset(Library.Folders.Assets .. "/" .. Name .. ".json"))
            end

            if not isfile(Library.Folders.Assets .. "/" .. Name .. ".ttf") then 
                writefile(Library.Folders.Assets .. "/" .. Name .. ".ttf", game:HttpGet(Data.Url))
            end

            local FontData = {
                name = Name,
                faces = { {
                    name = "Regular",
                    weight = Weight,
                    style = Style,
                    assetId = getcustomasset(Library.Folders.Assets .. "/" .. Name .. ".ttf")
                } }
            }

            writefile(Library.Folders.Assets .. "/" .. Name .. ".json", HttpService:JSONEncode(FontData))
            return Font.new(getcustomasset(Library.Folders.Assets .. "/" .. Name .. ".json"))
        end

        function CustomFont:Get(Name)
            if isfile(Library.Folders.Assets .. "/" .. Name .. ".json") then
                return Font.new(getcustomasset(Library.Folders.Assets .. "/" .. Name .. ".json"))
            end
        end

        CustomFont:New("PoppinsMedium", 400, "Regular", {
            Url = "https://github.com/sametexe001/luas/raw/refs/heads/main/fonts/Poppins-Medium.ttf"
        })

        Library.Font = CustomFont:Get("PoppinsMedium")
    end

    Library.Holder = Instances:Create("ScreenGui", {
        Parent = gethui(),
        Name = "\0",
        ZIndexBehavior = Enum.ZIndexBehavior.Global,
        DisplayOrder = 2,
        ResetOnSpawn = false
    })

    Library.UnusedHolder = Instances:Create("ScreenGui", {
        Parent = gethui(),
        Name = "\0",
        ZIndexBehavior = Enum.ZIndexBehavior.Global,
        Enabled = false,
    })

    Library.NotifHolder = Instances:Create("Frame", {
        Parent = Library.Holder.Instance,
        Name = "\0",
        BackgroundTransparency = 1,
        Size = UDim2New(0, 0, 1, 0),
        BorderColor3 = FromRGB(0, 0, 0),
        BorderSizePixel = 0,
        AutomaticSize = Enum.AutomaticSize.X,
        BackgroundColor3 = FromRGB(255, 255, 255)
    })

    Instances:Create("UIListLayout", {
        Parent = Library.NotifHolder.Instance,
        Name = "\0",
        VerticalAlignment = Enum.VerticalAlignment.Bottom,
        Padding = UDimNew(0, 14),
        SortOrder = Enum.SortOrder.LayoutOrder
    })
        
    Instances:Create("UIPadding", {
        Parent = Library.NotifHolder.Instance,
        Name = "\0",
        PaddingTop = UDimNew(0, 12),
        PaddingBottom = UDimNew(0, 12),
        PaddingRight = UDimNew(0, 12),
        PaddingLeft = UDimNew(0, 12)
    })

    Library.Unload = function(self)
        for Index, Value in self.Connections do 
            Value.Connection:Disconnect()
        end

        for Index, Value in self.Threads do 
            coroutine.close(Value)
        end

        if self.Holder then 
            self.Holder:Clean()
        end

        Library = nil 
        getgenv().Library = nil
    end

    Library.GetImage = function(self, Image)
        local ImageData = self.Images[Image]

        if not ImageData then 
            return
        end

        return getcustomasset(self.Folders.Assets .. "/" .. ImageData[1])
    end

    Library.Round = function(self, Number, Float)
        local Multiplier = 1 / (Float or 1)
        return MathFloor(Number * Multiplier) / Multiplier
    end

    Library.Thread = function(self, Function)
        local NewThread = coroutine.create(Function)
        
        coroutine.wrap(function()
            coroutine.resume(NewThread)
        end)()

        TableInsert(self.Threads, NewThread)
        return NewThread
    end
    
    Library.SafeCall = function(self, Function, ...)
        local Arguements = { ... }
        local Success, Result = pcall(Function, TableUnpack(Arguements))

        if not Success then
            warn(Result)
            return false
        end

        return Success
    end

    Library.Connect = function(self, Event, Callback, Name)
        Name = Name or StringFormat("Connection%s%s", self.UnnamedConnections + 1, HttpService:GenerateGUID(false))

        local NewConnection = {
            Event = Event,
            Callback = Callback,
            Name = Name,
            Connection = nil
        }

        Library:Thread(function()
            NewConnection.Connection = Event:Connect(Callback)
        end)

        TableInsert(self.Connections, NewConnection)
        return NewConnection
    end

    Library.Disconnect = function(self, Name)
        for _, Connection in self.Connections do 
            if Connection.Name == Name then
                Connection.Connection:Disconnect()
                break
            end
        end
    end

    Library.NextFlag = function(self)
        local FlagNumber = self.UnnamedFlags + 1
        return StringFormat("Flag%s%s", FlagNumber, HttpService:GenerateGUID(false))
    end

    Library.LimitHeight = function(self, Item, MaxHeight)
        Item = Item.Instance

        local AbsoluteSize = Item.AbsoluteSize
        
        if AbsoluteSize.Y >= MaxHeight then 
            Item.Size = UDim2New(0, AbsoluteSize.X, 0, MaxHeight)
        end
    end

    Library.AddToTheme = function(self, Item, Properties)
        Item = Item.Instance or Item 

        local ThemeData = {
            Item = Item,
            Properties = Properties,
        }

        for Property, Value in ThemeData.Properties do
            if type(Value) == "string" then
                Item[Property] = self.Theme[Value]
            else
                Item[Property] = Value()
            end
        end

        TableInsert(self.ThemeItems, ThemeData)
        self.ThemeMap[Item] = ThemeData
    end

    Library.RemoveFromTheme = function(self, Item)
        Item = Item.Instance or Item

        if not self.ThemeMap[Item] then 
            return
        end

        self.ThemeMap[Item].Properties = nil
        self.ThemeMap[Item] = nil
    end

    Library.ChangeItemTheme = function(self, Item, Properties)
        Item = Item.Instance or Item

        if not self.ThemeMap[Item] then 
            return
        end

        self.ThemeMap[Item].Properties = Properties
        self.ThemeMap[Item] = self.ThemeMap[Item]
    end

    Library.ChangeTheme = function(self, Theme, Color)
        self.Theme[Theme] = Color

        for _, Item in self.ThemeItems do
            for Property, Value in Item.Properties do
                if type(Value) == "string" and Value == Theme then
                    Item.Item[Property] = Color
                elseif type(Value) == "function" then
                    Item.Item[Property] = Value()
                end
            end
        end
    end

    Library.GetConfig = function(self)
        local Config = { } 

        local Success, Result = Library:SafeCall(function()
            for Index, Value in Library.Flags do 
                if type(Value) == "table" and Value.Key then
                    Config[Index] = {Key = tostring(Value.Key), Mode = Value.Mode}
                elseif type(Value) == "table" and Value.Color then
                    Config[Index] = {Color = "#" .. Value.Color, Alpha = Value.Alpha}
                else
                    Config[Index] = Value
                end
            end
        end)

        return HttpService:JSONEncode(Config)
    end

    Library.LoadConfig = function(self, Config)
        local Decoded = HttpService:JSONDecode(Config)

        local Success, Result = Library:SafeCall(function()
            for Index, Value in Decoded do 
                local SetFunction = Library.SetFlags[Index]

                if not SetFunction then
                    continue
                end

                if type(Value) == "table" and Value.Key then 
                    SetFunction(Value)
                elseif type(Value) == "table" and Value.Color then
                    SetFunction(Value.Color, Value.Alpha)
                else
                    SetFunction(Value)
                end
            end
        end)

        return Success, Result
    end

    Library.DeleteConfig = function(self, Config)
        if isfile(Library.Folders.Configs .. "/" .. Config) then 
            delfile(Library.Folders.Configs .. "/" .. Config)
        end
    end

    Library.RefreshConfigsList = function(self, Element)
        local CurrentList = { }
        local List = { }

        local ConfigFolderName = StringGSub(Library.Folders.Configs, Library.Folders.Directory .. "/", "")

        for Index, Value in listfiles(Library.Folders.Configs) do
            local FileName = StringGSub(Value, Library.Folders.Directory .. "\\" .. ConfigFolderName .. "\\", "")
            List[Index] = FileName
        end

        local IsNew = #List ~= CurrentList

        if not IsNew then
            for Index = 1, #List do
                if List[Index] ~= CurrentList[Index] then
                    IsNew = true
                    break
                end
            end
        else
            CurrentList = List
            Element:Refresh(CurrentList)
        end
    end

    Library.IsMouseOverFrame = function(self, Frame)
        Frame = Frame.Instance
        local MousePosition = Vector2New(Mouse.X, Mouse.Y)

        return MousePosition.X >= Frame.AbsolutePosition.X and MousePosition.X <= Frame.AbsolutePosition.X + Frame.AbsoluteSize.X 
        and MousePosition.Y >= Frame.AbsolutePosition.Y and MousePosition.Y <= Frame.AbsolutePosition.Y + Frame.AbsoluteSize.Y
    end

    local Components = { } do -- Components
        Components.Toggle = function(self, Data)
            local Toggle = {
                Flag = Data.Flag,
                Value = false
            }

            local Items = { } do 
                Items["Toggle"] = Instances:Create("TextButton", {
                    Parent = Data.Parent.Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(0, 0, 0),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Text = "",
                    AutoButtonColor = false,
                    BackgroundTransparency = 1,
                                        ZIndex = 2,
                    Size = UDim2New(1, 0, 0, 16),
                    BorderSizePixel = 0,
                    TextSize = 14,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })

                Items["Text"] = Instances:Create("TextLabel", {
                    Parent = Items["Toggle"].Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(255, 255, 255),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Text = Data.Name,
                    AnchorPoint = Vector2New(0, 0.5),
                    Size = UDim2New(0, 0, 0, 15),
                    BackgroundTransparency = 1,
                    Position = UDim2New(0, 0, 0.5, 0),
                                        ZIndex = 2,
                    BorderSizePixel = 0,
                    AutomaticSize = Enum.AutomaticSize.X,
                    TextSize = 16,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  Items["Text"]:AddToTheme({TextColor3 = "Text"})

                Items["Indicator"] = Instances:Create("Frame", {
                    Parent = Items["Toggle"].Instance,
                    Name = "\0",
                    AnchorPoint = Vector2New(1, 0),
                    Position = UDim2New(1, 0, 0, 0),
                                        ZIndex = 2,
                    BorderColor3 = FromRGB(0, 0, 0),
                    Size = UDim2New(0, 18, 0, 18),
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(28, 28, 28)
                })  Items["Indicator"]:AddToTheme({BackgroundColor3 = "Element"})

                Instances:Create("UICorner", {
                    Parent = Items["Indicator"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(0, 5)
                })

                Instances:Create("UIGradient", {
                    Parent = Items["Indicator"].Instance,
                    Name = "\0",
                    Rotation = 90,
                    Color = RGBSequence{RGBSequenceKeypoint(0, FromRGB(255, 255, 255)), RGBSequenceKeypoint(1, FromRGB(211, 211, 211))}
                }):AddToTheme({Color = function()
                    return RGBSequence{RGBSequenceKeypoint(0, FromRGB(255, 255, 255)), RGBSequenceKeypoint(1, Library.Theme["Gradient"])}
                end})

                Items["Check"] = Instances:Create("ImageLabel", {
                    Parent = Items["Indicator"].Instance,
                    Name = "\0",
                    ImageColor3 = FromRGB(0, 0, 0),
                    ImageTransparency = 1,
                    BorderColor3 = FromRGB(0, 0, 0),
                    AnchorPoint = Vector2New(0.5, 0.5),
                    Image = "rbxassetid://100217033137980",
                    BackgroundTransparency = 1,
                    Position = UDim2New(0.5, 0, 0.5, 0),
                                        ZIndex = 2,
                    Size = UDim2New(1, -4, 1, -4),
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })

                Items["SubElements"] = Instances:Create("Frame", {
                    Parent = Items["Toggle"].Instance,
                    Name = "\0",
                    BorderColor3 = FromRGB(0, 0, 0),
                    AnchorPoint = Vector2New(1, 0),
                    BackgroundTransparency = 1,
                    Position = UDim2New(1, -24, 0, 0),
                    Size = UDim2New(0, 0, 1, 0),
                                        ZIndex = 2,
                    BorderSizePixel = 0,
                    AutomaticSize = Enum.AutomaticSize.X,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })

                Instances:Create("UIListLayout", {
                    Parent = Items["SubElements"].Instance,
                    Name = "\0",
                    FillDirection = Enum.FillDirection.Horizontal,
                    HorizontalAlignment = Enum.HorizontalAlignment.Right,
                    Padding = UDimNew(0, 6),
                    SortOrder = Enum.SortOrder.LayoutOrder
                })
            end

            function Toggle:Get()
                return self.Value
            end

            function Toggle:Set(Bool)
                self.Value = Bool
                Library.Flags[self.Flag] = self.Value

                if self.Value then
                    Items["Indicator"]:ChangeItemTheme({BackgroundColor3 = "Accent"})
                    Items["Indicator"]:Tween(nil, {BackgroundColor3 = Library.Theme.Accent})

                    Items["Check"]:Tween(nil, {ImageTransparency = 0})
                else
                    Items["Indicator"]:ChangeItemTheme({BackgroundColor3 = "Element"})
                    Items["Indicator"]:Tween(nil, {BackgroundColor3 = Library.Theme.Element})

                    Items["Check"]:Tween(nil, {ImageTransparency = 1})
                end

                if Data.Callback then
                    Library:SafeCall(Data.Callback, self.Value)
                end
            end

            function Toggle:SetVisibility(Bool)
                Items["Toggle"].Instance.Visible = Bool
            end

            Items["Toggle"]:Connect("MouseButton1Down", function()
                Toggle:Set(not Toggle.Value)
            end)

            Toggle:Set(Data.Default)

            Library.SetFlags[Toggle.Flag] = function(Value)
                Toggle:Set(Value)
            end

            return Toggle, Items 
        end

        Components.Button = function(self, Data)
            local Button = { }

            local Items = { } do
                Items["Button"] = Instances:Create("Frame", {
                    Parent = Data.Parent.Instance,
                    Name = "\0",
                    BackgroundTransparency = 1,
                    BorderColor3 = FromRGB(0, 0, 0),
                                        ZIndex = 2,
                    Size = UDim2New(1, 0, 0, 25),
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })

                Instances:Create("UIListLayout", {
                    Parent = Items["Button"].Instance,
                    Name = "\0",
                    FillDirection = Enum.FillDirection.Horizontal,
                    HorizontalFlex = Enum.UIFlexAlignment.Fill,
                    Padding = UDimNew(0, 8),
                    SortOrder = Enum.SortOrder.LayoutOrder
                })
            end

            function Button:Add(Name, Callback)
                local SubButton = { }
                local SubItems = { }

                SubItems["NewButton"] = Instances:Create("TextButton", {
                    Parent = Items["Button"].Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(0, 0, 0),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Text = "",
                    AutoButtonColor = false,
                    Size = UDim2New(1, 0, 1, 0),
                    BorderSizePixel = 0,
                                        ZIndex = 2,
                    TextSize = 14,
                    BackgroundColor3 = FromRGB(28, 28, 28)
                })  SubItems["NewButton"]:AddToTheme({BackgroundColor3 = "Element"})

                Instances:Create("UICorner", {
                    Parent = SubItems["NewButton"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(0, 5)
                })

                Instances:Create("UIGradient", {
                    Parent = SubItems["NewButton"].Instance,
                    Name = "\0",
                    Rotation = 90,
                    Color = RGBSequence{RGBSequenceKeypoint(0, FromRGB(255, 255, 255)), RGBSequenceKeypoint(1, FromRGB(211, 211, 211))}
                }):AddToTheme({Color = function()
                    return RGBSequence{RGBSequenceKeypoint(0, FromRGB(255, 255, 255)), RGBSequenceKeypoint(1, Library.Theme["Gradient"])}
                end})

                SubItems["Text"] = Instances:Create("TextLabel", {
                    Parent = SubItems["NewButton"].Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(255, 255, 255),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Text = Name,
                    AnchorPoint = Vector2New(0.5, 0.5),
                    Size = UDim2New(0, 0, 0, 15),
                    BackgroundTransparency = 1,
                    Position = UDim2New(0.5, 0, 0.5, 0),
                                        ZIndex = 2,
                    BorderSizePixel = 0,
                    AutomaticSize = Enum.AutomaticSize.X,
                    TextSize = 16,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  SubItems["Text"]:AddToTheme({TextColor3 = "Text"})

                function SubButton:Press()
                    SubItems["NewButton"]:ChangeItemTheme({BackgroundColor3 = "Accent"})
                    SubItems["NewButton"]:Tween(nil, {BackgroundColor3 = Library.Theme.Accent})
                    Library:SafeCall(Callback)
                    task.wait(0.1)
                    SubItems["NewButton"]:ChangeItemTheme({BackgroundColor3 = "Element"})
                    SubItems["NewButton"]:Tween(nil, {BackgroundColor3 = Library.Theme.Element})
                end
                
                SubItems["NewButton"]:Connect("MouseButton1Down", function()
                    SubButton:Press()
                end)

                return SubButton, SubItems
            end 

            return Button, Items 
        end

        Components.Slider = function(self, Data)
            local Slider = {
                Flag = Data.Flag,
                Value = 0,
                Sliding = false
            }

            local Items = { } do 
                Items["Slider"] = Instances:Create("Frame", {
                    Parent = Data.Parent.Instance,
                    Name = "\0",
                    BackgroundTransparency = 1,
                    BorderColor3 = FromRGB(0, 0, 0),
                    Size = UDim2New(1, 0, 0, 33),
                                        ZIndex = 2,
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })

                Items["Text"] = Instances:Create("TextLabel", {
                    Parent = Items["Slider"].Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(255, 255, 255),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Text = Data.Name,
                                        ZIndex = 2,
                    BackgroundTransparency = 1,
                    Size = UDim2New(0, 0, 0, 15),
                    BorderSizePixel = 0,
                    AutomaticSize = Enum.AutomaticSize.X,
                    TextSize = 16,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  Items["Text"]:AddToTheme({TextColor3 = "Text"})

                Items["RealSlider"] = Instances:Create("TextButton", {
                    Parent = Items["Slider"].Instance,
                    Text = "",
                    AutoButtonColor = false,
                    Name = "\0",
                    AnchorPoint = Vector2New(0, 1),
                    Position = UDim2New(0, 0, 1, 0),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Size = UDim2New(1, 0, 0, 12),
                                        ZIndex = 2,
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(28, 28, 28),
                    ClipsDescendants = true,
                })  Items["RealSlider"]:AddToTheme({BackgroundColor3 = "Element"})

                Instances:Create("UICorner", {
                    Parent = Items["RealSlider"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(0, 5)
                })

                Instances:Create("UIGradient", {
                    Parent = Items["RealSlider"].Instance,
                    Name = "\0",
                    Rotation = 90,
                    Color = RGBSequence{RGBSequenceKeypoint(0, FromRGB(255, 255, 255)), RGBSequenceKeypoint(1, FromRGB(211, 211, 211))}
                }):AddToTheme({Color = function()
                    return RGBSequence{RGBSequenceKeypoint(0, FromRGB(255, 255, 255)), RGBSequenceKeypoint(1, Library.Theme["Gradient"])}
                end})

                Items["Accent"] = Instances:Create("Frame", {
                    Parent = Items["RealSlider"].Instance,
                    Name = "\0",
                    BorderColor3 = FromRGB(0, 0, 0),
                    Size = UDim2New(0.30000001192092896, 0, 1, 0),
                    BorderSizePixel = 0,
                                        ZIndex = 2,
                    BackgroundColor3 = FromRGB(0, 178, 255)
                })  Items["Accent"]:AddToTheme({BackgroundColor3 = "Accent"})

                Instances:Create("UICorner", {
                    Parent = Items["Accent"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(0, 5)
                })

                Items["Circle"] = Instances:Create("Frame", {
                    Parent = Items["Accent"].Instance,
                    Name = "\0",
                    AnchorPoint = Vector2New(1, 0.5),
                    Position = UDim2New(1, -3, 0.5, 0),
                    BorderColor3 = FromRGB(0, 0, 0),
                                        ZIndex = 2,
                    Size = UDim2New(0, 8, 0, 8),
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(28, 28, 28)
                })  Items["Circle"]:AddToTheme({BackgroundColor3 = "Element"})

                Instances:Create("UICorner", {
                    Parent = Items["Circle"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(1, 0)
                })

                Instances:Create("UIGradient", {
                    Parent = Items["Accent"].Instance,
                    Name = "\0",
                    Rotation = 90,
                    Color = RGBSequence{RGBSequenceKeypoint(0, FromRGB(255, 255, 255)), RGBSequenceKeypoint(1, FromRGB(211, 211, 211))}
                }):AddToTheme({Color = function()
                    return RGBSequence{RGBSequenceKeypoint(0, FromRGB(255, 255, 255)), RGBSequenceKeypoint(1, Library.Theme["Gradient"])}
                end})

                Items["Value"] = Instances:Create("TextLabel", {
                    Parent = Items["Slider"].Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(255, 255, 255),
                                        ZIndex = 2,
                    BorderColor3 = FromRGB(0, 0, 0),
                    Text = "20s",
                    AnchorPoint = Vector2New(1, 0),
                    Size = UDim2New(0, 0, 0, 15),
                    BackgroundTransparency = 1,
                    Position = UDim2New(1, -1, 0, 0),
                    BorderSizePixel = 0,
                    AutomaticSize = Enum.AutomaticSize.X,
                    TextSize = 16,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  Items["Value"]:AddToTheme({TextColor3 = "Text"})
            end

            function Slider:Get()
                return self.Value
            end

            function Slider:Set(Value)
                self.Value = MathClamp(Library:Round(Value, Data.Decimals), Data.Min, Data.Max)
                Library.Flags[self.Flag] = self.Value

                Items["Accent"]:Tween(TweenInfo.new(0.21, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {Size = UDim2New((self.Value - Data.Min) / (Data.Max - Data.Min), 0, 1, 0)})
                Items["Value"].Instance.Text = StringFormat("%s%s", tostring(self.Value), Data.Suffix)

                if Data.Callback then 
                    Library:SafeCall(Data.Callback, self.Value)
                end
            end

            function Slider:SetVisibility(Bool)
                Items["Slider"].Instance.Visible = Bool
            end

            local InputChanged

            Items["RealSlider"]:Connect("InputBegan", function(Input)
                if Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch then
                    Slider.Sliding = true

                    local SizeX = (Input.Position.X - Items["RealSlider"].Instance.AbsolutePosition.X) / Items["RealSlider"].Instance.AbsoluteSize.X
                    local Value = ((Data.Max - Data.Min) * SizeX) + Data.Min

                    Slider:Set(Value)

                    if InputChanged then
                        return
                    end

                    InputChanged = Input.Changed:Connect(function()
                        if Input.UserInputState == Enum.UserInputState.End then
                            Slider.Sliding = false

                            InputChanged:Disconnect()
                            InputChanged = nil
                        end
                    end)
                end
            end)

            Library:Connect(UserInputService.InputChanged, function(Input)
                if Input.UserInputType == Enum.UserInputType.MouseMovement or Input.UserInputType == Enum.UserInputType.Touch then
                    if Slider.Sliding then
                        local SizeX = (Input.Position.X - Items["RealSlider"].Instance.AbsolutePosition.X) / Items["RealSlider"].Instance.AbsoluteSize.X
                        local Value = ((Data.Max - Data.Min) * SizeX) + Data.Min

                        Slider:Set(Value)
                    end
                end
            end)

            if Data.Default then
                Slider:Set(Data.Default)
            end

            Library.SetFlags[Slider.Flag] = function(Value)
                Slider:Set(Value)
            end

            return Slider, Items
        end

        Components.Dropdown = function(self, Data)
            local Dropdown = { 
                Flag = Data.Flag,
                IsOpen = false,
                Value = { },
                Options = { },
            }

            local Items = { } do 
                Items["Dropdown"] = Instances:Create("Frame", {
                    Parent = Data.Parent.Instance,
                    Name = "\0",
                    BackgroundTransparency = 1,
                    BorderColor3 = FromRGB(0, 0, 0),
                                        ZIndex = 2,
                    Size = UDim2New(1, 0, 0, 47),
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })

                Items["Text"] = Instances:Create("TextLabel", {
                    Parent = Items["Dropdown"].Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(255, 255, 255),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Text = Data.Name,
                    BackgroundTransparency = 1,
                    Size = UDim2New(0, 0, 0, 15),
                    BorderSizePixel = 0,
                    AutomaticSize = Enum.AutomaticSize.X,
                    TextSize = 16,
                                        ZIndex = 2,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  Items["Text"]:AddToTheme({TextColor3 = "Text"})

                Items["RealDropdown"] = Instances:Create("TextButton", {
                    Parent = Items["Dropdown"].Instance,
                    Text = "",
                    AutoButtonColor = false,
                    Name = "\0",
                    AnchorPoint = Vector2New(0, 1),
                    Position = UDim2New(0, 0, 1, 0),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Size = UDim2New(1, 0, 0, 25),
                                        ZIndex = 2,
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(28, 28, 28)
                })  Items["RealDropdown"]:AddToTheme({BackgroundColor3 = "Element"})

                Instances:Create("UICorner", {
                    Parent = Items["RealDropdown"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(0, 5)
                })

                Instances:Create("UIGradient", {
                    Parent = Items["RealDropdown"].Instance,
                    Name = "\0",
                    Rotation = 90,
                    Color = RGBSequence{RGBSequenceKeypoint(0, FromRGB(255, 255, 255)), RGBSequenceKeypoint(1, FromRGB(211, 211, 211))}
                }):AddToTheme({Color = function()
                    return RGBSequence{RGBSequenceKeypoint(0, FromRGB(255, 255, 255)), RGBSequenceKeypoint(1, Library.Theme["Gradient"])}
                end})

                Items["Value"] = Instances:Create("TextLabel", {
                    Parent = Items["RealDropdown"].Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(255, 255, 255),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Text = "--",
                                        ZIndex = 2,
                    AnchorPoint = Vector2New(0, 0.5),
                    Size = UDim2New(0, 0, 0, 15),
                    BackgroundTransparency = 1,
                    Position = UDim2New(0, 8, 0.5, 0),
                    BorderSizePixel = 0,
                    AutomaticSize = Enum.AutomaticSize.X,
                    TextSize = 16,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  Items["Value"]:AddToTheme({TextColor3 = "Text"})

                Items["Icon"] = Instances:Create("ImageLabel", {
                    Parent = Items["RealDropdown"].Instance,
                    Name = "\0",
                    ImageColor3 = FromRGB(0, 178, 255),
                    BorderColor3 = FromRGB(0, 0, 0),
                    AnchorPoint = Vector2New(1, 0.5),
                    Image = "rbxassetid://128566166363342",
                    BackgroundTransparency = 1,
                                        ZIndex = 2,
                    Position = UDim2New(1, -6, 0.5, 0),
                    Size = UDim2New(0, 16, 0, 16),
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  Items["Icon"]:AddToTheme({ImageColor3 = "Accent"})

                Items["OptionHolder"] = Instances:Create("TextButton", {
                    Parent = Items["Dropdown"].Instance,
                    Name = "\0",
                    Visible = false,
                    Active = false,
                    BorderColor3 = FromRGB(0, 0, 0),
                    Text = "",
                    AutoButtonColor = false,
                    Size = UDim2New(1, 0, 0, 15),
                    Position = UDim2New(0, 0, 1, 6),
                    Selectable = false,
                    BorderSizePixel = 0,
                    AutomaticSize = Enum.AutomaticSize.Y,
                    BackgroundColor3 = FromRGB(18, 18, 18)
                })  Items["OptionHolder"]:AddToTheme({BackgroundColor3 = "Inline"})

                Instances:Create("UICorner", {
                    Parent = Items["OptionHolder"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(0, 5)
                })

                Items["Search"] = Instances:Create("Frame", {
                    Parent = Items["OptionHolder"].Instance,
                    Name = "\0",
                    Position = UDim2New(0, 8, 0, 8),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Size = UDim2New(1, -16, 0, 30),
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(0, 0, 0)
                })  Items["Search"]:AddToTheme({BackgroundColor3 = "Background"})

                Instances:Create("UICorner", {
                    Parent = Items["Search"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(0, 5)
                })

                Instances:Create("UIGradient", {
                    Parent = Items["Search"].Instance,
                    Name = "\0",
                    Rotation = 90,
                    Color = RGBSequence{RGBSequenceKeypoint(0, FromRGB(255, 255, 255)), RGBSequenceKeypoint(1, FromRGB(211, 211, 211))}
                }):AddToTheme({Color = function()
                    return RGBSequence{RGBSequenceKeypoint(0, FromRGB(255, 255, 255)), RGBSequenceKeypoint(1, Library.Theme["Gradient"])}
                end})

                Items["SearchIcon"] = Instances:Create("ImageLabel", {
                    Parent = Items["Search"].Instance,
                    Name = "\0",
                    ImageTransparency = 0.5,
                    BorderColor3 = FromRGB(0, 0, 0),
                    AnchorPoint = Vector2New(0, 0.5),
                    Image = "rbxassetid://114830812626361",
                    BackgroundTransparency = 1,
                    Position = UDim2New(0, 6, 0.5, 0),
                    Size = UDim2New(0, 16, 0, 16),
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  Items["SearchIcon"]:AddToTheme({ImageColor3 = "Image"})

                Items["Input"] = Instances:Create("TextBox", {
                    Parent = Items["Search"].Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    AnchorPoint = Vector2New(0, 0.5),
                    PlaceholderColor3 = FromRGB(185, 185, 185),
                    PlaceholderText = "Search",
                    TextSize = 16,
                    Size = UDim2New(1, -40, 0, 15),
                    TextColor3 = FromRGB(255, 255, 255),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Text = "",
                    BackgroundTransparency = 1,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    Position = UDim2New(0, 32, 0.5, 1),
                    ClearTextOnFocus = false,
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  Items["Input"]:AddToTheme({TextColor3 = "Text"})

                Instances:Create("UIPadding", {
                    Parent = Items["OptionHolder"].Instance,
                    Name = "\0",
                    PaddingBottom = UDimNew(0, 8)
                })

                Items["Holder"] = Instances:Create("ScrollingFrame", {
                    Parent = Items["OptionHolder"].Instance,
                    Name = "\0",
                    Active = true,
                    AutomaticCanvasSize = Enum.AutomaticSize.Y,
                    BorderSizePixel = 0,
                    CanvasSize = UDim2New(0, 0, 0, 0),
                    ScrollBarImageColor3 = FromRGB(0, 178, 255),
                    MidImage = "rbxassetid://123813291349824",
                    BorderColor3 = FromRGB(0, 0, 0),
                    ScrollBarThickness = 2,
                    Size = UDim2New(1, -16, 0, 125),
                    BackgroundTransparency = 1,
                    Position = UDim2New(0, 8, 0, 48),
                    BottomImage = "rbxassetid://123813291349824",
                    TopImage = "rbxassetid://123813291349824",
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  Items["Holder"]:AddToTheme({ScrollBarImageColor3 = "Accent"})

                Instances:Create("UIListLayout", {
                    Parent = Items["Holder"].Instance,
                    Name = "\0",
                    Padding = UDimNew(0, 4),
                    SortOrder = Enum.SortOrder.LayoutOrder
                })
            end

            function Dropdown:Get()
                return self.Value
            end

            local Debounce = false
            local RenderStepped

            function Dropdown:SetOpen(Bool)
                if Debounce then 
                    return
                end

                self.IsOpen = Bool
                Debounce = true 

                Items["OptionHolder"].Instance.Visible = self.IsOpen
                Items["OptionHolder"].Instance.Parent = self.IsOpen and Library.Holder.Instance or Library.UnusedHolder.Instance

                if self.IsOpen then 
                    Items["Icon"]:Tween(nil, {Rotation = 90})

                    RenderStepped = RunService.RenderStepped:Connect(function()
                        Items["OptionHolder"].Instance.Position = UDim2New(0, Items["RealDropdown"].Instance.AbsolutePosition.X, 0, Items["RealDropdown"].Instance.AbsolutePosition.Y + Items["RealDropdown"].Instance.AbsoluteSize.Y + 5)
                        Items["OptionHolder"].Instance.Size = UDim2New(0, Items["RealDropdown"].Instance.AbsoluteSize.X, 0, 0)
                    end)

                    for Index, Value in Library.OpenFrames do
                        if Value ~= self and not Data.Debounce then
                            Value:SetOpen(false)
                        end
                    end

                    if not Data.Debounce then
                        Library.OpenFrames[self] = Dropdown
                    end
                else
                    Items["Icon"]:Tween(nil, {Rotation = 0})

                    if not Data.Debounce then
                        if Library.OpenFrames[self] then 
                            Library.OpenFrames[self] = nil
                        end
                    end

                    if RenderStepped then
                        RenderStepped:Disconnect()
                        RenderStepped = nil
                    end
                end

                local Descendants = Items["OptionHolder"].Instance:GetDescendants()
                TableInsert(Descendants, Items["OptionHolder"].Instance)

                local NewTween

                for Index, Value in Descendants do 
                    local TransparencyProperty = Tween:GetProperty(Value)

                    if not TransparencyProperty then 
                        continue
                    end

                    if not StringFind(Value.ClassName, "UI") then 
                        if not Data.Debounce then
                            Value.ZIndex = self.IsOpen and 104 or 1
                        else
                            Value.ZIndex = self.IsOpen and 100004 or 1
                        end
                    end

                    if type(TransparencyProperty) == "table" then 
                        for _, Property in TransparencyProperty do 
                            NewTween = Tween:FadeItem(Value, Property, Bool, Library.FadeSpeed)
                        end
                    else
                        NewTween = Tween:FadeItem(Value, TransparencyProperty, Bool, Library.FadeSpeed)
                    end
                end

                Library:Connect(NewTween.Tween.Completed, function()
                    Debounce = false
                end)
            end

            function Dropdown:Set(Option)
                if Data.Multi then
                    if type(Option) ~= "table" then
                        return
                    end

                    self.Value = Option
                    Library.Flags[self.Flag] = Option

                    for Index, Value in Option do 
                        local OptionData = self.Options[Value]

                        if not OptionData then
                            continue
                        end

                        OptionData.Selected = true
                        OptionData:Toggle("Active")
                    end
                    
                    local TextFormat = #self.Value == 0 and "--" or TableConcat(self.Value, ", ")
                    Items["Value"].Instance.Text = TextFormat
                else
                    if not self.Options[Option] then
                        return
                    end

                    local OptionData = self.Options[Option]

                    self.Value = OptionData.Name
                    Library.Flags[self.Flag] = OptionData.Name

                    for Index, Value in self.Options do 
                        if Value ~= OptionData then
                            Value.Selected = false
                            Value:Toggle("Inactive")
                        else
                            Value.Selected = true
                            Value:Toggle("Active")
                        end
                    end

                    Items["Value"].Instance.Text = OptionData.Name
                end

                if Data.Callback then
                    Library:SafeCall(Data.Callback, self.Value)
                end
            end

            function Dropdown:Add(Option)
                local OptionButton = Instances:Create("TextButton", {
                    Parent = Items["Holder"].Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(255, 255, 255),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Text = Option,
                    AutoButtonColor = false,
                    BackgroundTransparency = 1,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    Size = UDim2New(1, 0, 0, 20),
                    BorderSizePixel = 0,
                    TextSize = 16,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  OptionButton:AddToTheme({TextColor3 = "Text"})

                local OptionData = {
                    Name = Option,
                    Selected = false,
                    Button = OptionButton
                }

                function OptionData:Toggle(Status)
                    if Status == "Active" then
                        self.Button:ChangeItemTheme({TextColor3 = "Accent"})
                        self.Button:Tween(nil, {TextColor3 = Library.Theme.Accent})
                    else
                        self.Button:ChangeItemTheme({TextColor3 = "Text"})
                        self.Button:Tween(nil, {TextColor3 = Library.Theme.Text})
                    end
                end

                function OptionData:Set()
                    self.Selected = not self.Selected

                    if Data.Multi then
                        local Index = TableFind(Dropdown.Value, self.Name)

                        if Index then
                            TableRemove(Dropdown.Value, Index)
                        else
                            TableInsert(Dropdown.Value, self.Name)
                        end

                        local TextFormat = #Dropdown.Value == 0 and "--" or TableConcat(Dropdown.Value, ", ")
                        Items["Value"].Instance.Text = TextFormat

                        OptionData:Toggle(self.Selected and "Active" or "Inactive")

                        Library.Flags[Dropdown.Flag] = Dropdown.Value
                    else
                        if self.Selected then
                            Dropdown.Value = self.Name
                            Library.Flags[Dropdown.Flag] = self.Name

                            for Index, Value in Dropdown.Options do 
                                if Value ~= OptionData then
                                    Value.Selected = false
                                    Value:Toggle("Inactive")
                                else
                                    Value.Selected = true
                                    Value:Toggle("Active")
                                end
                            end

                            Items["Value"].Instance.Text = self.Name
                        else
                            Dropdown.Value = nil
                            Library.Flags[Dropdown.Flag] = nil

                            self.Selected = false
                            self:Toggle("Inactive")

                            Items["Value"].Instance.Text = "--"
                        end
                    end

                    if Data.Callback then
                        Library:SafeCall(Data.Callback, Dropdown.Value)
                    end
                end

                OptionData.Button:Connect("MouseButton1Down", function()
                    OptionData:Set()
                end)

                Library:LimitHeight(Items["OptionHolder"], Data.MaxSize)

                Dropdown.Options[OptionData.Name] = OptionData 
                return OptionData
            end

            function Dropdown:Remove(Option)
                if self.Options[Option] then 
                    self.Options[Option].Button:Clean()
                    self.Options[Option] = nil
                end
            end

            function Dropdown:SetVisibility(Bool)
                Items["Dropdown"].Instance.Visible = Bool
            end

            function Dropdown:Refresh(List)
                for Index, Value in self.Options do 
                    self:Remove(Value.Name)
                end

                for Index, Value in List do 
                    self:Add(Value)
                end
            end

            local SearchStepped

            Items["Input"]:Connect("Focused", function()
                Items["SearchIcon"]:ChangeItemTheme({ImageColor3 = "Accent"})
                Items["SearchIcon"]:Tween(nil, {ImageColor3 = Library.Theme.Accent, ImageTransparency = 0})

                SearchStepped = RunService.RenderStepped:Connect(function()
                    for Index, Value in Dropdown.Options do 
                        if Items["Input"].Instance.Text ~= "" then
                            if StringFind(StringLower(Value.Name), StringLower(Items["Input"].Instance.Text)) then
                                Value.Button.Instance.Visible = true
                            else
                                Value.Button.Instance.Visible = false
                            end
                        else
                            Value.Button.Instance.Visible = true
                        end
                    end
                end)
            end)

            Items["Input"]:Connect("FocusLost", function()
                Items["SearchIcon"]:ChangeItemTheme({ImageColor3 = "Image"})
                Items["SearchIcon"]:Tween(nil, {ImageColor3 = Library.Theme.Text, ImageTransparency = 0.5})

                if SearchStepped then
                    SearchStepped:Disconnect()
                    SearchStepped = nil
                end
            end)

            Items["RealDropdown"]:Connect("MouseButton1Down", function()
                Dropdown:SetOpen(not Dropdown.IsOpen)
            end)

            Library:Connect(UserInputService.InputBegan, function(Input)
                if Input.UserInputType == Enum.UserInputType.MouseButton1 then
                    if not Dropdown.IsOpen then
                        return
                    end

                    if Library:IsMouseOverFrame(Items["OptionHolder"]) then
                        return
                    end

                    Dropdown:SetOpen(false)
                end
            end)

            for Index, Value in Data.Items do 
                Dropdown:Add(Value)
            end

            if Data.Default then
                Dropdown:Set(Data.Default)
            end

            Library.SetFlags[Dropdown.Flag] = function(Value)
                Dropdown:Set(Value)
            end

            return Dropdown, Items
        end

        Components.Colorpicker = function(self, Data)
            local Colorpicker = {
                Flag = Data.Flag,
                IsOpen = false,

                Hue = 0,
                Saturation = 0,
                Value = 0,

                Color = FromRGB(255, 255, 255),
                HexValue = "#ffffff",
                LastColor = nil,

                Alpha = 0
            }

            local AnimationSpeed 
            local AnimationSpeedItems 

            local AnimationDropdown
            local AnimationDropdonItems

            local CurrentAnimation

            local UpdateSync

            local Items = { } do
                Items["ColorpickerButton"] = Instances:Create("TextButton", {
                    Parent = Data.Parent.Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(0, 0, 0),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Text = "",
                    AutoButtonColor = false,
                    Size = UDim2New(0, 22, 0, 18),
                    BorderSizePixel = 0,
                    TextSize = 14,
                                     ZIndex = 2, 
                    BackgroundColor3 = FromRGB(255, 124, 155)
                })

                Instances:Create("UICorner", {
                    Parent = Items["ColorpickerButton"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(0, 6)
                })

                Instances:Create("UIGradient", {
                    Parent = Items["ColorpickerButton"].Instance,
                    Name = "\0",
                    Rotation = 90,
                    Color = RGBSequence{RGBSequenceKeypoint(0, FromRGB(255, 255, 255)), RGBSequenceKeypoint(1, FromRGB(211, 211, 211))}
                }):AddToTheme({Color = function()
                    return RGBSequence{RGBSequenceKeypoint(0, FromRGB(255, 255, 255)), RGBSequenceKeypoint(1, Library.Theme["Gradient"])}
                end})

                Items["ColorpickerWindow"] = Instances:Create("TextButton", {
                    Parent = Library.UnusedHolder.Instance,
                    Text = "",
                    AutoButtonColor = false,
                    Name = "\0",
                    Position = UDim2New(0, 11, 0, 11),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Size = UDim2New(0, 268, 0, 341),
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(0, 0, 0)
                })  Items["ColorpickerWindow"]:AddToTheme({BackgroundColor3 = "Background"})

                Items["ColorpickerWindow"]:MakeDraggable()

                Instances:Create("UICorner", {
                    Parent = Items["ColorpickerWindow"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(0, 5)
                })

                Items["Alpha"] = Instances:Create("TextButton", {
                    Parent = Items["ColorpickerWindow"].Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(0, 0, 0),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Text = "",
                    AutoButtonColor = false,
                    AnchorPoint = Vector2New(0, 1),
                    Position = UDim2New(0, 8, 1, -100),
                    Size = UDim2New(1, -16, 0, 22),
                    BorderSizePixel = 0,
                    TextSize = 14,
                    BackgroundColor3 = FromRGB(255, 124, 155)
                })

                Instances:Create("UICorner", {
                    Parent = Items["Alpha"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(0, 5)
                })

                Items["Checkers"] = Instances:Create("ImageLabel", {
                    Parent = Items["Alpha"].Instance,
                    Name = "\0",
                    ScaleType = Enum.ScaleType.Tile,
                    BorderColor3 = FromRGB(0, 0, 0),
                    TileSize = UDim2New(0, 6, 0, 6),
                    Image = Library:GetImage("Checkers"),
                    BackgroundTransparency = 1,
                    Size = UDim2New(1, 0, 1, 0),
                    ZIndex = 2,
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })

                Instances:Create("UIGradient", {
                    Parent = Items["Checkers"].Instance,
                    Name = "\0",
                    Transparency = NumSequence{NumSequenceKeypoint(0, 1), NumSequenceKeypoint(0.37, 0.5), NumSequenceKeypoint(1, 0)}
                })

                Instances:Create("UICorner", {
                    Parent = Items["Checkers"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(0, 5)
                })

                Items["AlphaDragger"] = Instances:Create("Frame", {
                    Parent = Items["Alpha"].Instance,
                    Name = "\0",
                    Position = UDim2New(0, 8, 0, 0),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Size = UDim2New(0, 2, 1, 0),
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })

                Instances:Create("UIStroke", {
                    Parent = Items["AlphaDragger"].Instance,
                    Name = "\0",
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    LineJoinMode = Enum.LineJoinMode.Miter
                })

                Items["Hue"] = Instances:Create("Frame", {
                    Parent = Items["ColorpickerWindow"].Instance,
                    Name = "\0",
                    AnchorPoint = Vector2New(0, 1),
                    Position = UDim2New(0, 8, 1, -135),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Size = UDim2New(1, -16, 0, 22),
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })

                Instances:Create("UICorner", {
                    Parent = Items["Hue"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(0, 5)
                })

                Items["HueInline"] = Instances:Create("TextButton", {
                    Parent = Items["Hue"].Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(0, 0, 0),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Text = "",
                    AutoButtonColor = false,
                    Size = UDim2New(1, 0, 1, 0),
                    BorderSizePixel = 0,
                    TextSize = 14,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })

                Instances:Create("UICorner", {
                    Parent = Items["HueInline"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(0, 5)
                })

                Instances:Create("UIGradient", {
                    Parent = Items["HueInline"].Instance,
                    Name = "\0",
                    Color = RGBSequence{RGBSequenceKeypoint(0, FromRGB(255, 0, 0)), RGBSequenceKeypoint(0.17, FromRGB(255, 255, 0)), RGBSequenceKeypoint(0.33, FromRGB(0, 255, 0)), RGBSequenceKeypoint(0.5, FromRGB(0, 255, 255)), RGBSequenceKeypoint(0.67, FromRGB(0, 0, 255)), RGBSequenceKeypoint(0.83, FromRGB(255, 0, 255)), RGBSequenceKeypoint(1, FromRGB(255, 0, 0))},
                    Rotation = 180
                })

                Items["HueDragger"] = Instances:Create("Frame", {
                    Parent = Items["HueInline"].Instance,
                    Name = "\0",
                    Position = UDim2New(0, 15, 0, 0),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Size = UDim2New(0, 2, 1, 0),
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })

                Instances:Create("UIStroke", {
                    Parent = Items["HueDragger"].Instance,
                    Name = "\0",
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    LineJoinMode = Enum.LineJoinMode.Miter
                })

                Items["Palette"] = Instances:Create("TextButton", {
                    Parent = Items["ColorpickerWindow"].Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(0, 0, 0),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Text = "",
                    AutoButtonColor = false,
                    Position = UDim2New(0, 8, 0, 8),
                    Size = UDim2New(1, -16, 1, -175),
                    BorderSizePixel = 0,
                    TextSize = 14,
                    BackgroundColor3 = FromRGB(255, 124, 155)
                })  

                Instances:Create("UICorner", {
                    Parent = Items["Palette"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(0, 5)
                })

                Items["Saturation"] = Instances:Create("ImageLabel", {
                    Parent = Items["Palette"].Instance,
                    Name = "\0",
                    BorderColor3 = FromRGB(0, 0, 0),
                    Image = Library:GetImage("Saturation"),
                    BackgroundTransparency = 1,
                    Size = UDim2New(1, 0, 1, 0),
                    ZIndex = 4,
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })

                Instances:Create("UICorner", {
                    Parent = Items["Saturation"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(0, 5)
                })

                Items["Value"] = Instances:Create("ImageLabel", {
                    Parent = Items["Palette"].Instance,
                    Name = "\0",
                    BorderColor3 = FromRGB(0, 0, 0),
                    Size = UDim2New(1, 2, 1, 0),
                    Image = Library:GetImage("Value"),
                    BackgroundTransparency = 1,
                    Position = UDim2New(0, -1, 0, 0),
                    ZIndex = 4,
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })

                Instances:Create("UICorner", {
                    Parent = Items["Value"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(0, 5)
                })

                Items["PaletteDragger"] = Instances:Create("Frame", {
                    Parent = Items["Palette"].Instance,
                    Name = "\0",
                    Position = UDim2New(0, 4, 0, 4),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Size = UDim2New(0, 4, 0, 4),
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })

                Instances:Create("UIStroke", {
                    Parent = Items["PaletteDragger"].Instance,
                    Name = "\0"
                })

                Instances:Create("UICorner", {
                    Parent = Items["PaletteDragger"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(1, 0)
                })

                Items["ColorpickerRightWindow"] = Instances:Create("Frame", {
                    Parent = Library.UnusedHolder.Instance,
                    Name = "\0",
                    Position = UDim2New(0, 1208, 0, 473),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Size = UDim2New(0, 65, 0, 70),
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(0, 0, 0)
                })  Items["ColorpickerRightWindow"]:AddToTheme({BackgroundColor3 = "Background"})

                Instances:Create("UICorner", {
                    Parent = Items["ColorpickerRightWindow"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(0, 5)
                })

                Items["Copy"] = Instances:Create("TextButton", {
                    Parent = Items["ColorpickerRightWindow"].Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(255, 255, 255),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Text = "Copy",
                    AutoButtonColor = false,
                    BackgroundTransparency = 1,
                    Position = UDim2New(0, 0, 0, 5),
                    Size = UDim2New(1, 0, 0, 20),
                    BorderSizePixel = 0,
                    TextSize = 16,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  Items["Copy"]:AddToTheme({TextColor3 = "Text"})

                Items["Paste"] = Instances:Create("TextButton", {
                    Parent = Items["ColorpickerRightWindow"].Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(255, 255, 255),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Text = "Paste",
                    AutoButtonColor = false,
                    BackgroundTransparency = 1,
                    Position = UDim2New(0, 0, 0, 25),
                    Size = UDim2New(1, 0, 0, 20),
                    BorderSizePixel = 0,
                    TextSize = 16,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  Items["Paste"]:AddToTheme({TextColor3 = "Text"})

                Items["Sync"] = Instances:Create("TextButton", {
                    Parent = Items["ColorpickerRightWindow"].Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(255, 255, 255),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Text = "Sync",
                    AutoButtonColor = false,
                    BackgroundTransparency = 1,
                    Position = UDim2New(0, 0, 0, 45),
                    Size = UDim2New(1, 0, 0, 20),
                    BorderSizePixel = 0,
                    TextSize = 16,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  Items["Sync"]:AddToTheme({TextColor3 = "Text"})
            end

            local OldColor = Colorpicker.Color
            local OldAlpha = Colorpicker.Alpha

            do
                AnimationSpeed, AnimationSpeedItems = Components:Slider({
                    Name = "Speed",
                    Parent = Items["ColorpickerWindow"],
                    Flag = Colorpicker.Flag .. "_AnimationSpeed",
                    Default = 20,
                    Min = 0,
                    Max = 100,
                    Decimals = 0.1,
                    Suffix = "%",
                    Callback = function(Value) end
                })
                
                AnimationSpeedItems["Slider"].Instance.AnchorPoint = Vector2New(0, 1)
                AnimationSpeedItems["Slider"].Instance.Position = UDim2New(0, 8, 1, -8)
                AnimationSpeedItems["Slider"].Instance.Size = UDim2New(1, -16, 0, 33)

                AnimationDropdown, AnimationDropdonItems = Components:Dropdown({
                    Name = "Animation",
                    Parent = Items["ColorpickerWindow"],
                    Flag = Colorpicker.Flag .. "_Animation",
                    Debounce = true,
                    Multi = false,
                    MaxSize = 70,
                    Items = {"Rainbow", "Fade", "Fade Alpha"},
                    Callback = function(Value)
                        CurrentAnimation = Value

                        if Value == "Rainbow" then
                            OldColor = Colorpicker.Color

                            Library:Thread(function()
                                while task.wait() do 
                                    local RainbowHue = MathAbs(MathSin(tick() * (AnimationSpeed.Value / 25)))
                                    local Color = FromHSV(RainbowHue, 1, 1)

                                    Colorpicker:Set(Color, Colorpicker.Alpha)
                                    UpdateSync(true)

                                    if CurrentAnimation ~= "Rainbow" then
                                        Colorpicker:Set(OldColor, Colorpicker.Alpha)
                                        break
                                    end
                                end
                            end)
                        elseif Value == "Fade" then
                            OldColor = Colorpicker.Color
                                
                            Library:Thread(function()
                                while task.wait() do 
                                    local Speed = MathAbs(MathSin(tick() * (AnimationSpeed.Value / 25)))
                                    Colorpicker:Set(Colorpicker.LastColor:Lerp(FromRGB(0, 0, 0), Speed), Colorpicker.Alpha)
                                    UpdateSync(true)

                                    if CurrentAnimation ~= "Fade" then
                                        Colorpicker:Set(OldColor, Colorpicker.Alpha)
                                        break
                                    end
                                end
                            end)
                        elseif Value == "Fade Alpha" then
                            OldAlpha = Colorpicker.Alpha
                                
                            Library:Thread(function()
                                while task.wait() do 
                                    local AlphaValue = MathAbs(MathSin(tick() * (AnimationSpeed.Value / 25)))
                                    Colorpicker:Set(Colorpicker.Color, AlphaValue)
                                    UpdateSync(true)

                                    if CurrentAnimation ~= "Fade Alpha" then
                                        Colorpicker:Set(Colorpicker.Color, OldAlpha)
                                        break
                                    end
                                end
                            end)
                        end
                    end
                })

                AnimationDropdonItems["Dropdown"].Instance.AnchorPoint = Vector2New(0, 1)
                AnimationDropdonItems["Dropdown"].Instance.Position = UDim2New(0, 8, 1, -47)
                AnimationDropdonItems["Dropdown"].Instance.Size = UDim2New(1, -16, 0, 47)
            end

            local IsOpen2
            local SetOpen2 = function(Bool)
                IsOpen2 = Bool 

                if IsOpen2 then
                    Colorpicker:SetOpen(false)
                    Items["ColorpickerRightWindow"].Instance.Visible = true
                    Items["ColorpickerRightWindow"].Instance.Parent = Library.Holder.Instance
                    Items["ColorpickerRightWindow"].Instance.Position = UDim2New(0, Items["ColorpickerButton"].Instance.AbsolutePosition.X, 0, Items["ColorpickerButton"].Instance.AbsolutePosition.Y + 25)
                else
                    Items["ColorpickerRightWindow"].Instance.Visible = false
                    Items["ColorpickerRightWindow"].Instance.Parent = Library.UnusedHolder.Instance
                end
            end

            Items["ColorpickerButton"]:Connect("MouseButton2Down", function()
                SetOpen2(not IsOpen2)
            end)
            
            Items["Copy"]:Connect("MouseButton1Down", function()
                Library.CopiedColor = Colorpicker.Color
                SetOpen2(false)
            end)

            Items["Paste"]:Connect("MouseButton1Down", function()
                if not Library.CopiedColor then 
                    return
                end

                Colorpicker:Set(Library.CopiedColor, Colorpicker.Alpha)
                SetOpen2(false)
            end)

            local Stash = { }
            local IsSyncToggled = false

            Items["Sync"]:Connect("MouseButton1Down", function()
                IsSyncToggled = not IsSyncToggled
                if IsSyncToggled then 
                    for Index, Value in Library.Colorpickers do 
                        Stash[Value] = Value.Color
                        Value:Set(Colorpicker.Color)
                    end
                else
                    for Index, Value in Library.Colorpickers do 
                        if Stash[Value] then
                            Value:Set(Stash[Value])
                        end
                    end
                end
                Items["Sync"].Instance.Text = IsSyncToggled and "Unsync" or "Sync"

                SetOpen2(false)
            end)
                
            local Debounce = false

            local SlidingPalette = false 
            local PaletteChanged

            local SlidingHue = false
            local HueChanged

            local SlidingAlpha = false
            local AlphaChanged

            UpdateSync = function(Bool)
                if IsSyncToggled and Bool then 
                    for Index, Value in Library.Colorpickers do 
                        if Value ~= Colorpicker and not StringFind(Value.Flag, "Theme") then
                            Value:Set(Colorpicker.Color, Colorpicker.Alpha)
                        end
                    end
                end
            end

            function Colorpicker:SetOpen(Bool)
                if Debounce then
                    return
                end

                self.IsOpen = Bool 
                Debounce = true 

                Items["ColorpickerWindow"].Instance.Parent = Bool and Library.Holder.Instance or Library.UnusedHolder.Instance
                Items["ColorpickerWindow"].Instance.Visible = Bool

                if self.IsOpen then 
                    Items["ColorpickerWindow"].Instance.Position = UDim2New(0, Items["ColorpickerButton"].Instance.AbsolutePosition.X, 0, Items["ColorpickerButton"].Instance.AbsolutePosition.Y + 25)
                
                    for Index, Value in Library.OpenFrames do 
                        if Value ~= self then 
                            Value:SetOpen(false)
                        end
                    end

                    Library.OpenFrames[self] = self
                else
                    if Library.OpenFrames[self] then 
                        Library.OpenFrames[self] = nil
                    end
                end

                local Descendants = Items["ColorpickerWindow"].Instance:GetDescendants()
                TableInsert(Descendants, Items["ColorpickerWindow"].Instance)

                local NewTween

                for Index, Value in Descendants do 
                    local TransparencyProperty = Tween:GetProperty(Value)

                    if not TransparencyProperty then 
                        continue
                    end

                    if not StringFind(Value.ClassName, "UI") then 
                        Value.ZIndex = Bool and 100003 or 0
                    end

                    if type(TransparencyProperty) == "table" then 
                        for _, Property in TransparencyProperty do 
                            NewTween = Tween:FadeItem(Value, Property, Bool, Library.FadeSpeed)
                        end
                    else
                        NewTween = Tween:FadeItem(Value, TransparencyProperty, Bool, Library.FadeSpeed)
                    end
                end

                Library:Connect(NewTween.Tween.Completed, function()
                    Debounce = false
                end)
            end

            function Colorpicker:Update(IsFromAlpha, UpdateSyncc)
                local Hue, Saturation, Value = self.Hue, self.Saturation, self.Value
                self.Color = FromHSV(Hue, Saturation, Value)
                self.HexValue = Colorpicker.Color:ToHex()

                Library.Flags[self.Flag] = {
                    Color = self.HexValue,
                    Alpha = self.Alpha
                }

                Items["ColorpickerButton"]:Tween(nil, {BackgroundColor3 = self.Color})
                Items["Palette"]:Tween(nil, {BackgroundColor3 = FromHSV(Hue, 1, 1)})

                UpdateSync(UpdateSyncc)

                if not IsFromAlpha then
                    Items["Alpha"]:Tween(nil, {BackgroundColor3 = self.Color})
                end

                if Data.Callback then 
                    Library:SafeCall(Data.Callback, self.Color, self.Alpha)
                end
            end

            function Colorpicker:SlidePalette(Input)
                if not Input or not SlidingPalette then
                    return
                end

                local ValueX = MathClamp(1 - (Input.Position.X - Items["Palette"].Instance.AbsolutePosition.X) / Items["Palette"].Instance.AbsoluteSize.X, 0, 1)
                local ValueY = MathClamp(1 - (Input.Position.Y - Items["Palette"].Instance.AbsolutePosition.Y) / Items["Palette"].Instance.AbsoluteSize.Y, 0, 1)

                self.Saturation = ValueX
                self.Value = ValueY

                local SlideX = MathClamp((Input.Position.X - Items["Palette"].Instance.AbsolutePosition.X) / Items["Palette"].Instance.AbsoluteSize.X, 0, 0.99)
                local SlideY = MathClamp((Input.Position.Y - Items["Palette"].Instance.AbsolutePosition.Y) / Items["Palette"].Instance.AbsoluteSize.Y, 0, 0.99)

                Items["PaletteDragger"]:Tween(TweenInfo.new(Library.Tween.Time, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {Position = UDim2New(SlideX, 0, SlideY, 0)})
                self:Update(false, true)
                Colorpicker.LastColor = self.Color
            end

            function Colorpicker:SlideHue(Input)
                if not Input or not SlidingHue then
                    return
                end

                local ValueX = MathClamp(1 - (Input.Position.X - Items["Hue"].Instance.AbsolutePosition.X) / Items["Hue"].Instance.AbsoluteSize.X, 0, 1)

                self.Hue = ValueX

                local SlideX = MathClamp((Input.Position.X - Items["Hue"].Instance.AbsolutePosition.X) / Items["Hue"].Instance.AbsoluteSize.X, 0, 0.99)

                Items["HueDragger"]:Tween(TweenInfo.new(Library.Tween.Time, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {Position = UDim2New(SlideX, 0, 0, 0)})
                self:Update(false, true)
            end

            function Colorpicker:SlideAlpha(Input)
                if not Input or not SlidingAlpha then
                    return
                end

                local ValueX = MathClamp(1 - (Input.Position.X - Items["Alpha"].Instance.AbsolutePosition.X) / Items["Alpha"].Instance.AbsoluteSize.X, 0, 1)

                self.Alpha = ValueX

                local SlideX = MathClamp((Input.Position.X - Items["Alpha"].Instance.AbsolutePosition.X) / Items["Alpha"].Instance.AbsoluteSize.X, 0, 0.99)

                Items["AlphaDragger"]:Tween(TweenInfo.new(Library.Tween.Time, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {Position = UDim2New(SlideX, 0, 0, 0)})
                self:Update(true, true)
            end
            
            local IsFirstTime = false

            function Colorpicker:Set(Color, Alpha)
                if type(Color) == "table" then
                    Color = FromRGB(Color[1], Color[2], Color[3])
                elseif type(Color) == "string" then
                    Color = FromHex(Color)
                else
                    Color = Color
                end 

                self.Hue, self.Saturation, self.Value = Color:ToHSV()
                self.Alpha = Alpha or 1

                local PaletteValueX = MathClamp(1 - self.Saturation, 0, 0.99)
                local PaletteValueY = MathClamp(1 - self.Value, 0, 0.99)
                    
                local HuePositionX = MathClamp(self.Hue, 0, 0.99)
                
                local AlphaPositionX = MathClamp(self.Alpha, 0, 0.99)

                Items["PaletteDragger"]:Tween(TweenInfo.new(Library.Tween.Time, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {Position = UDim2New(PaletteValueX, 0, PaletteValueY, 0)})
                Items["HueDragger"]:Tween(TweenInfo.new(Library.Tween.Time, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {Position = UDim2New(HuePositionX, 0, 0, 0)})
                Items["AlphaDragger"]:Tween(TweenInfo.new(Library.Tween.Time, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {Position = UDim2New(AlphaPositionX, 0, 0, 0)})

                self:Update(false, true)

                if not IsFirstTime then
                    Colorpicker.LastColor = Colorpicker.Color
                end
            end

            Items["ColorpickerButton"]:Connect("MouseButton1Down", function()
                Colorpicker:SetOpen(not Colorpicker.IsOpen)
            end)

            Items["Palette"]:Connect("InputBegan", function(Input)
                if Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch then
                    SlidingPalette = true

                    Colorpicker:SlidePalette(Input)

                    if PaletteChanged then
                        return
                    end

                    PaletteChanged = Input.Changed:Connect(function()
                        if Input.UserInputState == Enum.UserInputState.End then
                            SlidingPalette = false

                            PaletteChanged:Disconnect()
                            PaletteChanged = nil
                        end
                    end)
                end
            end)

            Items["HueInline"]:Connect("InputBegan", function(Input)
                if Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch then
                    SlidingHue = true

                    Colorpicker:SlideHue(Input)

                    if HueChanged then
                        return
                    end

                    HueChanged = Input.Changed:Connect(function()
                        if Input.UserInputState == Enum.UserInputState.End then
                            SlidingHue = false

                            HueChanged:Disconnect()
                            HueChanged = nil
                        end
                    end)
                end
            end)

            Items["Alpha"]:Connect("InputBegan", function(Input)
                if Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch then
                    SlidingAlpha = true

                    Colorpicker:SlideAlpha(Input)

                    if AlphaChanged then
                        return
                    end

                    AlphaChanged = Input.Changed:Connect(function()
                        if Input.UserInputState == Enum.UserInputState.End then
                            SlidingAlpha = false

                            AlphaChanged:Disconnect()
                            AlphaChanged = nil
                        end
                    end)
                end
            end)

            Library:Connect(UserInputService.InputChanged, function(Input)
                if Input.UserInputType == Enum.UserInputType.MouseMovement or Input.UserInputType == Enum.UserInputType.Touch then
                    if SlidingPalette then
                        Colorpicker:SlidePalette(Input)
                    end

                    if SlidingHue then
                        Colorpicker:SlideHue(Input)
                    end

                    if SlidingAlpha then
                        Colorpicker:SlideAlpha(Input)
                    end
                end
            end)

            Library:Connect(UserInputService.InputBegan, function(Input)
                if Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch then
                    if not Colorpicker.IsOpen then
                        return
                    end

                    if Library:IsMouseOverFrame(Items["ColorpickerWindow"]) or Library:IsMouseOverFrame(AnimationDropdonItems["OptionHolder"]) then
                        return
                    end

                    Colorpicker:SetOpen(false)
                end
            end)

            if Data.Default then
                Colorpicker:Set(Data.Default, Data.Alpha)
            end

            Library.Colorpickers[Colorpicker] = Colorpicker

            Library.SetFlags[Colorpicker.Flag] = function(Value, Alpha)
                Colorpicker:Set(Value, Alpha)
            end

            IsFirstTime = true

            return Colorpicker, Items
        end

        Components.Keybind = function(self, Data)
            local Keybind = {
                IsOpen = false,

                Key = "",
                Value = "",

                Flag = Data.Flag,

                Mode = "",

                IsToggled = false,
                Picking = false
            }

            local KeyListItem

            if Library.KeyList then
                KeyListItem = Library.KeyList:Add("", "", "")
            end

            local Items = { } do 
                Items["KeyButton"] = Instances:Create("TextButton", {
                    Parent = Data.Parent.Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(255, 255, 255),
                    TextTransparency = 0.5,
                    Text = "RightShift",
                    AutoButtonColor = false,
                    Size = UDim2New(0, 0, 0, 18),
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    BorderColor3 = FromRGB(0, 0, 0),
                    AutomaticSize = Enum.AutomaticSize.X,
                    TextSize = 16,
                    ZIndex = 2,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  Items["KeyButton"]:AddToTheme({TextColor3 = "Text"})

                Items["KeybindWindow"] = Instances:Create("Frame", {
                    Parent = Library.UnusedHolder.Instance,
                    Name = "\0",
                    Position = UDim2New(0, 11, 0, 359),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Size = UDim2New(0, 65, 0, 70),
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(0, 0, 0)
                })  Items["KeybindWindow"]:AddToTheme({BackgroundColor3 = "Inline"})

                Instances:Create("UICorner", {
                    Parent = Items["KeybindWindow"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(0, 5)
                })

                Items["Toggle"] = Instances:Create("TextButton", {
                    Parent = Items["KeybindWindow"].Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(0, 178, 255),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Text = "Toggle",
                    AutoButtonColor = false,
                    BackgroundTransparency = 1,
                    Position = UDim2New(0, 0, 0, 5),
                    Size = UDim2New(1, 0, 0, 20),
                    BorderSizePixel = 0,
                    TextSize = 16,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  Items["Toggle"]:AddToTheme({TextColor3 = "Text"})

                Items["Hold"] = Instances:Create("TextButton", {
                    Parent = Items["KeybindWindow"].Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(255, 255, 255),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Text = "Hold",
                    AutoButtonColor = false,
                    BackgroundTransparency = 1,
                    Position = UDim2New(0, 0, 0, 25),
                    Size = UDim2New(1, 0, 0, 20),
                    BorderSizePixel = 0,
                    TextSize = 16,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  Items["Hold"]:AddToTheme({TextColor3 = "Text"})

                Items["Always"] = Instances:Create("TextButton", {
                    Parent = Items["KeybindWindow"].Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(255, 255, 255),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Text = "Always",
                    AutoButtonColor = false,
                    BackgroundTransparency = 1,
                    Position = UDim2New(0, 0, 0, 45),
                    Size = UDim2New(1, 0, 0, 20),
                    BorderSizePixel = 0,
                    TextSize = 16,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  Items["Always"]:AddToTheme({TextColor3 = "Text"})
            end

            local Modes = {
                ["Toggle"] = Items["Toggle"],
                ["Hold"] = Items["Hold"],
                ["Always"] = Items["Always"]
            }

            local Update = function()
                if not KeyListItem then
                    return
                end

                KeyListItem:SetText(Keybind.Value, Data.Name, Keybind.Mode)
                KeyListItem:SetStatus(Keybind.Toggled)
            end

            function Keybind:Get()
                return self.Toggled, self.Key, self.Mode
            end

            function Keybind:SetMode(Mode)
                for Index, Value in Modes do 
                    if Index == Mode then
                        Value:ChangeItemTheme({TextColor3 = "Accent"})
                        Value:Tween(nil, {TextColor3 = Library.Theme.Accent})
                    else
                        Value:ChangeItemTheme({TextColor3 = "Text"})
                        Value:Tween(nil, {TextColor3 = Library.Theme.Text})
                    end
                end

                Library.Flags[Keybind.Flag] = {
                    Mode = Keybind.Mode,
                    Key = Keybind.Key,
                    Toggled = Keybind.Toggled
                }

                if Data.Callback then
                    Library:SafeCall(Data.Callback, Keybind.Toggled)
                end

                Update()
            end

            function Keybind:Set(Key)
                if StringFind(tostring(Key), "Enum") then 
                    Keybind.Key = tostring(Key)

                    Key = Key.Name == "Backspace" and "None" or Key.Name

                    local KeyString = Keys[Keybind.Key] or StringGSub(Key, "Enum.", "") or "None"
                    local TextToDisplay = StringGSub(StringGSub(KeyString, "KeyCode.", ""), "UserInputType.", "") or "None"

                    Keybind.Value = TextToDisplay
                    Items["KeyButton"].Instance.Text = TextToDisplay

                    Library.Flags[Keybind.Flag] = {
                        Mode = Keybind.Mode,
                        Key = Keybind.Key,
                        Toggled = Keybind.Toggled
                    }

                    if Data.Callback then 
                        Library:SafeCall(Data.Callback, Keybind.Toggled)
                    end

                    Update()
                elseif type(Key) == "table" then
                    local RealKey = Key.Key == "Backspace" and "None" or Key.Key
                    Keybind.Key = tostring(Key.Key)

                    if Key.Mode then
                        Keybind.Mode = Key.Mode
                        Keybind:SetMode(Key.Mode)
                    else
                        Keybind.Mode = "Toggle"
                        Keybind:SetMode("Toggle")
                    end

                    local KeyString = Keys[Keybind.Key] or StringGSub(tostring(RealKey), "Enum.", "") or RealKey
                    local TextToDisplay = KeyString and StringGSub(StringGSub(KeyString, "KeyCode.", ""), "UserInputType.", "") or "None"

                    TextToDisplay = StringGSub(StringGSub(KeyString, "KeyCode.", ""), "UserInputType.", "")

                    Keybind.Value = TextToDisplay
                    Items["KeyButton"].Instance.Text = TextToDisplay

                    if Data.Callback then 
                        Library:SafeCall(Data.Callback, Keybind.Toggled)
                    end

                    Update()
                elseif TableFind({"Toggle", "Hold", "Always"}, Key) then
                    Keybind.Mode = Key
                    Keybind:SetMode(Keybind.Mode)

                    if Data.Callback then 
                        Library:SafeCall(Data.Callback, Keybind.Toggled)
                    end

                    Update()
                end

                Keybind.Picking = false
            end

            function Keybind:SetOpen(Bool)
                self.IsOpen = Bool
                
                if self.IsOpen then
                    Items["KeybindWindow"].Instance.Visible = true
                    Items["KeybindWindow"].Instance.Parent = Library.Holder.Instance
                    Items["KeybindWindow"].Instance.Position = UDim2New(0, Items["KeyButton"].Instance.AbsolutePosition.X, 0, Items["KeyButton"].Instance.AbsolutePosition.Y + Items["KeyButton"].Instance.AbsoluteSize.Y + 5)
                else
                    Items["KeybindWindow"].Instance.Visible = false
                    Items["KeybindWindow"].Instance.Parent = Library.UnusedHolder.Instance
                end
            end

            function Keybind:Press(Bool)
                if Keybind.Mode == "Toggle" then 
                    Keybind.Toggled = not Keybind.Toggled
                elseif Keybind.Mode == "Hold" then 
                    Keybind.Toggled = Bool
                elseif Keybind.Mode == "Always" then 
                    Keybind.Toggled = true
                end

                Library.Flags[Keybind.Flag] = {
                    Mode = Keybind.Mode,
                    Key = Keybind.Key,
                    Toggled = Keybind.Toggled
                }

                if Data.Callback then 
                    Library:SafeCall(Data.Callback, Keybind.Toggled)
                end

                Update()
            end

            Items["KeyButton"]:Connect("MouseButton1Click", function()
                Keybind.Picking = true 

                Items["KeyButton"].Instance.Text = "."
                Library:Thread(function()
                    local Count = 1

                    while true do 
                        if not Keybind.Picking then 
                            break
                        end

                        if Count == 4 then
                            Count = 1
                        end

                        Items["KeyButton"].Instance.Text = Count == 1 and "." or Count == 2 and ".." or Count == 3 and "..."
                        Count += 1
                        task.wait(0.5)
                    end
                end)

                local InputBegan
                InputBegan = UserInputService.InputBegan:Connect(function(Input)
                    if Input.UserInputType == Enum.UserInputType.Keyboard then 
                        Keybind:Set(Input.KeyCode)
                    else
                        Keybind:Set(Input.UserInputType)
                    end

                    InputBegan:Disconnect()
                    InputBegan = nil
                end)
            end)

            Items["KeyButton"]:Connect("MouseButton2Down", function()
                Keybind:SetOpen(not Keybind.IsOpen)
            end)

            Library:Connect(UserInputService.InputBegan, function(Input)
                if Keybind.Value == "None" then
                    return
                end

                if tostring(Input.KeyCode) == Keybind.Key then
                    if Keybind.Mode == "Toggle" then 
                        Keybind:Press()
                    elseif Keybind.Mode == "Hold" then 
                        Keybind:Press(true)
                    elseif Keybind.Mode == "Always" then 
                        Keybind:Press(true)
                    end
                elseif tostring(Input.UserInputType) == Keybind.Key then
                    if Keybind.Mode == "Toggle" then 
                        Keybind:Press()
                    elseif Keybind.Mode == "Hold" then 
                        Keybind:Press(true)
                    elseif Keybind.Mode == "Always" then 
                        Keybind:Press(true)
                    end
                end

                if Input.UserInputType == Enum.UserInputType.MouseButton1 then
                    if not Keybind.IsOpen then
                        return
                    end

                    if Library:IsMouseOverFrame(Items["KeybindWindow"]) then
                        return
                    end

                    Keybind:SetOpen(false)
                end
            end)

            Library:Connect(UserInputService.InputEnded, function(Input)
                if Keybind.Value == "None" then
                    return
                end

                if tostring(Input.KeyCode) == Keybind.Key then
                    if Keybind.Mode == "Hold" then 
                        Keybind:Press(false)
                    elseif Keybind.Mode == "Always" then 
                        Keybind:Press(true)
                    end
                elseif tostring(Input.UserInputType) == Keybind.Key then
                    if Keybind.Mode == "Hold" then 
                        Keybind:Press(false)
                    elseif Keybind.Mode == "Always" then 
                        Keybind:Press(true)
                    end
                end
            end)

            Items["Toggle"]:Connect("MouseButton1Down", function()
                Keybind.Mode = "Toggle"
                Keybind:SetMode("Toggle")
            end)

            Items["Hold"]:Connect("MouseButton1Down", function()
                Keybind.Mode = "Hold"
                Keybind:SetMode("Hold")
            end)

            Items["Always"]:Connect("MouseButton1Down", function()
                Keybind.Mode = "Always"
                Keybind:SetMode("Always")
            end)

            if Data.Default then
                Keybind:Set({Key = Data.Default, Mode = Data.Mode or "Toggle"})
            end

            Library.SetFlags[Keybind.Flag] = function(Value)
                Keybind:Set(Value)
            end

            return Keybind, Items
        end

        Components.Textbox = function(self, Data)
            local Textbox = {
                Value = "",
                Flag = Data.Flag
            }

            local Items = { } do
                Items["Textbox"] = Instances:Create("Frame", {
                    Parent = Data.Parent.Instance,
                    Name = "\0",
                    BackgroundTransparency = 1,
                    BorderColor3 = FromRGB(0, 0, 0),
                                        ZIndex = 2,
                    Size = UDim2New(1, 0, 0, 47),
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })

                Items["Text"] = Instances:Create("TextLabel", {
                    Parent = Items["Textbox"].Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(255, 255, 255),
                    BorderColor3 = FromRGB(0, 0, 0),
                                        ZIndex = 2,
                    Text = Data.Name,
                    BackgroundTransparency = 1,
                    Size = UDim2New(0, 0, 0, 15),
                    BorderSizePixel = 0,
                    AutomaticSize = Enum.AutomaticSize.X,
                    TextSize = 16,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  Items["Text"]:AddToTheme({TextColor3 = "Text"})

                Items["Background"] = Instances:Create("Frame", {
                    Parent = Items["Textbox"].Instance,
                    Name = "\0",
                    AnchorPoint = Vector2New(0, 1),
                    Position = UDim2New(0, 0, 1, 0),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Size = UDim2New(1, 0, 0, 25),
                                        ZIndex = 2,
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(28, 28, 28)
                })  Items["Background"]:AddToTheme({BackgroundColor3 = "Element"})

                Instances:Create("UICorner", {
                    Parent = Items["Background"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(0, 5)
                })

                Instances:Create("UIGradient", {
                    Parent = Items["Background"].Instance,
                    Name = "\0",
                    Rotation = 90,
                    Color = RGBSequence{RGBSequenceKeypoint(0, FromRGB(255, 255, 255)), RGBSequenceKeypoint(1, FromRGB(211, 211, 211))}
                }):AddToTheme({Color = function()
                    return RGBSequence{RGBSequenceKeypoint(0, FromRGB(255, 255, 255)), RGBSequenceKeypoint(1, Library.Theme["Gradient"])}
                end})

                Items["Input"] = Instances:Create("TextBox", {
                    Parent = Items["Background"].Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    AnchorPoint = Vector2New(0, 0.5),
                    PlaceholderColor3 = FromRGB(185, 185, 185),
                    PlaceholderText = Data.Placeholder,
                    TextSize = 16,
                    Size = UDim2New(1, -16, 0, 15),
                    TextColor3 = FromRGB(255, 255, 255),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Text = "",
                    BackgroundTransparency = 1,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    ZIndex = 2,
                    Position = UDim2New(0, 8, 0.5, 0),
                    ClearTextOnFocus = false,
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  Items["Input"]:AddToTheme({TextColor3 = "Text"})
            end

            function Textbox:Get()
                return self.Value
            end

            function Textbox:SetVisibility(Bool)
                Items["Textbox"].Instance.Visible = Bool
            end

            function Textbox:Set(Value)
                if Data.Numeric then
                    if (not tonumber(Value)) and StringLen(tostring(Value)) > 0 then
                        Value = self.Value
                    end
                end

                self.Value = Value
                Items["Input"].Instance.Text = Value
                Library.Flags[self.Flag] = Value

                if Data.Callback then
                    Library:SafeCall(Data.Callback, Value)
                end
            end
            
            if Data.Finished then 
                Items["Input"]:Connect("FocusLost", function(PressedEnterQuestionMark)
                    if PressedEnterQuestionMark then
                        Textbox:Set(Items["Input"].Instance.Text)
                    end
                end)
            else
                Items["Input"].Instance:GetPropertyChangedSignal("Text"):Connect(function()
                    Textbox:Set(Items["Input"].Instance.Text)
                end)
            end

            if Data.Default then
                Textbox:Set(Data.Default)
            end

            Library.SetFlags[Textbox.Flag] = function(Value)
                Textbox:Set(Value)
            end

            return Textbox, Items
        end

        Components.Searchbox = function(self, Data) -- just pasted the dropdowns, cant be asked to write all of it again
            local Dropdown = { 
                Flag = Data.Flag,
                Value = { },
                Options = { },
            }

            local Items = { } do 
                Items["Searchbox"] = Instances:Create("Frame", {
                    Parent = Data.Parent.Instance,
                    Name = "\0",
                    BackgroundTransparency = 1,
                    Size = UDim2New(1, 0, 0, 15),
                    BorderColor3 = FromRGB(0, 0, 0),
                    BorderSizePixel = 0,
                                        ZIndex = 2,
                    AutomaticSize = Enum.AutomaticSize.Y,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })

                Items["Searchbar"] = Instances:Create("Frame", {
                    Parent = Items["Searchbox"].Instance,
                    Name = "\0",
                    BorderColor3 = FromRGB(0, 0, 0),
                    Size = UDim2New(1, 0, 0, 30),
                    BorderSizePixel = 0,
                                        ZIndex = 2,
                    BackgroundColor3 = FromRGB(0, 0, 0)
                })  Items["Searchbar"]:AddToTheme({BackgroundColor3 = "Background"})

                Items["SearchIcon"] = Instances:Create("ImageLabel", {
                    Parent = Items["Searchbar"].Instance,
                    Name = "\0",
                    ImageTransparency = 0.5,
                    BorderColor3 = FromRGB(0, 0, 0),
                                        ZIndex = 2,
                    AnchorPoint = Vector2New(0, 0.5),
                    Image = "rbxassetid://114830812626361",
                    BackgroundTransparency = 1,
                    Position = UDim2New(0, 6, 0.5, 0),
                    Size = UDim2New(0, 16, 0, 16),
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  Items["SearchIcon"]:AddToTheme({ImageColor3 = "Image"})

                Items["Input"] = Instances:Create("TextBox", {
                    Parent = Items["Searchbar"].Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    AnchorPoint = Vector2New(0, 0.5),
                    PlaceholderColor3 = FromRGB(185, 185, 185),
                    PlaceholderText = "Search",
                    TextSize = 16,
                    Size = UDim2New(1, -40, 0, 15),
                    TextColor3 = FromRGB(255, 255, 255),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Text = "",
                    BackgroundTransparency = 1,
                    TextXAlignment = Enum.TextXAlignment.Left,
                                        ZIndex = 2,
                    Position = UDim2New(0, 32, 0.5, 1),
                    ClearTextOnFocus = false,
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  Items["Input"]:AddToTheme({TextColor3 = "Text"})

                Instances:Create("UIGradient", {
                    Parent = Items["Searchbar"].Instance,
                    Name = "\0",
                    Rotation = 90,
                    Color = RGBSequence{RGBSequenceKeypoint(0, FromRGB(255, 255, 255)), RGBSequenceKeypoint(1, FromRGB(211, 211, 211))}
                }):AddToTheme({Color = function()
                    return RGBSequence{RGBSequenceKeypoint(0, FromRGB(255, 255, 255)), RGBSequenceKeypoint(1, Library.Theme["Gradient"])}
                end})

                Instances:Create("UICorner", {
                    Parent = Items["Searchbar"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(0, 5)
                })

                Items["RealSearchbox"] = Instances:Create("Frame", {
                    Parent = Items["Searchbox"].Instance,
                    Name = "\0",
                    Position = UDim2New(0, 0, 0, 40),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Size = UDim2New(1, 0, 0, 185),
                    BorderSizePixel = 0,
                                        ZIndex = 2,
                    BackgroundColor3 = FromRGB(0, 0, 0)
                })  Items["RealSearchbox"]:AddToTheme({BackgroundColor3 = "Background"})

                Instances:Create("UICorner", {
                    Parent = Items["RealSearchbox"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(0, 5)
                })

                Instances:Create("UIGradient", {
                    Parent = Items["RealSearchbox"].Instance,
                    Name = "\0",
                    Rotation = 90,
                    Color = RGBSequence{RGBSequenceKeypoint(0, FromRGB(255, 255, 255)), RGBSequenceKeypoint(1, FromRGB(211, 211, 211))}
                }):AddToTheme({Color = function()
                    return RGBSequence{RGBSequenceKeypoint(0, FromRGB(255, 255, 255)), RGBSequenceKeypoint(1, Library.Theme["Gradient"])}
                end})

                Items["Holder"] = Instances:Create("ScrollingFrame", {
                    Parent = Items["RealSearchbox"].Instance,
                    Name = "\0",
                    Active = true,
                    AutomaticCanvasSize = Enum.AutomaticSize.Y,
                    BorderSizePixel = 0,
                    CanvasSize = UDim2New(0, 0, 0, 0),
                    ScrollBarImageColor3 = FromRGB(0, 178, 255),
                                        ZIndex = 2,
                    MidImage = "rbxassetid://123813291349824",
                    BorderColor3 = FromRGB(0, 0, 0),
                    ScrollBarThickness = 2,
                    Size = UDim2New(1, -10, 1, -10),
                    BackgroundTransparency = 1,
                    Position = UDim2New(0, 5, 0, 5),
                    BottomImage = "rbxassetid://123813291349824",
                    TopImage = "rbxassetid://123813291349824",
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  Items["Holder"]:AddToTheme({ScrollBarImageColor3 = "Accent"})

                Instances:Create("UIListLayout", {
                    Parent = Items["Holder"].Instance,
                    Name = "\0",
                    Padding = UDimNew(0, 3),
                    SortOrder = Enum.SortOrder.LayoutOrder
                })
            end

            function Dropdown:Get()
                return self.Value
            end

            function Dropdown:Set(Option)
                if Data.Multi then
                    if type(Option) ~= "table" then
                        return
                    end

                    self.Value = Option
                    Library.Flags[self.Flag] = Option

                    for Index, Value in Option do 
                        local OptionData = self.Options[Value]

                        if not OptionData then
                            continue
                        end

                        OptionData.Selected = true
                        OptionData:Toggle("Active")
                    end
                    
                    local TextFormat = #self.Value == 0 and "--" or TableConcat(self.Value, ", ")
                else
                    if not self.Options[Option] then
                        return
                    end

                    local OptionData = self.Options[Option]

                    self.Value = OptionData.Name
                    Library.Flags[self.Flag] = OptionData.Name

                    for Index, Value in self.Options do 
                        if Value ~= OptionData then
                            Value.Selected = false
                            Value:Toggle("Inactive")
                        else
                            Value.Selected = true
                            Value:Toggle("Active")
                        end
                    end
                end

                if Data.Callback then
                    Library:SafeCall(Data.Callback, self.Value)
                end
            end

            function Dropdown:Add(Option)
                local OptionButton = Instances:Create("TextButton", {
                    Parent = Items["Holder"].Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(255, 255, 255),
                    BorderColor3 = FromRGB(0, 0, 0),
                    ZIndex = 2,
                    Text = Option,
                    AutoButtonColor = false,
                    BackgroundTransparency = 1,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    Size = UDim2New(1, 0, 0, 20),
                    BorderSizePixel = 0,
                    TextSize = 16,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  OptionButton:AddToTheme({TextColor3 = "Text"})

                local OptionData = {
                    Name = Option,
                    Selected = false,
                    Button = OptionButton
                }

                function OptionData:Toggle(Status)
                    if Status == "Active" then
                        self.Button:ChangeItemTheme({TextColor3 = "Accent"})
                        self.Button:Tween(nil, {TextColor3 = Library.Theme.Accent})
                    else
                        self.Button:ChangeItemTheme({TextColor3 = "Text"})
                        self.Button:Tween(nil, {TextColor3 = Library.Theme.Text})
                    end
                end

                function OptionData:Set()
                    self.Selected = not self.Selected

                    if Data.Multi then
                        local Index = TableFind(Dropdown.Value, self.Name)

                        if Index then
                            TableRemove(Dropdown.Value, Index)
                        else
                            TableInsert(Dropdown.Value, self.Name)
                        end

                        OptionData:Toggle(self.Selected and "Active" or "Inactive")

                        Library.Flags[Dropdown.Flag] = Dropdown.Value
                    else
                        if self.Selected then
                            Dropdown.Value = self.Name
                            Library.Flags[Dropdown.Flag] = self.Name

                            for Index, Value in Dropdown.Options do 
                                if Value ~= OptionData then
                                    Value.Selected = false
                                    Value:Toggle("Inactive")
                                else
                                    Value.Selected = true
                                    Value:Toggle("Active")
                                end
                            end
                        else
                            Dropdown.Value = nil
                            Library.Flags[Dropdown.Flag] = nil

                            self.Selected = false
                            self:Toggle("Inactive")
                        end
                    end

                    if Data.Callback then
                        Library:SafeCall(Data.Callback, Dropdown.Value)
                    end
                end

                OptionData.Button:Connect("MouseButton1Down", function()
                    OptionData:Set()
                end)

                Dropdown.Options[OptionData.Name] = OptionData 
                return OptionData
            end

            function Dropdown:Remove(Option)
                if self.Options[Option] then 
                    self.Options[Option].Button:Clean()
                    self.Options[Option] = nil
                end
            end

            function Dropdown:SetVisibility(Bool)
                Items["Searchbox"].Instance.Visible = Bool
            end

            function Dropdown:Refresh(List)
                for Index, Value in self.Options do 
                    self:Remove(Value.Name)
                end

                for Index, Value in List do 
                    self:Add(Value)
                end
            end

            local SearchStepped

            Items["Input"]:Connect("Focused", function()
                Items["SearchIcon"]:ChangeItemTheme({ImageColor3 = "Accent"})
                Items["SearchIcon"]:Tween(nil, {ImageColor3 = Library.Theme.Accent, ImageTransparency = 0})

                SearchStepped = RunService.RenderStepped:Connect(function()
                    for Index, Value in Dropdown.Options do 
                        if Items["Input"].Instance.Text ~= "" then
                            if StringFind(StringLower(Value.Name), StringLower(Items["Input"].Instance.Text)) then
                                Value.Button.Instance.Visible = true
                            else
                                Value.Button.Instance.Visible = false
                            end
                        else
                            Value.Button.Instance.Visible = true
                        end
                    end
                end)
            end)

            Items["Input"]:Connect("FocusLost", function()
                Items["SearchIcon"]:ChangeItemTheme({ImageColor3 = "Image"})
                Items["SearchIcon"]:Tween(nil, {ImageColor3 = Library.Theme.Text, ImageTransparency = 0.5})

                if SearchStepped then
                    SearchStepped:Disconnect()
                    SearchStepped = nil
                end
            end)

            for Index, Value in Data.Items do 
                Dropdown:Add(Value)
            end

            if Data.Default then
                Dropdown:Set(Data.Default)
            end

            Library.SetFlags[Dropdown.Flag] = function(Value)
                Dropdown:Set(Value)
            end

            return Dropdown, Items
        end
    end

    do -- Elements
        Library.Watermark = function(self, Name)
            local Watermark = { }

            local Items = { } do 
                Items["Watermark"] = Instances:Create("Frame", {
                    Parent = Library.Holder.Instance,
                    Name = "\0",
                    AnchorPoint = Vector2New(0.5, 0),
                    Position = UDim2New(0.5, 0, 0, 20),
                    BorderColor3 = FromRGB(0, 0, 0),
                    BorderSizePixel = 0,
                    AutomaticSize = Enum.AutomaticSize.XY,
                    BackgroundColor3 = FromRGB(0, 0, 0)
                })  Items["Watermark"]:AddToTheme({BackgroundColor3 = "Background"})
                
                Items["Watermark"]:MakeDraggable()

                Instances:Create("UICorner", {
                    Parent = Items["Watermark"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(0, 5)
                })

                Items["Text"] = Instances:Create("TextLabel", {
                    Parent = Items["Watermark"].Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(255, 255, 255),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Text = Name,
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    AutomaticSize = Enum.AutomaticSize.XY,
                    TextSize = 16,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  Items["Text"]:AddToTheme({TextColor3 = "Text"})

                Instances:Create("UIPadding", {
                    Parent = Items["Watermark"].Instance,
                    Name = "\0",
                    PaddingTop = UDimNew(0, 8),
                    PaddingBottom = UDimNew(0, 8),
                    PaddingRight = UDimNew(0, 8),
                    PaddingLeft = UDimNew(0, 8)
                })
            end

            function Watermark:SetVisibility(Bool)
                Items["Watermark"].Instance.Visible = Bool
            end

            Library:Connect(RunService.RenderStepped, function()
                local FullTime = os.date("%I:%M %p")
                Items["Text"].Instance.Text = Name .. " - " ..getexecutorname().. " - " .. FullTime
            end)

            return Watermark
        end

        Library.KeybindList = function(self)
            local KeyList = { }
            self.KeyList = KeyList

            local Items = { } do 
                Items["KeybindList"] = Instances:Create("Frame", {
                    Parent = Library.Holder.Instance,
                    Name = "\0",
                    Position = UDim2New(0, 11, 0, 442),
                    BorderColor3 = FromRGB(0, 0, 0),
                    BorderSizePixel = 0,
                    AutomaticSize = Enum.AutomaticSize.XY,
                    BackgroundColor3 = FromRGB(0, 0, 0)
                })  Items["KeybindList"]:AddToTheme({BackgroundColor3 = "Background"})

                Items["KeybindList"]:MakeDraggable()

                Instances:Create("UICorner", {
                    Parent = Items["KeybindList"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(0, 5)
                })

                Items["Title"] = Instances:Create("TextLabel", {
                    Parent = Items["KeybindList"].Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(255, 255, 255),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Text = "Keybinds",
                    BackgroundTransparency = 1,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    Size = UDim2New(0, 125, 0, 15),
                    BorderSizePixel = 0,
                    TextSize = 16,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  Items["Title"]:AddToTheme({TextColor3 = "Text"})

                Instances:Create("UIPadding", {
                    Parent = Items["KeybindList"].Instance,
                    Name = "\0",
                    PaddingTop = UDimNew(0, 8),
                    PaddingBottom = UDimNew(0, 8),
                    PaddingRight = UDimNew(0, 8),
                    PaddingLeft = UDimNew(0, 8)
                })

                Items["Liner"] = Instances:Create("Frame", {
                    Parent = Items["KeybindList"].Instance,
                    Name = "\0",
                    Position = UDim2New(0, 0, 0, 21),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Size = UDim2New(0, 58, 0, 2),
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(0, 178, 255)
                })  Items["Liner"]:AddToTheme({BackgroundColor3 = "Accent"})

                Items["Content"] = Instances:Create("Frame", {
                    Parent = Items["KeybindList"].Instance,
                    Name = "\0",
                    BackgroundTransparency = 1,
                    Position = UDim2New(0, 0, 0, 32),
                    BorderColor3 = FromRGB(0, 0, 0),
                    BorderSizePixel = 0,
                    AutomaticSize = Enum.AutomaticSize.XY,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })

                Instances:Create("UIListLayout", {
                    Parent = Items["Content"].Instance,
                    Name = "\0",
                    Padding = UDimNew(0, 4),
                    SortOrder = Enum.SortOrder.LayoutOrder
                })
            end
            
            function KeyList:SetVisibility(Bool)
                Items["KeybindList"].Instance.Visible = Bool
            end

            function KeyList:Add(Key, Name, Mode)
                local NewKey = Instances:Create("TextLabel", {
                    Parent = Items["Content"].Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(255, 255, 255),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Text = Key.." - "..Name.." ("..Mode..")",
                    BackgroundTransparency = 1,
                    Size = UDim2New(0, 0, 0, 15),
                    TextTransparency = 1,
                    Visible = false,
                    BorderSizePixel = 0,
                    AutomaticSize = Enum.AutomaticSize.X,
                    TextSize = 16,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  NewKey:AddToTheme({TextColor3 = "Text"})
                
                function NewKey:SetText(Key, Name, Mode)
                    NewKey.Instance.Text = Key.." - "..Name.." ("..Mode..")"
                end

                function NewKey:SetStatus(Bool)
                    if Bool then
                        NewKey.Instance.Visible = true
                        NewKey:Tween(nil, {TextTransparency = 0})
                    else
                        NewKey:Tween(nil, {TextTransparency = 1})
                        task.wait(0.05)
                        NewKey.Instance.Visible = false
                    end
                end

                return NewKey
            end

            return KeyList
        end

        Library.Notification = function(self, Name, Description, Duration)
            local Items = { } do 
                Items["Notification"] = Instances:Create("Frame", {
                    Parent = Library.NotifHolder.Instance,
                    Name = "\0",
                    BorderColor3 = FromRGB(0, 0, 0),
                    BorderSizePixel = 0,
                    AutomaticSize = Enum.AutomaticSize.XY,
                    BackgroundColor3 = FromRGB(0, 0, 0)
                })  Items["Notification"]:AddToTheme({BackgroundColor3 = "Background"})

                Instances:Create("UICorner", {
                    Parent = Items["Notification"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(0, 6)
                })

                Items["Text"] = Instances:Create("TextLabel", {
                    Parent = Items["Notification"].Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(255, 255, 255),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Text = Name,
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    AutomaticSize = Enum.AutomaticSize.XY,
                    TextSize = 16,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  Items["Text"]:AddToTheme({TextColor3 = "Text"})

                Instances:Create("UIPadding", {
                    Parent = Items["Notification"].Instance,
                    Name = "\0",
                    PaddingTop = UDimNew(0, 8),
                    PaddingBottom = UDimNew(0, 8),
                    PaddingRight = UDimNew(0, 8),
                    PaddingLeft = UDimNew(0, 8)
                })

                Items["Description"] = Instances:Create("TextLabel", {
                    Parent = Items["Notification"].Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(255, 255, 255),
                    TextTransparency = 0.5,
                    Text = Description,
                    BorderSizePixel = 0,
                    BackgroundTransparency = 1,
                    Position = UDim2New(0, 0, 0, 18),
                    BorderColor3 = FromRGB(0, 0, 0),
                    AutomaticSize = Enum.AutomaticSize.XY,
                    TextSize = 16,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  Items["Description"]:AddToTheme({TextColor3 = "Text"})

                Items["Liner"] = Instances:Create("Frame", {
                    Parent = Items["Notification"].Instance,
                    Name = "\0",
                    Position = UDim2New(0, 0, 0, 42),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Size = UDim2New(1, 0, 0, 12),
                    ClipsDescendants = true,
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(28, 28, 28)
                })  Items["Liner"]:AddToTheme({BackgroundColor3 = "Element"})

                Instances:Create("UICorner", {
                    Parent = Items["Liner"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(0, 5)
                })

                Instances:Create("UIGradient", {
                    Parent = Items["Liner"].Instance,
                    Name = "\0",
                    Rotation = 90,
                    Color = RGBSequence{RGBSequenceKeypoint(0, FromRGB(255, 255, 255)), RGBSequenceKeypoint(1, FromRGB(211, 211, 211))}
                }):AddToTheme({Color = function()
                    return RGBSequence{RGBSequenceKeypoint(0, FromRGB(255, 255, 255)), RGBSequenceKeypoint(1, Library.Theme["Gradient"])}
                end})

                Items["Accent"] = Instances:Create("Frame", {
                    Parent = Items["Liner"].Instance,
                    Name = "\0",
                    BorderColor3 = FromRGB(0, 0, 0),
                    Size = UDim2New(1, 0, 1, 0),
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(0, 178, 255)
                })  Items["Accent"]:AddToTheme({BackgroundColor3 = "Accent"})

                Instances:Create("UICorner", {
                    Parent = Items["Accent"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(0, 5)
                })

                Items["Circle"] = Instances:Create("Frame", {
                    Parent = Items["Accent"].Instance,
                    Name = "\0",
                    AnchorPoint = Vector2New(1, 0.5),
                    Position = UDim2New(1, -3, 0.5, 0),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Size = UDim2New(0, 8, 0, 8),
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(28, 28, 28)
                })  Items["Circle"]:AddToTheme({BackgroundColor3 = "Element"})

                Instances:Create("UICorner", {
                    Parent = Items["Circle"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(1, 0)
                })

                Instances:Create("UIGradient", {
                    Parent = Items["Accent"].Instance,
                    Name = "\0",
                    Rotation = 90,
                    Color = RGBSequence{RGBSequenceKeypoint(0, FromRGB(255, 255, 255)), RGBSequenceKeypoint(1, FromRGB(211, 211, 211))}
                }):AddToTheme({Color = function()
                    return RGBSequence{RGBSequenceKeypoint(0, FromRGB(255, 255, 255)), RGBSequenceKeypoint(1, Library.Theme["Gradient"])}
                end})
            end

            local Size = Items["Notification"].Instance.AbsoluteSize

            for Index, Value in Items do 
                if Value.Instance:IsA("Frame") then
                    Value.Instance.BackgroundTransparency = 1
                elseif Value.Instance:IsA("TextLabel") then 
                    Value.Instance.TextTransparency = 1
                end
            end 

            Items["Notification"].Instance.AutomaticSize = Enum.AutomaticSize.Y

            Library:Thread(function()
                for Index, Value in Items do 
                    if Value.Instance:IsA("Frame") then
                        Value:Tween(nil, {BackgroundTransparency = 0})
                    elseif Value.Instance:IsA("TextLabel") and Index ~= "Description" then 
                        Value:Tween(nil, {TextTransparency = 0})
                    elseif Value.Instance:IsA("TextLabel") and Index == "Description" then 
                        Value:Tween(nil, {TextTransparency = 0.5})
                    end
                end

                Items["Notification"]:Tween(nil, {Size = UDim2New(0, Size.X, 0, 0)})
                Items["Accent"]:Tween(TweenInfo.new(Duration, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {Size = UDim2New(0, 0, 1, 0)})
                
                task.delay(Duration + 0.1, function()
                    for Index, Value in Items do 
                        if Value.Instance:IsA("Frame") then
                            Value:Tween(nil, {BackgroundTransparency = 1})
                        elseif Value.Instance:IsA("TextLabel") then 
                            Value:Tween(nil, {TextTransparency = 1})
                        end
                    end

                    Items["Notification"]:Tween(nil, {Size = UDim2New(0, 0, 0, 0)})
                    task.wait(0.5)
                    Items["Notification"]:Clean()
                end)
            end)
        end

        Library.Window = function(self, Data)
            Data = Data or { }

            local Window = {
                Name = Data.Name or Data.name or "Window",

                Pages = { },
                Items = { }
            }

            local ResizeButton

            local Items = { } do
                Items["MainFrame"] = Instances:Create("Frame", {
                    Parent = Library.Holder.Instance,
                    Name = "\0",
                    AnchorPoint = Vector2New(0, 0),
                    Position = UDim2New(0, Camera.ViewportSize.X / 3 - 100, 0, Camera.ViewportSize.Y / 3 - 100),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Visible = false,
                    ClipsDescendants = true,
                                        ZIndex = 1,
                    Size = UDim2New(0, 833, 0, 562),
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(0, 0, 0)
                })  Items["MainFrame"]:AddToTheme({BackgroundColor3 = "Background"})

                Items["MainFrame"]:MakeDraggable()
                ResizeButton = Items["MainFrame"]:MakeResizeable(
                    Vector2New(Items["MainFrame"].Instance.Size.X.Offset, Items["MainFrame"].Instance.Size.Y.Offset), 
                    Vector2New(9999, 9999)
                )

                Instances:Create("UICorner", {
                    Parent = Items["MainFrame"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(0, 5)
                })

                Items["Topbar"] = Instances:Create("Frame", {
                    Parent = Items["MainFrame"].Instance,
                    Name = "\0",
                    BorderColor3 = FromRGB(0, 0, 0),
                                        ZIndex = 2,
                    Size = UDim2New(1, 0, 0, 40),
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(18, 18, 18)
                })  Items["Topbar"]:AddToTheme({BackgroundColor3 = "Inline"})

                Instances:Create("UICorner", {
                    Parent = Items["Topbar"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(0, 5)
                })

                Instances:Create("Frame", {
                    Parent = Items["Topbar"].Instance,
                    Name = "\0",
                    AnchorPoint = Vector2New(0, 1),
                    Position = UDim2New(0, 0, 1, 0),
                                        ZIndex = 2,
                    BorderColor3 = FromRGB(0, 0, 0),
                    Size = UDim2New(1, 0, 0, 4),
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(18, 18, 18)
                }):AddToTheme({BackgroundColor3 = "Inline"})

                Items["Title"] = Instances:Create("TextLabel", {
                    Parent = Items["Topbar"].Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                                        ZIndex = 2,
                    TextColor3 = FromRGB(255, 255, 255),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Text = Window.Name .. " - "..getexecutorname(),
                    AnchorPoint = Vector2New(0, 0.5),
                    Size = UDim2New(0, 0, 0, 15),
                    BackgroundTransparency = 1,
                    Position = UDim2New(0, 12, 0.5, 1),
                    BorderSizePixel = 0,
                    AutomaticSize = Enum.AutomaticSize.X,
                    TextSize = 20,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  Items["Title"]:AddToTheme({TextColor3 = "Text"})

                Items["CloseButton"] = Instances:Create("ImageButton", {
                    Parent = Items["Topbar"].Instance,
                    Name = "\0",
                    BorderColor3 = FromRGB(0, 0, 0),
                    AutoButtonColor = false,
                                        ZIndex = 2,
                    AnchorPoint = Vector2New(1, 0.5),
                    Image = "rbxassetid://135157838478598",
                    BackgroundTransparency = 1,
                    Position = UDim2New(1, -2, 0.5, 0),
                    Size = UDim2New(0, 32, 0, 32),
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  Items["CloseButton"]:AddToTheme({ImageColor3 = "Image"})

                Items["MinimizeButton"] = Instances:Create("ImageButton", {
                    Parent = Items["Topbar"].Instance,
                    Name = "\0",
                    BorderColor3 = FromRGB(0, 0, 0),
                    AutoButtonColor = false,
                    AnchorPoint = Vector2New(1, 0.5),
                    Image = "rbxassetid://84783450258554",
                    BackgroundTransparency = 1,
                    Position = UDim2New(1, -70, 0.5, 0),
                                        ZIndex = 2,
                    Size = UDim2New(0, 24, 0, 24),
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  Items["MinimizeButton"]:AddToTheme({ImageColor3 = "Image"})

                Items["FullscreenButton"] = Instances:Create("ImageButton", {
                    Parent = Items["Topbar"].Instance,
                    Name = "\0",
                    BorderColor3 = FromRGB(0, 0, 0),
                    AutoButtonColor = false,
                    AnchorPoint = Vector2New(1, 0.5),
                    Image = "rbxassetid://115786324989889",
                    BackgroundTransparency = 1,
                    Position = UDim2New(1, -40, 0.5, 0),
                                        ZIndex = 2,
                    Size = UDim2New(0, 18, 0, 18),
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  Items["FullscreenButton"]:AddToTheme({ImageColor3 = "Image"})

                Items["Pages"] = Instances:Create("Frame", {
                    Parent = Items["MainFrame"].Instance,
                    Name = "\0",
                    BackgroundTransparency = 1,
                    Position = UDim2New(0, 8, 0, 48),
                                        ZIndex = 2,
                    BorderColor3 = FromRGB(0, 0, 0),
                    Size = UDim2New(0, 185, 1, -56),
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })

                Instances:Create("UIListLayout", {
                    Parent = Items["Pages"].Instance,
                    Name = "\0",
                    Padding = UDimNew(0, 8),
                    SortOrder = Enum.SortOrder.LayoutOrder
                })

                Items["UserInfo"] = Instances:Create("Frame", {
                    Parent = Items["MainFrame"].Instance,
                    Name = "\0",
                    AnchorPoint = Vector2New(0, 1),
                    Position = UDim2New(0, 8, 1, -8),
                    BorderColor3 = FromRGB(0, 0, 0),
                                        ZIndex = 2,
                    Size = UDim2New(0, 185, 0, 40),
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(18, 18, 18)
                })  Items["UserInfo"]:AddToTheme({BackgroundColor3 = "Inline"})

                Instances:Create("UICorner", {
                    Parent = Items["UserInfo"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(0, 5)
                })

                Items["Avatar"] = Instances:Create("ImageLabel", {
                    Parent = Items["UserInfo"].Instance,
                    Name = "\0",
                    BorderColor3 = FromRGB(0, 0, 0),
                    AnchorPoint = Vector2New(0, 0.5),
                    Image = Players:GetUserThumbnailAsync(LocalPlayer.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size420x420),
                    Position = UDim2New(0, 8, 0.5, 0),
                    Size = UDim2New(0, 28, 0, 28),
                                        ZIndex = 2,
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(0, 0, 0)
                })  Items["Avatar"]:AddToTheme({BackgroundColor3 = "Background"})

                Instances:Create("UICorner", {
                    Parent = Items["Avatar"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(0, 5)
                })

                Items["Username"] = Instances:Create("TextLabel", {
                    Parent = Items["UserInfo"].Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(255, 255, 255),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Text = LocalPlayer.Name,
                    AnchorPoint = Vector2New(0, 0.5),
                    Size = UDim2New(0, 0, 0, 15),
                    BackgroundTransparency = 1,
                    Position = UDim2New(0, 48, 0.5, 0),
                    BorderSizePixel = 0,
                    AutomaticSize = Enum.AutomaticSize.X,
                    TextSize = 16,
                                        ZIndex = 2,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  Items["Username"]:AddToTheme({TextColor3 = "Text"})

                Items["Content"] = Instances:Create("Frame", {
                    Parent = Items["MainFrame"].Instance,
                    Name = "\0",
                    BackgroundTransparency = 1,
                    Position = UDim2New(0, 201, 0, 48),
                                        ZIndex = 2,
                    BorderColor3 = FromRGB(0, 0, 0),
                    Size = UDim2New(1, -209, 1, -56),
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })

                Instances:Create("Frame", {
                    Parent = Items["MainFrame"].Instance,
                    Name = "\0",
                    Position = UDim2New(0, Items["Pages"].Instance.AbsoluteSize.X + 16, 0, 40),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Size = UDim2New(0, 1, 1, -40),
                    BorderSizePixel = 0,
                    ZIndex = 2,
                    BackgroundColor3 = FromRGB(18, 18, 18)
                }):AddToTheme({BackgroundColor3 = "Inline"})

                Items["BackgroundImage"] = Instances:Create("ImageLabel", {
                    Parent = Items["MainFrame"].Instance,
                    Name = "\0",
                    BackgroundTransparency = 1,
                    Size = UDim2New(1, 0, 1, 0),
                    BorderColor3 = FromRGB(0, 0, 0),
                    ZIndex = 1,
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })

                Instances:Create("UICorner", {
                    Parent = Items["BackgroundImage"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(0, 5)
                })

                if IsMobile then
                    Items["FloatingButton"] = Instances:Create("TextButton", {
                        Parent = Library.Holder.Instance,
                        Name = "\0",
                        Active = false,
                        BorderColor3 = FromRGB(0, 0, 0),
                        Text = "",
                        AutoButtonColor = false,
                        Position = UDim2New(0, 1213, 0, 121),
                        Size = UDim2New(0, 65, 0, 65),
                        Selectable = false,
                        BorderSizePixel = 0,
                        BackgroundColor3 = FromRGB(0, 0, 0)
                    })  Items["FloatingButton"]:AddToTheme({BackgroundColor3 = "Background"})

                    Items["FloatingButton"]:MakeDraggable()

                    Instances:Create("UICorner", {
                        Parent = Items["FloatingButton"].Instance,
                        Name = "\0",
                        CornerRadius = UDimNew(0, 5)
                    })

                    Items["Logo"] = Instances:Create("ImageLabel", {
                        Parent = Items["FloatingButton"].Instance,
                        Name = "\0",
                        BorderColor3 = FromRGB(0, 0, 0),
                        AnchorPoint = Vector2New(0.5, 0.5),
                        Image = "rbxassetid://127120679730794",
                        BackgroundTransparency = 1,
                        Position = UDim2New(0.5, 0, 0.5, 0),
                        Size = UDim2New(1, -10, 1, -10),
                        BorderSizePixel = 0,
                        BackgroundColor3 = FromRGB(255, 255, 255)
                    })

                    Items["FloatingButton"]:Connect("MouseButton1Down", function()
                        Window:SetOpen(not Window.IsOpen)
                    end)
                end

                Window.Items = Items
            end

            local Debounce = false

            local IsMinimized = false
            local OldSize = Items["MainFrame"].Instance.AbsoluteSize

            function Window:SetOpen(Bool)
                if Debounce then
                    return
                end

                Window.IsOpen = Bool
                Debounce = true 
                
                if Window.IsOpen then
                    Items["MainFrame"].Instance.Visible = true
                end

                local Descendants = Items["MainFrame"].Instance:GetDescendants()
                TableInsert(Descendants, Items["MainFrame"].Instance)

                local NewTween

                for Index, Value in Descendants do 
                    local TransparencyProperty = Tween:GetProperty(Value)

                    if not TransparencyProperty then 
                        continue
                    end

                    if type(TransparencyProperty) == "table" then 
                        for _, Property in TransparencyProperty do 
                            NewTween = Tween:FadeItem(Value, Property, Window.IsOpen, Library.FadeSpeed)
                        end
                    else
                        NewTween = Tween:FadeItem(Value, TransparencyProperty, Window.IsOpen, Library.FadeSpeed)
                    end
                end

                Library:Connect(NewTween.Tween.Completed, function()
                    Debounce = false
                    Items["MainFrame"].Instance.Visible = Window.IsOpen
                end)
            end

            function Window:SetBackgroundImage(Image)
                Items["BackgroundImage"].Instance.Image = Image
            end

            function Window:Minimize(Bool)
                IsMinimized = Bool

                if IsMinimized then
                    OldSize = Items["MainFrame"].Instance.AbsoluteSize

                    Items["MainFrame"]:Tween(nil, {Size = UDim2New(0, Items["Title"].Instance.TextBounds.X + 110, 0, 40)})

                    ResizeButton:Tween(nil, {ImageTransparency = 1})
                    ResizeButton.Instance.Interactable = false

                    Items["UserInfo"].Instance.Visible = false
                    Items["Content"].Instance.Visible = false

                    for Index, Value in Window.Pages do 
                        Value:SetVisibility(false)
                    end
                else
                    Items["MainFrame"]:Tween(nil, {Size = UDim2New(0, OldSize.X, 0, OldSize.Y)})

                    ResizeButton:Tween(nil, {ImageTransparency = 0})
                    ResizeButton.Instance.Interactable = true

                    Items["UserInfo"].Instance.Visible = true
                    Items["Content"].Instance.Visible = true

                    for Index, Value in Window.Pages do 
                        Value:SetVisibility(true)
                    end
                end
            end

            Library:Connect(UserInputService.InputBegan, function(Input)
                if tostring(Input.KeyCode) == Library.MenuKeybind or tostring(Input.UserInputType) == Library.MenuKeybind then
                    Window:SetOpen(not Window.IsOpen)
                end
            end)

            Items["MinimizeButton"]:Connect("MouseButton1Down", function()
                Window:Minimize(not IsMinimized)
            end)

            local IsFullScreen = false
            Items["FullscreenButton"]:Connect("MouseButton1Down", function()
                IsFullScreen = not IsFullScreen
                
                if IsFullScreen then
                    if IsMinimized then
                        Window:Minimize(false)
                    end

                    Items["MainFrame"]:Tween(nil, {Size = UDim2New(1, 0, 1, 0)})
                    Items["MainFrame"]:Tween(nil, {Position = UDim2New(0, 0, 0, 0)})
                else
                    Items["MainFrame"]:Tween(nil, {Size = UDim2New(0, OldSize.X, 0, OldSize.Y)})
                    Items["MainFrame"]:Tween(nil, {Position = UDim2New(0, Camera.ViewportSize.X / 3 - 100, 0, Camera.ViewportSize.Y / 3 - 100)})
                end
            end)

            Items["CloseButton"]:Connect("MouseButton1Down", function()
                Window:SetOpen(false)
            end)

            Window:SetOpen(true)
            return setmetatable(Window, self)
        end

        Library.Page = function(self, Data)
            Data = Data or { }

            local Page = {
                Window = self,

                Name = Data.Name or Data.name or "New Page",
                Icon = Data.Icon or Data.icon or nil,
                Columns = Data.Columns or Data.columns or 2,
                SubPages = Data.SubPages or Data.subpages or false,

                Active = false,
                Items = { },
                ColumnsData = { },
                SubPagesData = { }
            }

            local Items = { } do 
                Items["Inactive"] = Instances:Create("TextButton", {
                    Parent = Page.Window.Items["Pages"].Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(0, 0, 0),
                                ZIndex = 2,
                    BorderColor3 = FromRGB(0, 0, 0),
                    Text = "",
                    AutoButtonColor = false,
                    BackgroundTransparency = 1,
                    Size = UDim2New(1, 0, 0, 35),
                    BorderSizePixel = 0,
                    TextSize = 14,
                    BackgroundColor3 = FromRGB(18, 18, 18)
                })  Items["Inactive"]:AddToTheme({BackgroundColor3 = "Inline"})

                Instances:Create("UICorner", {
                    Parent = Items["Inactive"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(0, 5)
                })

                Items["Text"] = Instances:Create("TextLabel", {
                    Parent = Items["Inactive"].Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    ZIndex = 2,
                    TextColor3 = FromRGB(255, 255, 255),
                    TextTransparency = 0.5,
                    Text = Page.Name,
                    Size = UDim2New(0, 0, 0, 15),
                    AnchorPoint = Vector2New(0, 0.5),
                    BorderSizePixel = 0,
                    BackgroundTransparency = 1,
                    Position = UDim2New(0, 32, 0.5, 1),
                    BorderColor3 = FromRGB(0, 0, 0),
                    AutomaticSize = Enum.AutomaticSize.X,
                    TextSize = 16,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  Items["Text"]:AddToTheme({TextColor3 = "Text"})

                Items["Icon"] = Instances:Create("ImageLabel", {
                    Parent = Items["Inactive"].Instance,
                    Name = "\0",
                    ImageTransparency = 0.5,
                    BorderColor3 = FromRGB(0, 0, 0),
                    ZIndex = 2,
                    AnchorPoint = Vector2New(0, 0.5),
                    Image = Page.Icon,
                    BackgroundTransparency = 1,
                    Position = UDim2New(0, 8, 0.5, 0),
                    Size = UDim2New(0, 16, 0, 16),
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  Items["Icon"]:AddToTheme({ImageColor3 = "Image"})

                Items["Page"] = Instances:Create("Frame", {
                    Parent = Page.Window.Items["Content"].Instance,
                    Name = "\0",
                    Visible = false,
                    BackgroundTransparency = 1,
                    BorderColor3 = FromRGB(0, 0, 0),
                    ZIndex = 2,
                    Size = UDim2New(1, 0, 1, 0),
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })

                Items["Columns"] = Instances:Create("Frame", {
                    Parent = Items["Page"].Instance,
                    Name = "\0",
                    BackgroundTransparency = 1,
                    Position = UDim2New(0, 0, 0, 50),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Size = UDim2New(1, 0, 1, -50),
                    ZIndex = 2,
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })

                if Page.SubPages then
                    Items["SubPages"] = Instances:Create("Frame", {
                        Parent = Items["Page"].Instance,
                        Name = "\0",
                        BorderColor3 = FromRGB(0, 0, 0),
                        ZIndex = 2,
                        BackgroundTransparency = 1,
                        Position = UDim2New(0, 8, 0, 4),
                        Size = UDim2New(0, 0, 0, 30),
                        BorderSizePixel = 0,
                        AutomaticSize = Enum.AutomaticSize.X,
                        BackgroundColor3 = FromRGB(255, 255, 255)
                    })

                    Items["Liner"] = Instances:Create("Frame", {
                        Parent = Items["Page"].Instance,
                        Name = "\0",
                        Position = UDim2New(0, 0, 0, 43),
                        ZIndex = 2,
                        BorderColor3 = FromRGB(0, 0, 0),
                        Size = UDim2New(1, 0, 0, 1),
                        BorderSizePixel = 0,
                        BackgroundColor3 = FromRGB(18, 18, 18)
                    })  Items["Liner"]:AddToTheme({BackgroundColor3 = "Inline"})

                    Instances:Create("UIListLayout", {
                        Parent = Items["SubPages"].Instance,
                        Name = "\0",
                        FillDirection = Enum.FillDirection.Horizontal,
                        HorizontalAlignment = Enum.HorizontalAlignment.Right,
                        Padding = UDimNew(0, 8),
                        SortOrder = Enum.SortOrder.LayoutOrder
                    })
                else
                    Items["Columns"].Instance.Position = UDim2New(0, 0, 0, 0)
                    Items["Columns"].Instance.Size = UDim2New(1, 0, 1, 0)

                    Instances:Create("UIListLayout", {
                        Parent = Items["Columns"].Instance,
                        Name = "\0",
                        FillDirection = Enum.FillDirection.Horizontal,
                        SortOrder = Enum.SortOrder.LayoutOrder,
                        HorizontalFlex = Enum.UIFlexAlignment.Fill
                    })

                    for Index = 1, Page.Columns do 
                        local NewColumn = Instances:Create("ScrollingFrame", {
                            Parent = Items["Columns"].Instance,
                            Name = "\0",
                            ScrollBarImageColor3 = FromRGB(0, 0, 0),
                            Active = true,
                            AutomaticCanvasSize = Enum.AutomaticSize.Y,
                            ScrollBarThickness = 0,
                            BackgroundTransparency = 1,
                            Size = UDim2New(1, 0, 1, 0),
                            BackgroundColor3 = FromRGB(255, 255, 255),
                            BorderColor3 = FromRGB(0, 0, 0),
                            BorderSizePixel = 0,
                            CanvasSize = UDim2New(0, 0, 0, 0)
                        })

                        Instances:Create("UIPadding", {
                            Parent = NewColumn.Instance,
                            Name = "\0",
                            PaddingTop = UDimNew(0, 4),
                            PaddingBottom = UDimNew(0, 4),
                            PaddingRight = UDimNew(0, 8),
                            PaddingLeft = UDimNew(0, 8)
                        })

                        Instances:Create("UIListLayout", {
                            Parent = NewColumn.Instance,
                            Name = "\0",
                            Padding = UDimNew(0, 8),
                            SortOrder = Enum.SortOrder.LayoutOrder
                        })
                        
                        Page.ColumnsData[Index] = NewColumn
                    end
                end

                Page.Items = Items
            end
            
            local Debounce = false

            function Page:Turn(Bool)
                if Debounce then
                    return
                end

                Page.Active = Bool
                Debounce = true 

                Items["Page"].Instance.Visible = Bool
                Items["Page"].Instance.Parent = not Bool and Library.UnusedHolder.Instance or Page.Window.Items["Content"].Instance
                
                if Page.Active then
                    Items["Icon"]:ChangeItemTheme({ImageColor3 = "Accent"})
                    Items["Icon"]:Tween(nil, {ImageColor3 = Library.Theme.Accent, ImageTransparency = 0})
                    Items["Text"]:Tween(nil, {TextTransparency = 0})
                    Items["Inactive"]:Tween(nil, {BackgroundTransparency = 0})
                else
                    Items["Icon"]:ChangeItemTheme({ImageColor3 = "Image"})
                    Items["Icon"]:Tween(nil, {ImageColor3 = Library.Theme.Image, ImageTransparency = 0.5})
                    Items["Text"]:Tween(nil, {TextTransparency = 0.5})
                    Items["Inactive"]:Tween(nil, {BackgroundTransparency = 1})
                end

                local Descendants = Items["Page"].Instance:GetDescendants()
                TableInsert(Descendants, Items["Page"].Instance)

                local NewTween

                for Index, Value in Descendants do 
                    local TransparencyProperty = Tween:GetProperty(Value)

                    if not TransparencyProperty then 
                        continue
                    end

                    if type(TransparencyProperty) == "table" then 
                        for _, Property in TransparencyProperty do 
                            NewTween = Tween:FadeItem(Value, Property, Page.Active, Library.FadeSpeed)
                        end
                    else
                        NewTween = Tween:FadeItem(Value, TransparencyProperty, Page.Active, Library.FadeSpeed)
                    end
                end

                Library:Connect(NewTween.Tween.Completed, function()
                    Debounce = false
                end)
            end

            function Page:SetVisibility(Bool)
                Items["Inactive"].Instance.Visible = Bool
            end

            Items["Inactive"]:Connect("MouseButton1Down", function()
                for Index, Value in Page.Window.Pages do 
                    Value:Turn(Value == Page)
                end
            end)

            if #Page.Window.Pages == 0 then
                Page:Turn(true)
            end

            TableInsert(Page.Window.Pages, Page)
            return setmetatable(Page, Library.Pages)
        end

        Library.Pages.SubPage = function(self, Data)
            Data = Data or { }

            local Page = {
                Window = self.Window,
                Page = self,

                Name = Data.Name or Data.name or "Page",
                Columns = Data.Columns or Data.columns or 2,

                Active = false,
                Items = { },
                ColumnsData = { }
            }

            local Items = { } do
                Items["Inactive"] = Instances:Create("TextButton", {
                    Parent = Page.Page.Items["SubPages"].Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(47, 84, 176),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Text = "",
                    AutoButtonColor = false,
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    Size = UDim2New(0, 48, 1, 0),
                    ZIndex = 2,
                    TextSize = 18,
                    BackgroundColor3 = FromRGB(18, 18, 18)
                })  Items["Inactive"]:AddToTheme({BackgroundColor3 = "Inline"})

                Instances:Create("UIGradient", {
                    Parent = Items["Inactive"].Instance,
                    Name = "\0",
                    Rotation = 90,
                    Color = RGBSequence{RGBSequenceKeypoint(0, FromRGB(255, 255, 255)), RGBSequenceKeypoint(1, FromRGB(211, 211, 211))}
                }):AddToTheme({Color = function()
                    return RGBSequence{RGBSequenceKeypoint(0, FromRGB(255, 255, 255)), RGBSequenceKeypoint(1, Library.Theme["Gradient"])}
                end})

                Instances:Create("UICorner", {
                    Parent = Items["Inactive"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(0, 6)
                })

                Items["Text"] = Instances:Create("TextLabel", {
                    Parent = Items["Inactive"].Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(255, 255, 255),
                    TextTransparency = 0.5,
                    AutomaticSize = Enum.AutomaticSize.X,
                    Size = UDim2New(0, 0, 0, 15),
                    AnchorPoint = Vector2New(0.5, 0.5),
                    BorderSizePixel = 0,
                    BackgroundTransparency = 1,
                    Position = UDim2New(0.5, 0, 0.5, 0),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Text = Page.Name,
                    ZIndex = 3,
                    TextSize = 18,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  Items["Text"]:AddToTheme({TextColor3 = "Text"})

                Items["Glow"] = Instances:Create("ImageLabel", {
                    Parent = Items["Inactive"].Instance,
                    Name = "\0",
                    ImageColor3 = FromRGB(0, 178, 255),
                    ScaleType = Enum.ScaleType.Slice,
                    ImageTransparency = 1,
                    BorderColor3 = FromRGB(0, 0, 0),
                    Size = UDim2New(1, 15, 1, 15),
                    AnchorPoint = Vector2New(0.5, 0.5),
                    Image = "http://www.roblox.com/asset/?id=18245826428",
                    BackgroundTransparency = 1,
                    Position = UDim2New(0.5, 0, 0.5, 0),
                    BackgroundColor3 = FromRGB(255, 255, 255),
                    BorderSizePixel = 0,
                    SliceCenter = RectNew(Vector2New(21, 21), Vector2New(79, 79))
                })  Items["Glow"]:AddToTheme({ImageColor3 = "Accent"})

                Items["Page"] = Instances:Create("Frame", {
                    Parent = Page.Page.Items["Columns"].Instance,
                    Name = "\0",
                    BackgroundTransparency = 1,
                    BorderColor3 = FromRGB(0, 0, 0),
                    Size = UDim2New(1, 0, 1, 0),
                    BorderSizePixel = 0,
                    Visible = false,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })

                Instances:Create("UIListLayout", {
                    Parent = Items["Page"].Instance,
                    Name = "\0",
                    FillDirection = Enum.FillDirection.Horizontal,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    HorizontalFlex = Enum.UIFlexAlignment.Fill
                })

                Items["Inactive"].Instance.Size = UDim2New(0, Items["Text"].Instance.TextBounds.X + 20, 1, 0)

                for Index = 1, Page.Columns do
                    local NewColumn = Instances:Create("ScrollingFrame", {
                        Parent = Items["Page"].Instance,
                        Name = "\0",
                        ScrollBarImageColor3 = FromRGB(0, 0, 0),
                        Active = true,
                        AutomaticCanvasSize = Enum.AutomaticSize.Y,
                        ScrollBarThickness = 0,
                        BackgroundTransparency = 1,
                        Size = UDim2New(1, 0, 1, 0),
                        BackgroundColor3 = FromRGB(255, 255, 255),
                        BorderColor3 = FromRGB(0, 0, 0),
                        BorderSizePixel = 0,
                        CanvasSize = UDim2New(0, 0, 0, 0)
                    })

                    Instances:Create("UIPadding", {
                        Parent = NewColumn.Instance,
                        Name = "\0",
                        PaddingTop = UDimNew(0, 4),
                        PaddingBottom = UDimNew(0, 4),
                        PaddingRight = UDimNew(0, 8),
                        PaddingLeft = UDimNew(0, 8)
                    })

                    Instances:Create("UIListLayout", {
                        Parent = NewColumn.Instance,
                        Name = "\0",
                        Padding = UDimNew(0, 8),
                        SortOrder = Enum.SortOrder.LayoutOrder
                    })

                    Page.ColumnsData[Index] = NewColumn
                end
            end

            local Debounce = false

            function Page:Turn(Bool)
                if Debounce then
                    return
                end

                Page.Active = Bool
                Debounce = true 

                Items["Page"].Instance.Visible = Bool
                Items["Page"].Instance.Parent = not Bool and Library.UnusedHolder.Instance or Page.Page.Items["Columns"].Instance
                
                if Page.Active then
                    Items["Text"]:ChangeItemTheme({TextColor3 = "Accent"})

                    Items["Glow"]:Tween(nil, {ImageTransparency = 0.21})
                    Items["Text"]:Tween(nil, {TextTransparency = 0, TextColor3 = Library.Theme.Accent})
                    Items["Inactive"]:Tween(nil, {BackgroundTransparency = 0})
                else
                    Items["Text"]:ChangeItemTheme({TextColor3 = "Text"})

                    Items["Glow"]:Tween(nil, {ImageTransparency = 1})
                    Items["Text"]:Tween(nil, {TextTransparency = 0.5, TextColor3 = Library.Theme.Text})
                    Items["Inactive"]:Tween(nil, {BackgroundTransparency = 1})
                end

                local Descendants = Items["Page"].Instance:GetDescendants()
                TableInsert(Descendants, Items["Page"].Instance)

                local NewTween

                for Index, Value in Descendants do 
                    local TransparencyProperty = Tween:GetProperty(Value)

                    if not TransparencyProperty then 
                        continue
                    end

                    if type(TransparencyProperty) == "table" then 
                        for _, Property in TransparencyProperty do 
                            NewTween = Tween:FadeItem(Value, Property, Page.Active, Library.FadeSpeed)
                        end
                    else
                        NewTween = Tween:FadeItem(Value, TransparencyProperty, Page.Active, Library.FadeSpeed)
                    end
                end

                Library:Connect(NewTween.Tween.Completed, function()
                    Debounce = false
                end)
            end

            Items["Inactive"]:Connect("MouseButton1Down", function()
                for Index, Value in Page.Page.SubPagesData do 
                    Value:Turn(Value == Page)
                end
            end)

            if #Page.Page.SubPagesData == 0 then
                Page:Turn(true)
            end

            TableInsert(Page.Page.SubPagesData, Page)
            return setmetatable(Page, Library.Pages)
        end

        Library.Pages.Section = function(self, Data)
            Data = Data or { }

            local Section = {
                Window = self.Window,
                Page = self,

                Name = Data.Name or Data.name or "Section",
                Side = Data.Side or Data.side or 1,

                Items = { }
            }

            local Items = { } do 
                Items["Section"] = Instances:Create("Frame", {
                    Parent = Section.Page.ColumnsData[Section.Side].Instance,
                    Name = "\0",
                    Size = UDim2New(1, 0, 0, 25),
                    BorderColor3 = FromRGB(0, 0, 0),
                    BorderSizePixel = 0,
                    ZIndex = 2,
                    AutomaticSize = Enum.AutomaticSize.Y,
                    BackgroundColor3 = FromRGB(18, 18, 18)
                })  Items["Section"]:AddToTheme({BackgroundColor3 = "Inline"})

                Instances:Create("UICorner", {
                    Parent = Items["Section"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(0, 5)
                })

                Instances:Create("UIPadding", {
                    Parent = Items["Section"].Instance,
                    Name = "\0",
                    PaddingBottom = UDimNew(0, 8)
                })

                Items["Liner"] = Instances:Create("Frame", {
                    Parent = Items["Section"].Instance,
                    Name = "\0",
                    Position = UDim2New(0, 8, 0, 30),
                    ZIndex = 2,
                    BorderColor3 = FromRGB(0, 0, 0),
                    Size = UDim2New(0, 48, 0, 2),
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(0, 178, 255)
                })  Items["Liner"]:AddToTheme({BackgroundColor3 = "Accent"})

                Items["Text"] = Instances:Create("TextLabel", {
                    Parent = Items["Section"].Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(255, 255, 255),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Text = Section.Name,
                    Size = UDim2New(0, 0, 0, 15),
                    BackgroundTransparency = 1,
                    ZIndex = 2,
                    Position = UDim2New(0, 8, 0, 8),
                    BorderSizePixel = 0,
                    AutomaticSize = Enum.AutomaticSize.X,
                    TextSize = 16,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  Items["Text"]:AddToTheme({BackgroundColor3 = "Inline"})

                Items["Content"] = Instances:Create("Frame", {
                    Parent = Items["Section"].Instance,
                    Name = "\0",
                    BorderColor3 = FromRGB(0, 0, 0),
                    BackgroundTransparency = 1,
                    Position = UDim2New(0, 8, 0, 40),
                    ZIndex = 2,
                    Size = UDim2New(1, -16, 0, 0),
                    BorderSizePixel = 0,
                    AutomaticSize = Enum.AutomaticSize.Y,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })

                Instances:Create("UIListLayout", {
                    Parent = Items["Content"].Instance,
                    Name = "\0",
                    Padding = UDimNew(0, 8),
                    SortOrder = Enum.SortOrder.LayoutOrder
                })

                Items["Liner"].Instance.Size = UDim2New(0, Items["Text"].Instance.TextBounds.X + 5, 0, 2)

                Section.Items = Items
            end

            return setmetatable(Section, Library.Sections)
        end

        Library.Sections.Toggle = function(self, Data)
            Data = Data or { }

            local Toggle = {
                Window = self.Window,
                Page = self.Page,
                Section = self,

                Name = Data.Name or Data.name or "Toggle",
                Flag = Data.Flag or Data.flag or Library:NextFlag(),
                Default = Data.Default or Data.default or false,
                Callback = Data.Callback or Data.callback or function() end,
            }

            local NewToggle, ToggleItems = Components:Toggle({
                Name = Toggle.Name,
                Parent = Toggle.Section.Items["Content"],
                Flag = Toggle.Flag,
                Default = Toggle.Default,
                Page = Toggle.Page,
                Section = Toggle.Section,
                Callback = Toggle.Callback
            })

            function NewToggle:Colorpicker(Data)
                Data = Data or { }

                local Colorpicker = {
                    Window = self.Window,
                    Page = self.Page,
                    Section = self.Section,

                    Flag = Data.Flag or Data.flag or Library:NextFlag(),
                    Default = Data.Default or Data.default or FromRGB(255, 255, 255),
                    Alpha = Data.Alpha or Data.alpha or 0,
                    Callback = Data.Callback or Data.callback or function() end
                }

                local NewColorpicker, ColorpickerItems = Components:Colorpicker({
                    Name = Toggle.Name,
                    Parent = ToggleItems["SubElements"],
                    Flag = Colorpicker.Flag,
                    Default = Colorpicker.Default,
                    Alpha = Colorpicker.Alpha,
                    Callback = Colorpicker.Callback,
                    Page = Colorpicker.Page,
                    Window = Colorpicker.Window
                })

                return NewColorpicker
            end

            function NewToggle:Keybind(Data)
                Data = Data or { }

                local Keybind = {
                    Window = self.Window,
                    Page = self.Page,
                    Section = self.Section,

                    Flag = Data.Flag or Data.flag or Library:NextFlag(),
                    Default = Data.Default or Data.default or Enum.KeyCode.RightShift,
                    Callback = Data.Callback or Data.callback or function() end,
                    Mode = Data.Mode or Data.mode or "Toggle"
                }

                local NewKeybind, KeybindItems = Components:Keybind({
                    Name = Toggle.Name,
                    Parent = ToggleItems["SubElements"],
                    Page = Keybind.Page,
                    Flag = Keybind.Flag,
                    Default = Keybind.Default,
                    Mode = Keybind.Mode,
                    Callback = Keybind.Callback
                })

                return NewKeybind
            end

            return NewToggle
        end

        Library.Sections.Button = function(self)
            local Button = {
                Window = self.Window,
                Page = self.Page,
                Section = self
            }

            local NewButton = Components:Button({
                Parent = Button.Section.Items["Content"]
            })

            return NewButton
        end

        Library.Sections.Slider = function(self, Data)
            Data = Data or { }
            
            local Slider = {
                Window = self.Window,
                Page = self.Page,
                Section = self,

                Name = Data.Name or Data.name or "Slider",
                Flag = Data.Flag or Data.flag or Library:NextFlag(),
                Default = Data.Default or Data.default or 0,
                Min = Data.Min or Data.min or 0,
                Max = Data.Max or Data.max or 100,
                Decimals = Data.Decimals or Data.decimals or 1,
                Callback = Data.Callback or Data.callback or function() end,
                Suffix = Data.Suffix or Data.suffix or "",
            }

            local NewSlider, SliderItems = Components:Slider({
                Name = Slider.Name,
                Parent = Slider.Section.Items["Content"],
                Flag = Slider.Flag,
                Default = Slider.Default,
                Min = Slider.Min,
                Max = Slider.Max,
                Decimals = Slider.Decimals,
                Suffix = Slider.Suffix,
                Page = Slider.Page,
                Section = Slider.Section,
                Callback = Slider.Callback
            })

            return NewSlider 
        end

        Library.Sections.Dropdown = function(self, Data)
            Data = Data or { }

            local Dropdown = {
                Window = self.Window,
                Page = self.Page,
                Section = self,

                Name = Data.Name or Data.name or "Dropdown",
                Flag = Data.Flag or Data.flag or Library:NextFlag(),
                Default = Data.Default or Data.default or nil,
                Callback = Data.Callback or Data.callback or function() end,
                Items = Data.Items or Data.items or { "One", "Two", "Three" },
                Multi = Data.Multi or Data.multi or false,
                MaxSize = Data.MaxSize or Data.maxsize or 145,
            }

            local NewDropdown, Items = Components:Dropdown({
                Name = Dropdown.Name,
                Parent = Dropdown.Section.Items["Content"],
                Flag = Dropdown.Flag,
                Items = Dropdown.Items,
                Default = Dropdown.Default,
                Callback = Dropdown.Callback,
                Multi = Dropdown.Multi,
                Page = Dropdown.Page,
                MaxSize = Dropdown.MaxSize,
                Window = Dropdown.Window
            })

            return NewDropdown
        end

        Library.Sections.Label = function(self, Name)
            local Label = {
                Window = self.Window,
                Page = self.Page,
                Section = self,

                Name = Name or "Label"
            }

            local Items = { } do
                Items["Label"] = Instances:Create("Frame", {
                    Parent = Label.Section.Items["Content"].Instance,
                    Name = "\0",
                    BackgroundTransparency = 1,
                    BorderColor3 = FromRGB(0, 0, 0),
                    Size = UDim2New(1, 0, 0, 18),
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })

                Items["Text"] = Instances:Create("TextLabel", {
                    Parent = Items["Label"].Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(255, 255, 255),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Text = Label.Name,
                    AnchorPoint = Vector2New(0, 0.5),
                    Size = UDim2New(0, 0, 0, 15),
                    BackgroundTransparency = 1,
                    Position = UDim2New(0, 0, 0.5, 0),
                    BorderSizePixel = 0,
                    AutomaticSize = Enum.AutomaticSize.X,
                    TextSize = 16,
                    ZIndex = 2, 
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  Items["Text"]:AddToTheme({TextColor3 = "Text"})

                Items["SubElements"] = Instances:Create("Frame", {
                    Parent = Items["Label"].Instance,
                    Name = "\0",
                    BorderColor3 = FromRGB(0, 0, 0),
                    AnchorPoint = Vector2New(1, 0),
                    BackgroundTransparency = 1,
                    Position = UDim2New(1, 0, 0, 0),
                    Size = UDim2New(0, 0, 1, 0),
                    BorderSizePixel = 0,
                    AutomaticSize = Enum.AutomaticSize.X,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })

                Instances:Create("UIListLayout", {
                    Parent = Items["SubElements"].Instance,
                    Name = "\0",
                    FillDirection = Enum.FillDirection.Horizontal,
                    HorizontalAlignment = Enum.HorizontalAlignment.Right,
                    Padding = UDimNew(0, 6),
                    SortOrder = Enum.SortOrder.LayoutOrder
                })
            end

            function Label:SetVisibility(Bool)
                Items["Label"].Instance.Visible = Bool
            end

            function Label:SetText(Text)
                Text = tostring(Text)

                Items["Text"].Instance.Text = Text    
            end

            function Label:Colorpicker(Data)
                Data = Data or { }

                local Colorpicker = {
                    Window = self.Window,
                    Page = self.Page,
                    Section = self.Section,

                    Flag = Data.Flag or Data.flag or Library:NextFlag(),
                    Default = Data.Default or Data.default or FromRGB(255, 255, 255),
                    Alpha = Data.Alpha or Data.alpha or 0,
                    Callback = Data.Callback or Data.callback or function() end
                }

                local NewColorpicker, ColorpickerItems = Components:Colorpicker({
                    Name = Label.Name,
                    Parent = Items["SubElements"],
                    Flag = Colorpicker.Flag,
                    Default = Colorpicker.Default,
                    Alpha = Colorpicker.Alpha,
                    Callback = Colorpicker.Callback,
                    Page = Colorpicker.Page,
                    Window = Colorpicker.Window
                })

                return NewColorpicker
            end

            function Label:Keybind(Data)
                Data = Data or { }

                local Keybind = {
                    Window = self.Window,
                    Page = self.Page,
                    Section = self.Section,

                    Flag = Data.Flag or Data.flag or Library:NextFlag(),
                    Default = Data.Default or Data.default or Enum.KeyCode.RightShift,
                    Callback = Data.Callback or Data.callback or function() end,
                    Mode = Data.Mode or Data.mode or "Toggle"
                }

                local NewKeybind, KeybindItems = Components:Keybind({
                    Name = Label.Name,
                    Parent = Items["SubElements"],
                    Page = Keybind.Page,
                    Flag = Keybind.Flag,
                    Default = Keybind.Default,
                    Mode = Keybind.Mode,
                    Callback = Keybind.Callback
                })

                return NewKeybind
            end

            return Label
        end

        Library.Sections.Textbox = function(self, Data)
            Data = Data or { }

            local Textbox = {
                Window = self.Window,
                Page = self.Page,
                Section = self,

                Name = Data.Name or Data.name or "Textbox",
                Flag = Data.Flag or Data.flag or Library:NextFlag(),
                Default = Data.Default or Data.default or "",
                Callback = Data.Callback or Data.callback or function() end,
                Placeholder = Data.Placeholder or Data.placeholder or "...",
            }

            local NewTextbox, TextboxItems = Components:Textbox({
                Name = Textbox.Name,
                Parent = Textbox.Section.Items["Content"],
                Flag = Textbox.Flag,
                Default = Textbox.Default,
                Placeholder = Textbox.Placeholder,
                Page = Textbox.Page,
                Section = Textbox.Section,
                Window = Textbox.Window,
                Callback = Textbox.Callback
            })

            return NewTextbox
        end

        Library.Sections.Searchbox = function(self, Data)
            Data = Data or { }

            local Searchbox = {
                Window = self.Window,
                Page = self.Page,
                Section = self,

                Flag = Data.Flag or Data.flag or Library:NextFlag(),
                Default = Data.Default or Data.default or nil,
                Callback = Data.Callback or Data.callback or function() end,
                Items = Data.Items or Data.items or { "One", "Two", "Three" },
                Multi = Data.Multi or Data.multi or false,
            }

            local NewSearchbox, Items = Components:Searchbox({
                Name = Searchbox.Name,
                Parent = Searchbox.Section.Items["Content"],
                Flag = Searchbox.Flag,
                Items = Searchbox.Items,
                Default = Searchbox.Default,
                Callback = Searchbox.Callback,
                Multi = Searchbox.Multi,
                Page = Searchbox.Page,
                Window = Searchbox.Window
            })

            return NewSearchbox
        end
    end

    Library.CreateSettingsPage = function(self, Window, Watermark, KeyList)
        local SettingsPage = Window:Page({
            Name = "Settings",
            SubPages = true,
            Icon = "rbxassetid://106237632702124"
        })

        local ThemingSubPage = SettingsPage:SubPage({
            Name = "Theming",
            Columns = 2
        }) do
            local ThemingSection = ThemingSubPage:Section({
                Name = "Theming"
            }) do 
                for Index, Value in Library.Theme do 
                    ThemingSection:Label(Index):Colorpicker({
                        Name = Index,
                        Flag = Index.."Theme",
                        Default = Value,
                        Callback = function(Value)
                            Library.Theme[Index] = Value
                            Library:ChangeTheme(Index, Value)
                        end
                    })
                end
            end
        end

        local ConfigsSubPage = SettingsPage:SubPage({
            Name = "Configs",
            Columns = 2
        }) do
            local ConfigsSection = ConfigsSubPage:Section({
                Name = "Configs"
            }) do
                local ConfigSelected
                local ConfigName

                local ConfigsSearchbox = ConfigsSection:Searchbox({
                    Name = "SearchboxConfigs",
                    Flag = "ConfigsSearchobx",
                    Items = { },
                    Multi = false,
                    Callback = function(Value)
                        ConfigSelected = Value
                    end
                })

                ConfigsSection:Textbox({
                    Name = "Config Name", 
                    Default = "", 
                    Flag = "ConfigName", 
                    Placeholder = "Enter text", 
                    Callback = function(Value)
                        ConfigName = Value
                    end
                })

                local CreateAndDeleteButton = ConfigsSection:Button()

                CreateAndDeleteButton:Add("Create", function()
                    if ConfigName and ConfigName ~= "" then
                        if not isfile(Library.Folders.Configs .. "/" .. ConfigName .. ".json") then
                            writefile(Library.Folders.Configs .. "/" .. ConfigName .. ".json", Library:GetConfig())
                            Library:Notification("Success", "Created config "..ConfigName .. " succesfully", 5)
                            Library:RefreshConfigsList(ConfigsSearchbox)
                        else
                            Library:Notification("Error", "Config with this name already exists.", 5)
                            return
                        end
                    end
                end)

                CreateAndDeleteButton:Add("Delete", function()
                    if ConfigSelected then
                        Library:DeleteConfig(ConfigSelected)
                        Library:Notification("Success", "Deleted config "..ConfigSelected .. " succesfully", 5)
                        Library:RefreshConfigsList(ConfigsSearchbox)
                    end
                end)

                local LoadAndSaveButton = ConfigsSection:Button()

                LoadAndSaveButton:Add("Load", function()
                    if ConfigSelected then
                        local Success, Error = Library:LoadConfig(readfile(Library.Folders.Configs .. "/" .. ConfigSelected))

                        if Success then 
                            Library:Notification("Success", "Loaded config "..ConfigSelected .. " succesfully", 5)
                        else
                            Library:Notification("Error", "Failed to load config "..ConfigSelected .. " report this to the devs:\n"..Error, 5)
                        end
                    end
                end)

                LoadAndSaveButton:Add("Save", function()
                    if ConfigName and ConfigName ~= "" then
                        writefile(Library.Folders.Configs .. "/" .. ConfigName .. ".json", Library:GetConfig())
                        Library:Notification("Success", "Saved config "..ConfigName .. " succesfully", 5)
                        Library:RefreshConfigsList(ConfigsSearchbox)
                    end
                end)

                local RefreshlistButton = ConfigsSection:Button()

                RefreshlistButton:Add("Refresh", function()
                    Library:RefreshConfigsList(ConfigsSearchbox)
                end)

                Library:RefreshConfigsList(ConfigsSearchbox)
            end
        end

        local SettingsSubPage = SettingsPage:SubPage({
            Name = "Settings",
            Columns = 2
        }) do
            local SettingsSection = SettingsSubPage:Section({
                Name = "Settings"
            }) do
                SettingsSection:Button():Add("Unload", function()
                    Library:Unload()
                end)

                SettingsSection:Label("UI Keybind"):Keybind({
                    Name = "Menu Keybind",
                    Flag = "UIKeybind",
                    Default = Library.MenuKeybind,
                    Mode = "Toggle",
                    Callback = function()
                        Library.MenuKeybind = Library.Flags["UIKeybind"].Key
                    end
                })

                SettingsSection:Slider({
                    Name = "Fade Time Amount",
                    Flag = "FadeTime",
                    Default = Library.FadeSpeed,
                    Min = 0,
                    Max = 1,
                    Decimals = 0.01,
                    Callback = function(Value)
                        Library.FadeSpeed = Value
                    end
                })

                SettingsSection:Toggle({
                    Name = "Watermark",
                    Flag = "Watermark",
                    Default = true,
                    Callback = function(Value)
                        Watermark:SetVisibility(Value)
                    end
                })

                SettingsSection:Toggle({
                    Name = "Keybind List",
                    Flag = "Keybind list",
                    Default = true,
                    Callback = function(Value)
                        KeyList:SetVisibility(Value)
                    end
                })

                SettingsSection:Slider({
                    Name = "Tween Speed Amount",
                    Flag = "TweenSpeed",
                    Min = 0,
                    Max = 3,
                    Decimals = 0.01,
                    Default = Library.Tween.Time,
                    Suffix = "s",
                    Callback = function(Value)
                        if not Value then return end
                        Library.Tween.Time = Value
                    end
                })

                SettingsSection:Dropdown({
                    Name = "Tween Style",
                    Flag = "Tween style",
                    Items = { "Linear", "Quad", "Quart", "Back", "Bounce", "Circular", "Cubic", "Elastic", "Exponential", "Sine", "Quint" },
                    Default = "Cubic",
                    Callback = function(Value)
                        Library.Tween.Style = Enum.EasingStyle[Value]
                    end
                })

                SettingsSection:Dropdown({
                    Name = "Tween Direction",
                    Flag = "Tween direction",
                    Items = { "In", "Out", "InOut" },
                    Default = "Out",
                    Callback = function(Value)
                        Library.Tween.Direction = Enum.EasingDirection[Value]
                    end
                })
                
                local Images = {
                    ["Scary Cat"] = "rbxassetid://115002736787206", 
                    ["Scary Cat 2"] = "rbxassetid://105189727229400",
                    ["idk some image"] = "rbxassetid://126592927138240",
                    ["mark zuckerberg"] = "rbxassetid://71658891270677",
                    ["Abstract"] = "rbxassetid://6073743871",
                    ["Hexagon"] = "rbxassetid://6073628839",
                    ["Circles"] = "rbxassetid://6071579801",
                    ["Lace With Flowers"] = "rbxassetid://6071575925",
                    ["Floral"] = "rbxassetid://5553946656",
                    ["Halloween"] = "rbxassetid://11113209821",
                    ["Christmas"] = "rbxassetid://11711560928",
                    ["Galaxy"] = "rbxassetid://80544508810139",
                }

                local ImagesDropdown = SettingsSection:Dropdown({
                    Name = "Background Image",
                    Flag = "BackgroundImage",
                    Items = { },
                    Callback = function(Value)
                        Window:SetBackgroundImage(Images[Value])
                    end
                })

                for Index, Value in Images do 
                    ImagesDropdown:Add(Index)
                end
            end
        end
    end
end


    -- Black / white theme lock
    Library.Theme.Background = Color3.fromRGB(0, 0, 0)
    Library.Theme.Inline = Color3.fromRGB(18, 18, 18)
    Library.Theme.Text = Color3.fromRGB(255, 255, 255)
    Library.Theme.Element = Color3.fromRGB(28, 28, 28)
    Library.Theme.Accent = Color3.fromRGB(255, 255, 255)
    Library.Theme.Image = Color3.fromRGB(255, 255, 255)
    Library.Theme.Gradient = Color3.fromRGB(200, 200, 200)

    getgenv().ZenithLibrary = Library
    Library.Preset = Library.Theme -- compat for farm code reading .Preset.Accent
    return Library
end)


do -- Library (kagihub UI)
    local Library, Expiry_Date = Initiate_Library(), "Never"

    do
        local SecondsLeft = (type(LRM_SecondsLeft) == "number" and LRM_SecondsLeft) or math.huge
        if SecondsLeft ~= math.huge then
            local Formatted = os.date("*t", os.time() + SecondsLeft)
            Expiry_Date = string.format("%02d/%02d/%04d", Formatted.day, Formatted.month, Formatted.year)
        end
    end

    Library.Mobile = UserInputService.TouchEnabled

    local Window = Library:Window({
        Name = "Zenith | Multifarm",
        Size = UDim2.new(0, 720, 0, 520),
    })

    pcall(function()
        if Window.Items and Window.Items["Title"] then
            Window.Items["Title"].Instance.Text = "Zenith | Multifarm · Expires " .. Expiry_Date
        end
    end)

    local MainPage = Window:Page({
        Name = "Main",
        Icon = "109841253338329",
        Columns = 2,
        SubPages = false,
    })

    -- helper: Label:SetText / Label:Set for stats
    local function BindLabel(Label)
        Label.Set = function(Text)
            if Label.SetText then
                Label:SetText(Text)
            end
        end
        return Label
    end

    do -- Main Settings (Side 1)
        local Main_Settings = MainPage:Section({ Name = "Main Settings", Side = 1 })

        Main_Settings:Toggle({
            Name = "Autofarming",
            Flag = "Main/Farming/Main_Settings/Autofarming",
            Default = Config["Main Settings"]["Autofarming"],
            Callback = function(Value)
                Config["Main Settings"]["Autofarming"] = Value
                if not Value and South_Bronx.Multi_Farm_Thread then
                    task.cancel(South_Bronx.Multi_Farm_Thread)
                    South_Bronx.Multi_Farm_Thread = nil
                else
                    South_Bronx.Multi_Farm_Thread = task.spawn(South_Bronx.Init_Main)
                    table.insert(Threads, South_Bronx.Multi_Farm_Thread)
                end
            end
        })

        Main_Settings:Toggle({
            Name = "Auto Rejoiner",
            Flag = "Main/Farming/Main_Settings/Auto Rejoiner",
            Default = Config["Main Settings"]["Auto Rejoiner"],
            Callback = function(Value)
                Config["Main Settings"]["Auto Rejoiner"] = Value
            end
        })

        Main_Settings:Toggle({
            Name = "Auto Rob Casino",
            Flag = "Main/Farming/Main_Settings/Auto Rob Casino",
            Default = Config["Main Settings"]["Auto Rob Casino"],
            Callback = function(Value)
                Config["Main Settings"]["Auto Rob Casino"] = Value
            end
        })

        Main_Settings:Toggle({
            Name = "Auto Rob Cars",
            Flag = "Main/Farming/Main_Settings/Auto Rob Cars",
            Default = Config["Main Settings"]["Auto Rob Cars"],
            Callback = function(Value)
                Config["Main Settings"]["Auto Rob Cars"] = Value
            end
        })

        Main_Settings:Toggle({
            Name = "Auto Rob Stores",
            Flag = "Main/Farming/Main_Settings/Auto Rob Stores",
            Default = Config["Main Settings"]["Auto Rob Stores"],
            Callback = function(Value)
                Config["Main Settings"]["Auto Rob Stores"] = Value
            end
        })

        local PerfToggle = Main_Settings:Toggle({
            Name = "Performance Saver",
            Flag = "Main/Farming/Main_Settings/Performance Saver",
            Default = Config["Main Settings"]["Performance Saver"],
            Callback = function(Value)
                Config["Main Settings"]["Performance Saver"] = Value
            end
        })
        if PerfToggle and PerfToggle.Colorpicker then
            PerfToggle:Colorpicker({
                Flag = "Main/Farming/Main_Settings/Performance Saver Color",
                Default = Config["Main Settings"]["Performance Saver Color"],
                Callback = function(Value)
                    Config["Main Settings"]["Performance Saver Color"] = Value
                end
            })
        end

        Main_Settings:Dropdown({
            Name = "Money Break Method",
            Flag = "Main/Farming/Main_Settings/Money Break Method",
            Items = { "Rejoin", "Wait A Long Time" },
            Default = Config["Main Settings"]["Money Break Method"],
            Callback = function(Value)
                Config["Main Settings"]["Money Break Method"] = Value
            end
        })

        local JoinBtn = Main_Settings:Button()
        JoinBtn:Add("Join Console Servers", function()
            South_Bronx:Join_Console_Servers(false)
        end)
        if game.PlaceId == 15124180230 then
            JoinBtn:Add("Join New Console Server", function()
                South_Bronx:Join_Console_Servers(true)
            end)
        end
    end

    do -- Goal Settings (Side 1)
        local Goal_Settings = MainPage:Section({ Name = "Goal Settings", Side = 1 })

        local Goal_Progress_Label = BindLabel(Goal_Settings:Label("Goal Progress: (N/A)/(N/A)"))

        Goal_Settings:Toggle({
            Name = "Enabled",
            Flag = "Main/Farming/Goal_Settings/Enabled",
            Default = Config["Goal Settings"]["Enabled"],
            Callback = function(Value)
                Config["Goal Settings"]["Enabled"] = Value
            end
        })

        local Target_Amount_Slider = Goal_Settings:Slider({
            Name = "Target Amount",
            Flag = "Main/Farming/Goal_Settings/Target Amount Slider",
            Suffix = " dollars",
            Min = 0,
            Max = 1750000,
            Decimals = 1000,
            Default = Config["Goal Settings"]["Target Amount"],
            Callback = function(Value)
                Config["Goal Settings"]["Target Amount"] = Value
            end
        })

        Goal_Settings:Textbox({
            Name = "Target Amount",
            Flag = "Main/Farming/Goal_Settings/Target Amount Textbox",
            Placeholder = "Target Amount",
            Default = tostring(Config["Goal Settings"]["Target Amount"]),
            Callback = function(Value)
                Value = tonumber(Value)
                if not Value then return end
                if Target_Amount_Slider and Target_Amount_Slider.Set then
                    Target_Amount_Slider:Set(Value)
                end
            end
        })

        table.insert(Threads, task.spawn(LPH_NO_VIRTUALIZE(function()
            while task.wait() do
                Goal_Progress_Label.Set(string.format("Goal Progress: ($%s)/($%s)", Comma_Value(Money()), Comma_Value(Config["Goal Settings"]["Target Amount"])))
            end
        end)))
    end

    do -- Statistics (Side 2)
        local Statistics = MainPage:Section({ Name = "Statistics", Side = 2 })

        local Labels = {
            ["Times Rejoined"] = { BindLabel(Statistics:Label("🔁 | Times Rejoined : ")), "🔁 | Times Rejoined : " },
            ["Runtime"] = { BindLabel(Statistics:Label("⏰ | Runtime : ")), "⏰ | Runtime : " },
            ["Cash Made"] = { BindLabel(Statistics:Label("💸 | Cash Made : ")), "💸 | Cash Made : " },
            ["Casinos Robbed"] = { BindLabel(Statistics:Label("♠️ | Casinos Robbed : ")), "♠️ | Casinos Robbed : " },
            ["Cars Robbed"] = { BindLabel(Statistics:Label("🚗 | Cars Robbed : ")), "🚗 | Cars Robbed : " },
            ["Stores Robbed"] = { BindLabel(Statistics:Label("🛒 | Stores Robbed : ")), "🛒 | Stores Robbed : " },
            ["Chips Fed"] = { BindLabel(Statistics:Label("🍟 | Chips Fed : ")), "🍟 | Chips Fed : " },
            ["Cards Swiped"] = { BindLabel(Statistics:Label("💳 | Cards Swiped: ")), "💳 | Cards Swiped: " },
            ["Marshmallows Sold"] = { BindLabel(Statistics:Label("🍬 | Marshmallows Sold : ")), "🍬 | Marshmallows Sold : " },
        }

        table.insert(Connections, RunService.RenderStepped:Connect(LPH_NO_VIRTUALIZE(function()
            pcall(function()
                for Name, Table in next, Labels do
                    if Name == "Runtime" then
                        Table[1].Set(Table[2] .. Format_Time(Config.Statistics[Name]))
                    elseif Name == "Cash Made" then
                        local prefix = Config.Statistics[Name] >= 0 and "$" or "-$"
                        Table[1].Set(Table[2] .. prefix .. Comma_Value(math.abs(Config.Statistics[Name])))
                    else
                        Table[1].Set(Table[2] .. Config.Statistics[Name])
                    end
                end
            end)
        end)))
    end

    do -- Money Sender (Side 2)
        local Money_Sender = MainPage:Section({ Name = "Money Sender", Side = 2 })

        Money_Sender:Toggle({
            Name = "Enabled",
            Flag = "Main/Farming/Money_Sender/Enabled",
            Default = Config["Money Sender"]["Enabled"],
            Callback = function(Value)
                Config["Money Sender"]["Enabled"] = Value
            end
        })

        Money_Sender:Textbox({
            Name = "Target Username",
            Flag = "Main/Farming/Money_Sender/Target Username Textbox",
            Placeholder = "Target Username",
            Default = tostring(Config["Money Sender"]["Target Username"]),
            Callback = function(Value)
                Config["Money Sender"]["Target Username"] = Value
            end
        })

        local Money_Sender_Slider = Money_Sender:Slider({
            Name = "Send Amount",
            Flag = "Main/Farming/Money_Sender/Send Amount Slider",
            Suffix = " dollars",
            Min = 0,
            Max = 20000,
            Decimals = 100,
            Default = Config["Money Sender"]["Send Amount"] or 20000,
            Callback = function(Value)
                Config["Money Sender"]["Send Amount"] = Value
            end
        })

        Money_Sender:Textbox({
            Name = "Send Amount",
            Flag = "Main/Farming/Money_Sender/Send Amount Textbox",
            Placeholder = "Send Amount",
            Default = tostring(Config["Money Sender"]["Send Amount"] or 20000),
            Callback = function(Value)
                Value = tonumber(Value)
                if not Value then return end
                if Money_Sender_Slider and Money_Sender_Slider.Set then
                    Money_Sender_Slider:Set(Value)
                end
            end
        })

        local TestBtn = Money_Sender:Button()
        TestBtn:Add("Test Money Sender", South_Bronx.Send_Money)
    end

    do -- Webhook Settings (Side 2)
        local Webhook_Settings = MainPage:Section({ Name = "Webhook Settings", Side = 2 })

        Webhook_Settings:Toggle({
            Name = "Send Webhooks",
            Flag = "Main/Farming/Webhook_Settings/Enabled",
            Default = Config["Webhook Settings"]["Send Webhooks"],
            Callback = function(Value)
                Config["Webhook Settings"]["Send Webhooks"] = Value
            end
        })

        Webhook_Settings:Slider({
            Name = "Webhook Intervals",
            Flag = "Main/Farming/Webhook_Settings/Webhook Intervals",
            Suffix = "m",
            Min = 1,
            Max = 10,
            Decimals = 1,
            Default = Config["Webhook Settings"]["Webhook Intervals"],
            Callback = function(Value)
                Config["Webhook Settings"]["Webhook Intervals"] = Value
            end
        })

        Webhook_Settings:Textbox({
            Name = "Webhook URL",
            Flag = "Main/Farming/Webhook_Settings/Webhook URL",
            Placeholder = "Webhook URL",
            Default = Config["Webhook Settings"]["Webhook URL"],
            Callback = function(Value)
                Config["Webhook Settings"]["Webhook URL"] = Value
            end
        })

        local HookBtn = Webhook_Settings:Button()
        HookBtn:Add("Send Test Webhook", South_Bronx.Send_Statistics_Webhook)
    end

    -- open first page
    pcall(function()
        if MainPage.Turn then
            MainPage:Turn(true)
        end
    end)
end

South_Bronx:Play_Classic_Notification("https://discord.gg/zenithub")

ZenithLibrary = getgenv().ZenithLibrary or Library
Script_Loaded = true
