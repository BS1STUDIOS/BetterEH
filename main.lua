-- =============================================
-- AZIC HUB V4.1 - TEAM EDITION
-- =============================================

-- ===== WINDUI =====
local _version = "1.6.66"
local WindUI = loadstring(game:HttpGet(
    "https://github.com/Footagesus/WindUI/releases/download/" .. _version .. "/main.lua"
))()

-- ===== SERVICES =====
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Camera = workspace.CurrentCamera
local LocalPlayer = Players.LocalPlayer
local UserInputService = game:GetService("UserInputService")
local Lighting = game:GetService("Lighting")
local VirtualInputManager = game:GetService("VirtualInputManager")
local CoreGui = game:GetService("CoreGui")

-- =============================================
-- VARIABLEN
-- =============================================

local Aimlock = false
local FOV = 120
local TargetPart = "Head"
local AimSpeed = 50
local AimKey = Enum.KeyCode.E

-- ESP
local ESPEnabled = false
local TracersEnabled = false
local BoxESPEnabled = false
local NameESPEnabled = false
local HealthESPEnabled = false
local TeamCheckEnabled = true
local WallCheckEnabled = true
local TriggerBotEnabled = false
local TriggerBotDelay = 0.001
local FOVVisible = true
local ChamsEnabled = false
local FOVCircleFilled = false
local AimbotFOVColor = Color3.fromRGB(255, 255, 255)

-- AIM
local InstantAimlock = false
local LegitAimlock = false
local TriggerBotPS = false
local MaxTargets = 1

-- ESP
local ESPBoxes = {}
local ESPNames = {}
local ESPHealth = {}
local Tracers = {}
local Chams = {}
local ESPColor = Color3.fromRGB(255, 0, 0)

-- SKY
local CurrentSkyType = "Default"

-- =============================================
-- TEAM SYSTEM
-- =============================================

_G.TeamList = _G.TeamList or {}
_G.TeamCheckEnabled = _G.TeamCheckEnabled or false
_G.ShowCircle = _G.ShowCircle ~= false
_G.TeamRadius = _G.TeamRadius or 3
_G.TeamColor = _G.TeamColor or Color3.fromRGB(0, 255, 0)

local ShowTeamWithCircle = false
local CircleRadius = 8

local FootCircle = nil
local TeamRings = {}

-- =============================================
-- WINDOW
-- =============================================

local Window = WindUI:CreateWindow({
    Title = "BETTER EH",
    Icon = "crosshair",
    Author = "by BS STUDIO",
    Folder = "AZIC",
    Size = UDim2.fromOffset(620, 550),
    Transparent = true,
    Theme = "Red",
})

-- =============================================
-- TABS
-- =============================================

local AimTab = Window:Tab({
    Title = "Aimlock",
    Icon = "crosshair"
})

local ESPTab = Window:Tab({
    Title = "ESP",
    Icon = "eye"
})

local VisualTab = Window:Tab({
    Title = "Visuals",
    Icon = "monitor"
})

local TeamTab = Window:Tab({
    Title = "Team",
    Icon = "users"
})

local MiscTab = Window:Tab({
    Title = "Misc",
    Icon = "star"
})

-- =============================================
-- FOV CIRCLE
-- =============================================

local Circle = Drawing.new("Circle")
Circle.Visible = FOVVisible
Circle.Color = Color3.fromRGB(255, 255, 255)
Circle.Thickness = 2
Circle.NumSides = 100
Circle.Filled = false
Circle.Transparency = 1
Circle.Radius = FOV

RunService.RenderStepped:Connect(function()
    Circle.Position = Vector2.new(
        Camera.ViewportSize.X / 2,
        Camera.ViewportSize.Y / 2
    )

    Circle.Radius = FOV
    Circle.Color = AimbotFOVColor
    Circle.Visible = FOVVisible
    Circle.Filled = FOVCircleFilled
    Circle.Transparency = FOVCircleFilled and 0.3 or 1
end)

-- =============================================
-- TEAM CIRCLE
-- =============================================

FootCircle = Instance.new("Part")
FootCircle.Name = "FootCircle"
FootCircle.Shape = Enum.PartType.Cylinder
FootCircle.Size = Vector3.new(
    0.2,
    CircleRadius * 2,
    CircleRadius * 2
)
FootCircle.Color = Color3.fromRGB(0, 170, 255)
FootCircle.Material = Enum.Material.Neon
FootCircle.Transparency = _G.ShowCircle and 0.35 or 1
FootCircle.Anchored = true
FootCircle.CanCollide = false
FootCircle.CanTouch = false
FootCircle.CanQuery = false

FootCircle.CFrame = CFrame.Angles(
    0,
    0,
    math.rad(90)
)

FootCircle.Parent = workspace

-- =============================================
-- TEAM RING FUNKTION
-- =============================================

function UpdateAllRings()

    for player, ring in pairs(TeamRings) do
        if ring then
            ring:Destroy()
        end
    end

    TeamRings = {}

    if not _G.TeamCheckEnabled then
        return
    end

    if not _G.ShowCircle then
        return
    end

    for _, player in ipairs(_G.TeamList) do

        if typeof(player) == "Instance" and player:IsA("Player") then

            if player ~= LocalPlayer then

                local Character = workspace:FindFirstChild(player.Name)

                if Character then

                    local RootPart = Character:FindFirstChild("HumanoidRootPart")

                    if RootPart then

                        local Ring = Instance.new("Part")
                        Ring.Name = "TeamRing_" .. player.Name
                        Ring.Shape = Enum.PartType.Cylinder

                        Ring.Size = Vector3.new(
                            0.2,
                            _G.TeamRadius * 2,
                            _G.TeamRadius * 2
                        )

                        Ring.Color = _G.TeamColor
                        Ring.Material = Enum.Material.Neon
                        Ring.Transparency = 0.35
                        Ring.Anchored = true
                        Ring.CanCollide = false
                        Ring.CanTouch = false
                        Ring.CanQuery = false

                        Ring.CFrame =
                            CFrame.new(
                                RootPart.Position.X,
                                RootPart.Position.Y - 3,
                                RootPart.Position.Z
                            )
                            *
                            CFrame.Angles(
                                0,
                                0,
                                math.rad(90)
                            )

                        Ring.Parent = workspace

                        TeamRings[player] = Ring
                    end
                end
            end
        end
    end
end

-- =============================================
-- TEAM RING UPDATE
-- =============================================

RunService.RenderStepped:Connect(function()

    if not _G.TeamCheckEnabled then
        return
    end

    if not _G.ShowCircle then
        return
    end

    for player, ring in pairs(TeamRings) do

        if ring and ring.Parent then

            local Character = workspace:FindFirstChild(player.Name)

            if Character then

                local RootPart = Character:FindFirstChild("HumanoidRootPart")

                if RootPart then

                    ring.CFrame =
                        CFrame.new(
                            RootPart.Position.X,
                            RootPart.Position.Y - 3,
                            RootPart.Position.Z
                        )
                        *
                        CFrame.Angles(
                            0,
                            0,
                            math.rad(90)
                        )

                    ring.Size = Vector3.new(
                        0.2,
                        _G.TeamRadius * 2,
                        _G.TeamRadius * 2
                    )

                    ring.Color = _G.TeamColor
                    ring.Transparency = 0.35

                else
                    ring.Transparency = 1
                end

            else
                ring.Transparency = 1
            end
        end
    end
end)

-- =============================================
-- OWN CIRCLE UPDATE
-- =============================================

RunService.RenderStepped:Connect(function()

    local Character = LocalPlayer.Character

    if not Character then
        FootCircle.Transparency = 1
        return
    end

    local RootPart = Character:FindFirstChild("HumanoidRootPart")

    if not RootPart then
        FootCircle.Transparency = 1
        return
    end

    FootCircle.Size = Vector3.new(
        0.2,
        CircleRadius * 2,
        CircleRadius * 2
    )

    FootCircle.Transparency = _G.ShowCircle and 0.35 or 1

    FootCircle.CFrame =
        CFrame.new(
            RootPart.Position.X,
            RootPart.Position.Y - 3,
            RootPart.Position.Z
        )
        *
        CFrame.Angles(
            0,
            0,
            math.rad(90)
        )
end)

-- =============================================
-- ADD PLAYERS IN CIRCLE TO TEAM
-- =============================================

function AddPlayersInCircleToTeam()

    local MyCharacter = LocalPlayer.Character

    if not MyCharacter then
        return
    end

    local MyRootPart = MyCharacter:FindFirstChild("HumanoidRootPart")

    if not MyRootPart then
        return
    end

    for _, Player in ipairs(Players:GetPlayers()) do

        if Player ~= LocalPlayer then

            local Character = workspace:FindFirstChild(Player.Name)

            if Character then

                local OtherRootPart =
                    Character:FindFirstChild("HumanoidRootPart")

                if OtherRootPart then

                    local Distance =
                        (OtherRootPart.Position - MyRootPart.Position).Magnitude

                    if Distance <= CircleRadius then

                        local AlreadyInTeam = false

                        for _, TeamPlayer in ipairs(_G.TeamList) do
                            if TeamPlayer == Player then
                                AlreadyInTeam = true
                                break
                            end
                        end

                        if not AlreadyInTeam then
                            table.insert(_G.TeamList, Player)
                        end
                    end
                end
            end
        end
    end

    UpdateAllRings()

    WindUI:Notify({
        Title = "Team",
        Content = "Spieler im Circle wurden zum Team hinzugefügt.",
        Duration = 3
    })
end

-- =============================================
-- HILFSFUNKTIONEN
-- =============================================

local function IsVisible(Target)

    if not WallCheckEnabled then
        return true
    end

    local Origin = Camera.CFrame.Position
    local Direction = (Target.Position - Origin).Unit * 5000

    local Params = RaycastParams.new()
    Params.FilterType = Enum.RaycastFilterType.Blacklist
    Params.FilterDescendantsInstances = {
        LocalPlayer.Character
    }
    Params.IgnoreWater = true

    local Result = workspace:Raycast(
        Origin,
        Direction,
        Params
    )

    if Result then
        return Result.Instance:IsDescendantOf(Target.Parent)
    end

    return true
end

local function IsEnemy(player)

    if not TeamCheckEnabled then
        return true
    end

    for _, teamPlayer in pairs(_G.TeamList) do

        if teamPlayer == player then
            return false
        end
    end

    if LocalPlayer.Team and player.Team then
        return LocalPlayer.Team ~= player.Team
    end

    return true
end

-- =============================================
-- SKY PRESETS
-- =============================================

local SkyPresets = {

    Default = {
        SkyboxBk = "rbxassetid://6444884337",
        SkyboxDn = "rbxassetid://6444884337",
        SkyboxFt = "rbxassetid://6444884337",
        SkyboxLf = "rbxassetid://6444884337",
        SkyboxRt = "rbxassetid://6444884337",
        SkyboxUp = "rbxassetid://6444884337",
        MoonTextureId = "rbxassetid://6444320592",
        SunTextureId = "rbxassetid://6196665106",
        MoonAngularSize = 11,
        SunAngularSize = 11,
        StarCount = 3000,
    },

    Aurora = {
        SkyboxBk = "rbxassetid://128600713462148",
        SkyboxDn = "rbxassetid://129205524771926",
        SkyboxFt = "rbxassetid://91295549823939",
        SkyboxLf = "rbxassetid://78049621027692",
        SkyboxRt = "rbxassetid://97339481871314",
        SkyboxUp = "rbxassetid://85412515491070",
        MoonTextureId = "rbxassetid://6444320592",
        SunTextureId = "rbxassetid://6196665106",
        MoonAngularSize = 11,
        SunAngularSize = 11,
        StarCount = 3000,
    },

    Moonlight = {
        SkyboxBk = "rbxassetid://116261899350523",
        SkyboxDn = "rbxassetid://92257816837512",
        SkyboxFt = "rbxassetid://108326981730305",
        SkyboxLf = "rbxassetid://131834280163741",
        SkyboxRt = "rbxassetid://99525277797873",
        SkyboxUp = "rbxassetid://125425274451894",
        MoonTextureId = "rbxassetid://6444320592",
        SunTextureId = "rbxassetid://6196665106",
        MoonAngularSize = 11,
        SunAngularSize = 11,
        StarCount = 3000,
        CelestialBodiesShown = 3,
    },

    Orange = {
        SkyboxBk = "rbxassetid://75806894209584",
        SkyboxDn = "rbxassetid://88955070832523",
        SkyboxFt = "rbxassetid://137588397191887",
        SkyboxLf = "rbxassetid://124955584991258",
        SkyboxRt = "rbxassetid://140343245463200",
        SkyboxUp = "rbxassetid://134383800716949",
        MoonTextureId = "rbxassetid://6444320592",
        SunTextureId = "rbxassetid://6196665106",
        MoonAngularSize = 11,
        SunAngularSize = 11,
        StarCount = 3000,
        CelestialBodiesShown = 3,
    },

    Pink = {
        SkyboxBk = "rbxassetid://12635309703",
        SkyboxDn = "rbxassetid://12635311686",
        SkyboxFt = "rbxassetid://12635312870",
        SkyboxLf = "rbxassetid://12635313718",
        SkyboxRt = "rbxassetid://12635315817",
        SkyboxUp = "rbxassetid://12635316856",
        MoonTextureId = "rbxassetid://1345054856",
        SunTextureId = "rbxasset://sky/sun.jpg",
        MoonAngularSize = 11,
        SunAngularSize = 11,
        StarCount = 3000,
        CelestialBodiesShown = 3,
    },

    Universe = {
        SkyboxBk = "rbxassetid://600830446",
        SkyboxDn = "rbxassetid://600831635",
        SkyboxFt = "rbxassetid://600832720",
        SkyboxLf = "rbxassetid://600886090",
        SkyboxRt = "rbxassetid://600833862",
        SkyboxUp = "rbxassetid://600835177",
        MoonTextureId = "rbxasset://sky/moon.jpg",
        SunTextureId = "rbxasset://sky/sun.jpg",
        MoonAngularSize = 11,
        SunAngularSize = 11,
        StarCount = 3000,
        CelestialBodiesShown = 3,
    },

    Aesthetic = {
        SkyboxBk = "rbxassetid://15983968922",
        SkyboxDn = "rbxassetid://15983966825",
        SkyboxFt = "rbxassetid://15983965025",
        SkyboxLf = "rbxassetid://15983967420",
        SkyboxRt = "rbxassetid://15983966246",
        SkyboxUp = "rbxassetid://15983964246",
        MoonTextureId = "rbxasset://sky/moon.jpg",
        SunTextureId = "rbxasset://sky/sun.jpg",
        MoonAngularSize = 11,
        SunAngularSize = 11,
        StarCount = 3000,
        CelestialBodiesShown = 3,
    },

    Space = {
        SkyboxBk = "http://www.roblox.com/asset/?id=166509999",
        SkyboxDn = "http://www.roblox.com/asset/?id=166510057",
        SkyboxFt = "http://www.roblox.com/asset/?id=166510116",
        SkyboxLf = "http://www.roblox.com/asset/?id=166510092",
        SkyboxRt = "http://www.roblox.com/asset/?id=166510131",
        SkyboxUp = "http://www.roblox.com/asset/?id=166510114",
        MoonTextureId = "rbxasset://sky/moon.jpg",
        SunTextureId = "rbxasset://sky/sun.jpg",
        MoonAngularSize = 11,
        SunAngularSize = 11,
        StarCount = 3000,
        CelestialBodiesShown = 3,
    },
}

local function SetSky(skyName)

    local preset = SkyPresets[skyName]

    if not preset then
        return
    end

    for _, v in pairs(Lighting:GetChildren()) do
        if v:IsA("Sky") then
            v:Destroy()
        end
    end

    local sky = Instance.new("Sky")
    sky.Name = skyName .. "Sky"

    for prop, value in pairs(preset) do
        sky[prop] = value
    end

    sky.Parent = Lighting
    CurrentSkyType = skyName
end

local function ResetSky()
    SetSky("Default")
end

-- =============================================
-- GET TARGETS
-- =============================================

local function GetTargets()

    local Targets = {}

    for _, Player in pairs(Players:GetPlayers()) do

        if Player ~= LocalPlayer
            and Player.Character
            and Player.Character:FindFirstChild(TargetPart)
            and Player.Character:FindFirstChild("Humanoid")
            and Player.Character.Humanoid.Health > 0
            and IsEnemy(Player) then

            local Part = Player.Character[TargetPart]

            if IsVisible(Part) then

                local Pos, Visible =
                    Camera:WorldToViewportPoint(Part.Position)

                if Visible then

                    local Distance =
                        (
                            Vector2.new(Pos.X, Pos.Y)
                            -
                            Vector2.new(
                                Camera.ViewportSize.X / 2,
                                Camera.ViewportSize.Y / 2
                            )
                        ).Magnitude

                    if Distance <= FOV then

                        table.insert(
                            Targets,
                            {
                                Part = Part,
                                Distance = Distance,
                                Player = Player
                            }
                        )
                    end
                end
            end
        end
    end

    table.sort(
        Targets,
        function(a, b)
            return a.Distance < b.Distance
        end
    )

    return Targets
end

-- =============================================
-- AIM
-- =============================================

local function AimAtTargets(Targets)

    if #Targets == 0 then
        return
    end

    local target = Targets[1]

    if not target or not target.Part then
        return
    end

    local targetPos = target.Part.Position
    local currentCF = Camera.CFrame
    local targetCF = CFrame.new(
        currentCF.Position,
        targetPos
    )

    if InstantAimlock then

        Camera.CFrame = targetCF

    elseif LegitAimlock then

        if AimSpeed > 0 then

            local relative =
                currentCF:ToObjectSpace(targetCF)

            local angles = Vector3.new(
                math.atan2(
                    -relative.LookVector.Y,
                    relative.LookVector.Z
                ),
                math.atan2(
                    relative.LookVector.X,
                    relative.LookVector.Z
                ),
                0
            )

            local maxAngle =
                math.rad(AimSpeed * 0.1)

            local clampedAngles = Vector3.new(
                math.clamp(
                    angles.X,
                    -maxAngle,
                    maxAngle
                ),
                math.clamp(
                    angles.Y,
                    -maxAngle,
                    maxAngle
                ),
                0
            )

            Camera.CFrame =
                currentCF *
                CFrame.fromEulerAnglesXYZ(
                    clampedAngles.X,
                    clampedAngles.Y,
                    0
                )

        else
            Camera.CFrame = targetCF
        end
    end
end

-- =============================================
-- TRIGGERBOT
-- =============================================

local lastShot = 0

local function TriggerBot()

    if not (TriggerBotEnabled or TriggerBotPS) then
        return
    end

    local targets = GetTargets()

    if #targets == 0 then
        return
    end

    if tick() - lastShot < TriggerBotDelay then
        return
    end

    -- PC / Maus
    if TriggerBotEnabled then
        VirtualInputManager:SendMouseButtonEvent(
            0,
            0,
            0,
            true,
            game,
            0
        )

        task.wait(0.001)

        VirtualInputManager:SendMouseButtonEvent(
            0,
            0,
            0,
            false,
            game,
            0
        )
    end

    -- PlayStation / R2
    if TriggerBotPS then
        VirtualInputManager:SendGamepadButtonEvent(
            Enum.UserInputType.GamepadButtonR2,
            0,
            true,
            game
        )

        task.wait(0.001)

        VirtualInputManager:SendGamepadButtonEvent(
            Enum.UserInputType.GamepadButtonR2,
            0,
            false,
            game
        )
    end

    lastShot = tick()
end

-- =============================================
-- RENDER LOOP
-- =============================================

RunService.RenderStepped:Connect(function()

    if InstantAimlock or LegitAimlock then

        local Targets = GetTargets()

        if #Targets > 0 then
            AimAtTargets(Targets)
        end
    end

    TriggerBot()
end)

-- =============================================
-- KEYBINDS
-- =============================================

UserInputService.InputBegan:Connect(function(input)

    if input.KeyCode == AimKey then

        Aimlock = not Aimlock

        WindUI:Notify({
            Title = "Aimlock",
            Content = Aimlock and "Enabled" or "Disabled",
            Duration = 2
        })
    end

    if input.KeyCode == Enum.KeyCode.Insert then
        Window:Toggle()
    end
end)

-- =============================================
-- ESP CLEANUP
-- =============================================

local function CleanupESP()

    for _, box in pairs(ESPBoxes) do
        box:Remove()
    end

    for _, name in pairs(ESPNames) do
        name:Remove()
    end

    for _, health in pairs(ESPHealth) do
        health:Remove()
    end

    for _, tracer in pairs(Tracers) do
        tracer:Remove()
    end

    for _, cham in pairs(Chams) do
        cham:Destroy()
    end

    ESPBoxes = {}
    ESPNames = {}
    ESPHealth = {}
    Tracers = {}
    Chams = {}
end

-- =============================================
-- ESP UPDATE
-- =============================================

local function UpdateESP()

    if not ESPEnabled and not TracersEnabled and not ChamsEnabled then

        for _, box in pairs(ESPBoxes) do
            box.Visible = false
        end

        for _, name in pairs(ESPNames) do
            name.Visible = false
        end

        for _, health in pairs(ESPHealth) do
            health.Visible = false
        end

        for _, tracer in pairs(Tracers) do
            tracer.Visible = false
        end

        for _, cham in pairs(Chams) do
            cham.Enabled = false
        end

        return
    end

    for _, player in pairs(Players:GetPlayers()) do

        if player ~= LocalPlayer
            and player.Character
            and player.Character:FindFirstChild("HumanoidRootPart")
            and player.Character:FindFirstChild("Humanoid")
            and player.Character.Humanoid.Health > 0
            and IsEnemy(player) then

            local root = player.Character.HumanoidRootPart
            local humanoid = player.Character.Humanoid

            local pos, onScreen =
                Camera:WorldToViewportPoint(root.Position)

            if onScreen then

                -- BOX
                if ESPEnabled and BoxESPEnabled then

                    local box = ESPBoxes[player]

                    if not box then

                        box = Drawing.new("Square")

                        box.Visible = false
                        box.Color = ESPColor
                        box.Thickness = 2
                        box.Filled = false

                        ESPBoxes[player] = box
                    end

                    local size = Vector2.new(
                        2000 / pos.Z,
                        3000 / pos.Z
                    )

                    box.Size = size

                    box.Position = Vector2.new(
                        pos.X - size.X / 2,
                        pos.Y - size.Y / 2
                    )

                    box.Color = ESPColor
                    box.Visible = true
                end

                -- NAME
                if ESPEnabled and NameESPEnabled then

                    local name = ESPNames[player]

                    if not name then

                        name = Drawing.new("Text")

                        name.Visible = false
                        name.Color = Color3.new(1, 1, 1)
                        name.Size = 14
                        name.Center = true
                        name.Outline = true
                        name.Text = player.Name

                        ESPNames[player] = name
                    end

                    name.Position = Vector2.new(
                        pos.X,
                        pos.Y - 40
                    )

                    name.Text = player.Name
                    name.Visible = true
                end

                -- HEALTH
                if ESPEnabled and HealthESPEnabled then

                    local health = ESPHealth[player]

                    if not health then

                        health = Drawing.new("Text")

                        health.Visible = false
                        health.Size = 12
                        health.Center = true
                        health.Outline = true

                        ESPHealth[player] = health
                    end

                    health.Text =
                        math.floor(humanoid.Health)
                        .. "/"
                        .. math.floor(humanoid.MaxHealth)

                    health.Position = Vector2.new(
                        pos.X,
                        pos.Y - 25
                    )

                    local hp =
                        humanoid.Health /
                        humanoid.MaxHealth

                    health.Color = Color3.new(
                        1 - hp,
                        hp,
                        0
                    )

                    health.Visible = true
                end

                -- TRACERS
                if TracersEnabled then

                    local tracer = Tracers[player]

                    if not tracer then

                        tracer = Drawing.new("Line")

                        tracer.Visible = false
                        tracer.Color = ESPColor
                        tracer.Thickness = 1

                        Tracers[player] = tracer
                    end

                    tracer.From = Vector2.new(
                        Camera.ViewportSize.X / 2,
                        Camera.ViewportSize.Y
                    )

                    tracer.To = Vector2.new(
                        pos.X,
                        pos.Y
                    )

                    tracer.Color = ESPColor
                    tracer.Visible = true
                end

                -- CHAMS
                if ChamsEnabled then

                    local cham = Chams[player]

                    if not cham then

                        cham = Instance.new("Highlight")

                        cham.Name = "ESPChams"
                        cham.FillColor = ESPColor
                        cham.FillTransparency = 0.5
                        cham.OutlineColor = Color3.new(1, 1, 1)
                        cham.OutlineTransparency = 0

                        cham.Parent = player.Character

                        Chams[player] = cham
                    end

                    cham.Enabled = true
                    cham.FillColor = ESPColor
                end

            else

                if ESPBoxes[player] then
                    ESPBoxes[player].Visible = false
                end

                if ESPNames[player] then
                    ESPNames[player].Visible = false
                end

                if ESPHealth[player] then
                    ESPHealth[player].Visible = false
                end

                if Tracers[player] then
                    Tracers[player].Visible = false
                end

                if Chams[player] then
                    Chams[player].Enabled = false
                end
            end

        else

            if ESPBoxes[player] then
                ESPBoxes[player].Visible = false
            end

            if ESPNames[player] then
                ESPNames[player].Visible = false
            end

            if ESPHealth[player] then
                ESPHealth[player].Visible = false
            end

            if Tracers[player] then
                Tracers[player].Visible = false
            end

            if Chams[player] then
                Chams[player]:Destroy()
                Chams[player] = nil
            end
        end
    end
end

RunService.RenderStepped:Connect(UpdateESP)

-- =============================================
-- PLAYER REMOVING
-- =============================================

Players.PlayerRemoving:Connect(function(player)

    if ESPBoxes[player] then
        ESPBoxes[player]:Remove()
    end

    if ESPNames[player] then
        ESPNames[player]:Remove()
    end

    if ESPHealth[player] then
        ESPHealth[player]:Remove()
    end

    if Tracers[player] then
        Tracers[player]:Remove()
    end

    if Chams[player] then
        Chams[player]:Destroy()
    end

    ESPBoxes[player] = nil
    ESPNames[player] = nil
    ESPHealth[player] = nil
    Tracers[player] = nil
    Chams[player] = nil

    -- Aus Team entfernen
    for i = #_G.TeamList, 1, -1 do

        if _G.TeamList[i] == player then
            table.remove(_G.TeamList, i)
        end
    end

    UpdateAllRings()
end)

-- =============================================
-- AIM TAB
-- =============================================

AimTab:Toggle({
    Title = "Aimlock",
    Value = false,

    Callback = function(v)
        Aimlock = v
    end
})

AimTab:Toggle({
    Title = "Instant Aimlock",
    Value = false,

    Callback = function(v)

        InstantAimlock = v

        if v then
            LegitAimlock = false
        end
    end
})

AimTab:Toggle({
    Title = "Legit Aimlock",
    Value = false,

    Callback = function(v)

        LegitAimlock = v

        if v then
            InstantAimlock = false
        end
    end
})

AimTab:Slider({
    Title = "FOV Size",

    Value = {
        Min = 10,
        Max = 500,
        Default = 120
    },

    Step = 1,

    Callback = function(v)
        FOV = v
    end
})

AimTab:Slider({
    Title = "Aim Speed (0 = instant)",

    Value = {
        Min = 0,
        Max = 200,
        Default = 50
    },

    Step = 1,

    Callback = function(v)
        AimSpeed = v
    end
})

AimTab:Dropdown({
    Title = "Target Part",

    Values = {
        "Head",
        "HumanoidRootPart"
    },

    Value = "Head",

    Callback = function(v)
        TargetPart = v
    end
})

AimTab:Keybind({
    Title = "Aimlock Key",
    Value = AimKey,

    Callback = function(v)
        AimKey = v
    end
})

AimTab:Toggle({
    Title = "Show FOV Circle",
    Value = true,

    Callback = function(v)
        FOVVisible = v
    end
})

AimTab:Toggle({
    Title = "Filled FOV",
    Value = false,

    Callback = function(v)
        FOVCircleFilled = v
    end
})

AimTab:Toggle({
    Title = "Team Check",
    Value = true,

    Callback = function(v)
        TeamCheckEnabled = v
    end
})

AimTab:Toggle({
    Title = "Wall Check",
    Value = true,

    Callback = function(v)
        WallCheckEnabled = v
    end
})

-- =============================================
-- TRIGGERBOT
-- =============================================

AimTab:Toggle({
    Title = "Trigger Bot (PC)",
    Value = false,

    Callback = function(v)
        TriggerBotEnabled = v
    end
})

AimTab:Toggle({
    Title = "Trigger Bot PS (R2)",
    Value = false,

    Callback = function(v)
        TriggerBotPS = v
    end
})

AimTab:Slider({
    Title = "Trigger Delay",

    Value = {
        Min = 0.001,
        Max = 0.5,
        Default = 0.001
    },

    Step = 0.001,

    Callback = function(v)
        TriggerBotDelay = v
    end
})

-- =============================================
-- ESP TAB
-- =============================================

ESPTab:Toggle({
    Title = "Enable ESP",
    Value = false,

    Callback = function(v)

        ESPEnabled = v

        if not v then
            CleanupESP()
        end
    end
})

ESPTab:Toggle({
    Title = "Box ESP",
    Value = false,

    Callback = function(v)
        BoxESPEnabled = v
    end
})

ESPTab:Toggle({
    Title = "Name ESP",
    Value = false,

    Callback = function(v)
        NameESPEnabled = v
    end
})

ESPTab:Toggle({
    Title = "Health ESP",
    Value = false,

    Callback = function(v)
        HealthESPEnabled = v
    end
})

ESPTab:Toggle({
    Title = "Tracers",
    Value = false,

    Callback = function(v)
        TracersEnabled = v
    end
})

ESPTab:Toggle({
    Title = "Chams",
    Value = false,

    Callback = function(v)

        ChamsEnabled = v

        if not v then

            for _, cham in pairs(Chams) do
                cham:Destroy()
            end

            Chams = {}
        end
    end
})

ESPTab:Colorpicker({
    Title = "ESP Color",

    Value = Color3.fromRGB(
        255,
        0,
        0
    ),

    Callback = function(v)
        ESPColor = v
    end
})

-- =============================================
-- VISUAL TAB
-- =============================================

VisualTab:Dropdown({
    Title = "Sky Presets",

    Values = {
        "Default",
        "Moonlight",
        "Orange",
        "Aurora",
        "Space",
        "Universe",
        "Aesthetic",
        "Pink"
    },

    Value = "Default",

    Callback = function(v)
        SetSky(v)
    end
})

VisualTab:Button({
    Title = "Reset Sky",

    Callback = function()

        ResetSky()

        WindUI:Notify({
            Title = "Sky",
            Content = "Sky zurückgesetzt!",
            Duration = 2
        })
    end
})

VisualTab:Colorpicker({
    Title = "FOV Circle Farbe",

    Value = Color3.fromRGB(
        255,
        255,
        255
    ),

    Callback = function(v)
        AimbotFOVColor = v
    end
})

-- =============================================
-- TEAM TAB
-- =============================================

local ShowTeamRinge = true

TeamTab:Toggle({
    Title = "Show Circle",
    Value = true,

    Callback = function(v)

        _G.ShowCircle = v

        if FootCircle then

            FootCircle.Transparency =
                v and 0.35 or 1
        end
    end
})

TeamTab:Slider({
    Title = "Circle Radius",

    Value = {
        Min = 2,
        Max = 30,
        Default = 8
    },

    Step = 1,

    Callback = function(v)

        CircleRadius = v

        if FootCircle then

            FootCircle.Size = Vector3.new(
                0.2,
                CircleRadius * 2,
                CircleRadius * 2
            )
        end
    end
})

TeamTab:Toggle({
    Title = "Show Team with Circle",
    Value = false,

    Callback = function(v)

        ShowTeamWithCircle = v
    end
})

TeamTab:Button({
    Title = "Add to Team (Circle)",

    Callback = function()

        AddPlayersInCircleToTeam()
    end
})

TeamTab:Toggle({
    Title = "Team Check",
    Value = false,

    Callback = function(v)

        _G.TeamCheckEnabled = v

        if not v then

            _G.TeamList = {}

        end

        UpdateAllRings()
    end
})

TeamTab:Toggle({
    Title = "Show Team Ringe",
    Value = true,

    Callback = function(v)

        ShowTeamRinge = v

        UpdateAllRings()
    end
})

TeamTab:Slider({
    Title = "Team Ring Radius",

    Value = {
        Min = 1,
        Max = 8,
        Default = 3
    },

    Step = 1,

    Callback = function(v)

        _G.TeamRadius = v

        UpdateAllRings()
    end
})

TeamTab:Colorpicker({
    Title = "Team Ring Color",

    Value = Color3.fromRGB(
        0,
        255,
        0
    ),

    Callback = function(v)

        _G.TeamColor = v

        UpdateAllRings()
    end
})

TeamTab:Button({
    Title = "Reset Team",

    Callback = function()

        _G.TeamList = {}

        UpdateAllRings()

        WindUI:Notify({
            Title = "Team",
            Content = "Team wurde zurückgesetzt.",
            Duration = 3
        })
    end
})

TeamTab:Button({
    Title = "Show Team",

    Callback = function()

        if #_G.TeamList == 0 then

            WindUI:Notify({
                Title = "Team",
                Content = "Keine Teammitglieder vorhanden.",
                Duration = 3
            })

            return
        end

        local TeamText = "Team:\n"

        for _, Player in ipairs(_G.TeamList) do

            if typeof(Player) == "Instance"
                and Player:IsA("Player") then

                TeamText =
                    TeamText
                    .. Player.Name
                    .. "\n"
            end
        end

        WindUI:Notify({
            Title = "Team",
            Content = TeamText,
            Duration = 5
        })
    end
})

-- =============================================
-- MISC TAB
-- =============================================

MiscTab:Button({
    Title = "Rejoin / Server Hop",

    Callback = function()

        game:GetService(
            "TeleportService"
        ):Teleport(game.PlaceId)
    end
})

-- =============================================
-- CLEANUP TEAM RINGS
-- =============================================

Players.PlayerRemoving:Connect(function(player)

    if TeamRings[player] then

        TeamRings[player]:Destroy()
        TeamRings[player] = nil
    end
end)

-- =============================================
-- START
-- =============================================

print("=============================================")
print("AZIC HUB V4.1 - TEAM EDITION")
print("=============================================")
print("Aimlock | ESP | Visuals | Team | Misc")
print("Team Circle: ON")
print("Team Radius: 3")
print("=============================================")
