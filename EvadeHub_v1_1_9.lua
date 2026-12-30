local Chloex = loadstring(game:HttpGet("https://raw.githubusercontent.com/RillBoys/bolong.catui/refs/heads/main/b0lngUi.lua"))()
if not Chloex then
    warn("Bolong UI library failed to load.")
    return
end
-- ปิดป๊อปอัปของไลบรารี ยกเว้นข้อความของแท็บ Config (Save / Load / Delete / Auto Load)
local libNotify = Chloex.MakeNotify
Chloex.MakeNotify = function(self, cfg)
    if libNotify and type(cfg) == "table" and cfg.Description == "Config" then return libNotify(self, cfg) end
    return { Close = function() end }
end

local VERSION = "v1.1.6"
local ACCENT_COLOR = Color3.fromRGB(255, 255, 255)
if _G.EvadeOverhaulIsAlreadyRunning then
    return
end
_G.EvadeOverhaulIsAlreadyRunning = true

getgenv().ButtonGradients = getgenv().ButtonGradients or {
    Background = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 0, 0)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(70, 70, 70))
    }),
    Stroke = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 0, 0))
    })
}

local Window = Chloex:Window({
    Title = "BOLONG-HUB",
    Image = "84034353458936",
    Footer = "Evade Overhaul",
    Author = "Discord.gg/pWpgqVGxNK",
    Color = ACCENT_COLOR,
    Version = 1,
    Search = true,
    Folder = "BolongHub"
})
Window:InfoTab({
    Name = "Info",
    Icon = "info",
    SectionTitle = "Information",
    Banner = "79662603577585",
    BannerAspectRatio = 16/5,
    Version = VERSION,
    DiscordLink = "https://discord.gg/pWpgqVGxNK",
    DiscordName = "Community BolongHub",
    DiscordText = "Gabung untuk update & support.",
    DiscordDesc = "Made by 11rill — features: Killer & Survivor Hitbox/ESP, Auto Aim, Auto Generator, Killer Warn, Camera Veil, and many more.",
    CardsWidget = {{catwidget = "rbxassetid://117486345000318"}}
})

local WarningTab = Window:AddTab({Name = "Warning !", Icon = "alert-triangle"})
local WarningSection = WarningTab:AddSection("Warning !")
WarningSection:AddParagraph({
    Content = [[
[EN]
The script takes around 10 to 20 seconds to load before entering the game
You may experience lag when loading starts because Evade contains many cosmetics emotes and other assets
Thank you for your understanding and thank you to everyone using our script
Rill & Ruv
ruvlegacys
[ID]
Skrip ini membutuhkan waktu sekitar 10 hingga 20 detik untuk dimuat sebelum masuk ke dalam game
Kamu mungkin mengalami lag saat proses pemuatan dimulai karena Evade memiliki banyak cosmetics emotes dan aset lainnya
Terima kasih atas pengertian kalian dan terima kasih kepada semua orang yang menggunakan skrip kami
Rill & Ruv
ruvlegacys
]]
})

local MainTab = Window:AddTab({Name = "Main", Icon = "house"})
local AutoFarmTab = Window:AddTab({Name = "Auto Farm", Icon = "zap"})
local MovementTab = Window:AddTab({Name = "Movement", Icon = "footprints"})
Window.TechTab = Window:AddTab({Name = "Technic Skills", Icon = "star"})
local CombatTab = Window:AddTab({Name = "Combat", Icon = "swords"})
local VisualsTab = Window:AddTab({Name = "Visuals", Icon = "eye"})
local MiscTab = Window:AddTab({Name = "Misc", Icon = "settings"})
local ExtensionTab = Window:AddTab({Name = "Extension", Icon = "puzzle"})



local BolongCompat = {Options = {}}
local Options = BolongCompat.Options
function BolongCompat:Notify() end -- ปิด notification ของสคริปต์ (เหลือเฉพาะ Unlock All)

local FBM = {}
function FBM:AddButton(buttonName, frame, hidden) end

local function getSectionRoute(sourceName, sectionName)
    local source = tostring(sourceName or "")
    local lower = tostring(sectionName or ""):lower()
    if source == "Main" then
        return MainTab
    elseif source == "Visuals" then
        return VisualsTab
    elseif source == "AutoFarm" then
        return AutoFarmTab
    elseif source == "Combat" then
        return CombatTab
    elseif source == "Misc" then
        if lower == "minimap" then
            return MainTab
        elseif lower == "lag switchs" or lower == "auto carry" or lower == "strafe acceleration"
            or lower == "auto jump" or lower == "edge trimp" or lower == "front jump"
            or lower == "back jump" or lower == "infinity slide" or lower == "emote dash"
            or lower == "gravity & bounce modify"
            or lower:find("360 catch", 1, true) then
            return MovementTab
        end
        return MiscTab
    elseif source == "Technic" then
        return Window.TechTab
    elseif source == "Extension" then
        return ExtensionTab
    end
    return MiscTab
end

local function safeAddSection(tab, name)
    if not tab then return nil end
    local add = tab.AddSection
    if type(add) ~= "function" then return nil end
    local ok, section = pcall(add, tab, name, nil)
    if ok then return section end
    ok, section = pcall(add, tab, name)
    if ok then return section end
    return nil
end

local sectionRegistry = {}
local function registerSection(tab, name)
    if not tab then return nil end
    local key = tostring(name or ""):lower()
    sectionRegistry[tab] = sectionRegistry[tab] or {}
    if sectionRegistry[tab][key] then
        return sectionRegistry[tab][key]
    end
    local section = safeAddSection(tab, name)
    if section then
        sectionRegistry[tab][key] = section
    end
    return section
end


-- Pre-create sections in the exact requested display order.
registerSection(MainTab, "Billboard ESP")
registerSection(MainTab, "Tracer ESP")
registerSection(MainTab, "Highlight ESP")
registerSection(MainTab, "Rounds Timer")
registerSection(MainTab, "Remove Functions")
registerSection(MainTab, "MiniMap")

registerSection(AutoFarmTab, "Auto Farm")
registerSection(AutoFarmTab, "Tickets ESP")
registerSection(AutoFarmTab, "Purchase Automations")
registerSection(AutoFarmTab, "Sleeping Mode")
registerSection(AutoFarmTab, "VIP Maps & Automations")
registerSection(AutoFarmTab, "Auto Revive & Revive")

registerSection(MovementTab, "Strafe Acceleration")
registerSection(MovementTab, "Gravity & Bounce Modify")
registerSection(Window.TechTab, "Recatch")
registerSection(MovementTab, "Edge Trimp")
registerSection(MovementTab, "Lag Switchs")
registerSection(MovementTab, "Front Jump")
registerSection(MovementTab, "Back Jump")
registerSection(MovementTab, "Auto Jump")
registerSection(MovementTab, "Auto Carry")
registerSection(MovementTab, "Infinity Slide")
registerSection(MovementTab, "Emote Dash")
registerSection(Window.TechTab, "Pixel Surf")


registerSection(CombatTab, "Anti Nextbot")

registerSection(VisualsTab, "Unlock All Emotes,Cosmetics,Perks.Etc")
registerSection(VisualsTab, "Avatar Changer")
registerSection(VisualsTab, "Cosmetics & Unusuals Changer")
registerSection(VisualsTab, "Emote Visuals Changer")
registerSection(VisualsTab, "Carry Visuals Changer")
registerSection(VisualsTab, "Korblox & Headless")
registerSection(VisualsTab, "Custom Accessories")

registerSection(MiscTab, "Expander Hitbox Fence/Cactus")
registerSection(MiscTab, "Cola Boost")
registerSection(MiscTab, "Anti Lag")
registerSection(MiscTab, "Stretch Camera")
registerSection(MiscTab, "Client Stats Ui")

registerSection(ExtensionTab, "Bolong AI")
registerSection(ExtensionTab, "Roblox Shader")

local function getParamCount(fn)
    if debug and type(debug.info) == "function" then
        local ok, count = pcall(debug.info, fn, "a")
        if ok and type(count) == "number" then return count end
    end
    return nil
end

local function normalizeControlConfig(kind, title, settings, dispatch)
    local config = {}
    for key, value in pairs(settings or {}) do
        config[key] = value
    end
    config.Name = title
    config.Title = title
    config.Label = title
    config.Text = title
    config.Callback = dispatch
    config.Function = dispatch
    config.Changed = dispatch
    config.OnChanged = dispatch
    if config.Values ~= nil then config.Options = config.Values end
    if config.Default ~= nil then config.Value = config.Default end
    if config.Min ~= nil then config.MinValue = config.Min end
    if config.Max ~= nil then config.MaxValue = config.Max end
    return config
end

local function invokeControlCreator(target, kind, id, title, config, dispatch)
    if not target then return nil end
    local names = {
        Toggle = {"AddToggle", "CreateToggle", "Toggle"},
        Dropdown = {"AddDropdown", "CreateDropdown", "AddSelect", "Dropdown"},
        Input = {"AddInput", "CreateInput", "AddTextInput", "AddTextBox", "AddTextbox", "Input"},
        Slider = {"AddSlider", "CreateSlider", "Slider"},
        Keybind = {"AddKeybind", "AddKeyBind", "CreateKeybind", "Keybind"},
        Button = {"AddButton", "CreateButton", "Button"},
        ColorPicker = {"AddColorPicker", "AddColorpicker", "CreateColorPicker"},
        Paragraph = {"AddParagraph", "AddLabel", "AddText", "AddDescription", "Paragraph"}
    }
    local methodNames = names[kind] or {}
    local function attempt(fn, args)
        local ok, result = pcall(function()
            return fn(target, table.unpack(args))
        end)
        if ok then return true, result end
        return false, nil
    end
    for _, methodName in ipairs(methodNames) do
        local fn = target[methodName]
        if type(fn) == "function" then
            local count = getParamCount(fn)
            local attempts = {}
            if count == 2 then
                attempts = {{config}, {title, config}}
            elseif count == 3 then
                if kind == "Button" then
                    attempts = {{config}, {title, dispatch}, {title, config}}
                elseif kind == "Paragraph" then
                    attempts = {{config}, {title, config.Content or config.Description or ""}, {title, config}}
                else
                    attempts = {{config}, {title, config}, {id, config}}
                end
            elseif count == 4 then
                if kind == "Toggle" or kind == "Keybind" then
                    attempts = {{config}, {title, config.Default, dispatch}, {title, config.Mode, config.Default, dispatch}, {title, config}}
                elseif kind == "Dropdown" then
                    attempts = {{config}, {title, config.Values or config.Options or {}, config.Default, dispatch}, {title, config}}
                elseif kind == "Slider" then
                    attempts = {{config}, {title, config.Min, config.Max, config.Default, dispatch}, {title, config}}
                elseif kind == "Input" then
                    attempts = {{config}, {title, config.Default, dispatch}, {title, config}}
                else
                    attempts = {{config}, {title, config}}
                end
            else
                if kind == "Slider" then
                    attempts = {{config}, {title, config.Min, config.Max, config.Default, dispatch}, {title, config}}
                elseif kind == "Dropdown" then
                    attempts = {{config}, {title, config.Values or config.Options or {}, config.Default, dispatch}, {title, config}}
                elseif kind == "Keybind" then
                    attempts = {{config}, {title, config.Mode, config.Default, dispatch}, {title, config.Default, dispatch}, {title, config}}
                else
                    attempts = {{config}, {title, config}, {title, config.Default, dispatch}}
                end
            end
            for _, args in ipairs(attempts) do
                local ok, result = attempt(fn, args)
                if ok then return result, true end
            end
        end
    end
    return nil, false
end

local function makeCompatTab(sourceName, realTab, initialSection)
    local compat = {
        _sourceName = sourceName,
        _rootTab = realTab,
        _currentTab = realTab,
        _currentSection = initialSection
    }
    function compat:AddSection(title)
        local routedTab = getSectionRoute(self._sourceName, title)
        local key = tostring(title or ""):lower()
        local tabSections = sectionRegistry[routedTab]
        local realSection = tabSections and tabSections[key] or nil
        if not realSection then
            realSection = safeAddSection(routedTab, title)
            if realSection then
                sectionRegistry[routedTab] = sectionRegistry[routedTab] or {}
                sectionRegistry[routedTab][key] = realSection
            end
        end
        self._currentTab = routedTab
        self._currentSection = realSection
        return self
    end
    local function addControl(self, kind, first, second)
        local settings, id
        if type(first) == "table" then
            settings = first
            id = tostring(settings.Title or settings.Name or settings.Label or kind)
        else
            id = tostring(first or kind)
            settings = type(second) == "table" and second or {}
        end
        local title = tostring(settings.Title or settings.Name or settings.Label or id)
        if not self._currentTab then self._currentTab = self._rootTab end
        if not self._currentSection then
            self._currentSection = safeAddSection(self._currentTab, "General")
        end
        local handle = {_real = nil, _callback = settings.Callback, _fireCount = 0}
        function handle:_dispatch(value)
            self._fireCount = self._fireCount + 1
            if type(self._callback) == "function" then
                pcall(self._callback, value)
            end
        end
        local dispatch = function(value) handle:_dispatch(value) end
        local config = normalizeControlConfig(kind, title, settings, dispatch)
        local target = self._currentSection or self._currentTab or self._rootTab
        local realControl, created = invokeControlCreator(target, kind, id, title, config, dispatch)
        handle._real = realControl
        if not created and target ~= self._currentTab and self._currentTab then
            handle._real = invokeControlCreator(self._currentTab, kind, id, title, config, dispatch)
        end
        function handle:OnChanged(callback)
            self._callback = callback
            return self
        end
        function handle:SetValue(value)
            local before = self._fireCount
            local real = self._real
            if real and type(real.SetValue) == "function" then
                pcall(function() real:SetValue(value) end)
            end
            if before == self._fireCount then self:_dispatch(value) end
        end
        Options[id] = handle
        return handle
    end
    compat.AddToggle = function(self, first, second) return addControl(self, "Toggle", first, second) end
    compat.AddDropdown = function(self, first, second) return addControl(self, "Dropdown", first, second) end
    compat.AddInput = function(self, first, second) return addControl(self, "Input", first, second) end
    compat.AddSlider = function(self, first, second) return addControl(self, "Slider", first, second) end
    compat.AddKeybind = function(self, first, second) return addControl(self, "Keybind", first, second) end
    compat.AddButton = function(self, first, second) return addControl(self, "Button", first, second) end
    compat.AddColorPicker = function(self, first, second) return addControl(self, "ColorPicker", first, second) end
    compat.AddColorpicker = compat.AddColorPicker
    compat.AddParagraph = function(self, first, second) return addControl(self, "Paragraph", first, second) end
    return compat
end

local Tabs = {
    Main = makeCompatTab("Main", MainTab),
    AutoFarm = makeCompatTab("AutoFarm", AutoFarmTab),
    Combat = makeCompatTab("Combat", CombatTab),
    Visuals = makeCompatTab("Visuals", VisualsTab),
    Misc = makeCompatTab("Misc", MiscTab),
    Technic = makeCompatTab("Technic", Window.TechTab),
    Extension = makeCompatTab("Extension", ExtensionTab),
    Warning = makeCompatTab("Warning", WarningTab, WarningSection)
}

local Workspace = game:GetService("Workspace")
local RunService = game:GetService("RunService")
local Players = game:GetService("Players")
local Lighting = game:GetService("Lighting")
local StarterGui = game:GetService("StarterGui")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ContentProvider = game:GetService("ContentProvider")
local Camera = Workspace.CurrentCamera
local LocalPlayer = Players.LocalPlayer
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local PathfindingService = game:GetService("PathfindingService")
local CAS = game:GetService("ContextActionService")
local CharacterService = require(ReplicatedStorage:WaitForChild("Services"):WaitForChild("Asset"):WaitForChild("CharacterService"))
local ServerStateRegistryService = require(ReplicatedStorage:WaitForChild("Services"):WaitForChild("Data"):WaitForChild("ServerStateRegistryService"))
local ItemRegistry = require(ReplicatedStorage:WaitForChild("Items"):WaitForChild("Registry"))

local getVisualReplicatedDescendants



;(function()
    Tabs.Visuals:AddSection("Cosmetics & Unusuals Changer")

    local cosmeticModuleCache = {}
    local cosmeticExactModuleCache = {}
    local cosmeticRegistryIndexed = false
    local cosmeticRegistryIndexing = false
    local cosmeticTargetName, cosmeticSourceName = "", ""
    local cosmeticStatusControl

    local function cosmeticTrim(value)
        return tostring(value or ""):gsub("^%s+", ""):gsub("%s+$", "")
    end

    local function cosmeticKey(value)
        return string.lower((tostring(value or ""):gsub("%s+", "")))
    end

    local function setCosmeticStatus(message, success)
        local handle = cosmeticStatusControl
        if not handle then return end
        local color = success and Color3.fromRGB(80, 220, 125) or Color3.fromRGB(255, 75, 75)
        local real = handle._real
        local function updateObject(obj, depth)
            if obj == nil or depth > 4 then return end
            if typeof(obj) == "Instance" then
                if obj:IsA("TextLabel") or obj:IsA("TextButton") or obj:IsA("TextBox") then
                    if not obj.Name:lower():find("title", 1, true) then
                        obj.Text = message
                        obj.TextColor3 = color
                    end
                else
                    for _, descendant in ipairs(obj:GetDescendants()) do
                        if descendant:IsA("TextLabel") or descendant:IsA("TextButton") or descendant:IsA("TextBox") then
                            if not descendant.Name:lower():find("title", 1, true) then
                                descendant.Text = message
                                descendant.TextColor3 = color
                            end
                        end
                    end
                end
                return
            end
            if type(obj) ~= "table" then return end
            for _, methodName in ipairs({"SetText", "SetContent", "SetDesc", "SetDescription", "SetValue"}) do
                if type(obj[methodName]) == "function" then
                    pcall(function() obj[methodName](obj, message) end)
                end
            end
            pcall(function() obj.Content = message end)
            pcall(function() obj.Description = message end)
            pcall(function() obj.Text = message end)
            pcall(function() obj.TextColor3 = color end)
            pcall(function() obj.Color = color end)
        end
        pcall(function() updateObject(real, 0) end)
    end

    local function cosmeticCategoryMatches(value)
        local category = string.lower(tostring(value or "")):gsub("[%s_%-]", "")
        return category:find("cosmetic", 1, true) ~= nil
            or category:find("unusual", 1, true) ~= nil
            or category:find("hat", 1, true) ~= nil
            or category:find("accessory", 1, true) ~= nil
            or category:find("effect", 1, true) ~= nil
    end

    local function registerCosmeticModule(module)
        if not module or not module:IsA("ModuleScript") or module.Name == "Registry" then return end
        if not cosmeticExactModuleCache[module.Name] then cosmeticExactModuleCache[module.Name] = module end
        local key = cosmeticKey(module.Name)
        if not cosmeticModuleCache[key] then cosmeticModuleCache[key] = module end
    end

    local function indexCosmeticModules()
        if cosmeticRegistryIndexed then return true end
        if cosmeticRegistryIndexing then
            repeat task.wait(0.05) until not cosmeticRegistryIndexing
            return cosmeticRegistryIndexed
        end

        cosmeticRegistryIndexing = true
        local rep = game:GetService("ReplicatedStorage")
        local items = rep and rep:FindFirstChild("Items")
        local registryModule = items and items:FindFirstChild("Registry")

        if registryModule and registryModule:IsA("ModuleScript") then
            local ok, registry = pcall(require, registryModule)
            if ok and type(registry) == "table" and type(registry.GetAll) == "function" then
                local okAll, entries = pcall(registry.GetAll)
                if okAll and type(entries) == "table" then
                    local count = 0
                    for _, entry in pairs(entries) do
                        if type(entry) == "table" then
                            local categories = entry.Categories
                            local matched = false
                            if type(categories) == "table" then
                                for k, v in pairs(categories) do
                                    if cosmeticCategoryMatches(k) or cosmeticCategoryMatches(v) then
                                        matched = true
                                        break
                                    end
                                end
                            else
                                matched = cosmeticCategoryMatches(categories)
                            end
                            if matched and entry.Module then registerCosmeticModule(entry.Module) end
                        end
                        count = count + 1
                        if count % 150 == 0 then task.wait() end 
                    end
                end
            end
        end

        cosmeticRegistryIndexed = true
        cosmeticRegistryIndexing = false
        return true
    end

    task.spawn(function() pcall(indexCosmeticModules) end)

    local function findCosmeticModule(name)
        local clean = cosmeticTrim(name)
        if clean == "" then return nil end
        local exact = cosmeticExactModuleCache[clean]
        if exact and exact.Parent then return exact end
        local key = cosmeticKey(clean)
        local cached = cosmeticModuleCache[key]
        if cached and cached.Parent then return cached end

        indexCosmeticModules()
        return cosmeticExactModuleCache[clean] or cosmeticModuleCache[key]
    end

    local function applyCosmeticVisualChange()
        local targetName, sourceName = cosmeticTrim(cosmeticTargetName), cosmeticTrim(cosmeticSourceName)
        if targetName == "" or sourceName == "" then
            setCosmeticStatus("Failed: Fill in both Current and Desired Cosmetic.", false)
            return
        end
        local targetModule, sourceModule = findCosmeticModule(targetName), findCosmeticModule(sourceName)
        if not targetModule then
            setCosmeticStatus("Failed: Current cosmetic not found — " .. targetName, false)
            return
        end
        if not sourceModule then
            setCosmeticStatus("Failed: Desired cosmetic not found — " .. sourceName, false)
            return
        end
        if targetModule == sourceModule then
            setCosmeticStatus("Failed: Choose two different cosmetic items.", false)
            return
        end

        local clones = {}
        for _, child in ipairs(sourceModule:GetChildren()) do
            local ok, clone = pcall(function() return child:Clone() end)
            if ok and clone then clones[#clones + 1] = clone end
        end

        local okReq, sourceData = pcall(require, sourceModule)
        local okTargetReq, targetData = pcall(require, targetModule)

        if #clones == 0 and okReq and type(sourceData) == "table" then
            if sourceData.Model and typeof(sourceData.Model) == "Instance" then
                table.insert(clones, sourceData.Model:Clone())
            elseif sourceData.Visual and typeof(sourceData.Visual) == "Instance" then
                table.insert(clones, sourceData.Visual:Clone())
            end
        end

        if #clones == 0 then
            setCosmeticStatus("Failed: Source cosmetic module has no cloneable assets.", false)
            return
        end

        local okApply, err = pcall(function()
            -- 1. ทำการลบและวาง Children โมเดลใหม่
            for _, child in ipairs(targetModule:GetChildren()) do child:Destroy() end
            for _, clone in ipairs(clones) do clone.Parent = targetModule end

            -- 2. บังคับ Overwrite ตาราง Data Table (Require Table) แบบ 100%
            if okReq and okTargetReq and type(sourceData) == "table" and type(targetData) == "table" then
                for k, v in pairs(sourceData) do
                    if typeof(v) == "Instance" then
                        targetData[k] = v:Clone()
                    elseif type(v) == "table" then
                        targetData[k] = table.clone(v)
                    else
                        targetData[k] = v
                    end
                end
            end
        end)

        if not okApply then
            setCosmeticStatus("Failed: " .. tostring(err), false)
            return
        end

        setCosmeticStatus("Success! Cosmetic Swapped: " .. targetName .. " -> " .. sourceName, true)
    end

    Tabs.Visuals:AddInput("EvadeCurrentCosmetic", {
        Title = "Current Cosmetic", Default = "", Placeholder = "Type current cosmetic name",
        Finished = true, Callback = function(value) cosmeticTargetName = tostring(value or "") end
    })
    Tabs.Visuals:AddInput("EvadeDesiredCosmetic", {
        Title = "Desired Cosmetic", Default = "", Placeholder = "Type desired cosmetic name",
        Finished = true, Callback = function(value) cosmeticSourceName = tostring(value or "") end
    })
    Tabs.Visuals:AddButton({
        Title = "Apply Cosmetic Visuals",
        Description = "Changes cosmetic template and syncs visual data structures instantly.",
        Callback = applyCosmeticVisualChange
    })
    cosmeticStatusControl = Tabs.Visuals:AddParagraph({
        Title = "Cosmetics Status",
        Content = "Ready — enter both cosmetic names and click Apply.",
        Color = Color3.fromRGB(170, 170, 170),
        TextColor3 = Color3.fromRGB(170, 170, 170)
    })
end)()


local MovementModule = require(ReplicatedStorage.Objects.Game.Character.Client.Movement)
local ClientItemService = require(ReplicatedStorage.Services.Items.ClientItemService)
local EmoteClass = require(ReplicatedStorage.Objects.Items.Emote)
local CameraService = require(ReplicatedStorage.Services.Client.CameraService)
local playerModule = LocalPlayer:WaitForChild("PlayerScripts"):WaitForChild("PlayerModule")
local controlModule = require(playerModule:WaitForChild("ControlModule"))
local function GetAutoDuration()
    local dt = RunService.RenderStepped:Wait()
    local fps = 1 / dt
    local duration = 60 / math.clamp(fps, 5, 60)
    return math.clamp(duration, 1, 6)
end
local Duration = GetAutoDuration()
local openshit = Instance.new("ScreenGui")
openshit.Name = "openshit"
openshit.Parent = LocalPlayer.PlayerGui
openshit.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
openshit.ResetOnSpawn = false
local mainopen = Instance.new("TextButton")
mainopen.Name = "mainopen"
mainopen.Parent = openshit
mainopen.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
mainopen.BackgroundTransparency = 1
mainopen.Position = UDim2.new(0.101969875, 0, 0.110441767, 0)
mainopen.Size = UDim2.new(0, 64, 0, 42)
mainopen.Text = ""
mainopen.Visible = true
local mainopens = Instance.new("UICorner")
mainopens.Parent = mainopen
local SizeBackMulti = 0.1
local AssetsIcon = ""
local AssetsBackground = ""
local backgroundImage = Instance.new("ImageLabel")
backgroundImage.Name = "RotatingBackground"
backgroundImage.Parent = mainopen
backgroundImage.Size = UDim2.new(1.8 + SizeBackMulti, 0, 1.8 + SizeBackMulti, 0)
backgroundImage.Position = UDim2.new(0.5, 0, 0.5, 0)
backgroundImage.AnchorPoint = Vector2.new(0.5, 0.5)
backgroundImage.BackgroundTransparency = 1
backgroundImage.Image = AssetsBackground
backgroundImage.SizeConstraint = Enum.SizeConstraint.RelativeXX
backgroundImage.ZIndex = 0
local WIDTH = 0.85
local HEIGHT = 1
local frontImage = Instance.new("ImageLabel")
frontImage.Name = "StaticIcon"
frontImage.Parent = mainopen
frontImage.Size = UDim2.new(WIDTH, 0, HEIGHT, 0)
frontImage.Position = UDim2.new(0.5, 0, 0.5, 0)
frontImage.AnchorPoint = Vector2.new(0.5, 0.5)
frontImage.BackgroundTransparency = 1
frontImage.Image = AssetsIcon
frontImage.ZIndex = 1
frontImage.ScaleType = Enum.ScaleType.Stretch
local frontCorner = Instance.new("UICorner")
frontCorner.CornerRadius = UDim.new(1, 0)
frontCorner.Parent = frontImage
local rotation = 0
local speed = 90
local lastTime = tick()
task.spawn(function()
    while backgroundImage and backgroundImage.Parent do
        local now = tick()
        local delta = now - lastTime
        lastTime = now
        rotation = (rotation + speed * delta) % 360
        backgroundImage.Rotation = rotation
        task.wait()
    end
end)
local function MakeDraggable(topbarobject, object, locked, holdSeconds)
    local Dragging = false
    local DragInput
    local DragStart
    local StartPosition
    local Holding = false
    local HoldTime = tonumber(holdSeconds) or 1.0
    local MoveCancelThreshold = 6
    local HoldToken = 0
    object:SetAttribute("Locked", locked or false)
    local function Update(input)
        if object:GetAttribute("Locked") then return end
        local delta = input.Position - DragStart
        object.Position = UDim2.new(
            StartPosition.X.Scale,
            StartPosition.X.Offset + delta.X,
            StartPosition.Y.Scale,
            StartPosition.Y.Offset + delta.Y
        )
    end
    local function ToggleLock()
        local newState = not object:GetAttribute("Locked")
        object:SetAttribute("Locked", newState)
        BolongCompat:Notify({
            Title = newState and "Button Locked" or "Button Unlocked",
            Content = newState and "This button is now locked in place." or "This button can now be moved.",
            Duration = 2
        })
    end
    topbarobject.InputBegan:Connect(function(input)
        if input.UserInputType ~= Enum.UserInputType.MouseButton1
        and input.UserInputType ~= Enum.UserInputType.Touch then
            return
        end
        Dragging = not object:GetAttribute("Locked")
        Holding = true
        DragStart = input.Position
        StartPosition = object.Position
        HoldToken += 1
        local token = HoldToken
        task.delay(HoldTime, function()
            if Holding and token == HoldToken then
                ToggleLock()
            end
        end)
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                Dragging = false
                Holding = false
            end
        end)
    end)
    topbarobject.InputChanged:Connect(function(input)
        if not DragStart then return end
        if input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch then
            if (input.Position - DragStart).Magnitude > MoveCancelThreshold then
                Holding = false
            end
            DragInput = input
        end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if input == DragInput and Dragging then
            Update(input)
        end
    end)
end
MakeDraggable(mainopen, mainopen, false)
mainopen.MouseButton1Click:Connect(function()
    pcall(function() if type(Window.Minimize) == "function" then Window:Minimize() end end)
    local function smoothSpeed(target, duration)
        local start = speed
        local steps = 30
        for i = 1, steps do
            speed = start + (target - start) * (i / steps)
            task.wait(duration / steps)
        end
        speed = target
    end
    smoothSpeed(360, 0.4)
    task.wait(0.5)
    smoothSpeed(180, 0.4)
    task.wait(0.3)
    smoothSpeed(90, 0.4)
end)
local Stats = game:GetService("Stats")
local fpsCounter = Instance.new("ScreenGui")
fpsCounter.Name = "FPSCounter"
fpsCounter.Parent = game.CoreGui
fpsCounter.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
fpsCounter.ResetOnSpawn = false
local frame = Instance.new("Frame")
frame.Parent = fpsCounter
frame.Size = UDim2.new(0, 172, 0, 68)
frame.Position = UDim2.new(0, 300, 0, 10)
frame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
frame.BackgroundTransparency = 0.7
local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 15)
corner.Parent = frame
local gradient = Instance.new("UIGradient")
gradient.Color = getgenv().ButtonGradients.Background
gradient.Parent = frame
-- ตัวขับแอนิเมชัน UI ตัวเดียว (เดิมแต่ละปุ่ม/แต่ละกรอบมี loop ของตัวเองรันทุก 0.03 วิ)
if not getgenv().EvadeUIAnim then
    local list, running = {}, false
    local function run()
        if running then return end
        running = true
        task.spawn(function()
            local last = os.clock()
            while #list > 0 do
                task.wait(0.05)
                local now = os.clock()
                local dt = now - last
                last = now
                for i = #list, 1, -1 do
                    local e = list[i]
                    if not e.owner.Parent then
                        table.remove(list, i)
                    else
                        pcall(e.fn, dt)
                    end
                end
            end
            running = false
        end)
    end
    getgenv().EvadeUIAnim = function(owner, fn)
        list[#list + 1] = { owner = owner, fn = fn }
        run()
    end
end
getgenv().EvadeUIAnim(frame, function(dt)
    gradient.Rotation = (gradient.Rotation + 33.3 * dt) % 360
end)
local uiStroke = Instance.new("UIStroke")
uiStroke.Thickness = 2
uiStroke.Color = Color3.fromRGB(255, 255, 255)
uiStroke.Parent = frame
do
    local a = Color3.fromRGB(255, 255, 255)
    local b = Color3.fromRGB(0, 0, 0)
    local t, d = 0, 1
    getgenv().EvadeUIAnim(frame, function(dt)
        t += 0.667 * dt * d
        if t >= 1 then t, d = 1, -1 elseif t <= 0 then t, d = 0, 1 end
        uiStroke.Color = a:Lerp(b, t)
    end)
end
local label = Instance.new("TextLabel")
label.Parent = frame
label.Size = UDim2.new(1, -8, 1, -8)
label.Position = UDim2.new(0, 4, 0, 4)
label.BackgroundTransparency = 1
label.TextColor3 = Color3.fromRGB(255, 255, 255)
label.Font = Enum.Font.GothamBlack
label.TextSize = 13
label.TextWrapped = true
label.TextXAlignment = Enum.TextXAlignment.Center
label.TextYAlignment = Enum.TextYAlignment.Center
label.Text = "FPS: 0 | Ping: 0 ms\nClient Timer: 0h 0m 0s"
MakeDraggable(frame, frame, false)
local function GetPing()
    local n = Stats:FindFirstChild("Network")
    if not n then return 0 end
    local s = n:FindFirstChild("ServerStatsItem")
    if not s then return 0 end
    local p = s:FindFirstChild("Data Ping")
    if not p then return 0 end
    return math.floor(p:GetValue())
end
local startTime = tick()
local lastUpdateTime = startTime
local frameCount = 0
local previousText = ""
RunService.RenderStepped:Connect(function()
    frameCount += 1
    local now = tick()
    local dt = now - lastUpdateTime
    if dt >= 1 then
        local fps = math.round(frameCount / dt)
        local elapsed = now - startTime
        local h = math.floor(elapsed / 3600)
        local m = math.floor((elapsed % 3600) / 60)
        local s = math.floor(elapsed % 60)
        local ping = GetPing()
        local text = string.format(
            "FPS: %d | Ping: %d ms\nClient Timer: %dh %dm %ds",
            fps, ping, h, m, s
        )
        if text ~= previousText then
            label.Text = text
            previousText = text
        end
        lastUpdateTime = now
        frameCount = 0
    end
end)
local DFunctions = {}
function DFunctions.Noop() end
local DConfiguration = {
    ESP = {
        Players = false,
        Nextbots = false,
        Tickets = false,
        Objective = false,
    },
    Tracers = {
        Players = false,
        Nextbots = false,
        Tickets = false,
        Objective = false,
    },
    Highlight = {
        Players = false,
        Nextbots = false,
        Tickets = false,
        Objective = false,
        OutlineOnly = false,
    },
    Boxes = {
        Players = false,
        Nextbots = false,
        Tickets = false,
        Objective = false,
    },
    Removals = {
        CameraShake = false,
        InvisibleWalls = false,
        ReducingRewards = false,
    },
    Main = {
        AntiAFK = true,
        AutoRespawn = false,
        RespawnType = "Spawnpoint",
        AutoWhistle = false,
        ShowTimer = false,
        Fly = false,
        FlySpeed = 1,
        isFlyFloating = false,
        FlyoriginalUpdate = false,
        Noclip = false,
    },
    Battlepass = {
        BypassTimer = false,
    },
    AutoFarm = {
        FarmingStates = {
            IsReviving = false,
            IsCompletingObjective = false,
            IsCollectingTickets = false,
            IsCatchingNPC = false,
        },
        AFKFarm = false,
        FarmTickets = false,
        EventFarmDelay = 1,
        CompleteObjective = false,
        VIPAutomations = {
            AutoVote = false,
            MapSection = 1,
            GamemodeSection = 1,
            AutoMap = false,
            MapInput = "DesertBus",
            AutoSpecialRound = false,
            SpecialRoundInput = "Plushie Hell",
            AutoTimer = false,
            TimerInput = "",
            TimerRoundState = 1,
            AutoProMode = false,
            LastMapSet = 0,
            LastSRSet = 0,
            LastTimerSet = 0,
            LastVotingFire = 0,
        },
        PurchaseAutomations = {
            Enabled = false,
            Selected = "Cola",
            Amount = 1,
            Connection = nil,
            LastBuy = 0,
        },
    },
    Combat = {
        AntiNextbot = false,
        AntiNextbotRange = 15,
        AntiNextbotType = "Spawn",
    },
    Misc = {
        PlayerAdjustment = {
            Default = {
                Friction = 5,
                Speed = 1500,
                JumpHeight = 3,
                JumpCap = 1,
                AirStrafeAcceleration = 310,
                AirAcceleration = 1,
                JumpSpeedMultiplier = 1.45,
                AutoJumpEnabled = false
            },
            Update = {
                Speed = 1500,
                JumpHeight = 3,
                JumpCap = 1,
                JumpAcceleration = 1.5,
                AirStrafe = 310,
                GroundAcceleration = 5,
                AutoJumpEnabled = false,
            },
            Saved = {
                Speed = 1500,
                JumpHeight = 3,
                JumpCap = 1,
                JumpAcceleration = 1.5,
                AirStrafe = 310,
                GroundAcceleration = 5,
            },
            Tick = {
                Speed = 0,
                JumpHeight = 0,
                JumpCap = 0,
                JumpAcceleration = 0,
                AirStrafe = 0,
                GroundAcceleration = 0,
                AutoJumpEnabled = 0,
            },
            Debounce = {
                Speed = false,
                JumpHeight = false,
                JumpCap = false,
                JumpAcceleration = false,
                AirStrafe = false,
                GroundAcceleration = false,
                AutoJumpEnabled = false,
            },
        },
        Humanoids = {
            WalkspeedCF = false,
            OriginalJumpHeight = false,
            CF = 5,
            JP = 20,
        },
        Utilities = {
            GetCurrentSpeed = 0,
            BounceModification = {
                Enabled = false,
                DefaultBounce = 80,
                EmoteBounce = 120,
                SuperBounce = false,
                SuperBounceStrength = -50,
            },
            EdgeTrimpModification = {
                Enabled = false,
                HeightMultiplier = 1.5,
                DownThreshold = 4.5
            },
            LagSwitch = {
                MSDelay = 200,
                Mode = "Demon",
            },
        },
        CameraAdjustment = {
            StretchX = 1,
            StretchY = 1,
        },
        GunAdjustment = {
            v = nil,
        },
        GameAutomation = {
            Revive = {
                Enabled = false,
                FloatingButton = false,
                Keybind = false,
                WhileEmote = false,
                Delay = 0.1,
            },
            Carry = {
                Enabled = false,
                FloatingButton = false,
                Keybind = false,
                WhileEmote = false,
                lastAttempt = 0,
                Cooldown = 0.25,
                Range = 30,
                Connection = nil,
            },
            Macro = {
                SelectedEmote = "BoldMarch",
                FloatingButton = false,
                Keybind = false,
            },
        },
        MovementModification = {
            PixelSurf = {
                Enabled = false,
                Mode = "Auto",      -- Auto / Grounded / Normal / Slope
                Power = 2,          -- แรงกดให้ติดผิวผนัง (เบาๆ)
                SurfSpeed = 0,      -- ความเร็วไถลขั้นต่ำ (0 = ใช้ความเร็วเดิมของเรา)
                Dist = 1.6,         -- ระยะตรวจผนัง (ล็อคไว้)
                MinSpeed = 25,      -- ความเร็วขั้นต่ำ
            },
            AggressiveEmoteDash = {
                Enabled = false,
                Type = "Blatant",
                Speed = 3000,
                Acceleration = -2,
            },
            SlideModification = {
                FloatingButton = false,
                Enabled = false,
                Acceleration = -3,
            },
            Gravity = {
                FloatingButton = false,
                Keybind = false,
                Value = 10,
            },
            AutoJump = {
                Enabled = false,
                Keybind = false,
                HoldKeybind = false,
                FloatingButton = false,
                JumpButton = false,
                HipHeight1 = 0,
                HipHeight2 = 0,
                lastTick = 0.01,
                lastFriction = nil,
                Settings = {
                    AutoAcceleration = {
                        Enabled = false,
                        MaxAccelerate = 3,
                        MinAccelerate = -1,
                        MinSpeed = 70
                    },
                    SpiderHop = false,
                    SpiderMinSpeed = 60,       -- ความเร็วขั้นต่ำถึงจะเริ่ม hop
                    SpiderDelay = 0.12,        -- ดีเลย์หลังเริ่มไต่กำแพงก่อนกระโดดข้าง (วินาที)
                    SpiderPower = 30,          -- แรงพุ่งไปกำแพงข้างๆ
                    Backwards = false,
                    Type = "Acceleration",
                    JumpType = "Realistic",
                    Acceleration = -1,
                },
            },
            Crouch = {
                FloatingButton = false,
                Keybind = false,
                Type = "Rapid",
                isHolding = false,
                debounce = 0.1,
                lastTick = 0.1,
                lastReleaseTick = 0.1,
            },
        },
    },
    Settings = {
        GuiScale = {
            Respawn = 0,
            SuperBounce = 0,
            AutoCarry = 0,
            AutoEmoteDash = 0,
            Gravity = 0,
            InfiniteSlide = 0,
            AutoJump = 0,
            AutoCrouch = 0,
            LagSwitch = 0,
            Catch360 = 0,
            FrontJump = 0,
            FrontView = 0,
            BackJump = 0,
        },
    },
    SelfRevive = {
        Method = "Spawnpoint",
        Enabled = false,
        HasRevived = false,
        LastSavedPosition = nil,
        IsProcessing = false,
        LastRespawnTime = 0,
        Connections = {
            Heartbeat = nil,
            Character = nil,
        }
    },
    TimerDisplay = {
        Enabled = false,
        SpecialRoundEnabled = false,
        TimerGui = nil,
        SpecialGui = nil,
        TimerConn = nil,
        SpecialConn = nil,
    },
}
function CreateBillboardESP(Name, Part, Color, TextSize)
    if not Part or Part:FindFirstChild(Name) then return nil end
    local BillboardGui = Instance.new("BillboardGui")
    local TextLabel = Instance.new("TextLabel")
    local TextStroke = Instance.new("UIStroke")
    BillboardGui.Parent = Part
    BillboardGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    BillboardGui.Name = Name
    BillboardGui.AlwaysOnTop = true
    BillboardGui.Size = UDim2.new(0, 200, 0, 50)
    BillboardGui.StudsOffset = Vector3.new(0, 2.5, 0)
    BillboardGui.MaxDistance = 1000
    TextLabel.Parent = BillboardGui
    TextLabel.BackgroundTransparency = 1
    TextLabel.Size = UDim2.new(1, 0, 1, 0)
    TextLabel.Font = Enum.Font.SourceSans
    TextLabel.TextSize = TextSize or 14
    TextLabel.TextColor3 = Color or Color3.fromRGB(255, 255, 255)
    TextStroke.Parent = TextLabel
    TextStroke.Thickness = 1
    TextStroke.Color = Color3.new(0, 0, 0)
    return BillboardGui
end
function UpdateBillboardESP(Name, Part, NameText, Color, TextSize, CamPos)
    if not Part then return false end
    local esp = Part:FindFirstChild(Name)
    if esp and esp:FindFirstChildOfClass("TextLabel") then
        local label = esp:FindFirstChildOfClass("TextLabel")
        if Color then label.TextColor3 = Color end
        if TextSize then label.TextSize = TextSize end
        if CamPos then
            local distance = math.floor((CamPos - Part.Position).Magnitude)
            label.Text = string.format("%s - [ %d M ]", NameText or Part.Name, distance)
        else
            label.Text = NameText or Part.Name
        end
        return true
    end
    return false
end
function DestroyBillboardESP(Name, Part)
    if not Part then return false end
    local esp = Part:FindFirstChild(Name)
    if esp then esp:Destroy() return true end
    return false
end
function CreateTracerESP(tracerTable, part, thickness, color)
    local tracer = Drawing.new("Line")
    tracer.Thickness = thickness or 2
    tracer.Color = color or Color3.fromRGB(255, 255, 255)
    tracer.Transparency = 1
    tracer.Visible = false
    tracerTable[part] = tracer
    return tracer
end
function UpdateTracerESP(tracerTable, part, color)
    local tracer = tracerTable[part]
    if not tracer then return end
    if typeof(part) ~= "Instance" or not part.Parent or not part:IsDescendantOf(workspace) then
        tracer.Visible = false
        pcall(function()
            if tracer.Remove then tracer:Remove()
            elseif tracer.Destroy then tracer:Destroy() end
        end)
        tracerTable[part] = nil
        return
    end
    local ok, screenPos, onScreen = pcall(function()
        return workspace.CurrentCamera:WorldToViewportPoint(part.Position)
    end)
    if not ok or not onScreen then
        tracer.Visible = false
        return
    end
    if color then tracer.Color = color end
    tracer.From = Vector2.new(workspace.CurrentCamera.ViewportSize.X / 2, workspace.CurrentCamera.ViewportSize.Y)
    tracer.To = Vector2.new(screenPos.X, screenPos.Y)
    tracer.Visible = true
end
function DestroyTracerESP(tracerTable, part)
    local tracer = tracerTable[part]
    if tracer then
        pcall(function()
            if tracer.Remove then tracer:Remove()
            elseif tracer.Destroy then tracer:Destroy() end
        end)
        tracerTable[part] = nil
    end
end
function CleanupTracers(tracerTable)
    for part, tracer in pairs(tracerTable) do
        if typeof(part) ~= "Instance" or not part.Parent or not part:IsDescendantOf(workspace) then
            pcall(function()
                if tracer.Remove then tracer:Remove()
                elseif tracer.Destroy then tracer:Destroy() end
            end)
            tracerTable[part] = nil
        end
    end
end
function CreateHighlightESP(Name, Part, HighlightColor, OutlineColor, OutlineOnly)
    if not Part or Part:FindFirstChild(Name) then return false end
    local Highlight = Instance.new("Highlight")
    Highlight.Name = Name
    Highlight.FillColor = HighlightColor or Color3.fromRGB(255, 255, 255)
    Highlight.OutlineColor = OutlineColor or Color3.fromRGB(0, 0, 0)
    Highlight.FillTransparency = OutlineOnly and 1 or 0.5
    Highlight.OutlineTransparency = 0
    Highlight.Parent = Part
    return true
end
function UpdateHighlightESP(Name, Part, HighlightColor, OutlineColor, OutlineOnly)
    local Highlight = Part and Part:FindFirstChild(Name)
    if not Highlight or not Highlight:IsA("Highlight") then return false end
    if HighlightColor then Highlight.FillColor = HighlightColor end
    if OutlineColor then Highlight.OutlineColor = OutlineColor end
    if OutlineOnly ~= nil then Highlight.FillTransparency = OutlineOnly and 1 or 0.5 end
    return true
end
function DestroyHighlightESP(Name, Part)
    local Highlight = Part and Part:FindFirstChild(Name)
    if Highlight and Highlight:IsA("Highlight") then
        Highlight:Destroy()
        return true
    end
    return false
end
function DFunctions.CreateButton(ButtonName, Name, Size1, Size2, ScriptLogic, CircleMode)
    DFunctions.HubGuiNames = DFunctions.HubGuiNames or {}
    DFunctions.HubGuiNames[ButtonName] = true
    local screenGui = Instance.new("ScreenGui")
    screenGui.Name = ButtonName
    screenGui.Parent = LocalPlayer.PlayerGui
    screenGui.ResetOnSpawn = false
    local frame = Instance.new("Frame")
    frame.Name = ButtonName
    frame.Size = UDim2.new(Size1, 0, Size2, 0)
    frame.Position = UDim2.new(0.5 - Size1 / 2, 0, 0.5 - Size2 / 2, 0)
    frame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    frame.BackgroundTransparency = 0.7
    frame.Parent = screenGui
    local gradient = Instance.new("UIGradient")
    gradient.Color = getgenv().ButtonGradients.Background
    gradient.Parent = frame
    getgenv().EvadeUIAnim(frame, function(dt)
        gradient.Rotation = (gradient.Rotation + 33.3 * dt) % 360
        local bg = getgenv().ButtonGradients.Background
        if gradient.Color ~= bg then gradient.Color = bg end
    end)
    local stroke = Instance.new("UIStroke")
    stroke.Thickness = 2
    stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    stroke.Color = Color3.new(1, 1, 1)
    stroke.Parent = frame
    local gradientstroke = Instance.new("UIGradient")
    gradientstroke.Color = getgenv().ButtonGradients.Stroke
    gradientstroke.Rotation = 0
    gradientstroke.Parent = stroke
    task.spawn(function()
        while frame.Parent do
            gradientstroke.Rotation = (gradientstroke.Rotation + 0.5) % 360
            gradientstroke.Color = getgenv().ButtonGradients.Stroke
            task.wait()
        end
    end)
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 15)
    corner.Parent = frame
    local button = Instance.new("TextButton")
    button.Name = "ActionButton"
    button.Size = UDim2.new(1, 0, 1, 0)
    button.BackgroundTransparency = 1
    button.Text = Name
    button.Font = Enum.Font.SourceSansBold
    button.TextColor3 = Color3.fromRGB(255, 255, 255)
    button.TextSize = 24
    button.TextScaled = false
    button.Parent = frame
    local toggle = Instance.new("TextButton")
    toggle.Size = UDim2.new(0, 28, 0, 28)
    toggle.Position = UDim2.new(1, 6, 0.5, -14)
    toggle.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    toggle.Text = "○"
    toggle.TextColor3 = Color3.fromRGB(255, 255, 255)
    toggle.Visible = false
    toggle.Parent = frame
    local tc = Instance.new("UICorner")
    tc.CornerRadius = UDim.new(1, 0)
    tc.Parent = toggle
    local originalSize = UDim2.new(Size1, 0, Size2, 0)
    local holding = false
    local holdStart = 0
    local hideAt = 0
    frame:SetAttribute("IsCircle", false)
    local isCircle = CircleMode ~= nil and CircleMode or frame:GetAttribute("IsCircle")
    local function applyShape(circle)
        frame:SetAttribute("IsCircle", circle)
        local s = math.min(frame.AbsoluteSize.X, frame.AbsoluteSize.Y)
        if circle and s <= 0 then
            -- ยังไม่ได้เรนเดอร์ (AbsoluteSize = 0): คำนวณจากขนาดจอแทน กันปุ่มหายเป็นขนาด 0
            local vp = workspace.CurrentCamera.ViewportSize
            s = math.floor(math.min(vp.X * Size1, vp.Y * Size2))
        end
        if circle then
            frame.Size = UDim2.new(0, s, 0, s)
            button.TextWrapped = true
            button.TextScaled = true
            button.TextSize = math.floor(s * 0.45)
            corner.CornerRadius = UDim.new(1, 0)
            toggle.Text = "▢"
        else
            frame.Size = originalSize
            button.TextWrapped = false
            button.TextScaled = false
            button.TextSize = 24
            corner.CornerRadius = UDim.new(0, 15)
            toggle.Text = "○"
        end
    end
    applyShape(isCircle)
    task.spawn(function()
        while frame.Parent and task.wait(0.25) do
            if toggle.Visible and tick() - hideAt >= 10 then
                toggle.Visible = false
            end
        end
    end)
    button.InputBegan:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
            holding = true
            holdStart = tick()
        end
    end)
    button.InputEnded:Connect(function(i)
        if holding and (i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch) then
            holding = false
            if tick() - holdStart >= 0.6 then
                toggle.Visible = true
                hideAt = tick()
            end
        end
    end)
    toggle.MouseButton1Click:Connect(function()
        hideAt = tick()
        local current = frame:GetAttribute("IsCircle")
        applyShape(not current)
    end)
    button.Activated:Connect(function()
        if ScriptLogic then
            ScriptLogic(button)
        end
    end)
    FBM:AddButton(ButtonName, frame, false)
    MakeDraggable(button, frame, false)
    return button
end
function DFunctions.UpdateButton(Name, Size1, Size2)
    local gui = LocalPlayer.PlayerGui:FindFirstChild(Name)
    if gui then
        local frame = gui:FindFirstChild(Name)
        if frame then
            frame.Size = UDim2.new(Size1, 0, Size2, 0)
            local isCircle = frame:GetAttribute("IsCircle")
            if isCircle then
                local s = math.min(frame.AbsoluteSize.X, frame.AbsoluteSize.Y)
                frame.Size = UDim2.new(0, s, 0, s)
            end
        end
    end
end
function DFunctions.DestroyButton(Name)
    local gui = LocalPlayer.PlayerGui:FindFirstChild(Name)
    if gui then
        gui:Destroy()
    end
end
local changePlayerMode = ReplicatedStorage:FindFirstChild("Events") and ReplicatedStorage.Events:FindFirstChild("SetPlayerMode")
function DFunctions.SelfReviveRespawn()
    local SelfRevive = DConfiguration.SelfRevive
    local now = tick()
    if now - SelfRevive.LastRespawnTime < 0.5 then return end
    SelfRevive.LastRespawnTime = now
    if SelfRevive.IsProcessing then return end
    local char = LocalPlayer.Character
    if not char then return end
    local isDowned = false
    if CharacterService then
        local ok, charData = pcall(function() return CharacterService:GetCharacterFromPlayer(LocalPlayer) end)
        if ok and charData and charData.DataRegistry and charData.DataRegistry:Get("Downed") then
            isDowned = true
        end
    end
    if not isDowned then return end
    SelfRevive.IsProcessing = true
    local hrp = char:FindFirstChild("HumanoidRootPart")
    if SelfRevive.Method == "Spawnpoint" then
        if not SelfRevive.HasRevived then
            SelfRevive.HasRevived = true
            pcall(function()
                DFunctions.FireSetPlayerMode(true)
            end)
            SelfRevive.IsProcessing = false
            task.delay(10, function()
                SelfRevive.HasRevived = false
            end)
        else
            SelfRevive.IsProcessing = false
        end
    elseif SelfRevive.Method == "Fake Revive" then
        local savedPos = nil
        if hrp then savedPos = hrp.CFrame.Position end
        task.spawn(function()
            pcall(function()
                DFunctions.FireSetPlayerMode(true)
            end)
            local newCharacter
            repeat
                newCharacter = LocalPlayer.Character
                task.wait()
            until newCharacter and newCharacter:FindFirstChild("HumanoidRootPart") and newCharacter ~= char
            if newCharacter then
                local newHRP = newCharacter:FindFirstChild("HumanoidRootPart")
                if savedPos and newHRP then
                    task.wait(0.1)
                    newHRP.CFrame = CFrame.new(savedPos)
                end
            end
            SelfRevive.IsProcessing = false
        end)
    else
        SelfRevive.IsProcessing = false
    end
end
function DFunctions.StartSelfRevive()
    local SelfRevive = DConfiguration.SelfRevive
    if SelfRevive.Connections.Heartbeat then return end
    SelfRevive.Enabled = true
    local lastSelfReviveCheck = 0
    SelfRevive.Connections.Heartbeat = RunService.Heartbeat:Connect(function()
        if not SelfRevive.Enabled then return end
        local now = os.clock()
        if now - lastSelfReviveCheck < 0.1 then return end
        lastSelfReviveCheck = now
        local char = LocalPlayer.Character
        if not char then return end
        if not CharacterService then return end
        local ok, charData = pcall(function() return CharacterService:GetCharacterFromPlayer(LocalPlayer) end)
        if ok and charData and charData.DataRegistry and charData.DataRegistry:Get("Downed") then
            DFunctions.SelfReviveRespawn()
        end
    end)
    SelfRevive.Connections.Character = LocalPlayer.CharacterAdded:Connect(function()
        SelfRevive.HasRevived = false
        SelfRevive.IsProcessing = false
        SelfRevive.LastSavedPosition = nil
    end)
end
function DFunctions.StopSelfRevive()
    local SelfRevive = DConfiguration.SelfRevive
    SelfRevive.Enabled = false
    SelfRevive.HasRevived = false
    SelfRevive.IsProcessing = false
    SelfRevive.LastSavedPosition = nil
    for name, conn in pairs(SelfRevive.Connections) do
        if conn then
            conn:Disconnect()
            SelfRevive.Connections[name] = nil
        end
    end
end
function DFunctions.AutoRespawn()
    DFunctions.SelfReviveRespawn()
end
function DFunctions.DisableTouch() end
function DFunctions.CreateTimer()
    local TD = DConfiguration.TimerDisplay
    if LocalPlayer.PlayerGui:FindFirstChild("TimerGui") then return end
    local screenGui = Instance.new("ScreenGui")
    screenGui.Parent = LocalPlayer.PlayerGui
    screenGui.ResetOnSpawn = false
    screenGui.Name = "TimerGui"
    local timerLabel = Instance.new("TextLabel")
    timerLabel.Parent = screenGui
    timerLabel.Size = UDim2.new(0, 200, 0, 50)
    timerLabel.Position = UDim2.new(0.5, -100, 0.1, 0)
    timerLabel.BackgroundTransparency = 1
    timerLabel.TextScaled = true
    timerLabel.Font = Enum.Font.SourceSans
    timerLabel.TextColor3 = Color3.new(1, 1, 1)
    timerLabel.Text = "0:00"
    timerLabel.Name = "TimerLabel"
    -- ลากย้ายได้ และปรับขนาดจากสไลเดอร์ Timer Size
    do
        local UIS = game:GetService("UserInputService")
        local k = DFunctions.TimerScale or 1
        timerLabel.Size = UDim2.new(0, 200 * k, 0, 50 * k)
        if DFunctions.TimerPos then timerLabel.Position = DFunctions.TimerPos end
        timerLabel.Active = true
        timerLabel.InputBegan:Connect(function(input)
            if input.UserInputType ~= Enum.UserInputType.Touch and input.UserInputType ~= Enum.UserInputType.MouseButton1 then return end
            local start, origin = input.Position, timerLabel.Position
            local move, stop
            move = UIS.InputChanged:Connect(function(i)
                if i == input or i.UserInputType == Enum.UserInputType.MouseMovement then
                    local d = i.Position - start
                    timerLabel.Position = UDim2.new(origin.X.Scale, origin.X.Offset + d.X, origin.Y.Scale, origin.Y.Offset + d.Y)
                    DFunctions.TimerPos = timerLabel.Position
                end
            end)
            stop = UIS.InputEnded:Connect(function(i)
                if i == input or i.UserInputType == Enum.UserInputType.MouseButton1 then
                    move:Disconnect()
                    stop:Disconnect()
                end
            end)
        end)
    end
    TD.TimerGui = screenGui
    TD.Enabled = true
    if TD.TimerConn then TD.TimerConn:Disconnect() end
    local lastTimerDisplayUpdate = 0
    TD.TimerConn = RunService.Heartbeat:Connect(function()
        if not TD.Enabled then return end
        local now = os.clock()
        if now - lastTimerDisplayUpdate < 1 then return end
        lastTimerDisplayUpdate = now
        local seconds = nil
        if ServerStateRegistryService and ServerStateRegistryService.Registry then
            seconds = ServerStateRegistryService.Registry.Time
        end
        if type(seconds) == "number" and seconds >= 0 and seconds ~= -1 then
            local m = math.floor(seconds / 60)
            local s = math.floor(seconds % 60)
            local text = string.format("%d:%02d", m, s)
            if timerLabel.Text ~= text then timerLabel.Text = text end
        else
            if timerLabel.Text ~= "--:--" then timerLabel.Text = "--:--" end
        end
    end)
end
function DFunctions.RemoveTimer()
    local TD = DConfiguration.TimerDisplay
    TD.Enabled = false
    if TD.TimerConn then
        TD.TimerConn:Disconnect()
        TD.TimerConn = nil
    end
    if LocalPlayer.PlayerGui:FindFirstChild("TimerGui") then
        LocalPlayer.PlayerGui.TimerGui:Destroy()
    end
    TD.TimerGui = nil
end
function DFunctions.CreateSpecialRoundDisplay()
    local TD = DConfiguration.TimerDisplay
    if LocalPlayer.PlayerGui:FindFirstChild("SpecialRoundGui") then return end
    local screenGui = Instance.new("ScreenGui")
    screenGui.Parent = LocalPlayer.PlayerGui
    screenGui.ResetOnSpawn = false
    screenGui.Name = "SpecialRoundGui"
    local specialLabel = Instance.new("TextLabel")
    specialLabel.Parent = screenGui
    specialLabel.Size = UDim2.new(0, 300, 0, 40)
    specialLabel.Position = UDim2.new(0.5, -150, 0.16, 0)
    specialLabel.BackgroundTransparency = 1
    specialLabel.TextScaled = true
    specialLabel.Font = Enum.Font.SourceSans
    specialLabel.TextColor3 = Color3.new(1, 1, 1)
    specialLabel.Text = ""
    specialLabel.Name = "SpecialRoundLabel"
    TD.SpecialGui = screenGui
    TD.SpecialRoundEnabled = true
    if TD.SpecialConn then TD.SpecialConn:Disconnect() end
    local lastSpecialRoundUpdate = 0
    local specialRoundTitleCache = {}
    TD.SpecialConn = RunService.Heartbeat:Connect(function()
        if not TD.SpecialRoundEnabled then return end
        local now = os.clock()
        if now - lastSpecialRoundUpdate < 0.5 then return end
        lastSpecialRoundUpdate = now
        local special = nil
        if ServerStateRegistryService and ServerStateRegistryService.Registry then
            special = ServerStateRegistryService.Registry.SpecialRound
        end
        if special and special ~= false and special ~= "" then
            local key = tostring(special)
            local title = specialRoundTitleCache[key]
            if not title then
                title = key
                local resolvedTitle = false
                pcall(function()
                    local info = ReplicatedStorage:FindFirstChild("Info")
                    local folder = info and info:FindFirstChild("SpecialRounds")
                    local mod = folder and folder:FindFirstChild(key)
                    if mod and mod:IsA("ModuleScript") then
                        local ok, data = pcall(require, mod)
                        if ok and data and data.Title then
                            title = data.Title
                            resolvedTitle = true
                        end
                    end
                end)
                
                if resolvedTitle then specialRoundTitleCache[key] = title end
            end
            if specialLabel.Text ~= title then specialLabel.Text = title end
        else
            if specialLabel.Text ~= "" then specialLabel.Text = "" end
        end
    end)
end
function DFunctions.RemoveSpecialRoundDisplay()
    local TD = DConfiguration.TimerDisplay
    TD.SpecialRoundEnabled = false
    if TD.SpecialConn then
        TD.SpecialConn:Disconnect()
        TD.SpecialConn = nil
    end
    if LocalPlayer.PlayerGui:FindFirstChild("SpecialRoundGui") then
        LocalPlayer.PlayerGui.SpecialRoundGui:Destroy()
    end
    TD.SpecialGui = nil
end
function DFunctions.RemoveReduceRewards() end
function DFunctions.DisableInvisParts(state)
    local map = workspace:FindFirstChild("Map")
    if not map then return end
    local invis = map:FindFirstChild("InvisParts") or map:FindFirstChild("MapLogic")
    if not invis then return end
    for _, v in pairs(invis:GetDescendants()) do
        if v:IsA("BasePart") then
            v.CanCollide = state
        end
    end
end
function DFunctions.DisableCameraShake() end
function DFunctions.GetDownedPlayer()
    local folder = workspace:FindFirstChild("Players")
    if not folder then return nil end
    for _, v in pairs(folder:GetChildren()) do
        if v:GetAttribute("Downed") and v:FindFirstChild("HumanoidRootPart") then
            return v
        end
    end
    return nil
end
function DFunctions.GetEventNPC() return nil end
function DFunctions.TPEventNPC() end
function DFunctions.GetObjective()
    local objectives = {}
    local map = workspace:FindFirstChild("Map")
    if not map then
        local gameFolder = workspace:FindFirstChild("Game")
        map = gameFolder and gameFolder:FindFirstChild("Map")
    end
    if not map then return objectives end
    local parts = map:FindFirstChild("Parts") or map:FindFirstChild("MapLogic")
    if not parts then return objectives end
    local objectivesFolder = parts:FindFirstChild("Objectives")
    if not objectivesFolder then return objectives end
    for _, obj in pairs(objectivesFolder:GetChildren()) do
        if obj:GetAttribute("Completed") == true then continue end
        local primaryPart = obj.PrimaryPart or obj:FindFirstChildWhichIsA("BasePart")
        if primaryPart or obj:IsA("BasePart") then
            table.insert(objectives, {
                Name = obj.Name,
                Part = primaryPart or obj,
                Position = (primaryPart or obj).Position,
                Tag = obj:GetAttribute("Tag"),
                Instance = obj
            })
        end
    end
    return objectives
end
local FarmPart
function DFunctions.AFKFarming()
    local character = LocalPlayer.Character
    local hrp = character and character:FindFirstChild("HumanoidRootPart")
    if not hrp then return end
    if not FarmPart then
        FarmPart = Instance.new("Part")
        FarmPart.Size = Vector3.new(80, 1, 80)
        FarmPart.Anchored = true
        FarmPart.CanCollide = true
        FarmPart.Name = "AFKFarmPad"
        FarmPart.CFrame = CFrame.new(1131, 1015, 2222)
        FarmPart.Parent = workspace
    end
    if DFunctions.Orbit and DFunctions.Orbit.On then
        DFunctions.Orbit.Until = os.clock() + 1.6 -- ให้ลูปบินวนเป็นคนขยับตัวแทน
        return
    end
    hrp.CFrame = FarmPart.CFrame + Vector3.new(0, 3, 0)
end
function DFunctions.RevivePlayer()
    local downed = DFunctions.GetDownedPlayer()
    if downed and downed:FindFirstChild("HumanoidRootPart") then
        local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
        if hrp then
            hrp.CFrame = CFrame.new(downed.HumanoidRootPart.Position + Vector3.new(0, 2, 0))
        end
    else
        DFunctions.AFKFarming()
    end
end
function DFunctions.PointFarming()
    local objectives = DFunctions.GetObjective()
    if type(objectives) ~= "table" or #objectives == 0 then return end
    for _, objective in ipairs(objectives) do
        local inst = objective.Instance
        if inst and inst:FindFirstChild("WhenActivated") then
            local tagValue = objective.Tag or inst:GetAttribute("Tag")
            if tagValue then
                pcall(function()
                    DFunctions.FindRemote("Interact"):FireServer("Dynamic", tagValue)
                end)
                task.wait(0.2)
            end
        end
    end
end
function DFunctions.TicketsFarming()
    local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
    if not hrp then return end
    local ticketsFolder = workspace:FindFirstChild("Effects") and workspace.Effects:FindFirstChild("Tickets")
    if not ticketsFolder then
        DFunctions.AFKFarming()
        return
    end
    local skipBoost = DConfiguration.AutoFarm.SkipBoosts ~= false
    local BOOST = { "speed", "jump", "boost", "sprint", "haste", "leap", "buff", "cola", "energy", "swift", "fast", "bounce", "spring", "power", "potion", "drink" }
    local function isBoost(part)
        local m = part.Parent
        local hay = {}
        local cur = m
        for _ = 1, 3 do
            if not cur or cur == ticketsFolder then break end
            hay[#hay + 1] = tostring(cur.Name):lower()
            for _, k in ipairs({ "Type", "Kind", "Name", "Item", "Boost", "Buff" }) do
                local a = cur:GetAttribute(k)
                if type(a) == "string" then hay[#hay + 1] = a:lower() end
            end
            cur = cur.Parent
        end
        for _, h in ipairs(hay) do
            for _, k in ipairs(BOOST) do
                if string.find(h, k, 1, true) then return true, h end
            end
        end
        return false
    end
    DFunctions.TicketNamesSeen = DFunctions.TicketNamesSeen or {}
    local bestPart, bestDist = nil, math.huge
    for _, v in ipairs(ticketsFolder:GetDescendants()) do
        if v:IsA("BasePart") and v.Name == "HumanoidRootPart" then
            local boost, why = isBoost(v)
            local nm = v.Parent and v.Parent.Name or "?"
            if not (skipBoost and boost) then
                local d = (v.Position - hrp.Position).Magnitude
                if d < bestDist then bestPart, bestDist = v, d end
            end
        end
    end
    if bestPart then
        -- บินวนรอบ ticket รัศมี 5.2 studs จนกว่าจะเก็บได้ (วนรอบละ 0.6 วิ)
        local a = os.clock() * math.pi * 2 / 0.6
        local pos = bestPart.Position + Vector3.new(math.cos(a), 0, math.sin(a)) * 5.2
        hrp.AssemblyLinearVelocity = Vector3.zero
        hrp.CFrame = CFrame.lookAt(pos, Vector3.new(bestPart.Position.X, pos.Y, bestPart.Position.Z))
        return
    end
    DFunctions.AFKFarming()
end
function DFunctions.AutoVote() end
function DFunctions.NormalizeVIPString(str)
    return tostring(str or ""):gsub("%s+", ""):lower()
end
function DFunctions.AdminCommand(commandString)
    local cmd = DFunctions.FindRemote("Command", "Admin")
    if not cmd then return end
    pcall(function()
        cmd:FireServer(commandString)
    end)
end
function DFunctions.SetVIPCommands()
    local VIP = DConfiguration.AutoFarm.VIPAutomations
    local svc = ServerStateRegistryService
    if not svc then return end
    local function getState(key)
        if svc.Registry then
            return svc.Registry[key]
        end
        return nil
    end
    local function normalize(str)
        return tostring(str or ""):gsub("%s+", ""):lower()
    end
    local function getMapDisplayName(moduleName)
        local mapsFolder = ReplicatedStorage:FindFirstChild("Info") and ReplicatedStorage.Info:FindFirstChild("Maps")
        if not mapsFolder then return nil end
        local mod = mapsFolder:FindFirstChild(moduleName)
        if mod and mod:IsA("ModuleScript") then
            local ok, data = pcall(require, mod)
            if ok and data and data.Name then
                return data.Name
            end
        end
        return nil
    end
    local function getMapModuleName(displayName)
        local mapsFolder = ReplicatedStorage:FindFirstChild("Info") and ReplicatedStorage.Info:FindFirstChild("Maps")
        if not mapsFolder then return nil end
        for _, mod in ipairs(mapsFolder:GetChildren()) do
            if mod:IsA("ModuleScript") then
                local ok, data = pcall(require, mod)
                if ok and data and data.Name then
                    if normalize(data.Name) == normalize(displayName) then
                        return mod.Name
                    end
                end
            end
        end
        return nil
    end
    local function getSpecialRoundDisplayName(moduleName)
        local srFolder = ReplicatedStorage:FindFirstChild("Info") and ReplicatedStorage.Info:FindFirstChild("SpecialRounds")
        if not srFolder then return nil end
        local mod = srFolder:FindFirstChild(moduleName)
        if mod and mod:IsA("ModuleScript") then
            local ok, data = pcall(require, mod)
            if ok and data and data.Name then
                return data.Name
            end
        end
        return nil
    end
    local function getSpecialRoundModuleName(displayName)
        local srFolder = ReplicatedStorage:FindFirstChild("Info") and ReplicatedStorage.Info:FindFirstChild("SpecialRounds")
        if not srFolder then return nil end
        for _, mod in ipairs(srFolder:GetChildren()) do
            if mod:IsA("ModuleScript") then
                local ok, data = pcall(require, mod)
                if ok and data and data.Name then
                    if normalize(data.Name) == normalize(displayName) then
                        return mod.Name
                    end
                end
            end
        end
        return nil
    end
    if VIP.AutoMap and VIP.MapInput and VIP.MapInput ~= "" then
        if tick() - (VIP.LastMapSet or 0) >= 1 then
            VIP.LastMapSet = tick()
            local current = getState("Map")
            local desired = VIP.MapInput
            local match = false
            local nc = normalize(current)
            local nd = normalize(desired)
            if nc == nd then
                match = true
            else
                local display = getMapDisplayName(desired)
                if display and normalize(display) == nc then
                    match = true
                end
                if not match then
                    local moduleName = getMapModuleName(desired)
                    if moduleName and normalize(moduleName) == nc then
                        match = true
                    end
                end
            end
            if not match then
                local isLoading = getState("MapLoading")
                if type(isLoading) == "string" then
                    else
                    DFunctions.AdminCommand("!Map " .. desired)
                    VIP.LastMapSet = tick()
                end
            end
        end
    end
    if VIP.AutoSpecialRound and VIP.SpecialRoundInput and VIP.SpecialRoundInput ~= "" then
        if tick() - (VIP.LastSRSet or 0) >= 1 then
            VIP.LastSRSet = tick()
            local current = getState("SpecialRound")
            local desired = VIP.SpecialRoundInput
            local match = false
            local nc = normalize(current)
            local nd = normalize(desired)
            if nc == nd then
                match = true
            else
                local display = getSpecialRoundDisplayName(desired)
                if display and normalize(display) == nc then
                    match = true
                end
                if not match then
                    local moduleName = getSpecialRoundModuleName(desired)
                    if moduleName and normalize(moduleName) == nc then
                        match = true
                    end
                end
            end
            if not match then
                DFunctions.AdminCommand("!SpecialRound " .. desired)
                VIP.LastSRSet = tick()
                end
        end
    end
    if VIP.AutoTimer and VIP.TimerInput and VIP.TimerInput ~= "" then
        if tick() - (VIP.LastTimerSet or 0) >= 3 then
            local roundStatus = getState("RoundStatus")
            local roundState = VIP.TimerRoundState or 1
            local shouldFire = false
            if roundState == 1 and roundStatus == 2 then
                shouldFire = true
            elseif roundState == 2 and roundStatus ~= 2 then
                shouldFire = true
            elseif roundState == 3 then
                shouldFire = true
            end
            if shouldFire then
                local currentTime = getState("Time")
                local desiredNum = tonumber(VIP.TimerInput)
                if desiredNum and (currentTime == nil or currentTime ~= desiredNum) then
                    DFunctions.AdminCommand("!Time " .. tostring(desiredNum))
                    VIP.LastTimerSet = tick()
                end
            end
        end
    end
end
function DFunctions.GetItemRegistry()
    if ItemRegistry then return ItemRegistry end
    return ItemRegistry
end
function DFunctions.GetEmotesName()
    local names = {}
    local reg = DFunctions.GetItemRegistry()
    if not reg then return names end
    local byCat = reg.GetByCategory and reg.GetByCategory("Emotes")
    if byCat then
        for id, entry in pairs(byCat) do
            if entry and entry.Module then
                table.insert(names, entry.Module.Name)
            end
        end
    end
    if #names == 0 then
        local all = reg.GetAll and reg.GetAll()
        if all then
            for id, entry in pairs(all) do
                if entry and entry.Categories then
                    for _, cat in ipairs(entry.Categories) do
                        if tostring(cat):lower():find("emote") then
                            table.insert(names, entry.Module.Name)
                            break
                        end
                    end
                end
            end
        end
    end
    table.sort(names)
    return names
end
function DFunctions.GetMultipleShopItems()
    local names = {}
    local reg = DFunctions.GetItemRegistry()
    if not reg or not reg.GetAll then return names end
    local allIds = reg.GetAll()
    for id, _ in pairs(allIds) do
        local config = reg.GetConfig(id)
        if config and config.PurchaseInfo then
            local purchase = config.PurchaseInfo
            if purchase.AppearsIn == "Shop" and purchase.OwnershipType == "Multiple" then
                local name = config.AppearanceInfo and config.AppearanceInfo.Name or config.Name or "Unknown"
                table.insert(names, name)
            end
        end
    end
    table.sort(names)
    return names
end
function DFunctions.BuyItem()
    local selected = DConfiguration.AutoFarm.PurchaseAutomations.Selected
    if not selected or selected == "" then return end
    local reg = DFunctions.GetItemRegistry()
    if not reg or not reg.GetAll then return end
    local allIds = reg.GetAll()
    local itemId = nil
    for id, _ in pairs(allIds) do
        local config = reg.GetConfig(id)
        if config and config.PurchaseInfo then
            local purchase = config.PurchaseInfo
            if purchase.AppearsIn == "Shop" and purchase.OwnershipType == "Multiple" then
                local name = config.AppearanceInfo and config.AppearanceInfo.Name or config.Name or "Unknown"
                if name == selected then
                    itemId = id
                    break
                end
            end
        end
    end
    if not itemId then return end
    local amount = DConfiguration.AutoFarm.PurchaseAutomations.Amount or 1
    local userData = game:GetService("ReplicatedStorage"):FindFirstChild("Shared")
        and ReplicatedStorage.Shared:FindFirstChild("UserData")
    -- ตำแหน่งใหม่ (RemoteFunction): Shared.UserData.Remotes.Purchase
    local purchaseFn = userData and userData:FindFirstChild("Remotes") and userData.Remotes:FindFirstChild("Purchase")
    if purchaseFn and purchaseFn:IsA("RemoteFunction") then
        pcall(function() purchaseFn:InvokeServer(itemId, amount) end)
        return
    end
    -- ตำแหน่งเดิม (เผื่อเกมย้อนกลับ)
    local purchaseEvent = userData and userData:FindFirstChild("Events")
        and userData.Events:FindFirstChild("Requests")
        and userData.Events.Requests:FindFirstChild("Purchase")
    if not purchaseEvent then return end
    pcall(function()
        if purchaseEvent:IsA("RemoteFunction") then
            purchaseEvent:InvokeServer(itemId, amount)
        else
            purchaseEvent:FireServer(itemId, amount)
        end
    end)
end
function DFunctions.GetMultipleShopItems()
    local names = {}
    local reg = DFunctions.GetItemRegistry()
    if not reg or not reg.GetAll then return names end
    local allIds = reg.GetAll()
    for id, _ in pairs(allIds) do
        local config = reg.GetConfig(id)
        if config and config.PurchaseInfo then
            local purchase = config.PurchaseInfo
            if purchase.AppearsIn == "Shop" and purchase.OwnershipType == "Multiple" then
                local name = config.AppearanceInfo and config.AppearanceInfo.Name or config.Name or "Unknown"
                table.insert(names, name)
            end
        end
    end
    table.sort(names)
    return names
end
function DFunctions.BuyItem()
    local selected = DConfiguration.AutoFarm.PurchaseAutomations.Selected
    if not selected or selected == "" then return end
    local reg = DFunctions.GetItemRegistry()
    if not reg or not reg.GetAll then return end
    local allIds = reg.GetAll()
    local itemId = nil
    for id, _ in pairs(allIds) do
        local config = reg.GetConfig(id)
        if config and config.PurchaseInfo then
            local purchase = config.PurchaseInfo
            if purchase.AppearsIn == "Shop" and purchase.OwnershipType == "Multiple" then
                local name = config.AppearanceInfo and config.AppearanceInfo.Name or config.Name or "Unknown"
                if name == selected then
                    itemId = id
                    break
                end
            end
        end
    end
    if not itemId then return end
    local amount = DConfiguration.AutoFarm.PurchaseAutomations.Amount or 1
    local userData = game:GetService("ReplicatedStorage"):FindFirstChild("Shared")
        and ReplicatedStorage.Shared:FindFirstChild("UserData")
    -- ตำแหน่งใหม่ (RemoteFunction): Shared.UserData.Remotes.Purchase
    local purchaseFn = userData and userData:FindFirstChild("Remotes") and userData.Remotes:FindFirstChild("Purchase")
    if purchaseFn and purchaseFn:IsA("RemoteFunction") then
        pcall(function() purchaseFn:InvokeServer(itemId, amount) end)
        return
    end
    -- ตำแหน่งเดิม (เผื่อเกมย้อนกลับ)
    local purchaseEvent = userData and userData:FindFirstChild("Events")
        and userData.Events:FindFirstChild("Requests")
        and userData.Events.Requests:FindFirstChild("Purchase")
    if not purchaseEvent then return end
    pcall(function()
        if purchaseEvent:IsA("RemoteFunction") then
            purchaseEvent:InvokeServer(itemId, amount)
        else
            purchaseEvent:FireServer(itemId, amount)
        end
    end)
end
function DFunctions.GetItemByName(name)
    local reg = DFunctions.GetItemRegistry()
    if not reg or not name or name == "" then return nil end
    if reg.TryGetByName then
        return reg.TryGetByName(name)
    end
    return nil
end
function DFunctions.GetItemConfig(nameOrId)
    local reg = DFunctions.GetItemRegistry()
    if not reg then return nil end
    local id = tonumber(nameOrId)
    if not id and reg.TryGetByName then
        local entry = reg.TryGetByName(tostring(nameOrId))
        if entry then id = entry.Id end
    end
    if id and reg.GetConfig then
        return reg.GetConfig(id)
    end
    return nil
end
function DFunctions.GetSafeCFrame(typ, root, tdist, nextbotPos)
    if typ == "Spawn" then
        local map = workspace:FindFirstChild("Map")
        local spawns = map and (map:FindFirstChild("ItemSpawns") or map:FindFirstChild("Spawns") or map:FindFirstChild("MapLogic"))
        if spawns then
            local parts = {}
            for _, p in pairs(spawns:GetDescendants()) do
                if p:IsA("BasePart") then table.insert(parts, p) end
            end
            if #parts > 0 then
                local r = parts[math.random(1, #parts)]
                return CFrame.new(r.Position + Vector3.new(0, 3, 0))
            end
        end
    elseif typ == "Players" then
        local players = Players:GetPlayers()
        local candidates = {}
        for _, plr in pairs(players) do
            if plr ~= LocalPlayer and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
                table.insert(candidates, plr)
            end
        end
        if #candidates > 0 then
            local r = candidates[math.random(1, #candidates)]
            return r.Character.HumanoidRootPart.CFrame + Vector3.new(0, 3, 0)
        end
    elseif typ == "Distance" and root and nextbotPos then
        local dir = (root.Position - nextbotPos)
        if dir.Magnitude > 0.1 then
            return CFrame.new(root.Position + dir.Unit * (tdist or 100))
        end
    end
    return root and (root.CFrame + Vector3.new(0, 50, 0)) or CFrame.new(0, 100, 0)
end
function DFunctions.AntiNextbot()
    local myChar = LocalPlayer.Character
    local myHRP = myChar and myChar:FindFirstChild("HumanoidRootPart")
    if not myHRP then return end
    local range = DConfiguration.Combat.AntiNextbotRange or 50
    local tpType = DConfiguration.Combat.AntiNextbotType or "Spawn"
    local function checkFolder(folder)
        if not folder then return false end
        for _, v in pairs(folder:GetChildren()) do
            if v:IsA("Model") and v:GetAttribute("Team") == "Nextbot" and v:FindFirstChild("HumanoidRootPart") then
                if (myHRP.Position - v.HumanoidRootPart.Position).Magnitude < range then
                    local target = DFunctions.GetSafeCFrame(tpType, myHRP, 100, v.HumanoidRootPart.Position)
                    if target then myHRP.CFrame = target end
                    return true
                end
            end
        end
        return false
    end
    if checkFolder(workspace:FindFirstChild("Players")) then return end
    local gameFolder = workspace:FindFirstChild("Game")
    if gameFolder then checkFolder(gameFolder:FindFirstChild("Players")) end
end
function DFunctions.GetAdjustments() end
function DFunctions.setTSpeed(value)
    DFunctions.MovementValueSet("Speed", tonumber(value) or 1500)
end
function DFunctions.setTJump(value)
    DFunctions.MovementValueSet("JumpHeight", tonumber(value) or 3)
end
function DFunctions.setTJumpCap(value)
    DFunctions.MovementValueSet("JumpCap", tonumber(value) or 1)
end
function DFunctions.setTJumpAcceleration(value)
    DFunctions.MovementValueSet("JumpSpeedMultiplier", tonumber(value) or 1.45)
end
function DFunctions.setTAirStrafe(value)
    DFunctions.MovementValueSet("AirStrafeAcceleration", tonumber(value) or 310)
end
function DFunctions.setTAirAccel(value)
    DFunctions.MovementValueSet("AirAcceleration", tonumber(value) or 1)
end
function DFunctions.setTSprintCap(value)
    DFunctions.MovementValueSet("SprintCap", tonumber(value) or 2)
end
function DFunctions.setTSprintAccel(value)
    DFunctions.MovementValueSet("SprintAcceleration", tonumber(value) or 1)
end
function DFunctions.setTFriction(value)
    DFunctions.MovementValueSet("Friction", tonumber(value) or 5)
end
function DFunctions.setTFriction() end
function DFunctions.setAutoJumpEnabled() end
function DFunctions.setStrafeAcceleration() end
function DFunctions.SetPreviousAdjustment() end
function DFunctions.GetSpeedometer()
    local shared = LocalPlayer.PlayerGui:FindFirstChild("Shared")
    if not shared then return nil end
    local hud = shared:FindFirstChild("HUD")
    if not hud then return nil end
    local overlay = hud:FindFirstChild("Overlay")
    if not overlay then return nil end
    local default = overlay:FindFirstChild("Default")
    if not default then return nil end
    local charInfo = default:FindFirstChild("CharacterInfo")
    if not charInfo then return nil end
    local item = charInfo:FindFirstChild("Item")
    if not item then return nil end
    local speedometer = item:FindFirstChild("Speedometer")
    if not speedometer then return nil end
    return speedometer:FindFirstChild("Players")
end
-- ต่อ/ตัดลูปแบบ Heartbeat (ไม่บล็อก callback ของปุ่ม)
DFunctions.Loops = DFunctions.Loops or {}
function DFunctions.SetLoop(name, state, fn)
    if DFunctions.Loops[name] then
        DFunctions.Loops[name]:Disconnect()
        DFunctions.Loops[name] = nil
    end
    if state then
        DFunctions.Loops[name] = game:GetService("RunService").Heartbeat:Connect(function(dt)
            pcall(fn, dt)
        end)
    end
end
-- Modify Bounce: ตกแรงพอแล้วใกล้ถึงพื้น จะเด้งขึ้นด้วยความเร็วที่ตั้งไว้ (Player Bounce / Emote Bounce ตอนเล่นอีโมต)
DFunctions.BounceState = { bounced = false, last = 0 }
DFunctions.BounceRay = RaycastParams.new()
DFunctions.BounceRay.FilterType = Enum.RaycastFilterType.Exclude
DFunctions.BounceRay.IgnoreWater = true
DFunctions.BounceRay.RespectCanCollide = true
function DFunctions.BounceFunction(dt)
    local cfg = DConfiguration.Misc.Utilities.BounceModification
    if not cfg.Enabled then return end
    local char = LocalPlayer.Character
    local humanoid = char and char:FindFirstChildOfClass("Humanoid")
    local root = char and char:FindFirstChild("HumanoidRootPart")
    if not humanoid or not root then return end
    local state = tostring(char:GetAttribute("State") or "")
    if state == "Downed" then return end
    local BS = DFunctions.BounceState
    local v = root.AssemblyLinearVelocity
    local fall = -v.Y
    -- จำจุดสูงสุดตอนลอย: ต้องตกลงมาจริง ๆ เท่านั้นถึงเด้ง
    if humanoid.FloorMaterial ~= Enum.Material.Air and math.abs(v.Y) < 10 then
        BS.peak = root.Position.Y
    else
        BS.peak = math.max(BS.peak or root.Position.Y, root.Position.Y)
    end
    if fall < 45 then
        if fall >= 0 and fall < 2 and humanoid.FloorMaterial ~= Enum.Material.Air then BS.bounced = false end
        return
    end
    local power = tonumber(string.find(state, "Emot", 1, true) and cfg.EmoteBounce or cfg.DefaultBounce) or 80
    -- เด้งซ้ำเฉพาะเมื่อตกจากที่สูงกว่าเดิมจริงๆ กันเด้งไม่หยุด
    if BS.bounced and fall <= power * 1.15 then return end
    if os.clock() - BS.last < 0.3 then return end
    DFunctions.BounceRay.FilterDescendantsInstances = { char }
    local reach = 3.5 + fall * math.max(dt or 0.016, 0.016) * 2
    local hit = workspace:Raycast(root.Position, Vector3.new(0, -reach, 0), DFunctions.BounceRay)
    if not hit or hit.Normal.Y < 0.5 then return end
    if (BS.peak or root.Position.Y) - root.Position.Y < 8 then return end
    BS.peak = root.Position.Y
    BS.bounced, BS.last = true, os.clock()
    pcall(function() humanoid:ChangeState(Enum.HumanoidStateType.Jumping) end)
    root.AssemblyLinearVelocity = Vector3.new(v.X, power, v.Z)
end
function DFunctions.SuperBounce()
    local char = LocalPlayer.Character
    if not char then return end
    local hrp = char:FindFirstChild("HumanoidRootPart")
    local humanoid = char:FindFirstChild("Humanoid")
    if not hrp or not humanoid then return end
    local prevHip = char:FindFirstChild("R15Visual") and 0.75 or -1.25
    hrp.CanCollide = false
    humanoid.HipHeight = -100
    task.wait(2)
    hrp.CanCollide = true
    humanoid.HipHeight = prevHip
end
function DFunctions.StartLag(ms)
    local LagTime = (ms or 200) * 0.002
    local Character = LocalPlayer.Character
    if not Character then return end
    local hrp = Character:FindFirstChild("HumanoidRootPart")
    if not hrp then return end
    local StoredVelocity = hrp.AssemblyLinearVelocity
    if StoredVelocity.Magnitude < 1 then return end
    local start = tick()
    while tick() - start < LagTime do end
    local Mode = DConfiguration.Misc.Utilities.LagSwitch.Mode
    if Mode == "Demon" then
        -- เกมอัปเดตแล้วเอฟเฟกต์ฟิสิกส์ตอนค้างหายไป: ถ้าตกอยู่แล้วไม่เด้งเอง ให้เด้งขึ้นทันทีหลังค้างจบ
        task.wait()
        if not hrp.Parent then return end
        -- แรงเด้งขึ้นกับความเร็วของเราตอนเริ่มค้าง (เหมือน Fastflags: เร็วมากเด้งแรง ช้าเด้งเบา)
        local power = math.clamp(StoredVelocity.Magnitude * 0.9, 40, 160)
        local nowVel = hrp.AssemblyLinearVelocity
        if StoredVelocity.Y < -5 and nowVel.Y < power * 0.5 then
            hrp.AssemblyLinearVelocity = Vector3.new(nowVel.X, power, nowVel.Z)
        end
        return
    end
    if Mode == "FastFlag" or LagTime < 0.2 then
        if setfflag then
            setfflag("MaxMissedWorldStepsRemembered", "9999")
        end
        return
    end
end
local EdgeParams = RaycastParams.new()
EdgeParams.FilterType = Enum.RaycastFilterType.Blacklist
function DFunctions.ModifyEdgeTrimp()
    local cfg = DConfiguration.Misc.Utilities.EdgeTrimpModification
    if not cfg.Enabled then return end
    local Character = LocalPlayer.Character
    if not Character then return end
    local Root = Character:FindFirstChild("HumanoidRootPart")
    if not Root then return end
    local Velocity = Root.AssemblyLinearVelocity
    local HorizontalVel = Vector3.new(Velocity.X, 0, Velocity.Z)
    local Speed = HorizontalVel.Magnitude
    local now = os.clock()
    EdgeParams.FilterDescendantsInstances = {Character}
    -- จำจุดสูงสุดตอนลอย: วิ่งบนพื้นเฉย ๆ จะไม่เด้ง
    local ground = workspace:Raycast(Root.Position, Vector3.new(0, -4.5, 0), EdgeParams)
    if Velocity.Y > -25 then
        if ground and math.abs(Velocity.Y) < 10 then
            DFunctions.TrimpPeak = Root.Position.Y
        else
            DFunctions.TrimpPeak = math.max(DFunctions.TrimpPeak or Root.Position.Y, Root.Position.Y)
        end
        return
    end
    if not ground or Speed < 22 then return end
    if (DFunctions.TrimpPeak or Root.Position.Y) - Root.Position.Y < 5 then return end
    if now - (DFunctions.LastTrimp or 0) < 0.6 then return end
    local MoveDir = HorizontalVel.Unit
    local PredictTime = math.clamp(Speed / 110, 0.14, 0.24)
    local FutureMovePos = Root.Position + HorizontalVel * PredictTime + MoveDir * 2.5
    local dropThreshold = tonumber(cfg.DownThreshold) or 4.5
    local heightMult = tonumber(cfg.HeightMultiplier) or 1.5
    -- ของเดิมยิง ray ลึกแค่ 4 stud ใต้ตัว จึงไม่มีทางถึง Falling Threshold 4.5 เลย
    local downHit = workspace:Raycast(FutureMovePos + Vector3.new(0, 2, 0), Vector3.new(0, -(dropThreshold + 40), 0), EdgeParams)
    local drop = downHit and (Root.Position.Y - downHit.Position.Y) or math.huge
    if drop >= dropThreshold then
        DFunctions.LastTrimp = now
        DFunctions.LastGrounded = 0
        DFunctions.TrimpPeak = Root.Position.Y
        Root.AssemblyLinearVelocity = HorizontalVel * 1.05 + Vector3.new(0, math.clamp(Speed * 0.7, 22, 85) * heightMult, 0)
    end
end
local CharacterTag = nil
local function GetCharacterTag(character)
    if not character then return nil end
    return character:GetAttribute("Tag")
end
if LocalPlayer.Character then CharacterTag = GetCharacterTag(LocalPlayer.Character) end
LocalPlayer.CharacterAdded:Connect(function(c) CharacterTag = GetCharacterTag(c) end)
local function getCurrentSpeed(character)
    if not character then return 0 end
    local hrp = character:FindFirstChild("HumanoidRootPart")
    if not hrp then return 0 end
    local velocity = hrp.AssemblyLinearVelocity
    return (velocity.X * velocity.X + velocity.Z * velocity.Z) ^ 0.5
end
-- ===== FIX: ReplicatedStorage.Events หายไปจากเกมเวอร์ชันใหม่ =====
-- 1) หา remote ตามชื่อทั่ว ReplicatedStorage (ไม่ผูกกับโฟลเดอร์ Events)
DFunctions.RemoteCache = DFunctions.RemoteCache or {}
DFunctions.RemoteMissAt = DFunctions.RemoteMissAt or {}
function DFunctions.FindRemote(name, parentName)
    local key = parentName and (parentName .. "/" .. name) or name
    local cached = DFunctions.RemoteCache[key]
    if cached and cached.Parent then return cached end
    local missAt = DFunctions.RemoteMissAt[key]
    if missAt and os.clock() - missAt < 30 then return nil end

    local function isRemote(d)
        return d:IsA("RemoteEvent") or d:IsA("RemoteFunction") or d:IsA("UnreliableRemoteEvent")
    end
    local found
    -- 1) ตำแหน่งใหม่ที่ยืนยันแล้ว: ReplicatedStorage.Remotes.Character.<name>
    if not parentName then
        local remotes = ReplicatedStorage:FindFirstChild("Remotes")
        local charFolder = remotes and remotes:FindFirstChild("Character")
        local c = charFolder and charFolder:FindFirstChild(name)
        if c and isRemote(c) then found = c end
    end
    -- 2) โฟลเดอร์ Events เดิม
    if not found and not parentName then
        local events = ReplicatedStorage:FindFirstChild("Events")
        local c = events and events:FindFirstChild(name)
        if c and isRemote(c) then found = c end
    end
    -- 3) ค้นใน Remotes ทั้งโฟลเดอร์ แล้วค่อยทั้ง ReplicatedStorage
    if not found then
        local roots = {}
        local remotes = ReplicatedStorage:FindFirstChild("Remotes")
        if remotes then roots[#roots + 1] = remotes end
        roots[#roots + 1] = ReplicatedStorage
        for _, searchRoot in ipairs(roots) do
            for _, d in ipairs(searchRoot:GetDescendants()) do
                if d.Name == name and isRemote(d)
                    and (not parentName or (d.Parent and d.Parent.Name == parentName)) then
                    found = d
                    break
                end
            end
            if found then break end
        end
    end
    if found then
        DFunctions.RemoteCache[key] = found
        DFunctions.RemoteMissAt[key] = nil
    else
        DFunctions.RemoteMissAt[key] = os.clock()
    end
    return found
end

function DFunctions.FireSetPlayerMode(value)
    local r = DFunctions.FindRemote("SetPlayerMode")
    if r then
        pcall(function() r:FireServer(value) end)
        return true
    end
    return false
end

task.delay(10, function()
    local missing = {}
    for _, n in ipairs({ "SetPlayerMode", "Interact", "CharacterTask" }) do
        if not DFunctions.FindRemote(n) then missing[#missing + 1] = n end
    end
    if #missing > 0 then
        pcall(function()
            BolongCompat:Notify({ Title = "ไม่พบ Remote", Content = "ไม่พบ: " .. table.concat(missing, ", ") .. " (ฟีเจอร์ที่ใช้ตัวนี้อาจไม่ทำงาน)", Duration = 8 })
        end)
    end
end)

-- 2) หา stats table จริงของ Movement จาก instance ที่กำลังทำงาน (ไม่พึ่ง firesignal)
DFunctions.StatsTables = DFunctions.StatsTables or {}
DFunctions.DesiredStats = DFunctions.DesiredStats or {}

function DFunctions.CaptureStats(inst)
    local found, seen = {}, {}
    local function visit(t, depth)
        if type(t) ~= "table" or seen[t] or depth > 3 or #found >= 6 then return end
        seen[t] = true
        if rawget(t, "Friction") ~= nil and rawget(t, "AirStrafeAcceleration") ~= nil then
            found[#found + 1] = t
        end
        pcall(function()
            for _, v in next, t do
                if type(v) == "table" then visit(v, depth + 1) end
            end
        end)
    end
    visit(inst, 0)
    visit(MovementModule, 1)
    return found
end

-- สำรอง: สแกน getgc แต่ตัด table ของ hub เอง (Default = {Friction=5,...}) ออก
function DFunctions.ScanStatsGC()
    if typeof(getgc) ~= "function" then return {} end
    local own, seen = {}, {}
    local function mark(t, depth)
        if type(t) ~= "table" or seen[t] or depth > 6 then return end
        seen[t] = true
        own[t] = true
        for _, v in next, t do
            if type(v) == "table" then mark(v, depth + 1) end
        end
    end
    mark(DConfiguration, 0)
    local found = {}
    pcall(function()
        for _, v in ipairs(getgc(true)) do
            if type(v) == "table" and not own[v]
                and rawget(v, "Friction") ~= nil and rawget(v, "AirStrafeAcceleration") ~= nil
                and rawget(v, "JumpCap") ~= nil and rawget(v, "Speed") ~= nil then
                found[#found + 1] = v
                if #found >= 6 then break end
            end
        end
    end)
    return found
end

function DFunctions.OnNewMovementInstance(inst)
    local found = DFunctions.CaptureStats(inst)
    if #found == 0 then found = DFunctions.ScanStatsGC() end
    DFunctions.StatsTables = found
    for name, val in pairs(DFunctions.DesiredStats) do
        DFunctions.MovementValueSet(name, val)
    end
end

-- JumpCap: ค่าที่ตั้งคือ "ค่าพื้นฐาน" ส่วนโบนัสจากเกม (เช่น Spring Shoe +1) ต้องคงไว้บวกเพิ่ม
-- เดิมเขียนทับเป็นค่าที่ตั้งตรงๆ ทำให้ Spring Shoe ไม่ได้กระโดดเพิ่ม
-- วิธีตรวจ: ถ้าค่าในตารางไม่ตรงกับที่เราเขียนไว้ครั้งล่าสุด แปลว่าเกมเป็นคนเปลี่ยน (ใส่/ถอดรองเท้า) จึงจำค่านั้นเป็นของเกม
DFunctions.JumpCapState = DFunctions.JumpCapState or setmetatable({}, { __mode = "k" })
function DFunctions.IsNoJumpRound()
    local reg = ServerStateRegistryService and ServerStateRegistryService.Registry
    local special = reg and reg.SpecialRound
    if type(special) ~= "string" then return false end
    return (string.lower(special):gsub("[%s_%-]", "")):find("nojump", 1, true) ~= nil
end
function DFunctions.ResolveJumpCap(t, desired)
    local st = DFunctions.JumpCapState[t]
    if not st then
        st = {}
        DFunctions.JumpCapState[t] = st
    end
    local cur = rawget(t, "JumpCap")
    if type(cur) == "number" and cur ~= st.last then
        st.game = cur
    end
    local def = 1
    pcall(function()
        def = DConfiguration.Misc.PlayerAdjustment.Default.JumpCap or 1
    end)
    local bonus = 0
    if type(st.game) == "number" and st.game > def then
        bonus = st.game - def
    end
    -- Auto Jump ทำงานอยู่ + ลอยอยู่ + ผู้เล่นไม่ได้กดกระโดดเอง = ไม่ให้โบนัส Spring Shoe (กันกระโดดเพิ่มอัตโนมัติ)
    if DFunctions.JumpCapBlock then bonus = 0 end
    local out = desired + bonus
    -- เกมสั่งห้ามกระโดด (หรือรอบ No Jumping) ต้องไม่เขียนทับ
    if DFunctions.IsNoJumpRound() or (type(st.game) == "number" and st.game <= 0) then out = 0 end
    st.last = out
    return out
end

function DFunctions.MovementValueSet(MovementType, value)
    DFunctions.DesiredStats[MovementType] = value
    -- ทางหลัก: เขียนตรงลง stats table ของเกม
    for _, t in ipairs(DFunctions.StatsTables) do
        if rawget(t, MovementType) ~= nil then
            local v = value
            if MovementType == "JumpCap" and type(value) == "number" then
                v = DFunctions.ResolveJumpCap(t, value)
            end
            pcall(rawset, t, MovementType, v)
        end
    end
    pcall(function()
        local mv = DFunctions.GetLiveMovement and DFunctions.GetLiveMovement()
        if mv then DFunctions.ApplyDesiredStats(mv) end
    end)
    -- ทางเดิม (ใช้ได้เมื่อ CharacterTask ยังอยู่): อ่าน Tag สดทุกครั้ง กัน Tag เก่าค้าง
    local ct = DFunctions.FindRemote("CharacterTask")
    if ct and typeof(firesignal) == "function" then
        local char = LocalPlayer.Character
        local tag = char and char:GetAttribute("Tag")
        if tag then
            pcall(firesignal, ct.OnClientEvent, tag, "ModifyMovement", { MovementType, value })
        end
    end
end
-- ค่า Player Jump / Jump Acceleration / Jump Cap / Speed: เกมคำนวณ MoveStats ใหม่ทุกครั้งที่ Update
-- (ต่างจาก AirStrafe ที่ถูกย้ำทุกเฟรมอยู่แล้ว) จึงต้องย้ำค่าเหล่านี้ก่อนและหลัง Update ด้วย
-- เขียนทั้งตาราง stats จริง (MoveStats.MoveStats) และตาราง Modifiers ของเกม ตัวคูณจาก perk ของ Speed คงไว้
DFunctions.StatRatios = DFunctions.StatRatios or setmetatable({}, { __mode = "k" })
function DFunctions.ApplyDesiredStats(mv)
    local desired = DFunctions.DesiredStats
    if not desired or next(desired) == nil then return end
    local ms = mv and mv.MoveStats
    local mods = type(ms) == "table" and rawget(ms, "Modifiers") or nil
    local tables = DFunctions._ApplyTmp
    if not tables then tables = {} DFunctions._ApplyTmp = tables end
    table.clear(tables)
    for _, t in ipairs(DFunctions.StatsTables or {}) do tables[#tables + 1] = t end
    local inner = type(ms) == "table" and rawget(ms, "MoveStats") or nil
    if type(inner) == "table" then
        local dup = false
        for _, t in ipairs(tables) do if t == inner then dup = true break end end
        if not dup then tables[#tables + 1] = inner end
    end
    for name, val in pairs(desired) do
        -- AirStrafeAcceleration มีระบบย้ำของตัวเองอยู่แล้ว (ใช้ได้ปกติ) ไม่แตะ
        local skipSpeed = false
        if name == "Speed" then
            local def = DConfiguration and DConfiguration.Misc and DConfiguration.Misc.PlayerAdjustment
                and DConfiguration.Misc.PlayerAdjustment.Default and DConfiguration.Misc.PlayerAdjustment.Default.Speed
            -- ค่า Speed ยังเป็นค่าเดิมของเกม = ไม่ต้องเขียนทับ (เดิมเขียนทับทุกเฟรม ทำให้โคล่า/SpeedChange หาย)
            -- และระหว่างที่มี SpeedChange (โคล่า) ทำงานอยู่ ปล่อยให้เกมคำนวณเอง
            if val == def or os.clock() < (DFunctions.SpeedChangeUntil or 0) then skipSpeed = true end
        end
        if name ~= "AirStrafeAcceleration" and type(val) == "number" and not skipSpeed then
            for _, t in ipairs(tables) do
                if rawget(t, name) ~= nil then
                    if name == "Speed" then
                        local r = DFunctions.StatRatios[t]
                        if not r then
                            local cur, base = rawget(t, "Speed"), rawget(t, "BaseSpeed")
                            local m = type(mods) == "table" and rawget(mods, "Speed") or nil
                            r = {
                                perk = (type(cur) == "number" and type(m) == "number" and m ~= 0) and cur / m or 1,
                                base = (type(cur) == "number" and type(base) == "number" and cur ~= 0) and base / cur or 1,
                            }
                            DFunctions.StatRatios[t] = r
                        end
                        pcall(rawset, t, "Speed", val * r.perk)
                        if rawget(t, "BaseSpeed") ~= nil then pcall(rawset, t, "BaseSpeed", val * r.perk * r.base) end
                    elseif name == "JumpCap" then
                        pcall(rawset, t, name, DFunctions.ResolveJumpCap(t, val))
                    else
                        pcall(rawset, t, name, val)
                    end
                end
            end
            if type(mods) == "table" and rawget(mods, name) ~= nil then
                if name == "JumpCap" then
                    pcall(rawset, mods, name, DFunctions.ResolveJumpCap(mods, val))
                else
                    pcall(rawset, mods, name, val)
                end
            end
        end
    end
end
-- จับ SpeedChange ที่เซิร์ฟเวอร์/สคริปต์ส่งมา (โคล่า ฯลฯ ที่ไม่ใช่ Emote) เพื่อหยุดเขียนทับ Speed ตลอดอายุเอฟเฟกต์
task.spawn(function()
    local connected
    while not connected do
        local ct = DFunctions.FindRemote and DFunctions.FindRemote("CharacterTask")
        if ct and ct:IsA("RemoteEvent") then
            connected = pcall(function()
                ct.OnClientEvent:Connect(function(_, kind, data)
                    if kind == "Movement" and type(data) == "table" and type(data.SpeedChange) == "table" then
                        local sc = data.SpeedChange
                        if sc.Type ~= "Emote" then
                            local len = tonumber(sc.Length) or 10
                            DFunctions.SpeedChangeUntil = math.max(DFunctions.SpeedChangeUntil or 0, os.clock() + len + 0.5)
                        end
                    end
                end)
            end)
        end
        if not connected then task.wait(2) end
    end
end)
function DFunctions.WriteStat(name, value)
    for _, t in ipairs(DFunctions.StatsTables) do
        if rawget(t, name) ~= nil then
            pcall(rawset, t, name, value)
        end
    end
end
DFunctions.AutoEmoteDashActive = DFunctions.AutoEmoteDashActive or false

function DFunctions.GetLiveMovement()
    local mv = DFunctions.LastMovementSelf
    if mv and mv.Character == LocalPlayer.Character then
        return mv
    end
    if CharacterService then
        local ok, charData = pcall(function()
            return CharacterService:GetCharacterFromPlayer(LocalPlayer)
        end)
        if ok and charData and charData.Movement then
            DFunctions.LastMovementSelf = charData.Movement
            return charData.Movement
        end
    end
    return nil
end

-- สูตรเดียวกับ AutoJump (Acceleration mode): เพิ่มความเร็วแนวราบตามทิศที่เดินทุกเฟรม
function DFunctions.ApplyAccelGain(root, humanoid, configuredAcceleration)
    local velocity = root.AssemblyLinearVelocity
    local horizontal = Vector3.new(velocity.X, 0, velocity.Z)
    local speed = horizontal.Magnitude
    if speed <= 0.05 then return end
    local gain = math.clamp(math.abs(configuredAcceleration) * 0.002, 0, 0.005)
    local moveDir = humanoid.MoveDirection
    local targetVel
    if moveDir.Magnitude > 0 then
        targetVel = (moveDir * speed) + (moveDir * (speed * gain))
    else
        targetVel = horizontal * (1 + gain)
    end
    root.AssemblyLinearVelocity = Vector3.new(targetVel.X, velocity.Y, targetVel.Z)
end

-- ทางลาดขึ้น: ตัวคูณแรงเร่งของ Auto Jump (1 = ทางราบ/ลงเขา, สูงสุด 3) วัดจากมุมพื้นใต้ตัว (ปัดเป็นขั้น 0.25 กันค่ากระพริบ)
DFunctions.SlopeRay = RaycastParams.new()
DFunctions.SlopeRay.FilterType = Enum.RaycastFilterType.Exclude
DFunctions.SlopeRay.IgnoreWater = true
function DFunctions.SlopeBoost(character, root, horiz)
    DFunctions.SlopeRay.FilterDescendantsInstances = { character }
    local hit = workspace:Raycast(root.Position, Vector3.new(0, -8, 0), DFunctions.SlopeRay)
    if not hit then return 1 end
    local n = hit.Normal
    local flatN = Vector3.new(n.X, 0, n.Z)
    if n.Y > 0.97 or flatN.Magnitude < 0.05 or horiz.Magnitude < 0.5 then return 1 end
    -- ขึ้นเขา = ความเร็วแนวราบสวนกับทิศที่พื้นเอียงลง (normal ชี้ลงเขา)
    local uphill = -horiz.Unit:Dot(flatN.Unit)
    if uphill <= 0.1 then return 1 end
    local steep = math.sqrt(math.max(1 - n.Y * n.Y, 0)) -- sin ของมุมลาด
    local mult = 1 + 4 * steep * uphill
    return math.clamp(math.floor(mult * 4 + 0.5) / 4, 1, 3)
end

local MovementValueSet = DFunctions.MovementValueSet
local originalRegistry = MovementModule.RegistryTermUpdated
local originalMovementUpdate = MovementModule.Update

if originalRegistry then
    MovementModule.RegistryTermUpdated = function(self, term)
        if term == "Emote" then
            local AED = DConfiguration.Misc.MovementModification.AggressiveEmoteDash
            local id = self.DataRegistry and self.DataRegistry:Get("Emote")
            if (id and id ~= 0) or DFunctions.AutoEmoteDashActive then
                local mult = 1
                if id and id ~= 0 and ClientItemService then
                    local okItem, item = pcall(function() return ClientItemService:GetItemFromID(id) end)
                    if okItem and item then
                        local ok, mod = pcall(require, item)
                        if ok and mod and mod.EmoteInfo then mult = mod.EmoteInfo.SpeedMult or 1 end
                    end
                end
                -- คูณความเร็วเฉพาะตอนเปิด Aggressive Emote Dash เท่านั้น (ปุ่ม Emote Dash เฉยๆ = อีโมตปกติ)
                if AED.Enabled and AED.Type == "Blatant" then
                    if self.MoveStats and self.MoveStats.SpeedChange then
                        self.MoveStats:SpeedChange("Emote", mult * ((AED.Speed or 2000) / 1000))
                    end
                else
                    if self.MoveStats and self.MoveStats.SpeedChange then
                        self.MoveStats:SpeedChange("Emote", mult)
                    end
                end
            else
                if self.MoveStats and self.MoveStats.SpeedChange then
                    self.MoveStats:SpeedChange("Emote", nil)
                end
            end
            return
        end
        return originalRegistry(self, term)
    end
end

-- ===== Jump Guard: Auto Jump ห้ามใช้ Spring Shoe (กระโดดกลางอากาศ) ต้องให้ผู้เล่นกดกระโดดเองเท่านั้น =====
DFunctions.AutoJumpBlockAir = false
DFunctions.LastUserJump = -9
pcall(function()
    local UIS = game:GetService("UserInputService")
    UIS.JumpRequest:Connect(function() DFunctions.LastUserJump = os.clock() end)
    UIS.InputBegan:Connect(function(input, gp)
        if input.KeyCode == Enum.KeyCode.Space or input.KeyCode == Enum.KeyCode.ButtonA then
            DFunctions.LastUserJump = os.clock()
        end
    end)
end)
function DFunctions.GuardAttemptJump(self)
    if rawget(self, "_ajGuard") then return end
    local orig = self.AttemptJump
    if type(orig) ~= "function" then return end
    rawset(self, "_ajGuard", true)
    rawset(self, "AttemptJump", function(me, ...)
        if me.Character == LocalPlayer.Character and DFunctions.IsNoJumpRound() then return end
        if DFunctions.AutoJumpBlockAir and me.Character and me.Character == LocalPlayer.Character
            and os.clock() - DFunctions.LastUserJump > 0.3 then
            local hum = me.Character:FindFirstChildOfClass("Humanoid")
            local root = me.Character:FindFirstChild("HumanoidRootPart")
            if hum and root and hum.FloorMaterial == Enum.Material.Air then
                -- ใกล้พื้น (กำลังจะลงพื้น) ยังให้กระโดดได้ เพื่อไม่ให้ bhop สะดุด
                local rp2 = DFunctions._GuardRP
                if not rp2 then
                    rp2 = RaycastParams.new()
                    rp2.FilterType = Enum.RaycastFilterType.Exclude
                    DFunctions._GuardRP = rp2
                end
                rp2.FilterDescendantsInstances = { me.Character }
                if not workspace:Raycast(root.Position, Vector3.new(0, -4.2, 0), rp2) then
                    return -- กลางอากาศ + ผู้เล่นไม่ได้กด = ไม่ใช้ Spring Shoe
                end
            end
        end
        return orig(me, ...)
    end)
end

if originalMovementUpdate then
    MovementModule.Update = function(self, ...)
        if self.Character == LocalPlayer.Character then
            pcall(DFunctions.GuardAttemptJump, self)
            local noJumpHum = self.Character:FindFirstChildOfClass("Humanoid")
            if noJumpHum then
                local block = DFunctions.IsNoJumpRound()
                if block then
                    noJumpHum:SetStateEnabled(Enum.HumanoidStateType.Jumping, false)
                    DFunctions.NoJumpBlocked = noJumpHum
                elseif DFunctions.NoJumpBlocked == noJumpHum then
                    noJumpHum:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
                    DFunctions.NoJumpBlocked = nil
                end
            end
            local hum0 = self.Character:FindFirstChildOfClass("Humanoid")
            DFunctions.JumpCapBlock = DFunctions.AutoJumpBlockAir and hum0 ~= nil
                and hum0.FloorMaterial == Enum.Material.Air
                and os.clock() - DFunctions.LastUserJump > 0.3
        end
        local strafeValue = DConfiguration.Misc.PlayerAdjustment.Saved.AirStrafe
        if strafeValue then DFunctions.WriteStat("AirStrafeAcceleration", strafeValue) end
        pcall(DFunctions.ApplyDesiredStats, self)
        originalMovementUpdate(self, ...)
        if strafeValue then DFunctions.WriteStat("AirStrafeAcceleration", strafeValue) end
        pcall(DFunctions.ApplyDesiredStats, self)

        if DFunctions.LastMovementSelf ~= self and self.Character == LocalPlayer.Character
            and os.clock() - (DFunctions.LastCaptureAt or 0) > 1 then
            DFunctions.LastMovementSelf = self
            DFunctions.LastCaptureAt = os.clock()
            pcall(DFunctions.OnNewMovementInstance, self)
        end
        
        local character = self.Character
        local humanoid = character and character:FindFirstChildOfClass("Humanoid")
        local root = character and character:FindFirstChild("HumanoidRootPart")
        if not humanoid or not root then return end
        
        local MM = DConfiguration.Misc.MovementModification
        local AutoJump = MM.AutoJump
        local S = AutoJump.Settings
        local Slide = MM.SlideModification
        local AED = MM.AggressiveEmoteDash
        local state = self.State or (self.DataRegistry and self.DataRegistry:Get("State"))
        local isInfSlide = (state == "Slide" or state == "EmotingSlide" or state == "CarrySlide")
        local isEmoting = (state == "Emoting" or state == "EmotingAir" or state == "EmotingSlide" or state == "EmotingSlideAir")
        local velocity = root.AssemblyLinearVelocity

        local holdJump = AutoJump.HoldKeybind and humanoid.Jump == true
        local autoJumpActive = AutoJump.Enabled or holdJump
        local skipAutoJump = false
        local keepAccel = false -- ข้ามการกระโดดเฉยๆ แต่ยังให้แรงเร่ง (Friction/Acceleration) ทำงานต่อ
        do
            local okSH, resSH, keepSH = pcall(DFunctions.SpiderHopStep, self, character, humanoid, root, velocity, autoJumpActive)
            if okSH and resSH then
                skipAutoJump = true
                keepAccel = keepSH == true
            end
        end
        pcall(DFunctions.PixelSurfStep, self, character, humanoid, root, velocity)
        local accelAllowed = (not skipAutoJump) or keepAccel
        DFunctions.AutoJumpBlockAir = autoJumpActive and not skipAutoJump
        -- BhopEnabled คือ auto-jump ในตัวเกม: ปิดชั่วคราวตอนอยู่ใกล้กำแพง ไม่งั้นเกมกระโดดใส่กำแพงเอง (ดีดออกข้าง)
        if autoJumpActive and S.Type ~= "No Acceleration" then
            local wantBhop = not skipAutoJump and not (S.DelayEnabled and S.JumpType == "Realistic")
            if AutoJump.lastBhop ~= wantBhop then
                AutoJump.lastBhop = wantBhop
                MovementValueSet("BhopEnabled", wantBhop)
            end
        elseif AutoJump.lastBhop ~= nil then
            AutoJump.lastBhop = nil
        end
        -- กระโดดตอนอุ้มคน (เกมปกติกระโดดไม่ได้)
        -- Jump Delay (เฉพาะ Realistic): นับเวลาหลังแตะพื้นก่อนกระโดดใหม่
        local delayReady = true
        if S.DelayEnabled and S.JumpType == "Realistic" then
            if humanoid.FloorMaterial == Enum.Material.Air then
                AutoJump.groundedAt = nil
            else
                AutoJump.groundedAt = AutoJump.groundedAt or os.clock()
            end
            delayReady = AutoJump.groundedAt ~= nil and os.clock() - AutoJump.groundedAt >= (S.JumpDelay or 0.1)
        end
        if delayReady and autoJumpActive and not skipAutoJump and type(state) == "string" and string.sub(state, 1, 5) == "Carry"
            and humanoid.FloorMaterial ~= Enum.Material.Air then
            local nowC = os.clock()
            if nowC - (AutoJump.lastCarryJump or 0) > 0.12 then
                AutoJump.lastCarryJump = nowC
                local h = tonumber(DFunctions.DesiredStats.JumpHeight)
                    or DConfiguration.Misc.PlayerAdjustment.Default.JumpHeight or 3
                local jv = math.sqrt(2 * workspace.Gravity * h)
                pcall(function() humanoid:ChangeState(Enum.HumanoidStateType.Jumping) end)
                local vv = root.AssemblyLinearVelocity
                root.AssemblyLinearVelocity = Vector3.new(vv.X, math.max(vv.Y, jv), vv.Z)
            end
        end
        
        
        if autoJumpActive and not skipAutoJump and S.JumpType == "Simulation" then
            pcall(function()
                local ray = Ray.new(root.Position, Vector3.new(0, -4, 0))
                local hitPart = workspace:FindPartOnRay(ray, character)
                if hitPart then
                    humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
                end
            end)
        elseif autoJumpActive and not skipAutoJump then
            -- กระโดดอัตโนมัติเฉพาะตอนอยู่บนพื้น: ถ้าสั่งกลางอากาศ AutoJump จะใช้การกระโดดเพิ่มของ Spring Shoe ทิ้งเอง
            -- (กระโดดกลางอากาศเป็นหน้าที่ของผู้เล่นกดเอง)
            if delayReady and humanoid.FloorMaterial ~= Enum.Material.Air then
                pcall(function() self:AttemptJump() end)
            end
        end

        
        local desiredFriction = nil
        if isInfSlide and Slide.Enabled then
            desiredFriction = Slide.Acceleration or -8
        elseif AED.Enabled and (DFunctions.AutoEmoteDashActive or isEmoting) then
            -- Negative Only: ค่าบวกถูกแปลงเป็นลบเสมอ (เหมือนโหมด acceleration ของ AutoJump)
            desiredFriction = -math.abs(tonumber(AED.Acceleration) or -2)
        end

        local accelOn = S.Type ~= "No Acceleration"
        local isNegativeOnly = (S.Type == "Negative Only")
        
        if desiredFriction == nil and accelOn and autoJumpActive and accelAllowed then
            desiredFriction = S.Acceleration or -0.2
            local okSl, sl = pcall(DFunctions.SlopeBoost, character, root, Vector3.new(velocity.X, 0, velocity.Z))
            if okSl and sl and sl > 1 and desiredFriction < 0 then desiredFriction = desiredFriction * sl end
        end

        -- ระหว่างรอ Jump Delay บนพื้น: ใช้แรงเสียดทานปกติ และจำกัดความเร็วไม่ให้ไถล
        if S.DelayEnabled and S.JumpType == "Realistic" and autoJumpActive and not delayReady
            and not isInfSlide and humanoid.FloorMaterial ~= Enum.Material.Air then
            desiredFriction = nil
            local v = root.AssemblyLinearVelocity
            local flat = Vector3.new(v.X, 0, v.Z)
            if flat.Magnitude > 20 then
                local newVel = flat.Unit * 20 + Vector3.new(0, v.Y, 0)
                root.AssemblyLinearVelocity = newVel
                if self.DataRegistry then pcall(function() self.DataRegistry:Set("Velocity", newVel * 90) end) end
            end
        end
        if desiredFriction ~= AutoJump.lastFriction then
            if desiredFriction ~= nil then
                MovementValueSet("Friction", desiredFriction)
            else
                MovementValueSet("Friction", DConfiguration.Misc.PlayerAdjustment.Default.Friction)
            end
            AutoJump.lastFriction = desiredFriction
        end

        
        local aedAccelActive = AED.Enabled and (DFunctions.AutoEmoteDashActive or isEmoting)
        if aedAccelActive then
            local aedAccel = -math.abs(tonumber(AED.Acceleration) or -2)
            if aedAccel ~= 0 then
                DFunctions.ApplyAccelGain(root, humanoid, aedAccel)
            end
        elseif autoJumpActive and accelAllowed and S.JumpType == "Simulation" and accelOn then
            local horizontal = Vector3.new(velocity.X, 0, velocity.Z)
            local speed = horizontal.Magnitude
            
            if speed > 0.05 then
                local configuredAcceleration = tonumber(S.Acceleration) or -0.1
                local canApplyAccel = true
                if isNegativeOnly and configuredAcceleration >= 0 then
                    canApplyAccel = false
                end
                
                if canApplyAccel then
                    local magnitudeVal = math.abs(configuredAcceleration)
                    local gain = math.clamp(magnitudeVal * 0.002, 0, 0.005)
                    local okSl, sl = pcall(DFunctions.SlopeBoost, character, root, horizontal)
                    if okSl and sl and sl > 1 then gain = gain * sl end
                    local moveDir = humanoid.MoveDirection
                    local targetVel = horizontal
                    
                    if moveDir.Magnitude > 0 then
                        targetVel = (moveDir * speed) + (moveDir * (speed * gain))
                    else
                        targetVel = horizontal * (1 + gain)
                    end
                    
                    root.AssemblyLinearVelocity = Vector3.new(
                        targetVel.X,
                        velocity.Y,
                        targetVel.Z
                    )
                end
            end
        end
    end
end

-- ===================== Spider Hop =====================
-- กติกา:
--  * AutoJump เปิดอยู่ + Spider Hop "ปิด": ไม่กระโดดใส่กำแพงเลย (กันเกมดีดตัว/ไต่กำแพง)
--  * Spider Hop "เปิด": ต้องเข้าใกล้กำแพงมากๆ + ความเร็วถึงขั้นต่ำ + กระโดดใส่กำแพง ถึงจะเริ่มไต่
--    หลังเริ่มไต่ สคริปต์กระโดดเองสลับกำแพงซ้าย-ขวาไปเรื่อยๆ (เกาะซ้ายก็กระโดดไปขวา เกาะขวาก็กระโดดไปซ้าย)
--  * ยังไม่ได้ไต่กำแพง = ไม่ trigger อะไรเลย AutoJump ทำงานปกติ
DFunctions.SpiderState = DFunctions.SpiderState or {
    climbing = false, contactStart = nil, lastContact = 0, lastHop = 0, separate = false,
}
DFunctions.SpiderRay = RaycastParams.new()
DFunctions.SpiderRay.FilterType = Enum.RaycastFilterType.Exclude
DFunctions.SpiderRay.IgnoreWater = true
DFunctions.SpiderDirs = {}
for i = 0, 7 do
    local a = math.rad(i * 45)
    DFunctions.SpiderDirs[#DFunctions.SpiderDirs + 1] = Vector3.new(math.cos(a), 0, math.sin(a))
end

function DFunctions.SpiderWallAhead(character, root, dirVec, length)
    local flat = Vector3.new(dirVec.X, 0, dirVec.Z)
    if flat.Magnitude < 0.05 then return nil end
    DFunctions.SpiderRay.FilterDescendantsInstances = { character }
    local hit = workspace:Raycast(root.Position, flat.Unit * length, DFunctions.SpiderRay)
    if hit and math.abs(hit.Normal.Y) < 0.5 then return hit end
    return nil
end

-- กำแพงรอบตัวทุกทิศ (ระยะชิด) สำหรับตอน Spider Hop ปิด
function DFunctions.SpiderAnyWall(character, root)
    DFunctions.SpiderRay.FilterDescendantsInstances = { character }
    for _, d in ipairs(DFunctions.SpiderDirs) do
        local hit = workspace:Raycast(root.Position, d * 3.4, DFunctions.SpiderRay)
        if hit and math.abs(hit.Normal.Y) < 0.35 then return hit end
    end
    return nil
end

-- บังคับทิศจอยสติ๊ก (ใช้ตอนไต่กำแพง): ซ้อนทับ ControlModule:GetMoveVector เฉพาะตอนมี override
function DFunctions.SpiderHookMove()
    if DFunctions.SpiderMoveHooked then return end
    pcall(function()
        local ps = LocalPlayer:FindFirstChild("PlayerScripts")
        local pm = ps and ps:FindFirstChild("PlayerModule")
        local cmm = pm and pm:FindFirstChild("ControlModule")
        if not cmm then return end
        local ctl = require(cmm)
        if type(ctl) ~= "table" or type(ctl.GetMoveVector) ~= "function" then return end
        local prev = ctl.GetMoveVector
        ctl.GetMoveVector = function(self, ...)
            local real = prev(self, ...)
            DFunctions.RealMove = real
            local ov = DFunctions.SpiderMove
            if ov and os.clock() < ov.untilT then
                local cam = workspace.CurrentCamera
                if cam then
                    local look = cam.CFrame.LookVector
                    local f = Vector3.new(look.X, 0, look.Z)
                    if f.Magnitude > 0.01 then
                        local cf = CFrame.lookAt(Vector3.zero, f.Unit)
                        return cf:VectorToObjectSpace(ov.world)
                    end
                end
            end
            return real
        end
        DFunctions.SpiderMoveHooked = true
    end)
end

-- คืนค่า true = ให้ AutoJump ธรรมดา "ข้ามการกระโดด" เฟรมนี้
function DFunctions.SpiderHopStep(mv, character, humanoid, root, velocity, autoJumpActive)
    local SH = DFunctions.SpiderState
    local S = DConfiguration.Misc.MovementModification.AutoJump.Settings
    DFunctions.SpiderMove = nil
    if not autoJumpActive then
        SH.climbing, SH.contactStart, SH.separate = false, nil, false
        return false
    end

    local now = os.clock()
    local horiz = Vector3.new(velocity.X, 0, velocity.Z)
    local speed = horiz.Magnitude
    local move = humanoid.MoveDirection
    local aim = (move.Magnitude > 0.1) and move or (speed > 0.1 and horiz.Unit or nil)
    local ahead = aim and DFunctions.SpiderWallAhead(character, root, aim, math.clamp(4.5 + speed * 0.05, 4.5, 9)) or nil
    local minSpeed = tonumber(S.SpiderMinSpeed) or 60
    local airborne = humanoid.FloorMaterial == Enum.Material.Air

    -- Spider Hop ปิด: ไม่กระโดดใส่กำแพง
    -- (แก้: เดิมเจอกำแพง/วัตถุตั้งตรงในระยะ 4.5-9  studs ข้างหน้า หรือ 3.4 studs รอบตัว ก็ตัดความเร็วที่พุ่งเข้าหา
    --  และปิดแรงเร่งทิ้ง ทำให้ความเร็วตกหรือหยุดกลางทาง ตอนนี้แตะเฉพาะตอนชิดกำแพงจริงๆ เท่านั้น)
    if not S.SpiderHop then
        SH.climbing, SH.contactStart, SH.separate = false, nil, false
        local wall = nil
        if ahead and ahead.Distance <= 3.0 and math.abs(ahead.Normal.Y) < 0.35 then
            wall = ahead
        else
            local any = DFunctions.SpiderAnyWall(character, root)
            if any and any.Distance <= 2.8 then wall = any end
        end
        if wall then
            local into = 0
            local N = Vector3.new(wall.Normal.X, 0, wall.Normal.Z)
            if N.Magnitude > 0.01 and math.abs(wall.Normal.Y) < 0.3 then
                N = N.Unit
                into = horiz:Dot(-N)
                if into > 0 then
                    -- ตัดเฉพาะความเร็วที่พุ่งทะลุกำแพง ให้ไถลไปตามผนังแทนการดีดออก
                    root.AssemblyLinearVelocity = velocity + N * into
                end
            end
            -- ไม่ได้พุ่งชนแรงๆ: กระโดด/เร่งความเร็วต่อได้ตามปกติ (ตอนลอยอยู่ AutoJump ไม่กระโดดกลางอากาศอยู่แล้ว)
            if into < 8 then return false end
            return true, true -- ชนแรง: ข้ามการกระโดด แต่ไม่ปิดแรงเร่ง
        end
        return false
    end

    -- ยังไม่ได้ไต่: เข้าใกล้มากๆ + เร็วพอ + กระโดดใส่กำแพง ถึงจะเริ่ม
    if not SH.climbing then
        if ahead then
            if ahead.Distance <= 2.3 and speed >= minSpeed then
                if airborne then
                    SH.climbing = true
                    SH.contactStart, SH.lastContact, SH.lastHop, SH.separate = now, now, now, false
                    -- เริ่มบังคับจอยสติ๊กไปทางกำแพงที่กำลังเกาะ
                    local n0 = Vector3.new(ahead.Normal.X, 0, ahead.Normal.Z)
                    if n0.Magnitude > 0.01 then
                        n0 = n0.Unit
                        SH.heading = -n0
                        local t0 = Vector3.new(-n0.Z, 0, n0.X)
                        if t0:Dot(horiz) < 0 then t0 = -t0 end
                        SH.T = t0
                        DFunctions.SpiderHookMove()
                    end
                end
                return false -- ปล่อยให้กระโดดใส่กำแพง
            end
            -- ใกล้กำแพงแต่ยังไม่ใกล้พอ/ไม่เร็วพอ: บนพื้นยังกระโดดได้ ลอยอยู่ไม่ trigger อะไร
            return airborne
        end
        return false
    end

    -- กำลังไต่: หาผนังที่แตะอยู่รอบตัว
    local pos = root.Position
    DFunctions.SpiderRay.FilterDescendantsInstances = { character }
    local contact, cd = nil, 1e9
    for _, d in ipairs(DFunctions.SpiderDirs) do
        local hit = workspace:Raycast(pos, d * 3.6, DFunctions.SpiderRay)
        if hit and math.abs(hit.Normal.Y) < 0.5 and hit.Distance < cd then
            contact, cd = hit, hit.Distance
        end
    end

    if not contact then
        SH.separate = false      -- หลุดจากผนังเดิมแล้ว นับครั้งต่อไปได้
        SH.contactStart = nil
    elseif not SH.separate then
        SH.lastContact = now
        if not SH.contactStart then SH.contactStart = now end
        -- เกาะกำแพงฝั่งไหน จอยสติ๊กไปฝั่งนั้น (เกาะขวา = ดันขวา, เกาะซ้าย = ดันซ้าย)
        local cN = Vector3.new(contact.Normal.X, 0, contact.Normal.Z)
        if cN.Magnitude > 0.01 then
            cN = cN.Unit
            SH.heading = -cN
            local tc = Vector3.new(-cN.Z, 0, cN.X)
            if tc:Dot(horiz) < 0 then tc = -tc end
            SH.T = tc
        end
    end

    -- เลิกไต่: ไม่แตะผนังนานเกิน หรือลงพื้นโดยไม่มีผนัง
    if now - math.max(SH.lastContact, SH.lastHop) > 0.7 or (not airborne and not contact) then
        SH.climbing, SH.contactStart, SH.separate = false, nil, false
        return false
    end

    -- กระโดดไปผนังฝั่งตรงข้าม
    if contact and not SH.separate and SH.contactStart
        and now - SH.contactStart >= (tonumber(S.SpiderDelay) or 0.12)
        and now - SH.lastHop >= 0.15
        and speed >= minSpeed * 0.6 then

        local N = Vector3.new(contact.Normal.X, 0, contact.Normal.Z)
        if N.Magnitude > 0.01 then
            N = N.Unit
            local opp = workspace:Raycast(pos, N * 25, DFunctions.SpiderRay)
            if opp and math.abs(opp.Normal.Y) < 0.5 then
                local T = Vector3.new(-N.Z, 0, N.X)
                if T:Dot(horiz) < 0 then T = -T end
                local along = math.max(horiz:Dot(T), speed * 0.7)
                SH.lastHop, SH.contactStart, SH.separate = now, nil, true
                SH.heading, SH.T = N, T   -- ลอยไปหากำแพงฝั่งตรงข้าม: จอยสติ๊กไปทางนั้นทันที
                local jumped = false
                pcall(function() mv:AttemptJump() jumped = true end)
                if not jumped then
                    pcall(function() humanoid:ChangeState(Enum.HumanoidStateType.Jumping) end)
                end
                local v = root.AssemblyLinearVelocity
                local power = tonumber(S.SpiderPower) or 30
                local h = T * along + N * power
                root.AssemblyLinearVelocity = Vector3.new(h.X, v.Y, h.Z)
            end
        end
    end
    if SH.heading then
        local w = SH.heading + (SH.T or Vector3.zero) * 0.35
        if w.Magnitude > 0.01 then
            DFunctions.SpiderMove = { world = w.Unit, untilT = now + 0.15 }
        end
    end
    return true -- ระหว่างไต่ ให้สคริปต์ควบคุมการกระโดดเอง
end

-- ===================== Pixel Surf =====================
-- แบบใหม่: ไม่ดูด/ไม่กดตัวติดกำแพง แค่ "ลอย" อยู่ข้างกำแพง (ค้างความสูง) ความเร็วแนวราบยังเป็นของเราเอง
-- ทำงานเฉพาะตอนลอยกลางอากาศและมีผนังอยู่ในระยะ / กระโดดขึ้นหรือเดินออกจากผนังได้ตามปกติ
DFunctions.PixelSurfRay = RaycastParams.new()
DFunctions.PixelSurfRay.FilterType = Enum.RaycastFilterType.Exclude
DFunctions.PixelSurfRay.IgnoreWater = true
DFunctions.PixelSurfRay.RespectCanCollide = true

function DFunctions.PixelSurfStep(mv, character, humanoid, root, velocity)
    local S = DConfiguration.Misc.MovementModification.PixelSurf
    if not S or not S.Enabled then return end
    local SH = DFunctions.SpiderState
    if SH and SH.climbing then return end
    if humanoid.FloorMaterial ~= Enum.Material.Air then return end

    local dist = 1.6
    -- ไม่นับผู้เล่นและ Nextbot เป็นกำแพง
    local ignore = { character }
    for _, p in ipairs(game:GetService("Players"):GetPlayers()) do
        if p.Character then ignore[#ignore + 1] = p.Character end
    end
    local gameFolder = workspace:FindFirstChild("Game")
    local playersFolder = gameFolder and gameFolder:FindFirstChild("Players")
    if playersFolder then ignore[#ignore + 1] = playersFolder end
    if workspace:FindFirstChild("Players") then ignore[#ignore + 1] = workspace.Players end
    DFunctions.PixelSurfRay.FilterDescendantsInstances = ignore
    local v = root.AssemblyLinearVelocity
    local flat = Vector3.new(v.X, 0, v.Z)
    local speed = flat.Magnitude

    -- หากำแพงที่ใกล้ที่สุด (เช็คระดับหัว ลำตัว และขา)
    local wall, normal, gap
    local function probe(origin, dir, length)
        local hit = workspace:Raycast(origin, dir * length, DFunctions.PixelSurfRay)
        if not hit or math.abs(hit.Normal.Y) >= 0.85 then return end
        local n = Vector3.new(hit.Normal.X, 0, hit.Normal.Z)
        if n.Magnitude < 0.01 then return end
        n = n.Unit
        local d = (origin - hit.Position):Dot(n) -- ระยะตั้งฉากจากตัวถึงผิวกำแพง
        if not gap or d < gap then wall, normal, gap = hit, n, d end
    end
    for _, dy in ipairs({ 1.5, 0, -2 }) do
        local origin = root.Position + Vector3.new(0, dy, 0)
        for _, d in ipairs(DFunctions.SpiderDirs) do probe(origin, d, dist) end
        -- มองล่วงหน้าตามทิศที่พุ่งไป: ยิ่งเร็วยิ่งมองไกล จะได้เจอกำแพงก่อนชน
        if speed > 5 then probe(origin, flat.Unit, dist + math.min(speed * 0.05, 4)) end
    end
    if not wall then return end

    -- ตัดความเร็วส่วนที่พุ่งเข้ากำแพงออก ให้ไถลขนานไปแทน (ไม่แนบ/ไม่เกาะ) และดันออกเบาๆ ถ้าชิดเกินไป
    local horizontal = flat
    local into = horizontal:Dot(normal)
    if into < 0 and gap < dist + 0.3 then
        horizontal = horizontal - normal * into
        -- รักษาความเร็วเดิมไว้ตามแนวกำแพง จะได้ไม่หยุดค้างกลางอากาศ
        local along = horizontal
        if along.Magnitude < 1 then
            local look = root.CFrame.LookVector
            along = Vector3.new(look.X, 0, look.Z)
            along = along - normal * along:Dot(normal)
            if along.Magnitude < 0.1 then along = normal:Cross(Vector3.new(0, 1, 0)) end
        end
        horizontal = along.Unit * speed
    end
    if gap < 1.4 then horizontal = horizontal + normal * 4 end

    local y = v.Y
    if y <= 4 then y = 1.5 end -- ค้างความสูง (1.5 ชดเชยแรงโน้มถ่วง) / กำลังกระโดดขึ้นให้ขึ้นตามปกติ
    local newVel = Vector3.new(horizontal.X, y, horizontal.Z)
    root.AssemblyLinearVelocity = newVel
    if mv and mv.DataRegistry and type(mv.DataRegistry.Set) == "function" then
        pcall(function() mv.DataRegistry:Set("Velocity", newVel * 90) end)
    end
end

local function updateAutoJumpEnabled()
    local AutoJump = DConfiguration.Misc.MovementModification.AutoJump
    local shouldEnable = (AutoJump.Enabled or AutoJump.HoldKeybind) and AutoJump.Settings.Type ~= "No Acceleration"
    AutoJump.lastBhop = nil
    MovementValueSet("BhopEnabled", shouldEnable)
end
function DFunctions.GetStatus(player)
    if not player then return "DEAD" end
    local character = player.Character
    if not character then return "DEAD" end
    local cs = CharacterService
    if not cs then
        pcall(function()
            cs = CharacterService
        end)
    end
    if cs then
        local ok, charData = pcall(function() return cs:GetCharacterFromPlayer(player) end)
        if ok and charData and charData.DataRegistry then
            if charData.DataRegistry:Get("Downed") then
                return "DOWNED"
            end
        end
    end
    local folder = workspace:FindFirstChild("Players")
    local folderPlr = folder and folder:FindFirstChild(player.Name)
    if folderPlr then
        local downed = folderPlr:GetAttribute("Downed")
        if downed == true or downed == 1 or downed == "true" then
            return "DOWNED"
        end
    end
    if character:GetAttribute("Downed") == true then
        return "DOWNED"
    end
    local humanoid = character:FindFirstChildOfClass("Humanoid")
    if humanoid and humanoid.Health > 0 then return "ALIVE" end
    return "DEAD"
end
function DFunctions.isPlayerDowned(player)
    return DFunctions.GetStatus(player) == "DOWNED"
end


do
    local CarryCharacterService = CharacterService
    local CarryInteractRemote = nil
    local carryLastAttempt = 0
    local carryLastScan = 0
    local carryAttemptedTargets = setmetatable({}, {__mode = "k"})
    local carryFails = setmetatable({}, {__mode = "k"})
    local carryWasCarrying = false

    local carryStates = {
        Carry = true,
        CarrySlide = true,
        CarrySlideAir = true,
        CarryAir = true,
        Carried = true,
        CarryMove = true,
        CarryIdle = true,
    }

    local emoteStates = {
        Emoting = true,
        EmotingAir = true,
        EmotingSlide = true,
        EmotingSlideAir = true,
    }

    local function getCarryCharacterService()
        if CarryCharacterService then
            return CarryCharacterService
        end
        local ok, service = pcall(function()
            local services = ReplicatedStorage:FindFirstChild("Services")
            local asset = services and services:FindFirstChild("Asset")
            local module = asset and asset:FindFirstChild("CharacterService")
            return module and require(module) or nil
        end)
        if ok and service then
            CarryCharacterService = service
        end
        return CarryCharacterService
    end

    local function getCarryInteractRemote()
        if CarryInteractRemote and CarryInteractRemote.Parent then
            return CarryInteractRemote
        end
        CarryInteractRemote = DFunctions.FindRemote("Interact")
        return CarryInteractRemote
    end

    local function getTargetCharacterTag(player, character)
        local tag = character and character:GetAttribute("Tag")
        if tag ~= nil then return tag end
        local folder = workspace:FindFirstChild("Players")
        local folderPlr = folder and player and folder:FindFirstChild(player.Name)
        if folderPlr then
            tag = folderPlr:GetAttribute("Tag")
            if tag ~= nil then return tag end
        end
        if player then
            tag = player:GetAttribute("Tag")
            if tag ~= nil then return tag end
        end
        return nil
    end

    -- เดิมตรวจแค่ "~= nil" ถ้าเกมตั้ง Carried/CarriedBy เป็น false/0 หลังปล่อย จะถูกมองว่ายังโดนอุ้มอยู่ตลอด (ล็อค)
    local function flagSet(v)
        if v == nil or v == false or v == 0 or v == "" or v == "false" or v == "0" then return false end
        return true
    end

    local function getCarryTargetFlags(player, character)
        if not character then return false, false end
        local downed = false
        local alreadyCarried = false
        local service = getCarryCharacterService()
        if service then
            local okData, charData = pcall(function()
                return service:GetCharacterFromPlayer(player)
            end)
            local registry = okData and charData and charData.DataRegistry or nil
            if registry then
                local okDowned, downedValue = pcall(function()
                    return registry:Get("Downed")
                end)
                if okDowned and downedValue then
                    downed = true
                end
                local okCarried, carriedValue = pcall(function()
                    return flagSet(registry:Get("Carried")) or flagSet(registry:Get("CarriedBy"))
                end)
                if okCarried and carriedValue then
                    alreadyCarried = true
                end
            end
            local targetState = okData and charData and charData.Movement and charData.Movement.State
            if targetState == "Carried" then
                alreadyCarried = true
            end
        end

        if not downed and DFunctions.isPlayerDowned and DFunctions.isPlayerDowned(player) then
            downed = true
        end
        if not downed then
            local folder = workspace:FindFirstChild("Players")
            local folderPlr = folder and folder:FindFirstChild(player.Name)
            if folderPlr then
                local attrDowned = folderPlr:GetAttribute("Downed")
                if attrDowned == true or attrDowned == 1 or attrDowned == "true" then
                    downed = true
                end
                if flagSet(folderPlr:GetAttribute("Carried")) or flagSet(folderPlr:GetAttribute("CarriedBy")) then
                    alreadyCarried = true
                end
            end
        end
        if not downed then
            local charDowned = character:GetAttribute("Downed")
            if charDowned == true or charDowned == 1 or charDowned == "true" then
                downed = true
            end
        end
        if flagSet(character:GetAttribute("Carried")) or flagSet(character:GetAttribute("CarriedBy")) then
            alreadyCarried = true
        end

        return downed, alreadyCarried
    end

    -- ตรรกะเดียวกับ YinYang ที่เคยใช้ได้: อุ้มเฉพาะคนที่ Downed "และยังไม่ Ragdoll"
    -- คนที่ล้มแล้วกำลังกระเด็น/Ragdoll อยู่ เซิร์ฟเวอร์จะไม่ยอมให้อุ้ม (เดิมเรายิงใส่ตอนนั้นด้วย = พลาดบางคน)
    local function carryIsRagdolled(character, charData)
        if character:FindFirstChild("RagdollConstraints") then return true end
        local registry = charData and charData.DataRegistry or nil
        if registry then
            local okR, v = pcall(function() return registry:Get("Ragdolling") end)
            if okR and flagSet(v) then return true end
        end
        local pp = character.PrimaryPart
        if pp and pp.Anchored then return true end
        return false
    end

    local function getCarryEligibility(player, character)
        local downed = getCarryTargetFlags(player, character)
        if not downed then return false, "not-downed" end
        local charData
        local service = getCarryCharacterService()
        if service then
            local okData, data = pcall(function() return service:GetCharacterFromPlayer(player) end)
            charData = okData and data or nil
        end
        if carryIsRagdolled(character, charData) then return false, "ragdoll" end
        return true, "ok"
    end

    local function applyAutoCarry()
        local Carry = DConfiguration.Misc.GameAutomation.Carry
        if not Carry.Enabled then
            return
        end
        -- Auto 360 Catch กำลังทำงาน: เมิน Auto Carry ไปก่อนจนกว่าจะวนเสร็จ
        if DFunctions.Catch360Active then
            return
        end

        local character = LocalPlayer.Character
        local root = character and character:FindFirstChild("HumanoidRootPart")
        if not root then
            return
        end
        if DFunctions.isPlayerDowned and DFunctions.isPlayerDowned(LocalPlayer) then
            return
        end

        local service = getCarryCharacterService()
        local movementState = nil
        if service then
            local okData, charData = pcall(function()
                return service:GetCharacterFromPlayer(LocalPlayer)
            end)
            local movement = okData and charData and charData.Movement or nil
            if movement then
                pcall(function()
                    movementState = movement.State
                end)
            end
        end
        if movementState == nil then
            movementState = character:GetAttribute("State")
        end
        if carryStates[movementState] or DFunctions.IsHoldingSomeone() then
            carryWasCarrying = true
            return
        end
        if carryWasCarrying then
            -- การอุ้มจบแล้ว (ปล่อยเอง/หลุด) -> ล้างประวัติลองยิง แล้วอุ้มรอบใหม่ทันที จนกว่าจะปิด Auto Carry
            carryWasCarrying = false
            for k in pairs(carryAttemptedTargets) do carryAttemptedTargets[k] = nil end
            for k in pairs(carryFails) do carryFails[k] = nil end
            carryLastAttempt = 0
        end
        if not Carry.WhileEmote and emoteStates[movementState] then
            return
        end

        local interact = getCarryInteractRemote()
        local svcOn = Carry.UseService == true and DFunctions.ServiceUsable()
        if not interact and not DFunctions.CarryTemplate and not svcOn then
            return
        end

        local cooldown = tonumber(Carry.GrabDelay) or 0.2
        local now = tick()
        if now - carryLastAttempt < cooldown then
            return
        end

        local range = tonumber(Carry.Range) or 30
        local rangeSquared = range * range
        local rootPosition = root.Position

        local bestPlayer, bestCharacter, bestTag, bestDistSq = nil, nil, nil, math.huge
        local bestCands, bestSrc, bestCB = nil, nil, nil
        local tplNow = DFunctions.CarryTemplate
        local svcOnTag = Carry.UseService == true and DFunctions.ServiceUsable()
        local needsTag = (not svcOnTag) and ((not tplNow) or tplNow.targetKind == "tag" or tplNow.targetKind == "buffer")
        for _, other in ipairs(Players:GetPlayers()) do
            if other ~= LocalPlayer then
                local otherCharacter = other.Character
                local otherRoot = otherCharacter and (otherCharacter:FindFirstChild("HumanoidRootPart") or otherCharacter.PrimaryPart)
                if otherCharacter and otherRoot then
                    local offset = rootPosition - otherRoot.Position
                    local distSq = offset:Dot(offset)
                    if distSq <= rangeSquared then
                        local isDowned, cbVal = getCarryEligibility(other, otherCharacter)
                        local isAlreadyCarried = false
                        DFunctions.CarryDbg(other.Name, isDowned, cbVal, carryAttemptedTargets[other] ~= nil)
                        if not isDowned then
                            carryAttemptedTargets[other] = nil
                        elseif not isAlreadyCarried then
                            local lastTried = carryAttemptedTargets[other]
                            -- ห่างกันขึ้นเรื่อยๆ ถ้ายิงแล้วไม่ติด (ยิงถี่เกินอาจทำให้เซิร์ฟเวอร์รีเซ็ตคูลดาวน์ จนไม่มีวันติด)
                            local retryDelay = 0
                            if not lastTried or (now - lastTried) >= retryDelay then
                                local cands = DFunctions.GetTagCandidates(other, otherCharacter)
                                -- ต้องมี Tag อย่างน้อย 1 ค่า (เดิมถ้าไม่มี Tag แล้วมี template จะยิงด้วย Tag เก่าของคนที่เคยแบกด้วยมือ = ผิดคน)
                                if ((not needsTag) or #cands > 0) and distSq < bestDistSq then
                                    bestDistSq = distSq
                                    bestPlayer = other
                                    bestCharacter = otherCharacter
                                    bestCands = cands
                                    -- ยิงพลาด -> สลับไปลองค่า Tag ตัวถัดไปของคนนั้น
                                    local pick = #cands > 0 and cands[((carryFails[other] or 0) % #cands) + 1] or nil
                                    bestTag = pick and pick.value or nil
                                    bestSrc = pick and pick.src or nil
                                    bestCB = cbVal
                                end
                            end
                        end
                    else
                        carryAttemptedTargets[other] = nil
                    end
                end
            end
        end

        if bestPlayer then
            local usedService = false
            if svcOnTag then
                usedService = DFunctions.ServiceCarryFire(bestPlayer, bestCharacter, bestTag)
            end
            if not usedService then
                DFunctions.FireCarry(interact, bestTag, bestPlayer, bestCharacter)
            end
            local firedDist = math.sqrt(bestDistSq)
            local tRoot = bestCharacter and bestCharacter:FindFirstChild("HumanoidRootPart")
            local firedTSpeed = tRoot and tRoot.AssemblyLinearVelocity.Magnitude or 0
            local firedMySpeed = root.AssemblyLinearVelocity.Magnitude
            local firedName = bestPlayer.Name
            local firedPlayer = bestPlayer
            local firedTag, firedSrc, firedCands = tostring(bestTag), tostring(bestSrc), bestCands and #bestCands or 0
            local firedCB = tostring(bestCB)
            -- ตรวจผลหลังยิง: ถ้าตัวเราเข้าสถานะ Carry = สำเร็จ ไม่งั้นนับว่าพลาด
            task.delay(0.9, function()
                local okCarry = DFunctions.IsCarryingNow()
                if usedService then DFunctions.ServiceCarryResult(okCarry, firedDist) end
                if okCarry then
                    carryFails[firedPlayer] = nil
                else
                    carryFails[firedPlayer] = (carryFails[firedPlayer] or 0) + 1
                end
                if (DFunctions.CarryFireLogCount or 0) < 40 then
                    DFunctions.CarryFireLogCount = (DFunctions.CarryFireLogCount or 0) + 1
                    DFunctions.Noop(string.format("[CARRY] fire%s %s dist=%.1f tspd=%.0f myspd=%.0f tag=%s src=%s cands=%d tgt=%s result=%s fails=%s state=%s",
                        usedService and "(svc)" or "", firedName, firedDist, firedTSpeed, firedMySpeed, firedTag, firedSrc, firedCands, firedCB, okCarry and "OK" or "FAIL",
                        tostring(carryFails[firedPlayer] or 0), tostring(DFunctions.GetOwnState())))
                end
            end)
            carryAttemptedTargets[bestPlayer] = now
            carryLastAttempt = now
            Carry.lastAttempt = now
        end
    end

    function DFunctions.StartAutoCarry()
        local Carry = DConfiguration.Misc.GameAutomation.Carry
        if Carry.Connection then
            Carry.Connection:Disconnect()
            Carry.Connection = nil
        end
        Carry.Enabled = true
        carryLastScan = 0
        Carry.Connection = RunService.Heartbeat:Connect(function()
            if not Carry.Enabled then
                return
            end
            local now = tick()
            if now - carryLastScan < 0.05 then
                return
            end
            carryLastScan = now
            pcall(applyAutoCarry)
        end)
    end

    function DFunctions.StopAutoCarry()
        local Carry = DConfiguration.Misc.GameAutomation.Carry
        Carry.Enabled = false
        if Carry.Connection then
            Carry.Connection:Disconnect()
            Carry.Connection = nil
        end
    end

    -- ===== Auto 360 Catch (mid air) =====
    -- ต้องอยู่กลางอากาศ -> ปล่อยคนที่อุ้ม -> วนเป็นวงกลมกลับที่เดิม -> ยิงอุ้มรัวๆ ทุก 0.2 วิ นาน 2 วิ -> ตัดทิ้ง รอกดใหม่
    local Catch = {
        Radius = 19.8,     -- ล็อกค่า: Circle Width 3.3 (x 6 = 19.8 studs)
        SpinTime = 1.3,    -- เวลาที่ใช้วนครบ 1 รอบ (วินาที)
        Behind = 4,        -- จบวงให้อยู่ "ข้างหลัง" คนที่ปล่อยกี่ studs
        Below = 3.9,       -- ล็อกค่า Drop On Press 3.9 | ลดตัวลงกี่ studs ตอนกด (ครั้งเดียว) ต่ำกว่าจุดที่ปล่อย แล้วคงความสูงนั้นตลอดวง
        CatchTime = 2,     -- ช่วงยิงอุ้ม (วินาที)
        FireDelay = 0.25,  -- ดีเลย์ระหว่างยิงอุ้ม (วินาที)
        ReleaseDelay = 0.20, -- ล็อกค่า: เริ่มหมุนก่อน แล้วปล่อยหลัง 0.20 วินาที
        Running = false,
        Gen = 0,
    }
    DFunctions.Catch360 = Catch

    -- รูปร่างแบบโค้งลื่น (หน่วย = รัศมี): เริ่มและจบที่จุดเดิม ไม่มีมุมหักศอก
    do
        local sin, cos = math.sin, math.cos
        local shapes = { -- คืนค่า (ข้าง, หน้า)
            ["Circle"] = function(a) return sin(a), 1 - cos(a) end,
            ["Oval"] = function(a) return 0.65 * sin(a), 1 - cos(a) end,
            ["Wide"] = function(a) return 1.3 * sin(a), 0.7 * (1 - cos(a)) end,
            ["Teardrop"] = function(a)
                local y = 1 - cos(a)
                return sin(a) * (0.55 + 0.25 * y), y
            end,
            ["Soft Square"] = function(a)
                local r = 1 + 0.04 * (1 - cos(4 * a))
                return r * sin(a), 1 - r * cos(a)
            end,
            ["Lean Left"] = function(a) return 0.7 * sin(a) - 0.35 * (1 - cos(a)), 1 - cos(a) end,
            ["Lean Right"] = function(a) return 0.7 * sin(a) + 0.35 * (1 - cos(a)), 1 - cos(a) end,
        }
        function DFunctions.CatchShapePoint(shape, t, look, right)
            local f = shapes[shape] or shapes.Circle
            local a = t * math.pi * 2
            local x, y = f(a)
            local x2, y2 = f(a + 0.001)
            return look * y + right * x, (look * (y2 - y) + right * (x2 - x)).Unit
        end
    end

    local function catchInAir()
        local st = DFunctions.GetOwnState()
        if type(st) == "string" then
            return st == "Air" or st == "CarryAir"
        end
        local ch = LocalPlayer.Character
        local hum = ch and ch:FindFirstChildOfClass("Humanoid")
        return hum ~= nil and hum.FloorMaterial == Enum.Material.Air
    end

    -- หาคนที่เราอุ้มอยู่ (flag Carried ก่อน ไม่งั้นเอาคนล้มที่ใกล้สุด)
    local function catchFindCarried(root)
        local best, bestScore = nil, math.huge
        for _, other in ipairs(Players:GetPlayers()) do
            local ch = other ~= LocalPlayer and other.Character
            local r = ch and (ch:FindFirstChild("HumanoidRootPart") or ch.PrimaryPart)
            if r then
                local d = (r.Position - root.Position).Magnitude
                if d <= 20 then
                    local downed, carried = getCarryTargetFlags(other, ch)
                    if downed or carried then
                        local score = d - (carried and 100 or 0)
                        if score < bestScore then
                            bestScore = score
                            best = other
                        end
                    end
                end
            end
        end
        return best
    end

    -- เกมใช้ Interact("Carry") ไม่มีเลข Tag = ปล่อย
    local function catchRelease()
    local function remoteDrop()
        local interact = getCarryInteractRemote()
        if interact then pcall(function() interact:FireServer("Carry") end) end
    end
    -- กดผ่านระบบปุ่มของเกมก่อน (เหมือนกดปุ่มปล่อยเอง) ถ้ายังอุ้มอยู่ค่อยใช้ remote
    local ok = pcall(function()
        local IS = require(ReplicatedStorage.Services.Asset.InteractionService)
        IS:KeyUsed({ Keybind = "Carry", Key = "Carry", Down = true })
        task.delay(0.08, function()
            pcall(function() IS:KeyUsed({ Keybind = "Carry", Key = "Carry", Down = false }) end)
        end)
    end)
    if not ok then remoteDrop() return true end
    task.delay(0.3, function()
        if DFunctions.IsCarryingNow() then
            remoteDrop()
        end
    end)
    return true
    end

    -- ยิงอุ้ม 1 ครั้ง ด้วยวิธีเดียวกับ Auto Carry (preferred = คนที่เพิ่งปล่อย ให้สิทธิ์ก่อน)
    local function catchFireOnce(preferred)
        local Carry = DConfiguration.Misc.GameAutomation.Carry
        local character = LocalPlayer.Character
        local root = character and character:FindFirstChild("HumanoidRootPart")
        if not root then return false end

        local interact = getCarryInteractRemote()
        local svcOn = Carry.UseService == true and DFunctions.ServiceUsable()
        if not interact and not DFunctions.CarryTemplate and not svcOn then return false end

        local range = tonumber(Carry.Range) or 30
        local rangeSquared = range * range
        local tplNow = DFunctions.CarryTemplate
        local needsTag = (not svcOn) and ((not tplNow) or tplNow.targetKind == "tag" or tplNow.targetKind == "buffer")

        local bestPlayer, bestChar, bestTag, bestScore, bestRealSq = nil, nil, nil, math.huge, 0
        for _, other in ipairs(Players:GetPlayers()) do
            local ch = other ~= LocalPlayer and other.Character
            local r = ch and (ch:FindFirstChild("HumanoidRootPart") or ch.PrimaryPart)
            if r then
                local offset = root.Position - r.Position
                local distSq = offset:Dot(offset)
                if distSq <= rangeSquared then
                    local downed = getCarryTargetFlags(other, ch)
                    local ok = downed
                    -- คนที่เพิ่งปล่อยอาจยัง ragdoll กลางอากาศ: ลองยิงอยู่ดี เซิร์ฟเวอร์จะปฏิเสธเองถ้ายังไม่ได้
                    if ok and other ~= preferred then ok = getCarryEligibility(other, ch) end
                    if ok then
                        local cands = DFunctions.GetTagCandidates(other, ch)
                        if (not needsTag) or #cands > 0 then
                            local score = distSq - (other == preferred and 1e9 or 0)
                            if score < bestScore then
                                bestScore = score
                                bestRealSq = distSq
                                bestPlayer, bestChar = other, ch
                                local pick = #cands > 0 and cands[((carryFails[other] or 0) % #cands) + 1] or nil
                                bestTag = pick and pick.value or nil
                            end
                        end
                    end
                end
            end
        end
        if not bestPlayer then return false end

        local usedService = false
        if svcOn then
            usedService = DFunctions.ServiceCarryFire(bestPlayer, bestChar, bestTag)
        end
        if not usedService then
            DFunctions.FireCarry(interact, bestTag, bestPlayer, bestChar)
        end
        local firedPlayer = bestPlayer
        local firedDist = math.sqrt(bestRealSq)
        task.delay(0.9, function()
            local okCarry = DFunctions.IsCarryingNow()
            if usedService then DFunctions.ServiceCarryResult(okCarry, firedDist) end
            if okCarry then
                carryFails[firedPlayer] = nil
            else
                carryFails[firedPlayer] = (carryFails[firedPlayer] or 0) + 1
            end
        end)
        return true
    end

    -- Smart prediction slope: ลดตัวเองลงเล็กน้อยตอนปล่อย (1.3 studs ที่วงเริ่มต้น) ให้คนที่ปล่อยอยู่สูงกว่าเรานิดหน่อย
    -- แล้วค่อยหย่อนลงมาหาเราตอนวน ปรับตามขนาดวงและเวลาวนอัตโนมัติ
    local function catchSmartDrop(radius, duration)
        local k = math.sqrt(math.max(radius, 1) / 30) * math.sqrt(math.max(duration, 0.1) / 1.2)
        return 1.3 * math.clamp(k, 0.5, 3)
    end

    -- คืนความเร็วแนวราบเดิมก่อนกดให้ทั้ง Roblox และระบบเคลื่อนที่ของเกม เพื่อ trimp ต่อได้ทันที
    local function catchRestoreMomentum(root, horizontal)
        local v = Vector3.new(horizontal.X, 0, horizontal.Z)
        root.AssemblyLinearVelocity = v
        local mv = DFunctions.GetLiveMovement()
        if mv and mv.DataRegistry and type(mv.DataRegistry.Set) == "function" then
            pcall(function() mv.DataRegistry:Set("Velocity", v * 90) end)
        end
    end

    -- ความสูง (Y) ของคนที่เพิ่งปล่อย ใช้ปรับระนาบของเราให้อยู่ระดับเดียวกับเขาตอนตก (ไม่แตะแนวราบ ไม่บินเข้าหา)
    -- มีตัวกันค่าเพี้ยน: ต้องเป็นตัวเลขปกติ และอยู่ในช่วงที่สมเหตุสมผลเทียบกับจุดเริ่ม ไม่งั้นใช้ค่าล่าสุดที่ดี
    local function catchTargetY(targetPlayer, startY, lastY)
        local tch = targetPlayer and targetPlayer.Character
        local tr = tch and (tch:FindFirstChild("HumanoidRootPart") or tch.PrimaryPart)
        if tr and tr.Parent then
            local y = tr.Position.Y
            if y == y and math.abs(y) < 1e6 and y <= startY + 15 and y >= startY - 250 then
                return y, tr.AssemblyLinearVelocity.Y
            end
        end
        return lastY, nil
    end

    -- วนเป็นวงกลมรัศมี radius ที่ผ่านจุดเริ่ม แล้วกลับมาจุดเดิม (แนวราบอยู่กับที่ ไม่ตามตัวใคร)
    --   - ลดตัวลง Below studs "ครั้งเดียว" ตอนกด (ใต้จุดที่ปล่อย) แล้วคงความสูงนั้นตลอดวง ไม่ไล่ตามคนที่ตกอีก
    --   - ตัวหันตามทิศสัมผัสของวง จบแล้วหันกลับทิศเดิม + คืนความเร็วแนวราบเดิมให้ trimp ต่อได้
    local function catchOrbit(root, radius, duration, targetPlayer, releaseDelay, doRelease)
        local startCF = root.CFrame
        local startPos = startCF.Position
        local look = Vector3.new(startCF.LookVector.X, 0, startCF.LookVector.Z)
        if look.Magnitude < 1e-3 then look = Vector3.new(0, 0, -1) end
        look = look.Unit
        local right = Vector3.new(-look.Z, 0, look.X)
        local originalRot = startCF - startCF.Position
        local savedVel = root.AssemblyLinearVelocity -- จำความเร็วเดิมก่อนกด
        -- วงหันไปตามทิศที่กำลังเคลื่อนที่ จะได้ต่อเนื่องจากเดิม
        local flatStart = Vector3.new(savedVel.X, 0, savedVel.Z)
        if flatStart.Magnitude > 8 then
            look = flatStart.Unit
            right = Vector3.new(-look.Z, 0, look.X)
        end
        local below = tonumber(Catch.Below) or 3

        -- ความสูงคงที่ตลอดวง: ลดลงครั้งเดียวตอนกด (ใต้ตำแหน่งคนที่เพิ่งปล่อย ถ้าอ่านไม่ได้ใช้ความสูงของเรา)
        local pressY = catchTargetY(targetPlayer, startPos.Y, startPos.Y)
        local y = math.min(pressY, startPos.Y) - below

        -- ปลายวงกลมต้องไปจบที่ "ตำแหน่งจริงของคนที่เพิ่งปล่อย" (เขาไม่ได้อยู่ที่จุดกด: ไหลตามโมเมนตัม/ตกไปอยู่ข้างหลัง)
        -- ตามตำแหน่งสดทุกเฟรม แล้วค่อยๆ เลื่อนวงเข้าหาเขา (smoothstep) พอครบรอบจะอยู่ในระยะอุ้มพอดี
        local startXZ = Vector3.new(startPos.X, 0, startPos.Z)
        local endXZ = startXZ
        local endY = y -- ความสูงตอนจบวง: ค่อยๆ ไหลไปหาความสูงจริงของคนที่ตก (กลางอากาศจุดสูงสุดเขาตกไกล)
        local lastDownChk, targetDowned = 0, true
        local function trackTarget()
            -- เขาปิดอุ้ม/ลุกแล้ว: ไม่ต้องเลื่อนวงเข้าหา บินผ่านตามโมเมนตัมเดิม
            if targetPlayer and os.clock() - lastDownChk > 0.15 then
                lastDownChk = os.clock()
                local okF, dn = pcall(getCarryTargetFlags, targetPlayer, targetPlayer.Character)
                if okF then targetDowned = dn and true or false end
            end
            if not targetDowned then return end
            local tch = targetPlayer and targetPlayer.Character
            local tr = tch and (tch:FindFirstChild("HumanoidRootPart") or tch.PrimaryPart)
            if tr and tr.Parent then
                local p, v = tr.Position, tr.AssemblyLinearVelocity
                if p.X == p.X and p.Z == p.Z and math.abs(p.X) < 1e6 and math.abs(p.Z) < 1e6 then
                    -- ทิศที่เขากำลังไหลไป (ถ้าแทบไม่ขยับ ใช้ทิศที่เราหันตอนกด) -> ตั้งปลายวงไว้ "ข้างหลัง" เขา
                    local flatV = Vector3.new(v.X, 0, v.Z)
                    local fwd = flatV.Magnitude > 3 and flatV.Unit or look
                    local cand = Vector3.new(p.X + v.X * 0.08, 0, p.Z + v.Z * 0.08) - fwd * (tonumber(Catch.Behind) or 4)
                    local delta = cand - startXZ
                    if delta.Magnitude > 120 then cand = startXZ + delta.Unit * 120 end -- กันค่าเพี้ยน
                    endXZ = cand
                    local cy = p.Y + v.Y * 0.08 + 2.5
                    if cy == cy and math.abs(cy) < 1e5 then
                        endY = math.clamp(cy, y - 250, y)
                    end
                end
            end
        end

        local t0 = os.clock()
        local finished = false
        local released = (doRelease == nil)
        local function fireRelease()
            if released then return end
            released = true
            pcall(doRelease)
        end
        local conn
        conn = RunService.Heartbeat:Connect(function()
            if not root.Parent then
                finished = true
                conn:Disconnect()
                return
            end
            -- เริ่มหมุนก่อน แล้วค่อยปล่อยหลัง releaseDelay (ขณะกำลังหมุนอยู่) -> คนที่ปล่อยตกน้อยลงก่อนวนกลับมาอุ้ม
            if not released and os.clock() - t0 >= (releaseDelay or 0) then fireRelease() end
            local t = math.clamp((os.clock() - t0) / duration, 0, 1)
            trackTarget()
            if t >= 1 then
                fireRelease()
                root.CFrame = CFrame.new(endXZ.X, endY, endXZ.Z) * originalRot
                root.AssemblyLinearVelocity = Vector3.zero
                catchRestoreMomentum(root, savedVel) -- คืนความเร็วแนวราบเดิม (trimp ต่อได้)
                finished = true
                conn:Disconnect()
                return
            end
            local ang = t * math.pi * 2
            local off, shapeDir = DFunctions.CatchShapePoint(Catch.Shape, t, look, right)
            off = off * radius
            local blend = t * t * (3 - 2 * t)
            local shift = (endXZ - startXZ) * blend
            local newPos = Vector3.new(startPos.X + off.X + shift.X, y + (endY - y) * blend, startPos.Z + off.Z + shift.Z)
            local tangent = shapeDir
            local goal = CFrame.lookAt(newPos, newPos + tangent.Unit)
            -- 0.25 วิแรก: ค่อย ๆ เปลี่ยนจากทางที่วิ่งอยู่เข้าสู่วง ไม่กระตุก
            local elapsed = os.clock() - t0
            local ease = math.clamp(elapsed / math.min(0.25, duration * 0.3), 0, 1)
            if ease < 1 then
                ease = ease * ease * (3 - 2 * ease)
                goal = (startCF + flatStart * elapsed):Lerp(goal, ease)
            end
            root.CFrame = goal
            root.AssemblyLinearVelocity = Vector3.zero
        end)
        while not finished do task.wait() end
        return savedVel, y, look
    end

    function DFunctions.Catch360Run()
        if Catch.Running then return false, "busy" end
        local character = LocalPlayer.Character
        local root = character and character:FindFirstChild("HumanoidRootPart")
        if not root then return false, "no-character" end
        if DFunctions.isPlayerDowned and DFunctions.isPlayerDowned(LocalPlayer) then return false, "downed" end
        if not catchInAir() then
            -- BolongCompat:Notify ถูกปิดไว้ทั้งสคริปต์ จึงแจ้งเตือนผ่าน Roblox โดยตรง (กันกดรัวแล้วเด้งซ้อน)
            if os.clock() - (Catch.LastAirNotify or 0) > 2 then
                Catch.LastAirNotify = os.clock()
                pcall(function()
                    game:GetService("StarterGui"):SetCore("SendNotification", {
                        Title = "Recatch",
                        Text = 'You need to be on the "Air" first',
                        Duration = 2,
                    })
                end)
            end
            return false, "not-in-air"
        end

        Catch.Running = true
        Catch.Gen = Catch.Gen + 1
        local gen = Catch.Gen
        DFunctions.Catch360Active = true
        task.spawn(function()
            local carried, saved, heading
            local ok, err = pcall(function()
                carried = catchFindCarried(root)
                local wasCarrying = DFunctions.IsCarryingNow()
                local _
                saved, _, heading = catchOrbit(root, tonumber(Catch.Radius) or 30, math.max(tonumber(Catch.SpinTime) or 1.45, 0.1), carried,
                    Catch.ReleaseDelay or 0.2,
                    wasCarrying and function()
                        catchRelease()
                    end or nil)
            end)
            -- วนครบแล้ว: ล้างสถานะทันที พร้อมกดรอบใหม่ได้เลย (ที่เหลือทำเบื้องหลัง และถูกยกเลิกถ้ากดรอบใหม่)
            Catch.Running = false
            if not ok then
                DFunctions.Catch360Active = false
                pcall(function() DFunctions.Noop("[360CATCH] error: " .. tostring(err)) end)
                return
            end
            -- ช่วงอุ้มกลับ: ไม่ปรับความสูงอีก (ลงไปแล้วตอนกดครั้งเดียว) แค่ยิงอุ้มรัวๆ
            -- Catch360Active ค้างไว้จนจบช่วงนี้ เพื่อให้ Auto Carry ไม่ยิงซ้อน (ยิงซ้อน = กดอุ้มซ้ำ = ปล่อยหลุด)
            local started, lastFire = os.clock(), 0
            local notDownedFor, lastChk, fires = 0, nil, 0
            local pulled = false
            while os.clock() - started < Catch.CatchTime and Catch.Gen == gen do
                if DFunctions.IsCarryingNow() then break end
                local ch2 = LocalPlayer.Character
                local r2 = ch2 and ch2:FindFirstChild("HumanoidRootPart")
                if not r2 then break end
                -- คนที่ตกจากที่สูง: ตามลงไปอยู่ระดับเดียวกับเขาให้อยู่ในระยะอุ้ม (ใช้เฉพาะช่วงอุ้ม หลังวนครบแล้ว)
                -- ถ้าใครอุ้มเขาไปแล้ว (ไม่ว่าเราหรือคนอื่น) เลิกทันที ไม่ลอยค้างอยู่ตรงนั้น
                if carried then
                    local okC, _, crNow = pcall(getCarryTargetFlags, carried, carried.Character)
                    if okC and crNow then break end
                end
                local tch = carried and carried.Character
                local tr = tch and (tch:FindFirstChild("HumanoidRootPart") or tch.PrimaryPart)
                -- ไม่ดูดตัวติดผู้เล่นอีก: ถ้าเขาไม่ได้ล้ม (ปิดอุ้ม/ลุกแล้ว) ปล่อยบินผ่านไปทันที
                if carried then
                    local okD, dnNow = pcall(getCarryTargetFlags, carried, carried.Character)
                    if okD and not dnNow then
                        notDownedFor = notDownedFor + (os.clock() - (lastChk or os.clock()))
                        if notDownedFor > 0.2 then break end
                    else
                        notDownedFor = 0
                    end
                    lastChk = os.clock()
                end
                -- 0.7 วิแรก: ถ้าโมเมนตัมพาเราแซงไปข้างหน้าเขา ให้ดึงกลับมาอยู่ข้างหลัง (เฉพาะตอนเขายังล้มอยู่)
                -- หลังจากนั้นคืนความเร็วเดิม บินต่อ ไม่ลอยค้างติดตัวเขา
                if tr and tr.Parent and notDownedFor == 0 and os.clock() - started < 0.7 then
                    local tv = tr.AssemblyLinearVelocity
                    local flatV = Vector3.new(tv.X, 0, tv.Z)
                    local fwd = flatV.Magnitude > 3 and flatV.Unit or heading
                    if fwd then
                        local rel = r2.Position - tr.Position
                        local flatRel = Vector3.new(rel.X, 0, rel.Z)
                        if flatRel:Dot(fwd) > -1 or flatRel.Magnitude > 8 then
                            local goal = tr.Position - fwd * (tonumber(Catch.Behind) or 4) + Vector3.new(0, 2, 0)
                            local pull = (goal - r2.Position) * 9
                            if pull.Magnitude > 140 then pull = pull.Unit * 140 end
                            r2.AssemblyLinearVelocity = tv + pull
                            pulled = true
                        end
                    end
                elseif pulled then
                    pulled = false
                    if saved then catchRestoreMomentum(r2, saved) end
                end
                local now = os.clock()
                if now - lastFire >= Catch.FireDelay then
                    lastFire = now
                    -- เช็คซ้ำก่อนยิงทุกครั้ง: ถ้าอุ้มสำเร็จแล้วห้ามยิงอีก ไม่งั้นจะกลายเป็นปล่อย
                    if carried then
                        local okF, dn, cr = pcall(getCarryTargetFlags, carried, carried.Character)
                        if okF and cr then break end
                    end
                    if DFunctions.IsCarryingNow() then break end
                    if DFunctions.CanPickNow() then
                        fires = fires + 1
                        if fires > 8 then break end -- ยิงหลายครั้งไม่ติด = เขาปิดอุ้ม ปล่อยบินต่อ
                        catchFireOnce(carried)
                    end
                end
                task.wait()
            end
            if Catch.Gen == gen then
                DFunctions.Catch360Active = false
                local ch3 = LocalPlayer.Character
                local r3 = ch3 and ch3:FindFirstChild("HumanoidRootPart")
                if pulled and saved and r3 then catchRestoreMomentum(r3, saved) end
            end
        end)
        return true
    end
end
-- ===== Auto Carry: เรียนรู้คำสั่งแบกจากการแบกจริง (ไม่พึ่งชื่อ remote / รูปแบบ args เดิม) =====
DFunctions.CarryRecent = DFunctions.CarryRecent or {}
DFunctions.CarryDbgCount = 0
DFunctions.CarryTries = setmetatable({}, { __mode = "k" })
DFunctions.CarryDbgAt = {}
DFunctions.IsFiringCarry = false

-- ตัวระบุของผู้เล่นคนอื่น (Tag / Player / Character / ชื่อ) แคช 0.5 วิ กันแลกกับการยิง remote ถี่ๆ
function DFunctions.GetCarryIds()
    local cache = DFunctions.CarryIdCache
    if cache and os.clock() - cache.t < 0.5 then return cache end
    cache = { t = os.clock(), tags = {}, tagNums = {}, players = {}, chars = {}, names = {} }
    cache.tagSrc = {}
    local function addTag(tg, name, src)
        if tg == nil then return end
        if cache.tagSrc[tostring(tg)] == nil then cache.tagSrc[tostring(tg)] = src end
        cache.tags[tostring(tg)] = name
        local n = tonumber(tg)
        if n then cache.tagNums[n] = name end
    end
    local folders = {}
    local f1 = workspace:FindFirstChild("Players")
    if f1 then folders[#folders + 1] = f1 end
    local gameFolder = workspace:FindFirstChild("Game")
    local f2 = gameFolder and gameFolder:FindFirstChild("Players")
    if f2 then folders[#folders + 1] = f2 end
    for _, pl in ipairs(Players:GetPlayers()) do
        if pl ~= LocalPlayer then
            cache.players[pl] = pl.Name
            cache.names[pl.Name] = pl.Name
            addTag(pl:GetAttribute("Tag"), pl.Name, "player")
            if pl.Character then
                cache.chars[pl.Character] = pl.Name
                addTag(pl.Character:GetAttribute("Tag"), pl.Name, "char")
            end
            for _, folder in ipairs(folders) do
                local fp = folder:FindFirstChild(pl.Name)
                if fp then
                    cache.chars[fp] = pl.Name
                    addTag(fp:GetAttribute("Tag"), pl.Name, "folder")
                end
            end
        end
    end
    DFunctions.CarryIdCache = cache
    return cache
end

-- arg นี้ชี้ไปที่ผู้เล่นคนอื่นไหม -> (ชนิด, offset ถ้าเป็น buffer)
function DFunctions.MatchCarryArg(a, ids, remote)
    local ta = type(a)
    if ta == "number" or ta == "string" then
        if ids.tags[tostring(a)] then return "tag", nil, ids.tagSrc[tostring(a)] end
        if ta == "string" and ids.names[a] then return "name" end
        return nil
    end
    local tya = typeof(a)
    if tya == "Instance" then
        if ids.players[a] then return "player" end
        if ids.chars[a] then return "character" end
    elseif tya == "buffer" then
        -- เกมเวอร์ชันใหม่ส่งข้อมูลเป็น buffer (Tag เป็น u16) -> รับเฉพาะ remote ที่ชื่อเกี่ยวกับ Interact/Carry
        local rn = string.lower(remote and remote.Name or "")
        if string.find(rn, "interact", 1, true) or string.find(rn, "carry", 1, true) then
            local len = buffer.len(a)
            for off = 0, len - 2 do
                local v = buffer.readu16(a, off)
                if ids.tagNums[v] then return "buffer", off, ids.tagSrc[tostring(v)] end
            end
        end
    end
    return nil
end

function DFunctions.GetOwnState()
    local mv = DFunctions.GetLiveMovement()
    local st = mv and mv.State
    if st == nil and mv and mv.DataRegistry then
        local ok, v = pcall(function() return mv.DataRegistry:Get("State") end)
        if ok then st = v end
    end
    if st == nil then
        local ch = LocalPlayer.Character
        st = ch and ch:GetAttribute("State")
    end
    return st
end

function DFunctions.IsCarryingNow()
    local st = DFunctions.GetOwnState()
    if type(st) == "string" and string.sub(st, 1, 5) == "Carry" then
        return true
    end
    -- กลางอากาศ state อาจเป็น Air/Jump ทั้งที่อุ้มอยู่: ดูค่า Carrying ของตัวละครด้วย
    local ok, v = pcall(function()
        local mv = DFunctions.GetLiveMovement()
        return mv and mv.DataRegistry and mv.DataRegistry:Get("Carrying")
    end)
    return ok and v ~= nil and v ~= false and v ~= 0 and v ~= ""
end

-- อุ้มอยู่ (หรือเพิ่งอุ้มเมื่อไม่ถึง 0.8 วิ): กันค่าสถานะกระพริบตอน FPS ต่ำ/กลางอากาศ
function DFunctions.IsHoldingSomeone()
    if DFunctions.IsCarryingNow() then
        DFunctions.HoldSeen = os.clock()
        return true
    end
    return os.clock() - (DFunctions.HoldSeen or 0) < 0.8
end

-- ยิงอุ้มได้ไหม: ยิงซ้ำตอนอุ้มอยู่ = เกมตีความเป็น "ปล่อย" เลยติดๆ หลุดๆ
function DFunctions.CanPickNow()
    if DFunctions.IsHoldingSomeone() then return false end
    return os.clock() - (DFunctions.PickFiredAt or 0) >= 0.45
end

-- Tag ของผู้เล่นอาจเก็บไว้หลายที่ (Character / โฟลเดอร์ Players / Player) และบางคนค่าไม่ตรงกันหรือไม่มี
-- คืนรายการค่า Tag ที่ไม่ซ้ำ เรียงโดยเอาแหล่งที่เรียนรู้ตอนแบกด้วยมือไว้ก่อน
function DFunctions.GetTagCandidates(player, character)
    local list, seen = {}, {}
    local function add(v, src)
        if v ~= nil and not seen[tostring(v)] then
            seen[tostring(v)] = true
            list[#list + 1] = { value = v, src = src }
        end
    end
    add(character and character:GetAttribute("Tag"), "char")
    local gameFolder = workspace:FindFirstChild("Game")
    for _, folder in ipairs({ workspace:FindFirstChild("Players"), gameFolder and gameFolder:FindFirstChild("Players") }) do
        local fp = folder and folder:FindFirstChild(player.Name)
        if fp then add(fp:GetAttribute("Tag"), "folder") end
    end
    add(player:GetAttribute("Tag"), "player")
    local pref = DFunctions.CarryTemplate and DFunctions.CarryTemplate.tagSource
    if pref then
        table.sort(list, function(a, b)
            if (a.src == pref) ~= (b.src == pref) then return a.src == pref end
            return false
        end)
    end
    return list
end

-- เก็บเฉพาะคำสั่งที่เกี่ยวกับ "Carry" หรือชี้ไปที่ผู้เล่นอื่น (เดิมเก็บทุก remote ทำให้คำสั่งแบกโดนดันหลุดบัฟเฟอร์)
function DFunctions.RecordCall(remote, args, n)
    -- ปิดระบบเรียนรู้: เกมใช้ Interact("Carry", tag) = อุ้ม และ Interact("Carry") ไม่มีเลข = ปล่อย
    -- ของเดิมเผลอจำคำสั่ง "ปล่อย" ไปใช้ ทำให้หลังเรียนรู้แล้วอุ้มไม่ได้อีก
    do return end
    local ids = DFunctions.GetCarryIds()
    local relevant = args[1] == "Carry"
    if not relevant then
        for idx = 1, n do
            if DFunctions.MatchCarryArg(args[idx], ids, remote) then relevant = true break end
        end
    end
    if not relevant then return end
    local buf = DFunctions.CarryRecent
    buf[#buf + 1] = { t = os.clock(), remote = remote, args = args, n = n }
    if #buf > 12 then table.remove(buf, 1) end
    -- รอเกมตอบสนองแป๊บนึง ถ้าตัวเราเข้าสถานะ Carry = คำสั่งนี้คือคำสั่งแบกจริง
    task.delay(0.6, function()
        if not DFunctions.CarryTemplate and DFunctions.IsCarryingNow() then
            DFunctions.TryLearnCarry()
        end
    end)
end

function DFunctions.DescribeArgs(args, n)
    local t = {}
    for i = 1, n do
        local a = args[i]
        local ty = typeof(a)
        local v
        if ty == "Instance" then v = a:GetFullName()
        elseif ty == "buffer" then v = "buffer(" .. buffer.len(a) .. ")"
        else v = tostring(a) end
        t[#t + 1] = i .. ":" .. ty .. "=" .. v
    end
    return table.concat(t, " | ")
end

function DFunctions.SetCarryTemplate(tpl)
    DFunctions.CarryTemplate = tpl
    pcall(function()
        BolongCompat:Notify({
            Title = "Auto Carry",
            Content = "เรียนรู้คำสั่งแบกแล้ว: " .. tostring(tpl.remote and tpl.remote.Name) .. " (" .. tostring(tpl.targetKind) .. ")",
            Duration = 4,
        })
    end)
    DFunctions.Noop("[CARRY] learned remote=" .. tostring(tpl.remote and tpl.remote:GetFullName()) .. " kind=" .. tostring(tpl.targetKind) .. " n=" .. tostring(tpl.n))
    DFunctions.Noop("[CARRY] learned args: " .. DFunctions.DescribeArgs(tpl.args, tpl.n))
end

function DFunctions.TryLearnCarry()
    do return end
    if DFunctions.CarryTemplate then return end
    local ids = DFunctions.GetCarryIds()
    local now = os.clock()
    local buf = DFunctions.CarryRecent
    -- 1) จับคู่ arg ที่เป็น Tag, Player, Character, ชื่อผู้เล่น หรือ Tag ใน buffer
    for i = #buf, 1, -1 do
        local c = buf[i]
        if now - c.t <= 3.0 then
            for idx = 1, c.n do
                local kind, off, src = DFunctions.MatchCarryArg(c.args[idx], ids, c.remote)
                if kind then
                    DFunctions.SetCarryTemplate({ remote = c.remote, args = c.args, n = c.n, tagIndex = idx, targetKind = kind, bufOffset = off, tagSource = src })
                    return
                end
            end
        end
    end
    -- 2) ถ้าไม่ตรงกับตัวระบุผู้เล่นเลย (เช่น remote ใช้ตำแหน่งตัวละครฝั่งเซิร์ฟเวอร์)
    for i = #buf, 1, -1 do
        local c = buf[i]
        if now - c.t <= 3.0 and c.args[1] == "Carry" then
            DFunctions.SetCarryTemplate({ remote = c.remote, args = c.args, n = c.n, tagIndex = nil, targetKind = "none" })
            return
        end
    end
end

-- ===== Auto Carry ผ่าน ReplicatedStorage.Services.Asset.InteractionService =====
-- เรียกฟังก์ชันของเกมเองให้สร้างคำสั่งแบก (ไม่ต้องเดาชื่อ remote / args)
-- ฟังก์ชันของเกมจะยิง remote ออกไป ตัวดักจับ (RecordCall -> TryLearnCarry) จะจำคำสั่งนั้นให้อัตโนมัติ
function DFunctions.GetInteractionService()
    if DFunctions.InteractionSvc ~= nil then return DFunctions.InteractionSvc or nil end
    local ok, svc = pcall(function()
        local services = ReplicatedStorage:FindFirstChild("Services")
        local asset = services and services:FindFirstChild("Asset")
        local m = asset and asset:FindFirstChild("InteractionService")
        return m and require(m) or nil
    end)
    DFunctions.InteractionSvc = (ok and svc) and svc or false
    return DFunctions.InteractionSvc or nil
end

-- รวมฟังก์ชันของ module (ทั้งใน table เอง และใน metatable.__index)
function DFunctions.ListServiceFunctions(svc)
    local out, seen = {}, {}
    local function scan(t)
        if type(t) ~= "table" then return end
        for k, v in pairs(t) do
            if type(k) == "string" and type(v) == "function" and not seen[k] then
                seen[k] = true
                out[#out + 1] = { name = k, fn = v }
            end
        end
    end
    scan(svc)
    local okMt, mt = pcall(getmetatable, svc)
    if okMt and type(mt) == "table" then
        scan(rawget(mt, "__index"))
    end
    table.sort(out, function(a, b) return a.name < b.name end)
    return out
end

function DFunctions.BuildServiceVariants()
    local svc = DFunctions.GetInteractionService()
    local variants = {}
    if type(svc) ~= "table" then return variants end
    for _, f in ipairs(DFunctions.ListServiceFunctions(svc)) do
        local lk = string.lower(f.name)
        local prio = nil
        if string.find(lk, "carry", 1, true) then prio = 1
        elseif string.find(lk, "interact", 1, true) then prio = 2 end
        if prio then
            local okI, nParams, isVar = pcall(debug.info, f.fn, "a")
            if not okI then nParams, isVar = nil, true end
            local argSets
            if prio == 1 then
                argSets = { {"char"}, {"player"}, {"tag"}, {"Carry", "char"}, {"Carry", "player"}, {"Carry", "tag"} }
            else
                argSets = { {"Carry", "char"}, {"Carry", "player"}, {"Carry", "tag"}, {"char"}, {"player"}, {"tag"} }
            end
            for _, asSelf in ipairs({ true, false }) do
                for _, set in ipairs(argSets) do
                    local need = #set + (asSelf and 1 or 0)
                    if isVar or not nParams or nParams >= need then
                        variants[#variants + 1] = {
                            name = f.name, fn = f.fn, svc = svc, selfCall = asSelf, args = set,
                            exact = (nParams ~= nil and nParams == need) and 0 or 1,
                            order = #variants,
                            label = f.name .. (asSelf and ":" or ".") .. "(" .. table.concat(set, ",") .. ")",
                        }
                    end
                end
            end
        end
    end
    table.sort(variants, function(a, b)
        if a.exact ~= b.exact then return a.exact < b.exact end
        return a.order < b.order
    end)
    return variants
end

function DFunctions.ServiceUsable()
    local st = DFunctions.SvcState
    if st and st.disabled then return false end
    return DFunctions.GetInteractionService() ~= nil
end

function DFunctions.ServiceCarryFire(player, char, tag)
    -- ปิดการลองเรียกฟังก์ชันของ InteractionService แบบสุ่ม (น่าจะทำให้ปุ่มชุบ/อุ้ม/เปิดประตูหาย)
    -- ให้ใช้คำสั่ง Carry ผ่าน remote แทน
    do return false end
    local st = DFunctions.SvcState
    if not st then
        st = { idx = 1, locked = nil, disabled = false, fails = 0 }
        DFunctions.SvcState = st
    end
    if st.disabled then return false end
    if not st.variants then st.variants = DFunctions.BuildServiceVariants() end
    local maxTry = math.min(#st.variants, 16)
    local function value(kind)
        if kind == "char" then return char end
        if kind == "player" then return player end
        if kind == "tag" then return tag end
        return kind
    end
    local v = st.locked
    if not v then
        while st.idx <= maxTry do
            local cand = st.variants[st.idx]
            local okVals = true
            for _, k in ipairs(cand.args) do if value(k) == nil then okVals = false end end
            if okVals then v = cand break end
            st.idx = st.idx + 1
        end
        if not v then
            st.disabled = true
            DFunctions.Noop("[CARRY] InteractionService: ไม่พบวิธีเรียกที่ใช้ได้ -> ใช้ระบบเรียนรู้คำสั่งแทน (variants=" .. #st.variants .. ")")
            return false
        end
    end
    local args = {}
    for i, k in ipairs(v.args) do args[i] = value(k) end
    -- ไม่ตั้ง IsFiringCarry: ให้ตัวดักจับเห็นคำสั่งที่เกมยิงเอง แล้วเรียนรู้ได้ทันที
    local ok, err = pcall(function()
        if v.selfCall then v.fn(v.svc, table.unpack(args)) else v.fn(table.unpack(args)) end
    end)
    st.last = v
    if not ok then
        if not st.locked then st.idx = st.idx + 1 end
        st.last = nil
        DFunctions.Noop("[CARRY] service error " .. v.label .. ": " .. tostring(err))
        return false
    end
    return true
end

-- เรียกหลังยิง 0.9 วิ: ถ้าอุ้มสำเร็จ -> จำวิธีนี้ ถ้าไม่ -> ลองวิธีถัดไป
function DFunctions.ServiceCarryResult(okCarry, dist)
    local st = DFunctions.SvcState
    if not st or not st.last then return end
    local v = st.last
    st.last = nil
    if okCarry then
        if not st.locked then
            DFunctions.Noop("[CARRY] InteractionService ใช้ได้: " .. v.label)
            pcall(function() BolongCompat:Notify({ Title = "Auto Carry", Content = "InteractionService OK: " .. v.label, Duration = 4 }) end)
        end
        st.locked = v
        st.fails = 0
    elseif dist and dist <= 8 then
        if st.locked then
            st.fails = st.fails + 1
            if st.fails >= 6 then
                -- วิธีที่เคยใช้ได้พลาดติดกันหลายครั้ง -> เริ่มสำรวจวิธีเรียกใหม่ (ไม่ปิดถาวร)
                st.locked = nil
                st.idx = 1
                st.fails = 0
                DFunctions.Noop("[CARRY] InteractionService พลาดติดกัน 6 ครั้ง -> เริ่มหาวิธีเรียกใหม่")
            end
        else
            st.idx = st.idx + 1
            if st.idx > math.min(#st.variants, 16) then
                st.disabled = true
                DFunctions.Noop("[CARRY] InteractionService ลองครบแล้วไม่ติด -> ใช้ระบบเรียนรู้คำสั่งแทน")
            end
        end
    end
end

-- debug: พิมพ์ฟังก์ชันใน InteractionService (ชื่อ, จำนวน param, ค่า string ที่ฟังก์ชันใช้)
function DFunctions.DumpInteractionService()
    local svc = DFunctions.GetInteractionService()
    if not svc then
        DFunctions.Noop("[InteractionService] ไม่พบ/โหลดไม่ได้")
        return
    end
    DFunctions.Noop("[InteractionService] type=" .. typeof(svc))
    for k, v in pairs(svc) do
        if type(v) ~= "function" then DFunctions.Noop("  field " .. tostring(k) .. " = " .. typeof(v)) end
    end
    for _, f in ipairs(DFunctions.ListServiceFunctions(svc)) do
        local okI, n, va = pcall(debug.info, f.fn, "a")
        local consts = {}
        if typeof(getconstants) == "function" then
            local okC, cs = pcall(getconstants, f.fn)
            if okC and type(cs) == "table" then
                for _, c in pairs(cs) do
                    if type(c) == "string" and #c <= 40 and #consts < 25 then consts[#consts + 1] = c end
                end
            end
        end
        DFunctions.Noop(string.format("  fn %s params=%s vararg=%s consts={%s}", f.name, tostring(okI and n), tostring(okI and va), table.concat(consts, ",")))
    end
    pcall(function() BolongCompat:Notify({ Title = "InteractionService", Content = "Printed to F9 console", Duration = 4 }) end)
end

function DFunctions.FireCarry(interact, targetTag, targetPlayer, targetCharacter)
    DFunctions.IsFiringCarry = true
    local ok = false
    local tpl = DFunctions.CarryTemplate
    if tpl and tpl.remote and tpl.remote.Parent then
        local args = {}
        for i = 1, tpl.n do args[i] = tpl.args[i] end
        if tpl.tagIndex then
            if tpl.targetKind == "player" and targetPlayer then
                args[tpl.tagIndex] = targetPlayer
            elseif tpl.targetKind == "character" and targetCharacter then
                args[tpl.tagIndex] = targetCharacter
            elseif tpl.targetKind == "name" and targetPlayer then
                args[tpl.tagIndex] = targetPlayer.Name
            elseif tpl.targetKind == "buffer" then
                if targetTag ~= nil then
                    local srcBuf = tpl.args[tpl.tagIndex]
                    local len = buffer.len(srcBuf)
                    local copy = buffer.create(len)
                    buffer.copy(copy, 0, srcBuf, 0, len)
                    buffer.writeu16(copy, tpl.bufOffset or 0, tonumber(targetTag) or 0)
                    args[tpl.tagIndex] = copy
                end
            elseif targetTag ~= nil then
                if type(tpl.args[tpl.tagIndex]) == "number" then
                    args[tpl.tagIndex] = tonumber(targetTag) or targetTag
                else
                    args[tpl.tagIndex] = tostring(targetTag)
                end
            end
        end
        ok = pcall(function() tpl.remote:FireServer(table.unpack(args, 1, tpl.n)) end)
        DFunctions.IsFiringCarry = false
        return ok
    end
    if interact then
        if targetTag ~= nil then
            ok = pcall(function() interact:FireServer("Carry", targetTag) end)
        elseif targetPlayer then
            ok = pcall(function() interact:FireServer("Carry", targetPlayer) end)
        end
        DFunctions.IsFiringCarry = false
        return ok
    end
    DFunctions.IsFiringCarry = false
    return false
end

do
    local rawFire = DFunctions.FireCarry
    local rawService = DFunctions.ServiceCarryFire
    function DFunctions.FireCarry(...)
        if not DFunctions.CanPickNow() then return end
        DFunctions.PickFiredAt = os.clock()
        return rawFire(...)
    end
    function DFunctions.ServiceCarryFire(...)
        if not DFunctions.CanPickNow() then return true end -- ถือว่าจัดการแล้ว ไม่ต้องยิงสำรอง
        local used = rawService(...)
        if used then DFunctions.PickFiredAt = os.clock() end
        return used
    end
    -- จับเวลาที่อุ้มอยู่ตลอด ให้ช่วงกันกระพริบแม่นแม้ FPS ต่ำ
    game:GetService("RunService").Heartbeat:Connect(function()
        if os.clock() - (DFunctions.HoldPoll or 0) < 0.1 then return end
        DFunctions.HoldPoll = os.clock()
        if DFunctions.IsCarryingNow() then DFunctions.HoldSeen = os.clock() end
    end)
end

function DFunctions.CarryHint()
    local now = os.clock()
    if now - (DFunctions.CarryHintAt or 0) < 25 then return end
    DFunctions.CarryHintAt = now
    pcall(function()
        BolongCompat:Notify({ Title = "Auto Carry", Content = "ยังไม่พบคำสั่งแบก: แบกคนที่ล้มด้วยมือ 1 ครั้ง สคริปต์จะจำเอง", Duration = 5 })
    end)
end

-- debug แบบจำกัด: สูงสุด 15 บรรทัด ต่อคนละ 1 ครั้งทุก 4 วิ และพิมพ์เฉพาะตอนมีคนล้มในระยะ
function DFunctions.CarryDbg(name, downed, ragdolled, tried)
    if not downed then return end
    local now = os.clock()
    if DFunctions.CarryDbgCount >= 15 or now - (DFunctions.CarryDbgAt[name] or 0) < 4 then return end
    DFunctions.CarryDbgAt[name] = now
    DFunctions.CarryDbgCount = DFunctions.CarryDbgCount + 1
    DFunctions.Noop("[CARRY]", name, "downed=" .. tostring(downed), "carried=" .. tostring(ragdolled),
        "tried=" .. tostring(tried), "template=" .. tostring(DFunctions.CarryTemplate ~= nil),
        "interact=" .. tostring(DFunctions.RemoteCache.Interact ~= nil))
end

-- ===== Front Jump: กระโดดแล้วพุ่งไปข้างหน้าต่อเนื่องตามความเร็วของเรา (รองรับทั้ง Evade Movement และ Humanoid) =====
DFunctions.FrontJump = { Active = false, Speed = 42, RampMultiplier = 1.55, Controls = nil, ControlsTried = false, RampTriggered = false }

function DFunctions.FrontJumpGetControls()
    local FJ = DFunctions.FrontJump
    if FJ.Controls ~= nil or FJ.ControlsTried then return FJ.Controls end
    FJ.ControlsTried = true
    pcall(function()
        local ps = LocalPlayer:FindFirstChild("PlayerScripts")
        local pm = ps and ps:FindFirstChild("PlayerModule")
        if pm then FJ.Controls = require(pm):GetControls() end
    end)
    return FJ.Controls
end

function DFunctions.GetFrontJumpWishDirection(root)
    local cam = workspace.CurrentCamera
    local camCF = cam and cam.CFrame or (root and root.CFrame) or CFrame.new()
    local flatForward = Vector3.new(camCF.LookVector.X, 0, camCF.LookVector.Z)
    if flatForward.Magnitude > 0.001 then
        flatForward = flatForward.Unit
    elseif root then
        local rf = Vector3.new(root.CFrame.LookVector.X, 0, root.CFrame.LookVector.Z)
        flatForward = rf.Magnitude > 0.001 and rf.Unit or Vector3.new(0, 0, -1)
    else
        flatForward = Vector3.new(0, 0, -1)
    end

    local flatRight = Vector3.new(camCF.RightVector.X, 0, camCF.RightVector.Z)
    flatRight = flatRight.Magnitude > 0.001 and flatRight.Unit or Vector3.new(1, 0, 0)

    local mv = Vector3.zero
    local controls = DFunctions.FrontJumpGetControls()
    if controls then
        local ok, v = pcall(function() return controls:GetMoveVector() end)
        if ok and typeof(v) == "Vector3" then mv = v end
    end

    local wishDir = flatForward
    if mv.Magnitude >= 0.1 then
        local forwardAmount = (-mv.Z >= -0.05) and math.max(-mv.Z, 0.5) or -mv.Z
        local steered = flatForward * forwardAmount + flatRight * mv.X
        if steered.Magnitude > 0.001 then
            wishDir = steered.Unit
        end
    end
    return wishDir, mv
end

function DFunctions.GetFrontJumpTargetSpeed(mvSelf, humanoid, root)
    local FJ = DFunctions.FrontJump
    local custom = tonumber(FJ.Speed) or 0
    if custom > 0 then
        -- ถ้าระบุเลขสูงระดับ Speed stat ของ Evade (เช่น 1500+) แปลงเป็น studs/s; ถ้าระบุ studs/s โดยตรง (เช่น 40-150) ใช้ค่านั้นเลย
        return custom >= 300 and (custom / 50) or custom
    end

    local savedStatSpeed = tonumber(DConfiguration.Misc.PlayerAdjustment.Saved.Speed) or 1500
    if mvSelf and type(mvSelf.Stats) == "table" and tonumber(mvSelf.Stats.Speed) then
        savedStatSpeed = tonumber(mvSelf.Stats.Speed)
    end
    local baseSpeed = math.max(savedStatSpeed / 50, 24)
    if humanoid and humanoid.WalkSpeed and humanoid.WalkSpeed > baseSpeed then
        baseSpeed = humanoid.WalkSpeed
    end

    local currentHorizSpeed = 0
    if root then
        local vel = root.AssemblyLinearVelocity
        currentHorizSpeed = math.sqrt(vel.X * vel.X + vel.Z * vel.Z)
    end
    return math.max(currentHorizSpeed, baseSpeed)
end

function DFunctions.ApplyFrontJumpVelocity(mvSelf)
    local FJ = DFunctions.FrontJump
    if not FJ.Active then return end
    local char = (mvSelf and mvSelf.Character) or LocalPlayer.Character
    if not char or char ~= LocalPlayer.Character then return end
    local hum = char:FindFirstChildOfClass("Humanoid")
    local root = char:FindFirstChild("HumanoidRootPart") or char.PrimaryPart
    if not hum or not root or hum.Health <= 0 then return end

    local wishDir, mv = DFunctions.GetFrontJumpWishDirection(root)
    local targetSpeed = DFunctions.GetFrontJumpTargetSpeed(mvSelf, hum, root)
    local currentVel = root.AssemblyLinearVelocity
    local verticalSpeed = currentVel.Y
    local grounded = hum.FloorMaterial ~= Enum.Material.Air
    if not grounded then
        FJ.RampTriggered = false
    elseif not FJ.RampTriggered then
        local params = RaycastParams.new()
        params.FilterType = Enum.RaycastFilterType.Exclude
        params.FilterDescendantsInstances = {char}
        params.IgnoreWater = true
        local origin = root.Position + Vector3.new(0, 1, 0)
        local hit = workspace:Raycast(origin, wishDir * 10, params)
        if hit and hit.Instance and hit.Instance.CanCollide then
            FJ.RampTriggered = true
            local multiplier = math.clamp(tonumber(FJ.RampMultiplier) or 1.55, 0.1, 5)
            local jumpPower = hum.UseJumpPower and hum.JumpPower or math.sqrt(math.max(hum.JumpHeight, 0) * 2 * workspace.Gravity)
            verticalSpeed = math.max(verticalSpeed, jumpPower * multiplier)
        end
    end
    local newVel = Vector3.new(wishDir.X * targetSpeed, verticalSpeed, wishDir.Z * targetSpeed)

    root.AssemblyLinearVelocity = newVel
    if mvSelf and mvSelf.DataRegistry and type(mvSelf.DataRegistry.Set) == "function" then
        pcall(function() mvSelf.DataRegistry:Set("Velocity", newVel) end)
    end

    local humMove = mv.Magnitude >= 0.1 and mv or Vector3.new(0, 0, -1)
    pcall(function() hum:Move(humMove, true) end)
end

function DFunctions.FrontJumpRender()
    if not DFunctions.FrontJump.Active then return end
    DFunctions.ApplyFrontJumpVelocity(DFunctions.GetLiveMovement())
end

function DFunctions.FrontJumpStep(self)
    if not DFunctions.FrontJump.Active then return end
    DFunctions.ApplyFrontJumpVelocity(self)
end

function DFunctions.SetFrontJump(state)
    local FJ = DFunctions.FrontJump
    state = state and true or false
    if FJ.Active == state then return end
    FJ.Active = state
    pcall(function() RunService:UnbindFromRenderStep("EvadeFrontJump") end)
    if state then
        RunService:BindToRenderStep("EvadeFrontJump", Enum.RenderPriority.Character.Value + 5, DFunctions.FrontJumpRender)
        -- กระโดดหนึ่งครั้งตอนเริ่ม + ดันความเร็วไปข้างหน้าทันที
        local mv = DFunctions.GetLiveMovement()
        local c = LocalPlayer.Character
        local h = c and c:FindFirstChildOfClass("Humanoid")
        local jumped = false
        if mv and type(mv.AttemptJump) == "function" then
            jumped = pcall(function() mv:AttemptJump() end)
        end
        if h then
            if not jumped then
                pcall(function() h:ChangeState(Enum.HumanoidStateType.Jumping) end)
            end
            pcall(function() h.Jump = true end)
        end
        DFunctions.ApplyFrontJumpVelocity(mv)
    else
        local saved = DConfiguration.Misc.PlayerAdjustment.Saved.Speed
        if saved then DFunctions.WriteStat("Speed", saved) end
        local c = LocalPlayer.Character
        local h = c and c:FindFirstChildOfClass("Humanoid")
        if h then pcall(function() h:Move(Vector3.zero, true) end) end
    end
end

function DFunctions.PostMovementUpdate(self)
    if DFunctions.Run360Step then pcall(DFunctions.Run360Step, self) end
    if self.Character == LocalPlayer.Character then
        local st = self.State
        if st == nil then st = DFunctions.GetOwnState() end
        if st ~= DFunctions.LastCarryState then
            DFunctions.LastCarryState = st
            if type(st) == "string" and string.sub(st, 1, 5) == "Carry" and not DFunctions.CarryTemplate then
                DFunctions.TryLearnCarry()
            end
        end
    end
    -- ผลักความเร็วเฉพาะตอนเปิด Aggressive Emote Dash (และเลือก Blatant) เท่านั้น
    if DFunctions.AutoEmoteDashActive and DConfiguration.Misc.MovementModification.AggressiveEmoteDash.Enabled then
        local char = self.Character
        local root = char and char:FindFirstChild("HumanoidRootPart")
        if root and char == LocalPlayer.Character then
            local AED = DConfiguration.Misc.MovementModification.AggressiveEmoteDash
            if AED.Type == "Blatant" then
                local _, mv = DFunctions.GetFrontJumpWishDirection(root)
                if mv and mv.Magnitude >= 0.1 then
                    local cam = workspace.CurrentCamera
                    local camCF = cam and cam.CFrame or root.CFrame
                    local f = Vector3.new(camCF.LookVector.X, 0, camCF.LookVector.Z)
                    local r = Vector3.new(camCF.RightVector.X, 0, camCF.RightVector.Z)
                    f = f.Magnitude > 0.001 and f.Unit or Vector3.new(0, 0, -1)
                    r = r.Magnitude > 0.001 and r.Unit or Vector3.new(1, 0, 0)
                    local moveDir = f * (-mv.Z) + r * mv.X
                    if moveDir.Magnitude > 0.001 then
                        moveDir = moveDir.Unit
                        local curVel = root.AssemblyLinearVelocity
                        local curHoriz = math.sqrt(curVel.X * curVel.X + curVel.Z * curVel.Z)
                        local dashSpeed = math.max(curHoriz, ((AED.Speed or 2000) / 50))
                        root.AssemblyLinearVelocity = Vector3.new(moveDir.X * dashSpeed, curVel.Y, moveDir.Z * dashSpeed)
                    end
                end
            end
        end
    end
end

if originalMovementUpdate then
    local hubMovementUpdate = MovementModule.Update
    MovementModule.Update = function(self, ...)
        hubMovementUpdate(self, ...)
        pcall(DFunctions.PostMovementUpdate, self)
    end
end

function DFunctions.AggressiveEmoteDashFunction()
    local mv = DFunctions.GetLiveMovement()
    if mv and MovementModule and MovementModule.RegistryTermUpdated then
        pcall(function()
            MovementModule.RegistryTermUpdated(mv, "Emote")
        end)
    end
end
function DFunctions.SetToMovableEmote() end
function DFunctions.InfiniteSlideFunction()
end
function DFunctions.ToggleAutoJump(state)
    DConfiguration.Misc.MovementModification.AutoJump.Enabled = state and true or false
    updateAutoJumpEnabled()
end
function DFunctions.ToggleAutoJumpHold(state)
    DConfiguration.Misc.MovementModification.AutoJump.HoldKeybind = state and true or false
    updateAutoJumpEnabled()
end
function DFunctions.SetAccelerationMethod(method)
    local AutoJump = DConfiguration.Misc.MovementModification.AutoJump
    AutoJump.Settings.Type = method
    updateAutoJumpEnabled()
    if not (AutoJump.Enabled or AutoJump.HoldKeybind) then
        MovementValueSet("Friction", DConfiguration.Misc.PlayerAdjustment.Default.Friction)
        AutoJump.lastFriction = nil
    end
end
function DFunctions.AutoJumpFunction()
    updateAutoJumpEnabled()
end
function DFunctions.ResetAutoJump()
    local AutoJump = DConfiguration.Misc.MovementModification.AutoJump
    AutoJump.Enabled = false
    AutoJump.HoldKeybind = false
    updateAutoJumpEnabled()
    MovementValueSet("Friction", DConfiguration.Misc.PlayerAdjustment.Default.Friction)
    AutoJump.lastFriction = nil
end
function DFunctions.CrouchFunction()
    local Config = DConfiguration.Misc.MovementModification.Crouch
    local now = tick()
    Config.isHolding = Config.isHolding or false
    Config.lastTick = Config.lastTick or 0
    Config.debounce = Config.debounce or 0.1
    local SendKeybindEvent = ReplicatedStorage:FindFirstChild("Services")
        and ReplicatedStorage.Services:FindFirstChild("Client")
        and ReplicatedStorage.Services.Client:FindFirstChild("KeybindService")
        and ReplicatedStorage.Services.Client.KeybindService:FindFirstChild("SendKeybindEvent")
    if not SendKeybindEvent then return end
    if not Config.isHolding and (now - Config.lastTick) >= Config.debounce then
        SendKeybindEvent:Fire({ Down = true, Key = "Crouching" })
        Config.isHolding = true
        Config.lastTick = now
    elseif Config.isHolding and (now - Config.lastTick) >= Config.debounce then
        SendKeybindEvent:Fire({ Down = false, Key = "Crouching" })
        Config.isHolding = false
        Config.lastTick = now
    end
end
function DFunctions.Normalize(input) return (input or ""):lower():gsub("%s+", "") end
function DFunctions.FindRealName(folder, userInput)
    if not userInput or userInput == "" then return nil end
    local reg = DFunctions.GetItemRegistry()
    if reg and reg.TryGetByName then
        local entry = reg.TryGetByName(userInput)
        if entry and entry.Module then return entry.Module.Name end
    end
    if not folder then return nil end
    local normalized = DFunctions.Normalize(userInput)
    for _, item in ipairs(folder:GetChildren()) do
        if DFunctions.Normalize(item.Name) == normalized then return item.Name end
    end
    for _, item in ipairs(folder:GetDescendants()) do
        if item:IsA("ModuleScript") and DFunctions.Normalize(item.Name) == normalized then
            return item.Name
        end
    end
    return nil
end
function DFunctions.GetItemModule(name)
    local reg = DFunctions.GetItemRegistry()
    if reg and reg.TryGetByName then
        local entry = reg.TryGetByName(name)
        if entry then return entry.Module, entry.Id end
    end
    return nil, nil
end
local CosmeticsFolder = Instance.new("Folder")
CosmeticsFolder.Name = "D-Folder-Cosmetics"
pcall(function() CosmeticsFolder.Parent = ReplicatedStorage:FindFirstChild("Items") or ReplicatedStorage end)
function DFunctions.scanDescendantsAsync(root, matchFolderName, targetName, callback)
    local stack = {}
    for _, child in ipairs(root:GetChildren()) do
        table.insert(stack, child)
    end
    local found = nil
    local function findInFolder(folder, name)
        for _, child in ipairs(folder:GetChildren()) do
            if child.Name == name then return child end
            local result = findInFolder(child, name)
            if result then return result end
        end
        return nil
    end
    local iterations = 0
    while #stack > 0 do
        local node = table.remove(stack)
        if node:IsA("Folder") or node:IsA("Model") then
            if matchFolderName and node.Name == matchFolderName then
                local innerResult = findInFolder(node, targetName)
                if innerResult then
                    found = innerResult
                    break
                end
            elseif not matchFolderName and node.Name == targetName then
                found = node
                break
            else
                for _, child in ipairs(node:GetChildren()) do
                    table.insert(stack, child)
                end
            end
        end
        iterations = iterations + 1
        if iterations % 100 == 0 then task.wait() end
    end
    if callback then callback(found) end
    return found
end
DFunctions.EmoteModuleById = nil
function DFunctions.PreloadEmoteAnimations(emoteID)
    if type(emoteID) ~= "number" then return end
    DFunctions.PreloadedEmotes = DFunctions.PreloadedEmotes or {}
    if DFunctions.PreloadedEmotes[emoteID] then return end
    DFunctions.PreloadedEmotes[emoteID] = true
    if not DFunctions.EmoteModuleById then
        local map = {}
        local items = ReplicatedStorage:FindFirstChild("Items")
        if items then
            for _, d in ipairs(items:GetDescendants()) do
                if d:IsA("ModuleScript") and d.Parent and d.Parent.Name == "Emotes" then
                    local id = d:GetAttribute("ID")
                    if type(id) == "number" then map[id] = d end
                end
            end
        end
        DFunctions.EmoteModuleById = map
    end
    local mod = DFunctions.EmoteModuleById[emoteID]
    if not mod then return end
    local list = {}
    for _, d in ipairs(mod:GetDescendants()) do
        if d:IsA("Animation") then list[#list + 1] = d end
    end
    if #list > 0 then
        pcall(function() game:GetService("ContentProvider"):PreloadAsync(list) end)
    end
end
function DFunctions.SetEmote(emoteID)
    if emoteID == nil then return end
    task.spawn(pcall, DFunctions.PreloadEmoteAnimations, emoteID) -- โหลดเบื้องหลัง ไม่ให้การสลับท่าค้าง
    local mv = DFunctions.GetLiveMovement()
    if mv and mv.DataRegistry and type(mv.DataRegistry.Set) == "function" then
        pcall(function() mv.DataRegistry:Set("Emote", emoteID) end)
    end
    if mv and MovementModule and MovementModule.RegistryTermUpdated then
        pcall(function() MovementModule.RegistryTermUpdated(mv, "Emote") end)
    end
    local character = LocalPlayer.Character
    if not character then return end
    local tagValue = character:GetAttribute("Tag")
    local upd = DFunctions.FindRemote("UpdateCharacterDataRegistry")
    if tagValue and upd and typeof(firesignal) == "function" then
        pcall(function()
            local tagBuf = buffer.create(2)
            buffer.writeu16(tagBuf, 0, tagValue)
            firesignal(upd.OnClientEvent, {
                buffer.fromstring("\24\1"),
                emoteID,
                tagBuf
            })
        end)
    end
end
function DFunctions.GetAllEmotes()
    local allEmotes = {}
    local byName = {}
    local itemsFolder = ReplicatedStorage:FindFirstChild("Items")
    if itemsFolder then
        local function findEmotesFolders(parent)
            for _, child in ipairs(parent:GetChildren()) do
                if child:IsA("Folder") then
                    if child.Name == "Emotes" then
                        for _, emote in ipairs(child:GetChildren()) do
                            if emote:IsA("ModuleScript") then
                                local entry = { Name = emote.Name, ID = emote:GetAttribute("ID") }
                                table.insert(allEmotes, entry)
                                byName[emote.Name] = entry
                            end
                        end
                    else
                        findEmotesFolders(child)
                    end
                end
            end
        end
        findEmotesFolders(itemsFolder)
    end
    local reg = DFunctions.GetItemRegistry()
    if reg and reg.GetByCategory then
        local byCat = reg.GetByCategory("Emotes")
        if byCat then
            for id, entry in pairs(byCat) do
                if entry and entry.Module then
                    local resolvedId = entry.Id or id or entry.Module:GetAttribute("ID")
                    local existing = byName[entry.Module.Name]
                    if existing then
                        if not existing.ID then existing.ID = resolvedId end
                    else
                        local item = { Name = entry.Module.Name, ID = resolvedId }
                        table.insert(allEmotes, item)
                        byName[entry.Module.Name] = item
                    end
                end
            end
        end
    end
    return allEmotes
end
function DFunctions.FindEmoteInfo(emoteInput)
    if not emoteInput or emoteInput == "" then return nil end
    local id = tonumber(emoteInput)
    local reg = DFunctions.GetItemRegistry()
    if id then
        if reg and reg.GetConfig and reg.GetConfig(id) then
            return { Name = tostring(id), ID = id }
        end
        for _, e in ipairs(DFunctions.GetAllEmotes()) do
            if e.ID == id then return { Name = e.Name, ID = id } end
        end
        return { Name = tostring(id), ID = id }
    end
    if reg and reg.TryGetByName then
        local entry = reg.TryGetByName(emoteInput)
        if entry and entry.Id ~= nil then
            return { Name = entry.Module and entry.Module.Name or tostring(emoteInput), ID = entry.Id }
        end
    end
    for _, emote in ipairs(DFunctions.GetAllEmotes()) do
        if emote.Name:lower() == tostring(emoteInput):lower() and emote.ID ~= nil then
            return { Name = emote.Name, ID = emote.ID }
        end
    end
    return nil
end
local autoEmoteDashActive = false
local function setEmoteDashCrouch(down)
    local crouchConfig = DConfiguration.Misc.MovementModification.Crouch
    local sendEvent = ReplicatedStorage:FindFirstChild("Services")
        and ReplicatedStorage.Services:FindFirstChild("Client")
        and ReplicatedStorage.Services.Client:FindFirstChild("KeybindService")
        and ReplicatedStorage.Services.Client.KeybindService:FindFirstChild("SendKeybindEvent")
    if sendEvent then
        pcall(function() sendEvent:Fire({ Down = down, Key = "Crouching" }) end)
    end
    if crouchConfig then
        crouchConfig.isHolding = down and true or false
        crouchConfig.lastTick = tick()
    end
end
local function syncEmoteDashButtonText(active)
    local gui = LocalPlayer.PlayerGui:FindFirstChild("EmoteDashButton")
    local frame = gui and gui:FindFirstChild("EmoteDashButton")
    local btn = frame and (frame:FindFirstChild("ActionButton") or frame:FindFirstChildOfClass("TextButton"))
    if btn then
        btn.Text = active and "Stop Emote" or "Start Emote"
    end
end
LocalPlayer.CharacterAdded:Connect(function()
    autoEmoteDashActive = false
    DFunctions.AutoEmoteDashActive = false
    if DFunctions.EmoteDriverStop then pcall(DFunctions.EmoteDriverStop) end
    syncEmoteDashButtonText(false)
end)
function DFunctions.StopAutoEmoteDash()
    autoEmoteDashActive = false
    DFunctions.AutoEmoteDashActive = false
    if DFunctions.EmoteDriverStop then pcall(DFunctions.EmoteDriverStop) end
    pcall(function()
        local taskRemote = DFunctions.FindRemote("CharacterTask")
        if taskRemote then taskRemote:FireServer("Emote", 0) end
        local emoteRemote = DFunctions.FindRemote("Emote")
        if emoteRemote then emoteRemote:FireServer(0) end
    end)
    pcall(function() DFunctions.SetEmote(0) end)
    setEmoteDashCrouch(false)
    syncEmoteDashButtonText(false)
    return false
end

-- ===== Emote Dash (ตรรกะจากสคริปต์ EvDe overhaul): เลือกอีโมต -> (ย่อตัว) -> ส่ง CharacterTask "Emote" =====
DFunctions.SrcEmote = { CrouchModule = nil, NameToId = nil }
function DFunctions.SrcEmoteDash()
    local SE = DFunctions.SrcEmote
    local macro = DConfiguration.Misc.GameAutomation.Macro
    local pick = macro.SelectedEmote
    if type(pick) == "table" then
        local list = {}
        for k, v in pairs(pick) do
            if type(k) == "string" and v == true then list[#list + 1] = k
            elseif type(v) == "string" and v ~= "" then list[#list + 1] = v end
        end
        if #list > 0 then pick = list[math.random(1, #list)] end
    end
    if not pick or pick == "" then return false end
    if (macro.CrouchCategory or "Crouch Emote") == "Crouch Emote" then
        if not SE.CrouchModule then
            local kb = ReplicatedStorage:FindFirstChild("Services")
                and ReplicatedStorage.Services:FindFirstChild("Client")
                and ReplicatedStorage.Services.Client:FindFirstChild("KeybindService")
            if kb then
                local ok, mod = pcall(require, kb)
                if ok then SE.CrouchModule = mod end
            end
        end
        local cm = SE.CrouchModule
        local data = { Key = "Crouching", Keybind = "Crouching", Down = true }
        if cm then
            if cm.KeyInfoUsed then pcall(cm.KeyInfoUsed, cm, data)
            elseif cm.SendKeybind then pcall(cm.SendKeybind, cm, data) end
        else
            setEmoteDashCrouch(true)
        end
    end
    local id = tonumber(pick)
    if not id then
        if not SE.NameToId then
            SE.NameToId = {}
            for _, d in ipairs(ReplicatedStorage:GetDescendants()) do
                if d:IsA("ModuleScript") or d:IsA("Folder") or d:IsA("Configuration") then
                    local v = d:GetAttribute("Id") or d:GetAttribute("ID")
                    if v then SE.NameToId[d.Name:lower()] = v end
                end
            end
        end
        id = SE.NameToId[tostring(pick):lower()]
        if not id then
            local info = DFunctions.FindEmoteInfo and DFunctions.FindEmoteInfo(pick)
            id = info and info.ID
        end
    end
    local remote = DFunctions.FindRemote("CharacterTask")
    if remote and id then
        remote:FireServer("Emote", id)
        return true
    end
    return false
end
function DFunctions.AutoEmoteDash()
    if autoEmoteDashActive then
        return DFunctions.StopAutoEmoteDash()
    end
    local char = LocalPlayer.Character
    if not char then return false end
    local emoteName = DConfiguration.Misc.GameAutomation.Macro.SelectedEmote
    local info = DFunctions.FindEmoteInfo(emoteName)
    local emoteId = info and info.ID
    if not emoteId then
        local ok, mod, regId = pcall(function()
            return DFunctions.GetItemModule(emoteName or "")
        end)
        if ok then
            emoteId = regId or (mod and pcall(function() return mod:GetAttribute("ID") end) and mod:GetAttribute("ID"))
        end
    end
    if not emoteId then
        local all = DFunctions.GetAllEmotes()
        if all[1] and all[1].ID then
            emoteId = all[1].ID
        end
    end
    autoEmoteDashActive = true
    DFunctions.AutoEmoteDashActive = true
    setEmoteDashCrouch(true)
    if emoteId then
        pcall(function() DFunctions.SetEmote(emoteId) end)
        pcall(function()
            local taskRemote = DFunctions.FindRemote("CharacterTask")
            if taskRemote then taskRemote:FireServer("Emote", emoteId) end
            local emoteRemote = DFunctions.FindRemote("Emote")
            if emoteRemote then emoteRemote:FireServer(emoteId) end
        end)
    end
    -- เลือกอีโมตแค่ 1 ตัว (ไม่ใช้ Aggressive Emote Dash) แล้วให้ไดรเวอร์กระโดดรัวๆ + สเตรฟซ้ายขวา
    if DFunctions.EmoteDriverStart then pcall(DFunctions.EmoteDriverStart) end
    local root = char:FindFirstChild("HumanoidRootPart") or char.PrimaryPart
    local AED = DConfiguration.Misc.MovementModification.AggressiveEmoteDash
    -- เตะความเร็วตอนเริ่ม เฉพาะเมื่อเปิด Aggressive Emote Dash + Blatant; ถ้าไม่เปิด = เล่นอีโมตเฉยๆ
    if root and AED.Enabled and AED.Type == "Blatant" then
        local wishDir = DFunctions.GetFrontJumpWishDirection(root)
        local curVel = root.AssemblyLinearVelocity
        local curHoriz = math.sqrt(curVel.X * curVel.X + curVel.Z * curVel.Z)
        local dashSpeed = math.max(curHoriz, ((AED.Speed or 2000) / 50))
        root.AssemblyLinearVelocity = Vector3.new(wishDir.X * dashSpeed, curVel.Y, wishDir.Z * dashSpeed)
    end
    syncEmoteDashButtonText(true)
    return true
end

-- ===== Emote Hop driver: emote dash + กระโดดรัวโดยไม่เสียสปีด + ไหลตามทางลาด + เข้าซอกโดยไม่ชน =====
;(function()
    local RS = game:GetService("RunService")
    local D = { Sign = 1, FlipAt = 0, Steer = 0, LastJump = 0, Ramp = nil, RampAt = 0, Sliding = false, StartAt = 0, SteerAt = 0, Want = 0 }
    local ray = RaycastParams.new()
    ray.FilterType = Enum.RaycastFilterType.Exclude
    ray.RespectCanCollide = true
    DFunctions.EmoteHop = D

    local function flatDir(yaw) return Vector3.new(-math.sin(yaw), 0, -math.cos(yaw)) end
    local sphereOk = nil
    -- ยิงวัตถุกว้างเท่าตัวละคร (ถ้าไม่มี Spherecast ใช้ 3 เส้น) คืน (ระยะ|nil, ผลชน)
    local function cast(origin, dir, len, radius)
        if sphereOk ~= false then
            local ok, res = pcall(workspace.Spherecast, workspace, origin, radius, dir * len, ray)
            if ok then sphereOk = true return res and res.Distance or nil, res end
            sphereOk = false
        end
        local side = Vector3.new(-dir.Z, 0, dir.X) * radius
        local bd, br
        for _, o in ipairs({ origin, origin + side, origin - side }) do
            local r = workspace:Raycast(o, dir * len, ray)
            if r and (not bd or r.Distance < bd) then bd, br = r.Distance, r end
        end
        return bd, br
    end
    -- ผนัง = ชนที่ไม่ใช่พื้น/ทางลาดที่เดินขึ้นได้
    local function wallDist(origin, dir, len)
        local best = len
        for _, y in ipairs({ 0, 1.6 }) do
            local d, r = cast(origin + Vector3.new(0, y, 0), dir, len, 1.05)
            if d and r and r.Normal.Y < 0.55 and d < best then best = d end
        end
        return best
    end
    local function slopeUnder(pos)
        local h = workspace:Raycast(pos, Vector3.new(0, -7, 0), ray)
        if h and h.Normal.Y > 0.42 and h.Normal.Y < 0.97 then
            local dh = Vector3.new(h.Normal.X, 0, h.Normal.Z)
            if dh.Magnitude > 0.05 then return dh.Unit, h end
        end
        return nil
    end
    -- หาทางลาดที่ "ลงไปในทิศที่กำลังไป" ภายในมุมมอง
    local function scoutRamp(pos, base)
        local best, bestScore = nil, -math.huge
        for _, a in ipairs({ 0, 0.3, -0.3, 0.65, -0.65, 1.0, -1.0 }) do
            local dir = flatDir(base + a)
            for _, dist in ipairs({ 9, 17, 27 }) do
                local p = pos + dir * dist
                local h = workspace:Raycast(p + Vector3.new(0, 9, 0), Vector3.new(0, -24, 0), ray)
                if h and h.Normal.Y > 0.42 and h.Normal.Y < 0.93 and h.Position.Y < pos.Y + 4 then
                    local dh = Vector3.new(h.Normal.X, 0, h.Normal.Z)
                    if dh.Magnitude > 0.05 and dh.Unit:Dot(dir) > 0.35 then
                        local score = -math.abs(a) * 3 - dist * 0.08 + dh.Unit:Dot(dir) * 2
                        if score > bestScore then
                            best, bestScore = { dir = dir, dh = dh.Unit, dist = dist, a = a }, score
                        end
                        break
                    end
                end
            end
        end
        return best
    end

    local function step(dt)
        if not DFunctions.AutoEmoteDashActive then return end
        local ai = DFunctions.ArtificialIntelligence
        if ai and ai.IA and ai.IA.On then return end            -- AI คุมการเคลื่อนที่เอง
        local kit = DFunctions.RunKit
        if not kit or kit.Run.Enabled or DFunctions.Catch360Active then return end
        local ch = LocalPlayer.Character
        local root = ch and ch:FindFirstChild("HumanoidRootPart")
        local hum = ch and ch:FindFirstChildOfClass("Humanoid")
        local cam = workspace.CurrentCamera
        if not (root and hum and cam) or hum.Health <= 0 then return end
        pcall(kit.ensure)

        local now = os.clock()
        if D.FilterChar ~= ch or now - (D.FilterAt or 0) > 1 then
            D.FilterChar, D.FilterAt = ch, now
            local ex = { ch }
            for _, n in ipairs({ "Players", "Rigs" }) do
                local f = workspace:FindFirstChild(n)
                if f then ex[#ex + 1] = f end
            end
            ray.FilterDescendantsInstances = ex
        end
        -- อีโมตจบแล้ว (ผู้เล่นยกเลิกเอง) -> เลิกโหมด hop เอง
        if now - D.StartAt > 0.9 then
            local mv0 = DFunctions.GetLiveMovement and DFunctions.GetLiveMovement()
            local cur
            pcall(function() cur = mv0 and mv0.DataRegistry and mv0.DataRegistry:Get("Emote") end)
            if cur == nil or cur == 0 or cur == false then
                D.NoEmoteT = (D.NoEmoteT or 0) + dt
                if D.NoEmoteT > 0.5 then
                    D.NoEmoteT = 0
                    task.defer(DFunctions.StopAutoEmoteDash)
                    return
                end
            else
                D.NoEmoteT = 0
            end
        end

        local base = kit.yawOf(cam.CFrame)                       -- ทิศหน้า = ทิศที่กล้องมองอยู่ (คนเล่นเป็นคนเลี้ยว)
        local vel = root.AssemblyLinearVelocity
        local speed = Vector3.new(vel.X, 0, vel.Z).Magnitude
        local len = math.clamp(speed * 0.38, 10, 26)
        local origin = root.Position - Vector3.new(0, 1.2, 0)
        local grounded = hum.FloorMaterial ~= Enum.Material.Air

        -- ทางลาด: ตรวจ 8 ครั้ง/วินาที
        if now - D.RampAt > 0.12 then
            D.RampAt = now
            D.Ramp = scoutRamp(root.Position, base)
        end
        local slopeDir = grounded and slopeUnder(root.Position) or nil
        local descending = slopeDir and slopeDir:Dot(flatDir(base + D.Steer)) > -0.15
        D.Sliding = descending and true or false

        -- เลี้ยวเลี่ยงผนัง / เข้าซอก: เลือกมุมที่โล่งที่สุดใกล้ทิศเดิมที่สุด (อัปเดต ~14 ครั้ง/วินาที)
        local want = D.Want
        if now - D.SteerAt > 0.07 then
            D.SteerAt = now
            local straight = wallDist(origin, flatDir(base), len)
            if straight >= len * 0.92 then
                want = 0
                -- เห็นทางลาดข้างหน้า และไปได้โดยไม่ชน -> เลี้ยวเข้าหามัน
                local R = D.Ramp
                if R and not D.Sliding and math.abs(R.a) > 0.05 and wallDist(origin, R.dir, math.min(R.dist + 2, len)) >= math.min(R.dist + 1, len) then
                    want = R.a
                end
            else
                local bestA, bestS = nil, -math.huge
                for _, a in ipairs({ 0.2, -0.2, 0.4, -0.4, 0.7, -0.7, 1.0, -1.0, 1.4, -1.4, 1.9, -1.9 }) do
                    local free = wallDist(origin, flatDir(base + a), len)
                    local sc = free - math.abs(a) * 3 - math.abs(a - D.Steer) * 1.5
                    if sc > bestS then bestA, bestS = a, sc end
                end
                want = bestA or (D.Steer >= 0 and 1.6 or -1.6)
                -- เตี้ยพอข้าม -> ตรงไปเลยแล้วกระโดดข้าม
                local wall = nil
                do
                    local d, r = cast(origin, flatDir(base), len, 1.05)
                    if d and r and r.Normal.Y < 0.55 then wall = d end
                end
                if wall and wall < 11 then
                    local above = workspace:Raycast(origin + Vector3.new(0, 6.5, 0), flatDir(base) * (wall + 2), ray)
                    if not above then want, D.Climb = 0, now + 0.3 end
                end
            end
            D.Want = want
        end
        D.Steer = D.Steer + (want - D.Steer) * (1 - math.exp(-9 * dt))
        local climb = now < (D.Climb or 0)

        -- ทิศที่กด: ถ้ากำลังลงทางลาด -> ไหลตามทางลาด (ผสมทิศลาด) ไม่กระโดด/ไม่ส่ายเพื่อไม่เสียแรงลง
        local yaw = base + D.Steer
        local moveDir = flatDir(yaw)
        if D.Sliding then
            local mix = (moveDir * 0.45 + slopeDir * 0.55)
            if mix.Magnitude > 0.05 and wallDist(origin, mix.Unit, len) > len * 0.6 then
                moveDir = mix.Unit
            end
        else
            if now >= D.FlipAt then
                D.Sign = -D.Sign
                D.FlipAt = now + 0.2
            end
            -- สเตรฟซ้าย/ขวาเฉพาะตอนลอยและข้างหน้าโล่ง (ลดมุมเมื่อใกล้ผนัง)
            local clear = wallDist(origin, moveDir, len) >= len * 0.9
            if not grounded and clear and not climb then
                moveDir = flatDir(yaw + D.Sign * 0.5)
            end
        end
        kit.Spoof.vec = kit.toMove(moveDir)

        -- กระโดดทันทีที่แตะพื้น (ไม่เสียสปีด); ไม่กระโดดตอนไหลลาด / ใกล้ปากทางลาด
        local nearRamp = D.Ramp and D.Ramp.dist < 8 and not D.Sliding
        if grounded and not D.Sliding and not nearRamp and now - D.LastJump > 0.06 then
            D.LastJump = now
            local mv = DFunctions.GetLiveMovement()
            if mv and type(mv.AttemptJump) == "function" then
                pcall(mv.AttemptJump, mv)
            else
                hum.Jump = true
            end
        end
    end

    function DFunctions.EmoteDriverStart()
        D.Steer, D.FlipAt, D.LastJump, D.Want, D.Ramp, D.NoEmoteT = 0, 0, 0, 0, nil, 0
        D.StartAt = os.clock()
        pcall(function() RS:UnbindFromRenderStep("EmoteDashDrive") end)
        RS:BindToRenderStep("EmoteDashDrive", Enum.RenderPriority.Character.Value + 6, function(dt) pcall(step, dt) end)
    end
    function DFunctions.EmoteDriverStop()
        pcall(function() RS:UnbindFromRenderStep("EmoteDashDrive") end)
        local kit = DFunctions.RunKit
        if kit and not kit.Run.Enabled and not DFunctions.Catch360Active then kit.Spoof.vec = nil end
    end
end)()
-- Emote Hop (ปุ่ม/คีย์บอร์ด): เล่น emote dash แล้วเปิดไดรเวอร์กระโดดรัว; กดซ้ำ = หยุด
DFunctions.EmoteHopOn = true
function DFunctions.EmoteHopToggle()
    if DFunctions.AutoEmoteDashActive then
        DFunctions.StopAutoEmoteDash()
        return false
    end
    local ok = DFunctions.SrcEmoteDash()
    if ok and DFunctions.EmoteHopOn then
        autoEmoteDashActive = true
        DFunctions.AutoEmoteDashActive = true
        if DFunctions.EmoteDriverStart then pcall(DFunctions.EmoteDriverStart) end
        syncEmoteDashButtonText(true)
        return true
    end
    return false
end
function DFunctions.Noclip(enabled)
    local char = LocalPlayer.Character
    if not char then return end
    for _, part in pairs(char:GetDescendants()) do
        if part:IsA("BasePart") then
            part.CanCollide = not enabled
        end
    end
end
local EmoteNames = DFunctions.GetEmotesName()
if #EmoteNames == 0 then EmoteNames = {"BoldMarch", "DefaultEmote"} end
local ShopItemNames = DFunctions.GetMultipleShopItems()
if #ShopItemNames == 0 then ShopItemNames = {"Cola"} end
Tabs.Main:AddSection("Rounds Timer")
Tabs.Main:AddSlider("TimerSize", { Title = "Timer Size", Min = 0.5, Max = 3, Default = 1, Increment = 0.1, Rounding = 1, Numeric = true, Callback = function(Value)
    local k = math.clamp(tonumber(Value) or 1, 0.5, 3)
    DFunctions.TimerScale = k
    local gui = LocalPlayer.PlayerGui:FindFirstChild("TimerGui")
    local label = gui and gui:FindFirstChild("TimerLabel")
    if label then label.Size = UDim2.new(0, 200 * k, 0, 50 * k) end
end })
local Toggle = Tabs.Main:AddToggle("ShowTimer", {Title = "Show Timer", Default = false })
Toggle:OnChanged(function(State)
    DConfiguration.Main.ShowTimer = State
    DConfiguration.TimerDisplay.Enabled = State
    if State then
        DFunctions.CreateTimer()
    else
        DFunctions.RemoveTimer()
    end
end)

Tabs.Main:AddSection("Billboard ESP")

-- แคชรายการ Ticket (HumanoidRootPart) ตามเหตุการณ์ DescendantAdded/Removing แทนการสแกนทั้ง folder ซ้ำๆ
DFunctions.TicketCache = { folder = nil, parts = {}, conns = {} }
function DFunctions.GetTicketParts()
    local ticketCache = DFunctions.TicketCache
    local effects = workspace:FindFirstChild("Effects")
    local folder = effects and effects:FindFirstChild("Tickets")
    if folder ~= ticketCache.folder then
        for _, c in ipairs(ticketCache.conns) do pcall(function() c:Disconnect() end) end
        ticketCache.conns = {}
        ticketCache.parts = {}
        ticketCache.folder = folder
        if folder then
            for _, v in ipairs(folder:GetDescendants()) do
                if v:IsA("BasePart") and v.Name == "HumanoidRootPart" then ticketCache.parts[v] = true end
            end
            ticketCache.conns[1] = folder.DescendantAdded:Connect(function(v)
                if v:IsA("BasePart") and v.Name == "HumanoidRootPart" then ticketCache.parts[v] = true end
            end)
            ticketCache.conns[2] = folder.DescendantRemoving:Connect(function(v)
                ticketCache.parts[v] = nil
            end)
        end
    end
    return ticketCache.parts
end

local espLoopTokens = {}
local function nextEspLoopToken(key)
    espLoopTokens[key] = (espLoopTokens[key] or 0) + 1
    return espLoopTokens[key]
end
local function clearBillboardESP(espName)
    local folder = workspace:FindFirstChild("Players")
    if folder then
        for _, v in pairs(folder:GetDescendants()) do
            if v.Name == espName then v:Destroy() end
        end
    end
    for _, plr in pairs(Players:GetPlayers()) do
        if plr.Character then
            for _, d in pairs(plr.Character:GetDescendants()) do
                if d.Name == espName then d:Destroy() end
            end
        end
    end
    local tickets = workspace:FindFirstChild("Effects") and workspace.Effects:FindFirstChild("Tickets")
    if tickets then
        for _, d in pairs(tickets:GetDescendants()) do
            if d.Name == espName then d:Destroy() end
        end
    end
end


local downedTargetCache = setmetatable({}, { __mode = "k" })
local DOWNED_CACHE_TTL = 0.15
local function isDownedTarget(plr)
    if not plr then return false end
    local now = os.clock()
    local character = plr.Character
    local cached = downedTargetCache[plr]
    if cached and cached.character == character and (now - cached.time) < DOWNED_CACHE_TTL then
        return cached.value
    end

    local result = false
    if DFunctions.isPlayerDowned and DFunctions.isPlayerDowned(plr) then
        result = true
    else
        local folder = workspace:FindFirstChild("Players")
        local folderPlr = folder and folder:FindFirstChild(plr.Name)
        if folderPlr and folderPlr:GetAttribute("Downed") == true then
            result = true
        elseif character then
            if character:GetAttribute("Downed") == true then
                result = true
            else
                local hum = character:FindFirstChildOfClass("Humanoid")
                result = hum ~= nil and hum.Health <= 0
            end
        end
    end

    downedTargetCache[plr] = { character = character, time = now, value = result }
    return result
end
local Toggle = Tabs.Main:AddToggle("BillboardNextbots", {Title = "Billboard Nextbots", Default = false })
Toggle:OnChanged(function(value)
    local loopToken = nextEspLoopToken("BillboardNextbots")
    DConfiguration.ESP.Nextbots = value
    if not value then
        clearBillboardESP("NextbotESP")
        return
    end
    task.spawn(function()
        while DConfiguration.ESP.Nextbots and espLoopTokens["BillboardNextbots"] == loopToken do
            local folder = workspace:FindFirstChild("Players")
            if folder then
                for _, v in pairs(folder:GetChildren()) do
                    if v:GetAttribute("Team") == "Nextbot" and v:FindFirstChild("HumanoidRootPart") then
                        local hrp = v.HumanoidRootPart
                        if not hrp:FindFirstChild("NextbotESP") then
                            CreateBillboardESP("NextbotESP", hrp, Color3.fromRGB(255, 0, 0), 18)
                        end
                        UpdateBillboardESP("NextbotESP", hrp, v.Name, Color3.fromRGB(255, 0, 0), 18, Camera.CFrame.Position)
                    end
                end
            end
            task.wait(0.25)
        end
        clearBillboardESP("NextbotESP")
    end)
end)
local Toggle = Tabs.Main:AddToggle("BillboardPlayers", {Title = "Billboard Players", Default = false })
Toggle:OnChanged(function(value)
    local loopToken = nextEspLoopToken("BillboardPlayers")
    DConfiguration.ESP.Players = value
    if not value then
        clearBillboardESP("PlayerESP")
        return
    end
    task.spawn(function()
        while DConfiguration.ESP.Players and espLoopTokens["BillboardPlayers"] == loopToken do
            for _, plr in pairs(Players:GetPlayers()) do
                if plr ~= LocalPlayer and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
                    local hrp = plr.Character.HumanoidRootPart
                    if not hrp:FindFirstChild("PlayerESP") then
                        CreateBillboardESP("PlayerESP", hrp, Color3.fromRGB(255, 255, 255), 14)
                    end
                    local color = isDownedTarget(plr) and Color3.fromRGB(0, 255, 0) or Color3.fromRGB(255, 255, 255)
                    UpdateBillboardESP("PlayerESP", hrp, plr.Name, color, 14, Camera.CFrame.Position)
                end
            end
            task.wait(0.25)
        end
        clearBillboardESP("PlayerESP")
    end)
end)
Tabs.AutoFarm:AddSection("Tickets ESP")
local Toggle = Tabs.AutoFarm:AddToggle("BillboardTicket", {Title = "Billboard Tickets", Default = false })
Toggle:OnChanged(function(State)
    local loopToken = nextEspLoopToken("BillboardTicket")
    DConfiguration.ESP.Tickets = State
    if not State then
        clearBillboardESP("TicketESP")
        return
    end
    task.spawn(function()
        while DConfiguration.ESP.Tickets and espLoopTokens["BillboardTicket"] == loopToken do
            do
                for v in pairs(DFunctions.GetTicketParts()) do
                    if v.Parent then
                        if not v:FindFirstChild("TicketESP") then
                            CreateBillboardESP("TicketESP", v, Color3.fromRGB(255, 213, 128), 18)
                        end
                        UpdateBillboardESP("TicketESP", v, v.Parent and v.Parent.Name or "Ticket", Color3.fromRGB(255, 213, 128), 18, Camera.CFrame.Position)
                    end
                end
            end
            task.wait(0.5)
        end
        clearBillboardESP("TicketESP")
    end)
end)
Tabs.Main:AddSection("Tracer ESP")
local TracerLines = {}
local TracerLinesBots = {}
local TracerLinesTickets = {}
local Toggle = Tabs.Main:AddToggle("TracersPlayers", {Title = "Tracer Players", Default = false})
Toggle:OnChanged(function(State)
    local loopToken = nextEspLoopToken("TracersPlayers")
    DConfiguration.Tracers.Players = State
    if not State then
        for part, _ in pairs(TracerLines) do DestroyTracerESP(TracerLines, part) end
        TracerLines = {}
        return
    end
    task.spawn(function()
        while DConfiguration.Tracers.Players and espLoopTokens["TracersPlayers"] == loopToken do
            for _, plr in pairs(Players:GetPlayers()) do
                if plr ~= LocalPlayer and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
                    local hrp = plr.Character.HumanoidRootPart
                    if not TracerLines[hrp] then
                        CreateTracerESP(TracerLines, hrp, 2, Color3.fromRGB(255, 255, 255))
                    end
                    local color = isDownedTarget(plr) and Color3.fromRGB(0, 255, 0) or Color3.fromRGB(255, 255, 255)
                    UpdateTracerESP(TracerLines, hrp, color)
                end
            end
            CleanupTracers(TracerLines)
            task.wait(0.06)
        end
    end)
end)
local Toggle = Tabs.Main:AddToggle("TracersBots", {Title = "Tracer Bots", Default = false})
Toggle:OnChanged(function(State)
    local loopToken = nextEspLoopToken("TracersBots")
    DConfiguration.Tracers.Nextbots = State
    if not State then
        for part, _ in pairs(TracerLinesBots) do DestroyTracerESP(TracerLinesBots, part) end
        TracerLinesBots = {}
        return
    end
    task.spawn(function()
        while DConfiguration.Tracers.Nextbots and espLoopTokens["TracersBots"] == loopToken do
            local folder = workspace:FindFirstChild("Players")
            if folder then
                for _, v in pairs(folder:GetChildren()) do
                    if v:GetAttribute("Team") == "Nextbot" and v:FindFirstChild("HumanoidRootPart") then
                        local hrp = v.HumanoidRootPart
                        if not TracerLinesBots[hrp] then
                            CreateTracerESP(TracerLinesBots, hrp, 5, Color3.fromRGB(255, 0, 0))
                        end
                        UpdateTracerESP(TracerLinesBots, hrp, Color3.fromRGB(255, 0, 0))
                    end
                end
            end
            CleanupTracers(TracerLinesBots)
            task.wait(0.06)
        end
    end)
end)
Tabs.AutoFarm:AddSection("Tickets ESP")
local Toggle = Tabs.AutoFarm:AddToggle("TracerTickets", {Title = "Tracer Tickets", Default = false})
Toggle:OnChanged(function(State)
    local loopToken = nextEspLoopToken("TracerTickets")
    DConfiguration.Tracers.Tickets = State
    if not State then
        for part, _ in pairs(TracerLinesTickets) do DestroyTracerESP(TracerLinesTickets, part) end
        TracerLinesTickets = {}
        return
    end
    task.spawn(function()
        while DConfiguration.Tracers.Tickets and espLoopTokens["TracerTickets"] == loopToken do
            do
                for v in pairs(DFunctions.GetTicketParts()) do
                    if v.Parent then
                        if not TracerLinesTickets[v] then
                            CreateTracerESP(TracerLinesTickets, v, 2, Color3.fromRGB(255, 213, 128))
                        end
                        UpdateTracerESP(TracerLinesTickets, v, Color3.fromRGB(255, 213, 128))
                    end
                end
            end
            CleanupTracers(TracerLinesTickets)
            task.wait(0.18)
        end
    end)
end)
Tabs.Main:AddSection("Highlight ESP")
local function clearHighlights(name)
    local rigs = workspace:FindFirstChild("Rigs")
    if rigs then
        for _, rig in pairs(rigs:GetChildren()) do
            DestroyHighlightESP(name, rig)
        end
    end
    local folder = workspace:FindFirstChild("Players")
    if folder then
        for _, v in pairs(folder:GetChildren()) do
            DestroyHighlightESP(name, v)
        end
    end
    local tickets = workspace:FindFirstChild("Effects") and workspace.Effects:FindFirstChild("Tickets")
    if tickets then
        for _, v in pairs(tickets:GetChildren()) do
            DestroyHighlightESP(name, v)
            local hrp = v:FindFirstChild("HumanoidRootPart")
            if hrp then DestroyHighlightESP(name, hrp) end
        end
    end
end
local Toggle = Tabs.Main:AddToggle("HighlightNextbot", {Title = "Highlight Nextbots", Default = false })
Toggle:OnChanged(function(value)
    local loopToken = nextEspLoopToken("HighlightNextbot")
    DConfiguration.Highlight.Nextbots = value
    if not value then
        clearHighlights("NextbotHighlight")
        return
    end
    task.spawn(function()
        while DConfiguration.Highlight.Nextbots and espLoopTokens["HighlightNextbot"] == loopToken do
            local rigs = workspace:FindFirstChild("Rigs")
            local playersFolder = workspace:FindFirstChild("Players")
            if rigs then
                for _, rig in pairs(rigs:GetChildren()) do
                    local team = playersFolder and playersFolder:FindFirstChild(rig.Name) and playersFolder[rig.Name]:GetAttribute("Team")
                    if team == "Nextbot" then
                        if not rig:FindFirstChild("NextbotHighlight") then
                            CreateHighlightESP("NextbotHighlight", rig, Color3.fromRGB(255, 0, 0), Color3.fromRGB(255, 0, 0), false)
                        end
                        UpdateHighlightESP("NextbotHighlight", rig, Color3.fromRGB(255, 0, 0), Color3.fromRGB(255, 0, 0), false)
                    end
                end
            end
            task.wait(0.25)
        end
        clearHighlights("NextbotHighlight")
    end)
end)
local Toggle = Tabs.Main:AddToggle("HighlightPlayers", {Title = "Highlight Players", Default = false })
Toggle:OnChanged(function(value)
    local loopToken = nextEspLoopToken("HighlightPlayers")
    DConfiguration.Highlight.Players = value
    if not value then
        clearHighlights("PlayerHighlight_D")
        return
    end
    task.spawn(function()
        while DConfiguration.Highlight.Players and espLoopTokens["HighlightPlayers"] == loopToken do
            local rigs = workspace:FindFirstChild("Rigs")
            local playersFolder = workspace:FindFirstChild("Players")
            if rigs then
                for _, rig in pairs(rigs:GetChildren()) do
                    if rig.Name ~= LocalPlayer.Name then
                        local folderPlr = playersFolder and playersFolder:FindFirstChild(rig.Name)
                        local team = folderPlr and folderPlr:GetAttribute("Team")
                        if team ~= "Nextbot" then
                            if not rig:FindFirstChild("PlayerHighlight_D") then
                                CreateHighlightESP("PlayerHighlight_D", rig, Color3.fromRGB(255, 255, 255), Color3.fromRGB(0, 0, 0), false)
                            end
                            local plr = Players:FindFirstChild(rig.Name)
                            local color = (plr and isDownedTarget(plr)) and Color3.fromRGB(0, 255, 0) or Color3.fromRGB(255, 255, 255)
                            UpdateHighlightESP("PlayerHighlight_D", rig, color, Color3.fromRGB(0, 0, 0), false)
                        end
                    end
                end
            end
            task.wait(0.25)
        end
        clearHighlights("PlayerHighlight_D")
    end)
end)
local Toggle = Tabs.Main:AddToggle("HighlightTicket", {Title = "Highlight Tickets", Default = false })
Toggle:OnChanged(function(State)
    local loopToken = nextEspLoopToken("HighlightTicket")
    DConfiguration.Highlight.Tickets = State
    if not State then
        clearHighlights("TicketHighlight")
        return
    end
    task.spawn(function()
        while DConfiguration.Highlight.Tickets and espLoopTokens["HighlightTicket"] == loopToken do
            local tickets = workspace:FindFirstChild("Effects") and workspace.Effects:FindFirstChild("Tickets")
            if tickets then
                for _, v in pairs(tickets:GetChildren()) do
                    local target = v:IsA("Model") and v or v
                    if not target:FindFirstChild("TicketHighlight") then
                        CreateHighlightESP("TicketHighlight", target, Color3.fromRGB(255, 213, 128), Color3.fromRGB(255, 213, 128), false)
                    end
                    UpdateHighlightESP("TicketHighlight", target, Color3.fromRGB(255, 213, 128), Color3.fromRGB(255, 213, 128), false)
                end
            end
            task.wait(0.25)
        end
        clearHighlights("TicketHighlight")
    end)
end)
Tabs.AutoFarm:AddSection("Auto Revive & Revive")
    ;(function()
        local on, run = false, 0
        -- สแกนจากรายชื่อตัวละครของเกม (แบบเดียวกับระบบ AI ในสคริปต์)
        local function scan()
            local cs = require(ReplicatedStorage.Services.Asset.CharacterService)
            local me = cs:GetLocalCharacter()
            local ch = LocalPlayer.Character
            local root = ch and ch:FindFirstChild("HumanoidRootPart")
            local best, dist, total = nil, math.huge, 0
            if not root then return nil, 0, dist, me end
            for _, v in ipairs(cs:GetCharacters()) do
                if type(v) == "table" and not v.Local and v.AI ~= true and v.PrimaryPart and v.PrimaryPart.Parent
                    and v.State and v.State.State == "Downed" and v.Tag then
                    total = total + 1
                    local d = (v.PrimaryPart.Position - root.Position).Magnitude
                    if d < dist then best, dist = v, d end
                end
            end
            return best, total, dist, me
        end
        Tabs.AutoFarm:AddToggle("ReviveAura", { Title = "Revive Aura", Description = "Scans for downed players and revives within 8 studs", Default = false }):OnChanged(function(State)
            on = State and true or false
            run = run + 1
            if not on then return end
            local mine = run
            task.spawn(function()
                while on and run == mine do
                    local ok, err = pcall(function()
                        local target, _, dist = scan()
                        if not target or dist > 8 or DFunctions.isPlayerDowned(LocalPlayer) then return end
                        local remote = DFunctions.FindRemote("Interact")
                        if not remote then return end
                        local okL, reviveTime = pcall(function()
                            return require(ReplicatedStorage.Services.Asset.CharacterService):GetLocalCharacter().DataRegistry:Get("ReviveLength")
                        end)
                        reviveTime = (okL and tonumber(reviveTime)) or 3
                        remote:FireServer("Revive", target.Tag, true)
                        local t0 = os.clock()
                        while on and run == mine and os.clock() - t0 < reviveTime + 0.35 do
                            if target.State.State ~= "Downed" then break end
                            task.wait(0.05)
                        end
                        remote:FireServer("Revive", target.Tag)
                    end)
                    task.wait(0.2)
                end
            end)
        end)
    end)()
local Toggle = Tabs.AutoFarm:AddToggle("AutoRespawn", {Title = "Auto Respawn", Default = false })
Toggle:OnChanged(function(value)
    DConfiguration.Main.AutoRespawn = value
    DConfiguration.SelfRevive.Enabled = value
    if value then
        DFunctions.StartSelfRevive()
    else
        DFunctions.StopSelfRevive()
    end
end)
local Toggle = Tabs.AutoFarm:AddToggle("SelfReviveButton", {Title = "Self Revive (Button)", Default = false})
Toggle:OnChanged(function(State)
    if State then
        DFunctions.CreateButton("SelfReviveGui", "Self Revive: OFF", 0.15, 0.1, function(btn)
            local SR = DConfiguration.SelfRevive
            if SR.Enabled and SR.Connections and SR.Connections.Heartbeat then
                DFunctions.StopSelfRevive()
                DConfiguration.Main.AutoRespawn = false
                btn.Text = "Self Revive: OFF"
            else
                DFunctions.StartSelfRevive()
                DConfiguration.Main.AutoRespawn = true
                btn.Text = "Self Revive: ON"
            end
        end)
    else
        DFunctions.DestroyButton("SelfReviveGui")
    end
end)
local Toggle = Tabs.AutoFarm:AddToggle("RespawnButton", {Title = "Respawn (Button)", Default = false})
Toggle:OnChanged(function(State)
    if State then
        DFunctions.CreateButton("RespawnButton", "Respawn", 0.15 + DConfiguration.Settings.GuiScale.Respawn, 0.1 + DConfiguration.Settings.GuiScale.Respawn, function(btn)
            btn.Text = "Respawning..."
            local event = DFunctions.FindRemote("SetPlayerMode")
            if event then event:FireServer(true) end
            wait(0.1)
            btn.Text = "Respawned!"
            wait(0.2)
            btn.Text = "Respawn"
        end)
    else
        DFunctions.DestroyButton("RespawnButton")
    end
end)
Tabs.AutoFarm:AddInput("RespawnButtonSize", {
    Title = "Respawn Gui Size",
    Default = tostring(DConfiguration.Settings.GuiScale.Respawn),
    Placeholder = "0",
    Numeric = true,
    Finished = false,
    Callback = function(Value)
        local num = tonumber(Value)
        if num then
            DConfiguration.Settings.GuiScale.Respawn = num * 0.01
        else
            DConfiguration.Settings.GuiScale.Respawn = 0
        end
        DFunctions.UpdateButton("RespawnButton", 0.15 + DConfiguration.Settings.GuiScale.Respawn, 0.1 + DConfiguration.Settings.GuiScale.Respawn)
    end
})
Tabs.AutoFarm:AddButton({
    Title = "Force Respawn",
    Description = "",
    Callback = function()
        local event = DFunctions.FindRemote("SetPlayerMode")
        if event then event:FireServer(true) end
    end
})
local Dropdown = Tabs.AutoFarm:AddDropdown("RespawnType", {
    Title = "Respawn Type",
    Values = {"Spawnpoint", "Fake Revive"},
    Multi = false,
    Default = 1,
})
Dropdown:OnChanged(function(value)
    DConfiguration.Main.RespawnType = value
    DConfiguration.SelfRevive.Method = value
end)
Tabs.Main:AddSection("Remove Functions")
local Toggle = Tabs.Main:AddToggle("RemoveReducingRewards", {Title = "Remove Reducing Rewards", Default = false })
Toggle:OnChanged(function(value)
    DConfiguration.Removals.ReducingRewards = value
end)
local invisibleWallsRunId = 0
local Toggle = Tabs.Main:AddToggle("RemoveInvisibleWalls", {Title = "Remove Invisible Walls", Default = false })
Toggle:OnChanged(function(value)
    DConfiguration.Removals.InvisibleWalls = value
    invisibleWallsRunId += 1
    local runId = invisibleWallsRunId
    if value then
        task.spawn(function()
            while DConfiguration.Removals.InvisibleWalls and runId == invisibleWallsRunId do
                task.wait(1)
                if not DConfiguration.Removals.InvisibleWalls or runId ~= invisibleWallsRunId then break end
                DFunctions.DisableInvisParts(false)
            end
        end)
    else
        DFunctions.DisableInvisParts(true)
    end
end)

local Toggle = Tabs.Main:AddToggle("ShowSpecialRound", {Title = "Show Special Round", Default = false })
Toggle:OnChanged(function(State)
    DConfiguration.TimerDisplay.SpecialRoundEnabled = State
    if State then
        DFunctions.CreateSpecialRoundDisplay()
    else
        DFunctions.RemoveSpecialRoundDisplay()
    end
end)
local Toggle = Tabs.Main:AddToggle("DisableCameraShake", {Title = "Disable Camera Shake", Default = false })
Toggle:OnChanged(function(value)
    DConfiguration.Removals.CameraShake = value
end)
;(function()
    -- ===== สแกนหาสาเหตุปุ่ม Inspect / Carry (Q) หาย (อ่านอย่างเดียว ไม่แก้อะไรในเกม) =====
    local function runInspectScan()
        local Players = game:GetService("Players")
        local RS = game:GetService("ReplicatedStorage")
        local UIS = game:GetService("UserInputService")
        local LogService = game:GetService("LogService")
        local LP = Players.LocalPlayer
        local out = {}
        local function add(t) out[#out + 1] = tostring(t) end
        local function section(t) add("") add("===== " .. t .. " =====") end
        local function try(fn)
            local ok, err = pcall(fn)
            if not ok then add("(error) " .. tostring(err)) end
        end
        local function val(v)
            local t = typeof(v)
            if t == "string" then return '"' .. v:sub(1, 80) .. '"' end
            if t == "table" then
                local parts, n = {}, 0
                for k, x in pairs(v) do
                    n = n + 1
                    if n > 12 then parts[#parts + 1] = "..." break end
                    parts[#parts + 1] = tostring(k) .. "=" .. ((type(x) == "table") and "{..}" or tostring(x))
                end
                return "{" .. table.concat(parts, ", ") .. "}"
            end
            return tostring(v)
        end
        local function registryOf(player)
            local ok, data = pcall(function()
                return require(RS.Services.Asset.CharacterService):GetCharacterFromPlayer(player)
            end)
            local reg = ok and data and data.DataRegistry
            return reg and reg.Data or nil
        end

        section("DEVICE / INPUT")
        try(function()
            add("executor = " .. tostring(identifyexecutor and identifyexecutor() or "?"))
            add("Touch=" .. tostring(UIS.TouchEnabled) .. " Keyboard=" .. tostring(UIS.KeyboardEnabled)
                .. " Mouse=" .. tostring(UIS.MouseEnabled) .. " Gamepad=" .. tostring(UIS.GamepadEnabled))
            add("LastInputType = " .. tostring(UIS:GetLastInputType()))
            add("MouseBehavior = " .. tostring(UIS.MouseBehavior) .. " MouseIcon=" .. tostring(UIS.MouseIconEnabled))
        end)
        try(function() add("PreferredInput = " .. tostring(UIS.PreferredInput)) end)
        try(function()
            local fn = RS.Services.Client.InputService:FindFirstChild("GetInteractType")
            add("GetInteractType() = " .. (fn and tostring(fn:Invoke()) or "not found"))
        end)

        section("MY CHARACTER DATA")
        try(function()
            local data = registryOf(LP)
            if not data then add("no registry") return end
            for _, k in ipairs({ "InteractType", "State", "Carrying", "Carried", "CanBeCarried", "Emote", "Equipped",
                "EquippedName", "Tools", "Usables", "Actions", "CarryItem" }) do
                add(k .. " = " .. val(data[k]))
            end
        end)

        section("PLAYERS WITHIN 20 STUDS")
        try(function()
            local me = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
            if not me then add("no character") return end
            local found = 0
            for _, p in ipairs(Players:GetPlayers()) do
                local root = p ~= LP and p.Character and p.Character:FindFirstChild("HumanoidRootPart")
                if root then
                    local dist = (root.Position - me.Position).Magnitude
                    if dist <= 20 then
                        found = found + 1
                        local data = registryOf(p) or {}
                        add(string.format("%s dist=%.1f State=%s Downed=%s Carried=%s CanBeCarried=%s attrDowned=%s", p.Name, dist,
                            tostring(data.State), tostring(data.Downed), tostring(data.Carried), tostring(data.CanBeCarried),
                            tostring(p.Character:GetAttribute("Downed"))))
                    end
                end
            end
            if found == 0 then add("(none - stand next to a downed player and scan again)") end
        end)

        section("PROMPT UI (Carry / Inspect / Revive)")
        try(function()
            local gui = LP:FindFirstChildOfClass("PlayerGui")
            local count = 0
            for _, d in ipairs(gui:GetDescendants()) do
                if (d:IsA("TextLabel") or d:IsA("TextButton")) then
                    local t = d.Text:lower()
                    if t:find("carry") or t:find("inspect") or t:find("revive") or t == "q" or t == "e" then
                        local shown, node = true, d
                        while node and node ~= gui do
                            if node:IsA("GuiObject") and not node.Visible then shown = false break end
                            if node:IsA("LayerCollector") and not node.Enabled then shown = false break end
                            node = node.Parent
                        end
                        count = count + 1
                        if count <= 40 then add((shown and "[shown] " or "[hidden] ") .. d:GetFullName() .. ' text="' .. d.Text .. '"') end
                    end
                end
            end
            add("total = " .. count)
        end)

        section("ACTION TYPES")
        try(function()
            for _, m in ipairs(RS.Objects.Game.Actions.ActionTypes:GetChildren()) do
                local n = m.Name:lower()
                if n:find("carry") or n:find("revive") or n:find("inspect") or n:find("interact") or n:find("look") then
                    try(function()
                        local a = require(m)
                        add(m.Name .. " Requirements = " .. val(a.Requirements))
                    end)
                end
            end
        end)

        section("INTERACTION SERVICE")
        try(function()
            local svc = require(RS.Services.Asset.InteractionService)
            for k, v in pairs(svc) do add(tostring(k) .. " = " .. (type(v) == "function" and "function" or val(v))) end
        end)

        section("ERRORS / WARNINGS (last 30)")
        try(function()
            local list = {}
            for _, m in ipairs(LogService:GetLogHistory()) do
                if m.messageType == Enum.MessageType.MessageError or m.messageType == Enum.MessageType.MessageWarning then
                    list[#list + 1] = m.message
                end
            end
            for i = math.max(1, #list - 29), #list do add(list[i]:sub(1, 200)) end
            if #list == 0 then add("(none)") end
        end)

        local text = table.concat(out, "\n")
        local copied = setclipboard and pcall(setclipboard, text)
        local saved = writefile and pcall(writefile, "EvadeInspectScan.txt", text)
        print(text)
        pcall(function()
            game:GetService("StarterGui"):SetCore("SendNotification", {
                Title = "Scan done",
                Text = (copied and "Copied to clipboard" or "See F9 console") .. (saved and " + EvadeInspectScan.txt" or ""),
                Duration = 8,
            })
        end)
    end

    Tabs.Main:AddSection("Scan")
    Tabs.Main:AddButton({
        Title = "Scan Inspect / Carry",
        Description = "Stand next to a downed player. Scans 5 seconds after pressing; the result is copied to the clipboard.",
        Callback = function()
            task.spawn(function()
                pcall(function()
                    game:GetService("StarterGui"):SetCore("SendNotification", { Title = "Scan", Text = "Close the menu and look at a downed player (5s)", Duration = 5 })
                end)
                task.wait(5)
                runInspectScan()
            end)
        end
    })
end)()

-- ===================== Anti Lag =====================
-- ----- Anti Nextbot: หนีออกก่อนที่ Nextbot จะถึงตัว (การเลือกเป้าเป็นของเซิร์ฟเวอร์ ปิดจากฝั่งเราไม่ได้) -----
Tabs.Combat:AddSection("Anti Nextbot")
;(function()
    local run = 0
    Tabs.Combat:AddToggle("AntiNextbotToggle", { Title = "Anti Nextbot", Description = "Teleports you away when a Nextbot gets close", Default = false }):OnChanged(function(State)
        run = run + 1
        local mine = run
        if not State then return end
        task.spawn(function()
            while run == mine do
                pcall(DFunctions.AntiNextbot)
                task.wait(0.1)
            end
        end)
    end)
    Tabs.Combat:AddSlider("AntiNextbotRangeSlider", { Title = "Danger Range", Min = 15, Max = 150, Default = 50, Increment = 5, Numeric = true, Callback = function(v)
        DConfiguration.Combat.AntiNextbotRange = tonumber(v) or 50
    end })
    Tabs.Combat:AddDropdown("AntiNextbotEscape", { Title = "Escape To", Values = { "Distance", "Spawn" }, Default = "Distance", Callback = function(v)
        DConfiguration.Combat.AntiNextbotType = v
    end })
    DConfiguration.Combat.AntiNextbotType = "Distance"
end)()

Tabs.Misc:AddSection("Anti Lag")

-- ----- Keep Map Loaded: โหลดแมพล่วงหน้าตามระยะที่เราเลือก กันกระตุกตอนวิ่งเข้าโซนใหม่ -----
;(function()
    local KM = { On = false, Radius = 750, Visited = {}, Order = {}, Busy = false }

    local function request(pos)
        pcall(function() LocalPlayer:RequestStreamAroundAsync(pos, 4) end)
    end
    local function setRadius()
        -- บาง executor ตั้งค่า streaming ฝั่งเราได้ (ถ้าไม่ได้ก็ข้ามไปเงียบ ๆ)
        if type(sethiddenproperty) == "function" then
            pcall(sethiddenproperty, workspace, "StreamingTargetRadius", KM.Radius)
            pcall(sethiddenproperty, workspace, "StreamingMinRadius", math.floor(KM.Radius * 0.5))
        end
    end
    local function preload()
        if KM.Busy then return end
        KM.Busy = true
        local ch = LocalPlayer.Character
        local root = ch and ch:FindFirstChild("HumanoidRootPart")
        if root then
            local c, step = root.Position, 250
            local points = {}
            for x = -KM.Radius, KM.Radius, step do
                for z = -KM.Radius, KM.Radius, step do
                    points[#points + 1] = c + Vector3.new(x, 0, z)
                end
            end
            table.sort(points, function(a, b) return (a - c).Magnitude < (b - c).Magnitude end)
            for _, p in ipairs(points) do
                request(p)
                task.wait(0.12) -- ทยอยโหลด ไม่ให้กระตุก
            end
        end
        KM.Busy = false
    end
    local function loop()
        task.spawn(function()
            local index = 0
            while KM.On do
                local ch = LocalPlayer.Character
                local root = ch and ch:FindFirstChild("HumanoidRootPart")
                if root and not KM.Busy then
                    local p = root.Position
                    local key = math.floor(p.X / 200) .. ":" .. math.floor(p.Z / 200)
                    if not KM.Visited[key] then
                        KM.Order[#KM.Order + 1] = key
                        -- จำแค่ 6 โซนล่าสุด กันแมพสะสมจนกินแรม
                        if #KM.Order > 6 then KM.Visited[table.remove(KM.Order, 1)] = nil end
                    end
                    KM.Visited[key] = p
                    -- ขอโซนที่เคยไปซ้ำทีละจุด (ไม่ให้เกมเอาออก) + โซนข้างหน้าที่กำลังจะวิ่งไป
                    local list = {}
                    for _, v in pairs(KM.Visited) do list[#list + 1] = v end
                    index = index % #list + 1
                    request(list[index])
                    local vel = root.AssemblyLinearVelocity
                    if vel.Magnitude > 10 then request(p + vel.Unit * 300) end
                end
                task.wait(1)
            end
        end)
    end

    Tabs.Misc:AddToggle("KeepMapLoadedToggle", { Title = "Keep Map Loaded", Description = "Keeps requesting the zones you visit and the area ahead of you", Default = false }):OnChanged(function(State)
        if State and not KM.On then
            KM.On = true
            if not workspace.StreamingEnabled then
                pcall(function()
                    BolongCompat:Notify({ Title = "Keep Map Loaded", Content = "This server does not use streaming, so it may have no effect", Duration = 4 })
                end)
            end
            setRadius()
            task.spawn(preload)
            loop()
        elseif not State then
            KM.On = false
        end
    end)
    Tabs.Misc:AddSlider("KeepMapRadius", { Title = "Map Load Radius", Description = "How far around you to preload (studs)", Min = 250, Max = 2000, Default = 750, Increment = 250, Numeric = true, Callback = function(v)
        KM.Radius = tonumber(v) or 750
        if KM.On then setRadius() end
    end })
    Tabs.Misc:AddButton({ Title = "Preload Map Now", Description = "Loads everything inside the radius once", Callback = function()
        KM.Visited, KM.Order = {}, {}
        task.spawn(preload)
    end })
end)()
-- ----- Inf Ammo (ฝั่ง client): ล็อกค่าจำนวนกระสุน/จำนวนใช้ของไอเทมไม่ให้ลด -----
;(function()
    local on, run = false, 0
    local words = { "ammo", "uses", "charges", "clip", "magazine" }
    local function matches(name)
        name = string.lower(name)
        for _, w in ipairs(words) do
            if name:find(w, 1, true) then return true end
        end
        return false
    end
    Tabs.Combat:AddToggle("InfAmmo", { Title = "Inf Ammo (Client)", Description = "Client side only: the server may still count ammo", Default = false }):OnChanged(function(State)
        on = State and true or false
        run = run + 1
        if not on then return end
        local mine = run
        task.spawn(function()
            local best, reported = setmetatable({}, { __mode = "k" }), false
            while on and run == mine do
                local found = 0
                local roots = { LocalPlayer.Character, LocalPlayer:FindFirstChildOfClass("Backpack") }
                for _, root in pairs(roots) do
                    local list = root:GetDescendants()
                    list[#list + 1] = root
                    for _, obj in ipairs(list) do
                        local keep = best[obj] or {}
                        best[obj] = keep
                        for name, value in pairs(obj:GetAttributes()) do
                            if type(value) == "number" and matches(name) then
                                found = found + 1
                                keep[name] = math.max(keep[name] or value, value)
                                if value < keep[name] then obj:SetAttribute(name, keep[name]) end
                            end
                        end
                        if (obj:IsA("IntValue") or obj:IsA("NumberValue")) and matches(obj.Name) then
                            found = found + 1
                            keep.Value = math.max(keep.Value or obj.Value, obj.Value)
                            if obj.Value < keep.Value then obj.Value = keep.Value end
                        end
                    end
                end
                if not reported then
                    reported = true
                end
                task.wait(0.1)
            end
        end)
    end)
end)()

-- ----- Map Watch: จับว่าแมพรอบตัวถูกซ่อน/ย้ายออกหรือไม่ และลองดึงกลับ -----
;(function()
    local on, restoring, tracked, count = false, false, {}, 0

    local function isCharacter(part)
        local model = part:FindFirstAncestorOfClass("Model")
        while model do
            if model:FindFirstChildOfClass("Humanoid") then return true end
            model = model:FindFirstAncestorOfClass("Model")
        end
        return false
    end
    local function scan()
        local ch = LocalPlayer.Character
        local root = ch and ch:FindFirstChild("HumanoidRootPart")
        if not root then return end
        for _, part in ipairs(workspace:GetPartBoundsInRadius(root.Position, 300)) do
            if count >= 3000 then return end
            if not tracked[part] and part.Transparency < 0.9 and not isCharacter(part) then
                local chain, node = {}, part
                while node and node ~= workspace do
                    chain[#chain + 1] = { node, node.Parent }
                    node = node.Parent
                end
                tracked[part] = { t = part.Transparency, chain = chain }
                count = count + 1
            end
        end
    end
    local function check()
        local hidden, removed, where = 0, 0, nil
        for part, info in pairs(tracked) do
            if not part:IsDescendantOf(workspace) then
                removed = removed + 1
                for _, link in ipairs(info.chain) do
                    local node, parent = link[1], link[2]
                    if node.Parent ~= parent then
                        where = node.Parent and node.Parent:GetFullName() or "nil"
                        if restoring then pcall(function() node.Parent = parent end) end
                    end
                end
            elseif part.Transparency >= 0.9 or part.LocalTransparencyModifier >= 0.9 then
                hidden = hidden + 1
                if restoring then
                    part.Transparency = info.t
                    part.LocalTransparencyModifier = 0
                end
            end
        end
        return hidden, removed, where
    end

    Tabs.Misc:AddToggle("MapWatchToggle", { Title = "Map Watch", Description = "Reports map parts near you that get hidden or removed", Default = false }):OnChanged(function(State)
        if State and not on then
            on = true
            task.spawn(function()
                local tick = 0
                while on do
                    if tick % 3 == 0 then pcall(scan) end
                    local ok, hidden, removed, where = pcall(check)
                    if ok and tick % 5 == 0 then
                        pcall(function() game:GetService("StarterGui"):SetCore("SendNotification", { Title = "Map Watch", Text = "Watching " .. count .. " | hidden " .. hidden .. " | removed " .. removed .. (where and (" -> " .. where) or ""), Duration = 4 }) end)
                    end
                    tick = tick + 1
                    task.wait(1)
                end
            end)
        elseif not State then
            on, tracked, count = false, {}, 0
        end
    end)
    Tabs.Misc:AddToggle("MapRestoreToggle", { Title = "Restore Missing Map", Description = "Needs Map Watch. Tries to bring hidden or moved parts back", Default = false }):OnChanged(function(State)
        restoring = State and true or false
    end)
end)()

-- ----- Low Texture Mode: ปิดลายพื้นผิวไว้ตลอด ภาพจะไม่สลับไปมา และลดภาระเครื่อง -----
;(function()
    local on, conn, saved = false, nil, {}

    local function set(obj, prop, value)
        local old = obj[prop]
        if old == value then return end
        saved[obj] = saved[obj] or {}
        if saved[obj][prop] == nil then saved[obj][prop] = old end
        obj[prop] = value
    end
    local function reduce(d)
        -- ไม่ยุ่งกับตัวละคร ผู้เล่น และ Nextbot
        local model = d:FindFirstAncestorOfClass("Model")
        while model do
            if model:FindFirstChildOfClass("Humanoid") then return end
            model = model:FindFirstAncestorOfClass("Model")
        end
        if d:IsA("Decal") then -- รวม Texture ด้วย
            set(d, "Transparency", 1)
        elseif d:IsA("BasePart") and not d:IsA("Terrain") then
            set(d, "Material", Enum.Material.SmoothPlastic)
            set(d, "Reflectance", 0)
        end
    end

    Tabs.Misc:AddToggle("LowTextureToggle", { Title = "Low Texture Mode", Description = "Flat surfaces: less lag, no texture pop-in on decals and materials", Default = false }):OnChanged(function(State)
        if State and not on then
            on = true
            conn = workspace.DescendantAdded:Connect(function(d) pcall(reduce, d) end)
            task.spawn(function()
                for i, d in ipairs(workspace:GetDescendants()) do
                    if not on then return end
                    pcall(reduce, d)
                    if i % 300 == 0 then task.wait() end
                end
            end)
        elseif not State and on then
            on = false
            if conn then conn:Disconnect() conn = nil end
            for obj, props in pairs(saved) do
                for prop, value in pairs(props) do
                    pcall(function() obj[prop] = value end)
                end
            end
            saved = {}
        end
    end)
end)()

do
    local Lighting = game:GetService("Lighting")
    local saved = setmetatable({}, { __mode = "k" }) -- ค่าเดิมของแต่ละ object ไว้คืนตอนปิด
    local enabled, addConn, lightConn = false, nil, nil

    local function setProp(obj, prop, value)
        pcall(function()
            local old = obj[prop]
            if old == value then return end
            saved[obj] = saved[obj] or {}
            if saved[obj][prop] == nil then saved[obj][prop] = old end
            obj[prop] = value
        end)
    end

    local function reduce(d)
        if d:IsA("ParticleEmitter") or d:IsA("Trail") or d:IsA("Smoke") or d:IsA("Fire") or d:IsA("Sparkles")
            or d:IsA("PostEffect") then
            setProp(d, "Enabled", false)
        elseif d:IsA("BasePart") then
            setProp(d, "CastShadow", false)
        end
    end

    local function apply()
        enabled = true
        setProp(Lighting, "GlobalShadows", false)
        local terrain = workspace:FindFirstChildOfClass("Terrain")
        if terrain then
            setProp(terrain, "WaterWaveSize", 0)
            setProp(terrain, "WaterReflectance", 0)
        end
        -- ทำทีละก้อน กันกระตุกตอนเปิด
        task.spawn(function()
            for _, root in ipairs({ workspace, Lighting }) do
                for i, d in ipairs(root:GetDescendants()) do
                    if not enabled then return end
                    reduce(d)
                    if i % 500 == 0 then task.wait() end
                end
            end
        end)
        addConn = workspace.DescendantAdded:Connect(reduce)
        lightConn = Lighting.DescendantAdded:Connect(reduce)
    end

    local function restore()
        enabled = false
        if addConn then addConn:Disconnect() addConn = nil end
        if lightConn then lightConn:Disconnect() lightConn = nil end
        for obj, props in pairs(saved) do
            for prop, value in pairs(props) do
                pcall(function() obj[prop] = value end)
            end
        end
        table.clear(saved)
    end

    Tabs.Misc:AddToggle("AntiLagToggle", { Title = "Anti Lag (Low Effects)", Description = "Turns off shadows, particles and screen effects", Default = false }):OnChanged(function(State)
        if State and not enabled then
            apply()
        elseif not State and enabled then
            restore()
        end
    end)

    -- ล็อกระดับกราฟิกไม่ให้เกมปรับเองตอนเล่นนาน ๆ (เลขสูง = เห็นไกลขึ้นแต่หนักขึ้น)
    local level, keeping = 0, false
    local function setQuality(n)
        pcall(function()
            settings().Rendering.QualityLevel = n == 0 and Enum.QualityLevel.Automatic or n
        end)
        pcall(function()
            local ugs = UserSettings():GetService("UserGameSettings")
            ugs.SavedQualityLevel = Enum.SavedQualitySetting[n == 0 and "Automatic" or ("QualityLevel" .. math.clamp(math.floor((n + 1) / 2), 1, 10))]
        end)
    end
    Tabs.Misc:AddInput("GraphicsLockLevel", {
        Title = "Lock Graphics Level (1-21, 0 = Auto)",
        Default = "0", Placeholder = "0", Numeric = false, Finished = false,
        Callback = function(Value)
            level = math.clamp(math.floor(tonumber(Value) or 0), 0, 21)
            setQuality(level)
            if level > 0 and not keeping then
                keeping = true
                task.spawn(function()
                    while level > 0 do
                        setQuality(level)
                        task.wait(5)
                    end
                    keeping = false
                end)
            end
        end
    })
end

-- ===== Touch Sensitivity (รวมสคริปต์จาก pastebin ทั้งไฟล์) =====
registerSection(ExtensionTab, "Touch Sensitivity")
Tabs.Extension:AddSection("Touch Sensitivity")
do
    local TS = { Enabled = false, Started = false, Gui = nil }
    DFunctions.TouchSensitivity = TS
    local function launch()
        TS.Started = true
        local Players = game:GetService("Players")
        local UserInputService = game:GetService("UserInputService")
        local RunService = game:GetService("RunService")
        local TweenService = game:GetService("TweenService")
        local Camera = workspace.CurrentCamera

        local player = Players.LocalPlayer
        local playerGui = player:WaitForChild("PlayerGui")

        local CONFIG = {
            MIN_SENSITIVITY = 0.1,
            MAX_SENSITIVITY = 10,
            DEFAULT_SENSITIVITY = 1,
            SAVE_FOLDER = "TouchSensitivity",
            SAVE_FILE = "settings.txt"
        }

        local hasFileSystem = pcall(function()
            return isfolder and makefolder and isfile and readfile and writefile
        end)

        local currentSensitivity = CONFIG.DEFAULT_SENSITIVITY
        local originalMouseDelta = nil
        local cameraInputModule = nil
        local hookActive = false

        if hasFileSystem then
            pcall(function()
                if not isfolder(CONFIG.SAVE_FOLDER) then
                    makefolder(CONFIG.SAVE_FOLDER)
                end
                local filePath = CONFIG.SAVE_FOLDER .. "/" .. CONFIG.SAVE_FILE
                if isfile(filePath) then
                    local saved = tonumber(readfile(filePath))
                    if saved then
                        currentSensitivity = saved
                    end
                end
            end)
        end

        local function setupCameraHook()
            local success = false

            pcall(function()
                local playerScripts = player:FindFirstChild("PlayerScripts")
                if not playerScripts then return end
                local playerModule = playerScripts:FindFirstChild("PlayerModule")
                if not playerModule then return end

                local cameraModule = playerModule:FindFirstChild("CameraModule")
                if cameraModule then
                    local cameraInput = cameraModule:FindFirstChild("CameraInput")
                    if cameraInput then
                        cameraInputModule = require(cameraInput)
                        if cameraInputModule and cameraInputModule.getRotation then
                            local originalGetRotation = cameraInputModule.getRotation
                            cameraInputModule.getRotation = function(disableRotation)
                                local rotation = originalGetRotation(disableRotation)
                                if TS.Enabled and UserInputService.TouchEnabled then
                                    return rotation * currentSensitivity
                                end
                                return rotation
                            end
                            success = true
                            hookActive = true
                        end
                    end
                end
            end)

            if not success then
                pcall(function()
                    local oldIndex
                    oldIndex = hookmetamethod(game, "__index", function(self, key)
                        if self == UserInputService and key == "MouseDelta" and TS.Enabled and UserInputService.TouchEnabled then
                            local original = oldIndex(self, key)
                            return original * currentSensitivity
                        end
                        return oldIndex(self, key)
                    end)
                    success = true
                    hookActive = true
                end)
            end

            if not success then
                RunService.RenderStepped:Connect(function()
                    if UserInputService.TouchEnabled then
                    end
                end)
            end

            return success
        end

        local cameraHooked = setupCameraHook()

        local function createGUI()
            local existingGui = playerGui:FindFirstChild("TouchSensitivityGui")
            if existingGui then
                existingGui:Destroy()
            end

            local screenGui = Instance.new("ScreenGui")
            screenGui.Name = "TouchSensitivityGui"
            screenGui.ResetOnSpawn = false
            screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
            screenGui.DisplayOrder = 10
            screenGui.IgnoreGuiInset = true
            screenGui.Parent = playerGui

            local mainFrame = Instance.new("Frame")
            mainFrame.Name = "MainFrame"
            mainFrame.Size = UDim2.new(0, 200, 0, 140)
            mainFrame.Position = UDim2.new(0.5, -100, 0, 30)
            mainFrame.BackgroundColor3 = Color3.fromRGB(128, 128, 128)
            mainFrame.BackgroundTransparency = 0.77
            mainFrame.BorderSizePixel = 0
            mainFrame.ClipsDescendants = true
            mainFrame.Parent = screenGui
            do
                local frameStroke = Instance.new("UIStroke")
                frameStroke.Color = Color3.fromRGB(0, 0, 0)
                frameStroke.Thickness = 2.5
                frameStroke.Transparency = 0
                frameStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
                frameStroke.Parent = mainFrame
            end

            local corner = Instance.new("UICorner")
            corner.CornerRadius = UDim.new(0, 15)
            corner.Parent = mainFrame

            local titleBar = Instance.new("Frame")
            titleBar.Name = "TitleBar"
            titleBar.Size = UDim2.new(1, 0, 0, 25)
            titleBar.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
            titleBar.BackgroundTransparency = 1
            titleBar.BorderSizePixel = 0
            titleBar.Parent = mainFrame

            local titleCorner = Instance.new("UICorner")
            titleCorner.CornerRadius = UDim.new(0, 8)
            titleCorner.Parent = titleBar

            local titleFix = Instance.new("Frame")
            titleFix.Size = UDim2.new(1, 0, 0, 8)
            titleFix.Position = UDim2.new(0, 0, 1, -8)
            titleFix.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
            titleFix.BackgroundTransparency = 1
            titleFix.BorderSizePixel = 0
            titleFix.Parent = titleBar

            local titleLabel = Instance.new("TextLabel")
            titleLabel.Text = "📱 Touch Sensitivity"
            titleLabel.Size = UDim2.new(1, -30, 1, 0)
            titleLabel.Position = UDim2.new(0, 10, 0, 0)
            titleLabel.BackgroundTransparency = 1
            titleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
            titleLabel.TextSize = 14
            titleLabel.Font = Enum.Font.SourceSansBold
            titleLabel.TextXAlignment = Enum.TextXAlignment.Left
            titleLabel.Parent = titleBar
            local statusIndicator = Instance.new("Frame")
            statusIndicator.Size = UDim2.new(0, 8, 0, 8)
            statusIndicator.Position = UDim2.new(0, 167, 0, 8.5)
            statusIndicator.BackgroundColor3 = hookActive and Color3.fromRGB(100, 255, 100) or Color3.fromRGB(255, 200, 100)
            statusIndicator.BorderSizePixel = 0
            statusIndicator.Parent = titleBar

            local statusCorner = Instance.new("UICorner")
            statusCorner.CornerRadius = UDim.new(0, 4)
            statusCorner.Parent = statusIndicator
            local collapseButton = Instance.new("TextButton")
            collapseButton.Text = "−"
            collapseButton.Size = UDim2.new(0, 25, 0, 25)
            collapseButton.Position = UDim2.new(1, -25, 0, 0)
            collapseButton.BackgroundTransparency = 1
            collapseButton.TextColor3 = Color3.fromRGB(255, 255, 255)
            collapseButton.TextSize = 18
            collapseButton.Font = Enum.Font.SourceSansBold
            collapseButton.Parent = titleBar

            local contentFrame = Instance.new("Frame")
            contentFrame.Name = "ContentFrame"
            contentFrame.Size = UDim2.new(1, -20, 1, -35)
            contentFrame.Position = UDim2.new(0, 10, 0, 30)
            contentFrame.BackgroundTransparency = 1
            contentFrame.Parent = mainFrame

            local currentValueLabel = Instance.new("TextLabel")
            currentValueLabel.Text = string.format("Current: %.1f", currentSensitivity)
            currentValueLabel.Size = UDim2.new(1, 0, 0, 20)
            currentValueLabel.Position = UDim2.new(0, 0, 0, 0)
            currentValueLabel.BackgroundTransparency = 1
            currentValueLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
            currentValueLabel.TextSize = 12
            currentValueLabel.Font = Enum.Font.SourceSans
            currentValueLabel.Parent = contentFrame

            local sliderContainer = Instance.new("Frame")
            sliderContainer.Size = UDim2.new(1, 0, 0, 30)
            sliderContainer.Position = UDim2.new(0, 0, 0, 22)
            sliderContainer.BackgroundTransparency = 1
            sliderContainer.Parent = contentFrame
            local sliderTrack = Instance.new("Frame")
            sliderTrack.Size = UDim2.new(1, 0, 0, 4)
            sliderTrack.Position = UDim2.new(0, 0, 0.5, -2)
            sliderTrack.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
            sliderTrack.BorderSizePixel = 0
            sliderTrack.Parent = sliderContainer

            local trackCorner = Instance.new("UICorner")
            trackCorner.CornerRadius = UDim.new(0, 2)
            trackCorner.Parent = sliderTrack

            local sliderFill = Instance.new("Frame")
            sliderFill.Size = UDim2.new(0.1, 0, 1, 0)
            sliderFill.Position = UDim2.new(0, 0, 0, 0)
            sliderFill.BackgroundColor3 = Color3.fromRGB(100, 200, 255)
            sliderFill.BorderSizePixel = 0
            sliderFill.Parent = sliderTrack

            local fillCorner = Instance.new("UICorner")
            fillCorner.CornerRadius = UDim.new(0, 2)
            fillCorner.Parent = sliderFill

            local sliderButton = Instance.new("TextButton")
            sliderButton.Text = ""
            sliderButton.Size = UDim2.new(0, 14, 0, 14)
            sliderButton.Position = UDim2.new(0.1, -7, 0.5, -7)
            sliderButton.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
            sliderButton.BorderSizePixel = 0
            sliderButton.AutoButtonColor = false
            sliderButton.Parent = sliderContainer

            local buttonCorner = Instance.new("UICorner")
            buttonCorner.CornerRadius = UDim.new(0, 7)
            buttonCorner.Parent = sliderButton

            local minLabel = Instance.new("TextLabel")
            minLabel.Text = tostring(CONFIG.MIN_SENSITIVITY)
            minLabel.Size = UDim2.new(0, 25, 1, 0)
            minLabel.Position = UDim2.new(0, -28, 0, 0)
            minLabel.BackgroundTransparency = 1
            minLabel.TextColor3 = Color3.fromRGB(150, 150, 150)
            minLabel.TextSize = 10
            minLabel.Font = Enum.Font.SourceSans
            minLabel.Parent = sliderContainer

            local maxLabel = Instance.new("TextLabel")
            maxLabel.Text = tostring(CONFIG.MAX_SENSITIVITY)
            maxLabel.Size = UDim2.new(0, 25, 1, 0)
            maxLabel.Position = UDim2.new(1, 3, 0, 0)
            maxLabel.BackgroundTransparency = 1
            maxLabel.TextColor3 = Color3.fromRGB(150, 150, 150)
            maxLabel.TextSize = 10
            maxLabel.Font = Enum.Font.SourceSans
            maxLabel.Parent = sliderContainer

            local inputContainer = Instance.new("Frame")
            inputContainer.Size = UDim2.new(1, 0, 0, 25)
            inputContainer.Position = UDim2.new(0, 0, 0, 55)
            inputContainer.BackgroundTransparency = 1
            inputContainer.Parent = contentFrame

            local inputLabel = Instance.new("TextLabel")
            inputLabel.Text = "Custom:"
            inputLabel.Size = UDim2.new(0, 45, 1, 0)
            inputLabel.Position = UDim2.new(0, 0, 0, 0)
            inputLabel.BackgroundTransparency = 1
            inputLabel.TextColor3 = Color3.fromRGB(180, 180, 180)
            inputLabel.TextSize = 11
            inputLabel.Font = Enum.Font.SourceSans
            inputLabel.TextXAlignment = Enum.TextXAlignment.Left
            inputLabel.Parent = inputContainer

            local inputBox = Instance.new("TextBox")
            inputBox.Text = tostring(currentSensitivity)
            inputBox.Size = UDim2.new(0, 70, 1, 0)
            inputBox.Position = UDim2.new(0, 48, 0, 0)
            inputBox.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
            inputBox.BackgroundTransparency = 0.35
            inputBox.BorderSizePixel = 0
            inputBox.TextColor3 = Color3.fromRGB(255, 255, 255)
            inputBox.TextSize = 11
            inputBox.Font = Enum.Font.SourceSans
            inputBox.ClearTextOnFocus = false
            inputBox.PlaceholderText = "Number"
            inputBox.Parent = inputContainer

            local inputCorner = Instance.new("UICorner")
            inputCorner.CornerRadius = UDim.new(0, 4)
            inputCorner.Parent = inputBox

            local applyButton = Instance.new("TextButton")
            applyButton.Text = "Apply"
            applyButton.Size = UDim2.new(0, 45, 1, 0)
            applyButton.Position = UDim2.new(1, -45, 0, 0)
            applyButton.BackgroundColor3 = Color3.fromRGB(100, 200, 255)
            applyButton.BorderSizePixel = 0
            applyButton.TextColor3 = Color3.fromRGB(255, 255, 255)
            applyButton.TextSize = 11
            applyButton.Font = Enum.Font.SourceSansBold
            applyButton.Parent = inputContainer

            local applyCorner = Instance.new("UICorner")
            applyCorner.CornerRadius = UDim.new(0, 4)
            applyCorner.Parent = applyButton

            local resetButton = Instance.new("TextButton")
            resetButton.Text = "Reset"
            resetButton.Size = UDim2.new(0, 45, 0, 20)
            resetButton.Position = UDim2.new(0.5, -22.5, 0, 83)
            resetButton.BackgroundColor3 = Color3.fromRGB(255, 100, 100)
            resetButton.BorderSizePixel = 0
            resetButton.TextColor3 = Color3.fromRGB(255, 255, 255)
            resetButton.TextSize = 11
            resetButton.Font = Enum.Font.SourceSans
            resetButton.Parent = contentFrame

            local resetCorner = Instance.new("UICorner")
            resetCorner.CornerRadius = UDim.new(0, 4)
            resetCorner.Parent = resetButton

            local isDraggingSlider = false
            local collapsed = false
            local expandedSize = mainFrame.Size

            local function saveSettings(value)
                if hasFileSystem then
                    pcall(function()
                        writefile(CONFIG.SAVE_FOLDER .. "/" .. CONFIG.SAVE_FILE, tostring(value))
                    end)
                end
            end

            local function formatValue(value)
                return math.floor(value * 10 + 0.5) / 10
            end

            local function applySensitivity(value, fromSlider)
                currentSensitivity = value
                saveSettings(value)

                local displayValue = fromSlider and formatValue(value) or value
                currentValueLabel.Text = string.format("Current: %.1f", displayValue)

                if value >= CONFIG.MIN_SENSITIVITY and value <= CONFIG.MAX_SENSITIVITY then
                    local percentage = (value - CONFIG.MIN_SENSITIVITY) / (CONFIG.MAX_SENSITIVITY - CONFIG.MIN_SENSITIVITY)
                    sliderButton.Position = UDim2.new(percentage, -7, 0.5, -7)
                    sliderFill.Size = UDim2.new(percentage, 0, 1, 0)
                end
                inputBox.Text = tostring(fromSlider and formatValue(value) or value)
            end

            sliderButton.InputBegan:Connect(function(input)
                if input.UserInputType == Enum.UserInputType.Touch or
                   input.UserInputType == Enum.UserInputType.MouseButton1 then
                    isDraggingSlider = true
                end
            end)

            UserInputService.InputEnded:Connect(function(input)
                if input.UserInputType == Enum.UserInputType.Touch or
                   input.UserInputType == Enum.UserInputType.MouseButton1 then
                    isDraggingSlider = false
                end
            end)

            RunService.Heartbeat:Connect(function()
                if isDraggingSlider then
                    local mousePos = UserInputService:GetMouseLocation()
                    local trackPos = sliderTrack.AbsolutePosition.X
                    local trackSize = sliderTrack.AbsoluteSize.X
                    local percentage = math.clamp((mousePos.X - trackPos) / trackSize, 0, 1)
                    sliderButton.Position = UDim2.new(percentage, -7, 0.5, -7)
                    sliderFill.Size = UDim2.new(percentage, 0, 1, 0)

                    local value = CONFIG.MIN_SENSITIVITY + percentage * (CONFIG.MAX_SENSITIVITY - CONFIG.MIN_SENSITIVITY)
                    applySensitivity(value, true)
                end
            end)

            applyButton.MouseButton1Click:Connect(function()
                local value = tonumber(inputBox.Text)
                if value then
                    applySensitivity(value, false)
                else
                    inputBox.Text = tostring(currentSensitivity)
                end
            end)

            inputBox.FocusLost:Connect(function(enterPressed)
                if enterPressed then
                    local value = tonumber(inputBox.Text)
                    if value then
                        applySensitivity(value, false)
                    else
                        inputBox.Text = tostring(currentSensitivity)
                    end
                end
            end)

            resetButton.MouseButton1Click:Connect(function()
                applySensitivity(CONFIG.DEFAULT_SENSITIVITY, false)
            end)

            local dragging = false
            local dragStart = nil
            local startPos = nil

            titleBar.InputBegan:Connect(function(input)
                if input.UserInputType == Enum.UserInputType.Touch or
                   input.UserInputType == Enum.UserInputType.MouseButton1 then
                    dragging = true
                    dragStart = input.Position
                    startPos = mainFrame.Position
                end
            end)
            UserInputService.InputChanged:Connect(function(input)
                if dragging and (input.UserInputType == Enum.UserInputType.Touch or
                   input.UserInputType == Enum.UserInputType.MouseMovement) then
                    local delta = input.Position - dragStart
                    mainFrame.Position = UDim2.new(
                        startPos.X.Scale,
                        startPos.X.Offset + delta.X,
                        startPos.Y.Scale,
                        startPos.Y.Offset + delta.Y
                    )
                end
            end)
            UserInputService.InputEnded:Connect(function(input)
                if input.UserInputType == Enum.UserInputType.Touch or
                   input.UserInputType == Enum.UserInputType.MouseButton1 then
                    dragging = false
                end
            end)

            collapseButton.MouseButton1Click:Connect(function()
                collapsed = not collapsed

                if collapsed then
                    local tween = TweenService:Create(mainFrame,
                        TweenInfo.new(0.3, Enum.EasingStyle.Quad), {
                        Size = UDim2.new(expandedSize.X.Scale, expandedSize.X.Offset, 0, 25)
                    })
                    tween:Play()
                    collapseButton.Text = "+"
                    contentFrame.Visible = false
                else
                    contentFrame.Visible = true
                    local tween = TweenService:Create(mainFrame,
                        TweenInfo.new(0.3, Enum.EasingStyle.Quad), {
                        Size = expandedSize
                    })
                    tween:Play()
                    collapseButton.Text = "−"
                end
            end)

            -- ตัวอักษรอ่านง่ายบนพื้นโปร่งใส + ปุ่มมีขอบดำ
            for _, d in ipairs(mainFrame:GetDescendants()) do
                if d:IsA("TextLabel") or d:IsA("TextButton") or d:IsA("TextBox") then
                    d.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
                    d.TextStrokeTransparency = 0.55
                    if d.TextColor3.R < 0.7 and d.TextColor3.G < 0.7 then d.TextColor3 = Color3.fromRGB(235, 235, 235) end
                end
            end
            for _, b in ipairs({ applyButton, resetButton, inputBox }) do
                local st = Instance.new("UIStroke")
                st.Color = Color3.fromRGB(0, 0, 0)
                st.Thickness = 1.5
                st.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
                st.Parent = b
            end
            applySensitivity(currentSensitivity, false)

            return screenGui
        end

        local gui = createGUI()
            TS.Gui = gui

        if not cameraHooked then
            spawn(function()
                wait(1)
                local notification = Instance.new("TextLabel")
                notification.Text = "Failed"
                notification.Size = UDim2.new(0, 250, 0, 30)
                notification.Position = UDim2.new(0.5, -125, 0, 200)
                notification.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
                notification.TextColor3 = Color3.fromRGB(255, 200, 100)
                notification.Font = Enum.Font.SourceSans
                notification.TextSize = 14
                notification.BorderSizePixel = 0
                notification.Parent = gui

                local notifCorner = Instance.new("UICorner")
                notifCorner.CornerRadius = UDim.new(0, 6)
                notifCorner.Parent = notification

                wait(2)
                notification:Destroy()
            end)
        end
    end
    local tsToggle = Tabs.Extension:AddToggle("TouchSensitivity", {
        Title = "Touch Sensitivity",
        Description = "Camera sensitivity slider for touch screens (drag the title bar to move; saved to TouchSensitivity/settings.txt).",
        Default = false,
    })
    tsToggle:OnChanged(function(State)
        TS.Enabled = State and true or false
        if State then
            if not TS.Started then
                local ok, err = pcall(launch)
                if not ok then
                    TS.Started = false
                    BolongCompat:Notify({ Title = "Touch Sensitivity", Content = "Failed: " .. tostring(err), Duration = 4 })
                end
            elseif TS.Gui and TS.Gui.Parent then
                TS.Gui.Enabled = true
            end
        elseif TS.Gui and TS.Gui.Parent then
            TS.Gui.Enabled = false
        end
    end)
end
Tabs.AutoFarm:AddSection("Auto Farm")
    -- ----- AFK Farm: บินวนรอบแพดเดิม พร้อมแพดย่อย 6 มุม -----
    ;(function()
        local O = { On = false, Radius = 100, Until = 0, Angle = 0, Pads = {} }
        DFunctions.Orbit = O
        local center = Vector3.new(1131, 1015, 2222) -- จุดเดียวกับ AFKFarmPad
        local function clearPads()
            for _, p in ipairs(O.Pads) do p:Destroy() end
            O.Pads = {}
        end
        local function placePads()
            for i = 1, 6 do
                local p = O.Pads[i]
                if not p or not p.Parent then
                    p = Instance.new("Part")
                    p.Name = "AFKOrbitPad"
                    p.Size = Vector3.new(20, 1, 20)
                    p.Anchored = true
                    p.Parent = workspace
                    O.Pads[i] = p
                end
                local a = (i - 1) * math.pi / 3
                p.CFrame = CFrame.new(center + Vector3.new(math.cos(a), 0, math.sin(a)) * O.Radius)
            end
        end
        O.SetPads = function(state)
            if state then placePads() else clearPads() end
        end
        RunService.Heartbeat:Connect(function(dt)
            if not O.On or DFunctions.ChasingNPC or os.clock() > O.Until then return end
            local ch = LocalPlayer.Character
            local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
            if not hrp then return end
            O.Angle = (O.Angle + dt * (O.Speed or 60) / O.Radius) % (math.pi * 2)
            local out = Vector3.new(math.cos(O.Angle), 0, math.sin(O.Angle))
            local pos = center + out * O.Radius + Vector3.new(0, 8, 0)
            hrp.AssemblyLinearVelocity = Vector3.zero
            hrp.CFrame = CFrame.lookAt(pos, pos + Vector3.new(-out.Z, 0, out.X))
        end)
        Tabs.AutoFarm:AddSlider("AFKOrbitSpeed", { Title = "Circle Speed", Min = 30, Max = 300, Default = 60, Increment = 5, Rounding = 0, Numeric = true, Callback = function(Value)
            O.Speed = math.clamp(tonumber(Value) or 60, 30, 300)
        end })
        Tabs.AutoFarm:AddSlider("AFKOrbitRadius", { Title = "Circle Radius", Min = 50, Max = 250, Default = 100, Increment = 5, Rounding = 0, Numeric = true, Callback = function(Value)
            O.Radius = math.clamp(tonumber(Value) or 100, 50, 250)
            if O.On then placePads() end
        end })
    end)()
-- ----- Auto Farm: Normal / Event ใช้การบินวนแบบเดียวกัน -----
;(function()
    local on, run, mode = false, 0, "Normal"
    local function apply()
        run = run + 1
        local mine = run
        DConfiguration.AutoFarm.AFKFarm = on and mode == "Normal"
        DConfiguration.AutoFarm.FarmTickets = on and mode == "Event"
        DConfiguration.AutoFarm.SkipBoosts = true -- เก็บเฉพาะ ticket ของอีเวนต์
        DFunctions.Orbit.On = on
        DFunctions.Orbit.SetPads(on)
        if not on then return end
        task.spawn(function()
            while on and run == mine do
                local ok, err = pcall(function()
                    if DFunctions.ChasingNPC then return end
                    local opt = Options and Options.AutoFarmMode
                    local value = opt and opt.Value
                    if value ~= nil then
                        local now = (type(value) == "table" and (value[1] == "Event" or value.Event)) or value == "Event" or value == 2
                        mode = now and "Event" or "Normal"
                        DConfiguration.AutoFarm.SkipBoosts = true
                    end
                    if mode == "Event" then
                        -- เจอ ticket = ไปเก็บทันที, ไม่เจอ = กลับมาบินวน
                        DFunctions.Orbit.Until = 0
                        DFunctions.TicketsFarming()
                    else
                        DFunctions.AFKFarming()
                    end
                end)
                task.wait()
            end
        end)
    end
    Tabs.AutoFarm:AddToggle("AFKFarm", { Title = "Auto Farm", Default = false }):OnChanged(function(State)
        on = State and true or false
        apply()
    end)
    local function readMode(v)
        if type(v) == "table" then v = v[1] or v.Value or (v.Event and "Event") or "Normal" end
        return (v == 2 or tostring(v) == "Event") and "Event" or "Normal"
    end
    local typeDrop = Tabs.AutoFarm:AddDropdown("AutoFarmMode", { Title = "Auto Farm Type", Values = { "Normal", "Event" }, Multi = false, Default = "Normal" })
    typeDrop:OnChanged(function(Value)
        mode = readMode(Value)
        if on then apply() end
    end)
    pcall(function() typeDrop:SetValue("Normal") end) -- ให้ UI ขึ้น Normal ตั้งแต่แรก
end)()

-- ----- Anti-AFK (ย้ายมาจาก Remove Functions) -----
;(function()
    local conn
    local toggle = Tabs.AutoFarm:AddToggle("AntiAfk", {Title = "Anti-AFK", Default = false })
    toggle:OnChanged(function(State)
        if State == false then
            if conn then conn:Disconnect() conn = nil end
            return
        end
        if conn then return end
        local vu = game:GetService("VirtualUser")
        conn = LocalPlayer.Idled:Connect(function()
            vu:CaptureController()
            vu:ClickButton2(Vector2.new())
        end)
    end)
    pcall(function() Options.AntiAfk:SetValue(true) end)
end)()

-- ----- Auto Catch Events NPC: วาร์ปไปจับ NPC ที่วิ่งถือของ -----
;(function()
    local Players = game:GetService("Players")
    local C = { On = false, Run = 0, Done = setmetatable({}, { __mode = "k" }) }

    local function containers()
        local list, g = {}, workspace:FindFirstChild("Game")
        local function add(f) if f then list[#list + 1] = f end end
        add(workspace:FindFirstChild("NPCs"))
        add(workspace:FindFirstChild("Players"))
        if g then add(g:FindFirstChild("NPCs")) add(g:FindFirstChild("Players")) add(g:FindFirstChild("Effects")) end
        add(workspace:FindFirstChild("Effects"))
        return list
    end
    local function isEventNPC(m)
        if not m:IsA("Model") or not m:FindFirstChild("HumanoidRootPart") then return false end
        if Players:GetPlayerFromCharacter(m) or Players:FindFirstChild(m.Name) then return false end
        if m:GetAttribute("Team") == "Nextbot" then return false end
        local cur = m.Parent
        while cur and cur ~= workspace do
            if cur.Name == "Tickets" or cur.Name == "Rigs" then return false end
            cur = cur.Parent
        end
        return true
    end
    local function findNPC(from)
        local best, bestDist
        for _, folder in ipairs(containers()) do
            for _, m in ipairs(folder:GetDescendants()) do
                if isEventNPC(m) and (not C.Done[m] or os.clock() - C.Done[m] > 8) then
                    local d = (m.HumanoidRootPart.Position - from).Magnitude
                    if not bestDist or d < bestDist then best, bestDist = m, d end
                end
            end
        end
        return best
    end
    -- ----- จอยเสมือน: ป้อนทิศ "ดันไปข้างหน้า" เข้าระบบควบคุมโดยตรง ไม่แตะหน้าจอ -----
    local VJ = { Down = false, Undo = {}, Gui = nil }
    local function setStick(down)
        if down == VJ.Down then return end
        VJ.Down = down
        for _, undo in ipairs(VJ.Undo) do pcall(undo) end
        VJ.Undo = {}
        if VJ.Gui then VJ.Gui:Destroy() VJ.Gui = nil end
        if not down then return end

        local ok, err = pcall(function()
            local controls = require(LocalPlayer.PlayerScripts:WaitForChild("PlayerModule", 2)):GetControls()
            local forward = Vector3.new(0, 0, -1) -- ข้างหน้าตามกล้อง
            local function override(tbl)
                if type(tbl) ~= "table" then return end
                local old = rawget(tbl, "GetMoveVector")
                rawset(tbl, "GetMoveVector", function() return forward end)
                VJ.Undo[#VJ.Undo + 1] = function() rawset(tbl, "GetMoveVector", old) end
            end
            override(controls)
            override(controls.activeController)
        end)

        local RS = game:GetService("RunService")
        RS:BindToRenderStep("EvadeHubVirtualStick", Enum.RenderPriority.Input.Value + 1, function()
            LocalPlayer:Move(Vector3.new(0, 0, -1), true)
        end)
        VJ.Undo[#VJ.Undo + 1] = function()
            RS:UnbindFromRenderStep("EvadeHubVirtualStick")
            LocalPlayer:Move(Vector3.zero, true)
        end

        -- วงจอยให้เห็นว่ากำลังดันอยู่ (แสดงผลอย่างเดียว)
        local gui = Instance.new("ScreenGui")
        gui.Name = "EvadeHubVirtualStick"
        gui.ResetOnSpawn = false
        local function circle(size, pos, alpha, parent)
            local f = Instance.new("Frame")
            f.AnchorPoint = Vector2.new(0.5, 0.5)
            f.Size = UDim2.fromOffset(size, size)
            f.Position = pos
            f.BackgroundTransparency = alpha
            f.BackgroundColor3 = Color3.new(1, 1, 1)
            f.Active = false
            f.Parent = parent
            Instance.new("UICorner", f).CornerRadius = UDim.new(1, 0)
            return f
        end
        local base = circle(100, UDim2.fromScale(0.16, 0.66), 0.8, gui)
        circle(44, UDim2.fromScale(0.5, 0.15), 0.3, base)
        gui.Parent = LocalPlayer.PlayerGui
        VJ.Gui = gui
    end
    local function catch(npc, run)
        -- เกาะทุกเฟรมและดักหน้าตามทิศที่ NPC วิ่ง จนกว่าจะหายไปหรือครบ 6 วิ
        local RS = game:GetService("RunService")
        local started = os.clock()
        local born = started
        local lastPrompt, lastPos, vel = 0, nil, Vector3.zero
        while C.On and C.Run == run and npc.Parent and os.clock() - started < 6 do
            local dt = RS.Heartbeat:Wait()
            local ch = LocalPlayer.Character
            local root = ch and ch:FindFirstChild("HumanoidRootPart")
            local target = npc:FindFirstChild("UpperTorso") or npc:FindFirstChild("Torso") or npc:FindFirstChild("HumanoidRootPart") -- เล็งลำตัว
            if not root or not target then break end
            if lastPos and dt > 0 then
                local now = (target.Position - lastPos) / dt
                if now.Magnitude < 200 then vel = vel:Lerp(now, 0.4) end
            end
            lastPos = target.Position
            -- NPC ลอย/กระโดด/ตก: รออยู่บนพื้นใต้ตัวมัน แล้วพุ่งชนตอนมันลงถึงพื้น
            local rp = RaycastParams.new()
            rp.FilterType = Enum.RaycastFilterType.Exclude
            rp.FilterDescendantsInstances = { npc, ch }
            local floor = workspace:Raycast(npc.HumanoidRootPart.Position, Vector3.new(0, -60, 0), rp)
            local airborne = not floor or floor.Distance > 4.5 or math.abs(vel.Y) > 6
            if airborne and floor and os.clock() - born < 15 then
                setStick(false)
                started = os.clock() -- ยังไม่นับเวลาไล่ระหว่างรอ
                root.CFrame = CFrame.new(floor.Position + Vector3.new(0, 3, 0))
                root.AssemblyLinearVelocity = Vector3.zero
                continue
            end
            -- วิ่งชนทะลุตัว NPC จากด้านหลัง วนซ้ำทุก 0.2 วิ (ไม่ดักหน้า)
            local flat = Vector3.new(vel.X, 0, vel.Z)
            local dir
            if flat.Magnitude > 2 then
                dir = flat.Unit
            else
                local l = target.CFrame.LookVector
                dir = Vector3.new(l.X, 0, l.Z).Unit
            end
            local sweep = -2 + 3 * ((os.clock() % 0.25) / 0.25) -- จากหลัง 2 studs ทะลุลำตัวไป 1 stud
            local pos = target.Position + vel * 0.05 + dir * sweep
            root.CFrame = CFrame.lookAt(pos, pos + dir)
            root.AssemblyLinearVelocity = vel + dir * 20
            -- หันกล้องตามทิศไล่ จอยดันไปข้างหน้า = วิ่งเข้าหา NPC
            local cam = workspace.CurrentCamera
            cam.CFrame = CFrame.lookAt(pos - dir * 10 + Vector3.new(0, 4, 0), pos)
            setStick(true)
            local hum = ch:FindFirstChildOfClass("Humanoid")
            if hum then hum:Move(dir, false) end
            if type(firetouchinterest) == "function" then
                for _, name in ipairs({ "HumanoidRootPart", "UpperTorso", "Torso" }) do
                    local mine = ch:FindFirstChild(name)
                    if mine then
                        pcall(firetouchinterest, mine, target, 0)
                        pcall(firetouchinterest, mine, target, 1)
                    end
                end
                pcall(firetouchinterest, root, target, 0)
                pcall(firetouchinterest, root, target, 1)
            end
            if type(fireproximityprompt) == "function" and os.clock() - lastPrompt > 0.15 then
                lastPrompt = os.clock()
                for _, d in ipairs(npc:GetDescendants()) do
                    if d:IsA("ProximityPrompt") then pcall(fireproximityprompt, d) end
                end
            end
        end
        C.Done[npc] = os.clock()
    end

    Tabs.AutoFarm:AddToggle("AutoCatchEventNPC", {Title = "Auto Catch Events NPC", Description = "Teleports to the running event NPC to collect its Tokens", Default = false }):OnChanged(function(State)
        C.On = State and true or false
        C.Run = C.Run + 1
        local run = C.Run
        if not C.On then return end
        task.spawn(function()
            while C.On and C.Run == run do
                local ch = LocalPlayer.Character
                local root = ch and ch:FindFirstChild("HumanoidRootPart")
                local npc = root and findNPC(root.Position)
                if npc then
                    local back = root.CFrame
                    DFunctions.ChasingNPC = true -- ให้ Auto Farm หยุดรอ
                    local ok, err = pcall(catch, npc, run)
                    setStick(false) -- ปล่อยจอยเสมอ
                    DFunctions.ChasingNPC = false
                    local r2 = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
                    if r2 and C.Run == run then r2.CFrame = back end
                end
                task.wait(0.5)
            end
        end)
    end)
end)()

Tabs.AutoFarm:AddSection("Purchase Automations")
local Toggle = Tabs.AutoFarm:AddToggle("AutoBuy", {Title = "Auto Purchase Selected Item", Default = false })
Toggle:OnChanged(function(State)
    DConfiguration.AutoFarm.PurchaseAutomations.Enabled = State
    if State then
        DConfiguration.AutoFarm.PurchaseAutomations.LastBuy = tick()
        DConfiguration.AutoFarm.PurchaseAutomations.Connection = RunService.Heartbeat:Connect(function()
            if not DConfiguration.AutoFarm.PurchaseAutomations.Enabled then return end
            if tick() - (DConfiguration.AutoFarm.PurchaseAutomations.LastBuy or 0) >= 4 then
                DFunctions.BuyItem()
                DConfiguration.AutoFarm.PurchaseAutomations.LastBuy = tick()
            end
        end)
    else
        if DConfiguration.AutoFarm.PurchaseAutomations.Connection then
            DConfiguration.AutoFarm.PurchaseAutomations.Connection:Disconnect()
            DConfiguration.AutoFarm.PurchaseAutomations.Connection = nil
        end
    end
end)
local Dropdown = Tabs.AutoFarm:AddDropdown("SelectedItem", {
    Title = "Select Item",
    Values = ShopItemNames,
    Multi = false,
    Default = 1,
})
Dropdown:OnChanged(function(Value)
    DConfiguration.AutoFarm.PurchaseAutomations.Selected = Value
end)
Tabs.AutoFarm:AddInput("PurchaseAmount", {
    Title = "Purchase Amount",
    Default = "1",
    Placeholder = "1",
    Numeric = true,
    Finished = false,
    Callback = function(Value)
        DConfiguration.AutoFarm.PurchaseAutomations.Amount = tonumber(Value) or 1
    end,
})
Tabs.AutoFarm:AddSection("VIP Maps & Automations")
local AutoVote = {
    Enabled = false,
    Map = 1,
    Mode = 1,
    Connections = { Map = nil, Mode = nil }
}
local function getVotePopup()
    local playerGui = LocalPlayer:FindFirstChild("PlayerGui")
    if not playerGui then return nil end
    local shared = playerGui:FindFirstChild("Shared")
    if shared then
        local popups = shared:FindFirstChild("Popups")
        if popups then
            local voteActive = popups:FindFirstChild("VoteActive")
            if voteActive and voteActive.Visible then return voteActive end
            local vote = popups:FindFirstChild("Vote")
            if vote and vote.Visible then return vote end
        end
    end
    return nil
end
local function fireVoteServer(mapNumber)
    if not getVotePopup() then return end
    local voteEvent = DFunctions.FindRemote("Vote")
    if voteEvent and voteEvent:IsA("RemoteEvent") then
        voteEvent:FireServer(mapNumber)
    end
end
local function fireVoteMode(modeNumber)
    if not getVotePopup() then return end
    local voteEvent = DFunctions.FindRemote("Vote")
    if voteEvent and voteEvent:IsA("RemoteEvent") then
        voteEvent:FireServer(modeNumber, true)
    end
end
local function StartAutoVoteMap()
    if AutoVote.Connections.Map then AutoVote.Connections.Map:Disconnect() end
    local lastVoteAttempt = 0
    AutoVote.Connections.Map = RunService.Heartbeat:Connect(function()
        local now = os.clock()
        if now - lastVoteAttempt < 0.35 then return end
        lastVoteAttempt = now
        fireVoteServer(AutoVote.Map)
    end)
end
local function StopAutoVoteMap()
    if AutoVote.Connections.Map then
        AutoVote.Connections.Map:Disconnect()
        AutoVote.Connections.Map = nil
    end
end
local function StartAutoVoteMode()
    if AutoVote.Connections.Mode then AutoVote.Connections.Mode:Disconnect() end
    local lastVoteAttempt = 0
    AutoVote.Connections.Mode = RunService.Heartbeat:Connect(function()
        local now = os.clock()
        if now - lastVoteAttempt < 0.35 then return end
        lastVoteAttempt = now
        fireVoteMode(AutoVote.Mode)
    end)
end
local function StopAutoVoteMode()
    if AutoVote.Connections.Mode then
        AutoVote.Connections.Mode:Disconnect()
        AutoVote.Connections.Mode = nil
    end
end
local Toggle = Tabs.AutoFarm:AddToggle("AutoVoteMap", {Title = "Auto Vote Map", Default = false })
Toggle:OnChanged(function(State)
    if State then StartAutoVoteMap() else StopAutoVoteMap() end
end)
local Dropdown = Tabs.AutoFarm:AddDropdown("MapSection", {
    Title = "Map Section",
    Values = {"Map 1", "Map 2", "Map 3", "Map 4"},
    Multi = false,
    Default = 1,
})
Dropdown:OnChanged(function(Value)
    local num = tonumber(tostring(Value):match("%d+")) or 1
    AutoVote.Map = num
    DConfiguration.AutoFarm.VIPAutomations.MapSection = num
end)
local Toggle = Tabs.AutoFarm:AddToggle("AutoVoteMode", {Title = "Auto Vote Mode", Default = false })
Toggle:OnChanged(function(State)
    if State then StartAutoVoteMode() else StopAutoVoteMode() end
end)
local Dropdown = Tabs.AutoFarm:AddDropdown("GamemodeSection", {
    Title = "Gamemode Section",
    Values = {"Mode 1", "Mode 2", "Mode 3", "Mode 4"},
    Multi = false,
    Default = 1,
})
Dropdown:OnChanged(function(Value)
    local num = tonumber(tostring(Value):match("%d+")) or 1
    AutoVote.Mode = num
    DConfiguration.AutoFarm.VIPAutomations.GamemodeSection = num
end)
Tabs.AutoFarm:AddParagraph({Title = " ", Content = ""})
Tabs.AutoFarm:AddInput("MapInput", {
    Title = "Map Input",
    Default = "DesertBus",
    Placeholder = "DesertBus",
    Numeric = false,
    Finished = false,
    Description = "NO SPACE NEEDED",
    Callback = function(Value)
        DConfiguration.AutoFarm.VIPAutomations.MapInput = Value
    end
})
local Toggle = Tabs.AutoFarm:AddToggle("AutoSetMap", {Title = "Auto Set Map", Default = false })
Toggle:OnChanged(function(State)
    DConfiguration.AutoFarm.VIPAutomations.AutoMap = State
    if State then
        DConfiguration.AutoFarm.VIPAutomations.LastMapSet = DConfiguration.AutoFarm.VIPAutomations.LastMapSet or tick()
    end
end)
Tabs.AutoFarm:AddInput("SpecialRoundInput", {
    Title = "Special Round Input",
    Default = "Plushie Hell",
    Placeholder = "Plushie Hell",
    Numeric = false,
    Finished = false,
    Callback = function(Value)
        DConfiguration.AutoFarm.VIPAutomations.SpecialRoundInput = Value
    end
})
local Toggle = Tabs.AutoFarm:AddToggle("AutoSetSpecialRound", {Title = "Auto Set Special Round", Default = false })
Toggle:OnChanged(function(State)
    DConfiguration.AutoFarm.VIPAutomations.AutoSpecialRound = State
    if State then
        DConfiguration.AutoFarm.VIPAutomations.LastSRSet = DConfiguration.AutoFarm.VIPAutomations.LastSRSet or tick()
    end
end)
Tabs.AutoFarm:AddInput("TimerInput", {
    Title = "Timer Input",
    Default = "180",
    Placeholder = "180",
    Numeric = false,
    Finished = false,
    Callback = function(Value)
        DConfiguration.AutoFarm.VIPAutomations.TimerInput = Value
    end
})
local Dropdown = Tabs.AutoFarm:AddDropdown("TimerRoundState", {
    Title = "Auto Timer Round State",
    Values = {"Round Started", "Intermission", "All"},
    Multi = false,
    Default = 1,
})
Dropdown:OnChanged(function(Value)
    local num = tonumber(tostring(Value):match("%d+")) or 1
    if Value == "Round Started" then num = 1
    elseif Value == "Intermission" then num = 2
    elseif Value == "All" then num = 3 end
    DConfiguration.AutoFarm.VIPAutomations.TimerRoundState = num
end)
local Toggle = Tabs.AutoFarm:AddToggle("AutoSetTimer", {Title = "Auto Set Timer", Default = false })
Toggle:OnChanged(function(State)
    DConfiguration.AutoFarm.VIPAutomations.AutoTimer = State
    if State then
        DConfiguration.AutoFarm.VIPAutomations.LastTimerSet = DConfiguration.AutoFarm.VIPAutomations.LastTimerSet or tick()
    end
end)
pcall(function()
    if DConfiguration.AutoFarm.VIPAutomations.MapConn then
        DConfiguration.AutoFarm.VIPAutomations.MapConn:Disconnect()
        DConfiguration.AutoFarm.VIPAutomations.MapConn = nil
    end
end)
pcall(function()
    if DConfiguration.AutoFarm.VIPAutomations.SRConn then
        DConfiguration.AutoFarm.VIPAutomations.SRConn:Disconnect()
        DConfiguration.AutoFarm.VIPAutomations.SRConn = nil
    end
end)
pcall(function()
    if DConfiguration.AutoFarm.VIPAutomations.TimerConn then
        DConfiguration.AutoFarm.VIPAutomations.TimerConn:Disconnect()
        DConfiguration.AutoFarm.VIPAutomations.TimerConn = nil
    end
end)
if DConfiguration.AutoFarm.VIPAutomations.VIPConn then
    pcall(function() DConfiguration.AutoFarm.VIPAutomations.VIPConn:Disconnect() end)
    DConfiguration.AutoFarm.VIPAutomations.VIPConn = nil
end
local vipAutomationLastCheck = 0
DConfiguration.AutoFarm.VIPAutomations.VIPConn = RunService.Heartbeat:Connect(function()
    local now = os.clock()
    if now - vipAutomationLastCheck < 0.25 then return end
    vipAutomationLastCheck = now
    local VIP = DConfiguration.AutoFarm.VIPAutomations
    local svc = ServerStateRegistryService
    if not svc then return end
    local function getState(key)
        if svc.Registry then
            return svc.Registry[key]
        end
        return nil
    end
    local function normalize(str)
        return tostring(str or ""):gsub("%s+", ""):lower()
    end
    local function getMapDisplayName(moduleName)
        local mapsFolder = ReplicatedStorage:FindFirstChild("Info") and ReplicatedStorage.Info:FindFirstChild("Maps")
        if not mapsFolder then return nil end
        local mod = mapsFolder:FindFirstChild(moduleName)
        if mod and mod:IsA("ModuleScript") then
            local ok, data = pcall(require, mod)
            if ok and data and data.Name then
                return data.Name
            end
        end
        return nil
    end
    local function getMapModuleName(displayName)
        local mapsFolder = ReplicatedStorage:FindFirstChild("Info") and ReplicatedStorage.Info:FindFirstChild("Maps")
        if not mapsFolder then return nil end
        for _, mod in ipairs(mapsFolder:GetChildren()) do
            if mod:IsA("ModuleScript") then
                local ok, data = pcall(require, mod)
                if ok and data and data.Name then
                    if normalize(data.Name) == normalize(displayName) then
                        return mod.Name
                    end
                end
            end
        end
        return nil
    end
    local function getSpecialRoundDisplayName(moduleName)
        local srFolder = ReplicatedStorage:FindFirstChild("Info") and ReplicatedStorage.Info:FindFirstChild("SpecialRounds")
        if not srFolder then return nil end
        local mod = srFolder:FindFirstChild(moduleName)
        if mod and mod:IsA("ModuleScript") then
            local ok, data = pcall(require, mod)
            if ok and data and data.Name then
                return data.Name
            end
        end
        return nil
    end
    local function getSpecialRoundModuleName(displayName)
        local srFolder = ReplicatedStorage:FindFirstChild("Info") and ReplicatedStorage.Info:FindFirstChild("SpecialRounds")
        if not srFolder then return nil end
        for _, mod in ipairs(srFolder:GetChildren()) do
            if mod:IsA("ModuleScript") then
                local ok, data = pcall(require, mod)
                if ok and data and data.Name then
                    if normalize(data.Name) == normalize(displayName) then
                        return mod.Name
                    end
                end
            end
        end
        return nil
    end
    if VIP.AutoMap and VIP.MapInput and VIP.MapInput ~= "" then
        if tick() - (VIP.LastMapSet or 0) >= 1 then
            local current = getState("Map")
            local desired = VIP.MapInput
            local match = false
            local nc = normalize(current)
            local nd = normalize(desired)
            if nc == nd then
                match = true
            else
                local display = getMapDisplayName(desired)
                if display and normalize(display) == nc then
                    match = true
                end
                local moduleName = getMapModuleName(desired)
                if moduleName and normalize(moduleName) == nc then
                    match = true
                end
            end
            if not match then
                local isLoading = getState("MapLoading")
                if type(isLoading) == "string" then
                    else
                    DFunctions.AdminCommand("!Map " .. desired)
                    VIP.LastMapSet = tick()
                end
            end
        end
    end
    if VIP.AutoSpecialRound and VIP.SpecialRoundInput and VIP.SpecialRoundInput ~= "" then
        if tick() - (VIP.LastSRSet or 0) >= 1 then
            local current = getState("SpecialRound")
            local desired = VIP.SpecialRoundInput
            local match = false
            local nc = normalize(current)
            local nd = normalize(desired)
            if nc == nd then
                match = true
            else
                local display = getSpecialRoundDisplayName(desired)
                if display and normalize(display) == nc then
                    match = true
                end
                local moduleName = getSpecialRoundModuleName(desired)
                if moduleName and normalize(moduleName) == nc then
                    match = true
                end
            end
            if not match then
                DFunctions.AdminCommand("!SpecialRound " .. desired)
                VIP.LastSRSet = tick()
                end
        end
    end
    local isVoting = getState("Voting")
    if isVoting == true and VIP.MapInput and VIP.MapInput ~= "" then
        if tick() - (VIP.LastVotingFire or 0) >= 3 then
            DFunctions.AdminCommand("!Time 1")
            DFunctions.AdminCommand("!Map " .. VIP.MapInput)
            VIP.LastVotingFire = tick()
            end
    end
    if VIP.AutoTimer and VIP.TimerInput and VIP.TimerInput ~= "" then
        if tick() - (VIP.LastTimerSet or 0) >= 3 then
            local roundStatus = getState("RoundStatus")
            local roundState = VIP.TimerRoundState or 1
            local shouldFire = false
            if roundState == 1 and roundStatus == 2 then
                shouldFire = true
            elseif roundState == 2 and roundStatus ~= 2 then
                shouldFire = true
            elseif roundState == 3 then
                shouldFire = true
            end
            if shouldFire then
                local current = getState("Time")
                local desiredNum = tonumber(VIP.TimerInput)
                if desiredNum and (current == nil or current ~= desiredNum) then
                    DFunctions.AdminCommand("!Time " .. tostring(desiredNum))
                    VIP.LastTimerSet = tick()
                end
            end
        end
    end
end)
wait(Duration)
wait(Duration)
Tabs.Misc:AddSection("Strafe Acceleration")
Tabs.Misc:AddInput("PlayerStrafeAcceleration", {
    Title = "Player Strafe Acceleration",
    Description = "Change how fast you move sideways in the air.",
    Default = "310",
    Placeholder = "Number",
    Numeric = false,
    Finished = false,
    Callback = function(Value)
        local n = tonumber(Value) or 310
        DConfiguration.Misc.PlayerAdjustment.Update.AirStrafe = n
        DConfiguration.Misc.PlayerAdjustment.Saved.AirStrafe = n
        DFunctions.setTAirStrafe(n)
    end
})
pcall(function() Options.PlayerStrafeAcceleration:SetValue("310") end)
Tabs.Misc:AddInput("PlayerJump", {
    Title = "Player Jump",
    Description = "Change how high your character jumps.",
    Default = "3",
    Placeholder = "Jump Number",
    Numeric = false,
    Finished = false,
    Callback = function(Value)
        local n = tonumber(Value) or 3
        DConfiguration.Misc.PlayerAdjustment.Update.JumpHeight = n
        DConfiguration.Misc.PlayerAdjustment.Saved.JumpHeight = n
        DFunctions.setTJump(n)
    end
})
Tabs.Misc:AddInput("PlayerJumpAcce", {
    Title = "Player Jump Acceleration",
    Description = "Your speed increases when you jump.",
    Default = "1.45",
    Placeholder = "Jump Acceleration Number",
    Numeric = false,
    Finished = false,
    Callback = function(Value)
        local n = tonumber(Value) or 1.45
        DConfiguration.Misc.PlayerAdjustment.Update.JumpAcceleration = n
        DConfiguration.Misc.PlayerAdjustment.Saved.JumpAcceleration = n
        DFunctions.setTJumpAcceleration(n)
    end
})
Tabs.Misc:AddInput("PlayerJumpCap", {
    Title = "Player Jump Cap",
    Description = "Allows air jumping.",
    Default = "1",
    Placeholder = "Jump Cap Number",
    Numeric = false,
    Finished = false,
    Callback = function(Value)
        local n = tonumber(Value) or 1
        DConfiguration.Misc.PlayerAdjustment.Update.JumpCap = n
        DConfiguration.Misc.PlayerAdjustment.Saved.JumpCap = n
        DFunctions.setTJumpCap(n)
    end
})
Tabs.Misc:AddInput("PlayerSpeed", {
    Title = "Player Speed",
    Description = "Change how fast your character moves.",
    Default = "1500",
    Placeholder = "Speed Number",
    Numeric = false,
    Finished = false,
    Callback = function(Value)
        local n = tonumber(Value) or 1500
        DConfiguration.Misc.PlayerAdjustment.Update.Speed = n
        DConfiguration.Misc.PlayerAdjustment.Saved.Speed = n
        DFunctions.setTSpeed(n)
    end
})



task.spawn(function()
    local RunService = game:GetService("RunService")
    local ReplicatedStorage = game:GetService("ReplicatedStorage")
    local Players = game:GetService("Players")
    local LocalPlayer = Players.LocalPlayer

    local function applyStrafeSettings()
        local savedAirStrafe = DConfiguration.Misc.PlayerAdjustment.Saved.AirStrafe or 310
        if type(DFunctions.MovementValueSet) == "function" then
            pcall(function()
                DFunctions.MovementValueSet("AirStrafeAcceleration", savedAirStrafe)
            end)
        end
    end

    task.spawn(function()
        pcall(function()
            local inputService = ReplicatedStorage.Services.Client.InputService
            local getInteract = inputService and inputService:FindFirstChild("GetInteractType")
            if getInteract and typeof(getInteract.Invoke) == "function" then
                getInteract:GetPropertyChangedSignal("Parent"):Connect(function()
                    task.wait(0.3)
                    applyStrafeSettings()
                end)
            end
        end)
    end)

    LocalPlayer.CharacterAdded:Connect(function(newCharacter)
        newCharacter:WaitForChild("HumanoidRootPart", 5)
        task.wait(0.5)
        applyStrafeSettings()
    end)

    while task.wait(2) do
        pcall(applyStrafeSettings)
    end
end)




task.spawn(function()
    local ReplicatedStorage = game:GetService("ReplicatedStorage")
    local Players = game:GetService("Players")
    local LocalPlayer = Players.LocalPlayer

    local function applyJumpAccelerationSettings()
        local savedJumpAccel = DConfiguration.Misc.PlayerAdjustment.Saved.JumpAcceleration or 1.45
        if type(DFunctions.MovementValueSet) == "function" then
            pcall(function()
                DFunctions.MovementValueSet("JumpSpeedMultiplier", savedJumpAccel)
            end)
        end
    end

    task.spawn(function()
        pcall(function()
            local inputService = ReplicatedStorage.Services.Client.InputService
            local getInteract = inputService and inputService:FindFirstChild("GetInteractType")
            if getInteract and typeof(getInteract.Invoke) == "function" then
                getInteract:GetPropertyChangedSignal("Parent"):Connect(function()
                    task.wait(0.3)
                    applyJumpAccelerationSettings()
                end)
            end
        end)
    end)

    LocalPlayer.CharacterAdded:Connect(function(newCharacter)
        newCharacter:WaitForChild("HumanoidRootPart", 5)
        task.wait(0.5)
        applyJumpAccelerationSettings()
    end)

    while task.wait(2) do
        pcall(applyJumpAccelerationSettings)
    end
end)

Tabs.Misc:AddSection("Lag Switchs")
local Toggle = Tabs.Misc:AddToggle("LagSwitch", {Title = "Lag Switch (Button)", Default = false})
Toggle:OnChanged(function(State)
    if State then
        DFunctions.CreateButton("LagSwitchButton", "Start Lag", 0.15 + DConfiguration.Settings.GuiScale.LagSwitch, 0.1 + DConfiguration.Settings.GuiScale.LagSwitch, function(btn)
            task.spawn(function()
                DFunctions.StartLag(DConfiguration.Misc.Utilities.LagSwitch.MSDelay)
            end)
            btn.Text = "..."
            wait(0.1)
            btn.Text = "Start Lag"
        end)
    else
        DFunctions.DestroyButton("LagSwitchButton")
    end
end)
local Keybind = Tabs.Misc:AddKeybind("LagSwitchKey", {
    Title = "Lag Switch Keybind",
    Mode = "Toggle",
    Default = "H",
    Callback = function()
        task.spawn(function()
            DFunctions.StartLag(DConfiguration.Misc.Utilities.LagSwitch.MSDelay)
        end)
    end,
})
Tabs.Misc:AddInput("LagSwitchButtonSize", {
    Title = "Lag Switch Gui Size",
    Default = tostring(DConfiguration.Settings.GuiScale.LagSwitch),
    Placeholder = "0",
    Numeric = true,
    Finished = false,
    Callback = function(Value)
        local num = tonumber(Value)
        if num then
            DConfiguration.Settings.GuiScale.LagSwitch = num * 0.01
        else
            DConfiguration.Settings.GuiScale.LagSwitch = 0
        end
        DFunctions.UpdateButton("LagSwitchButton", 0.15 + DConfiguration.Settings.GuiScale.LagSwitch, 0.1 + DConfiguration.Settings.GuiScale.LagSwitch)
    end
})
Tabs.Misc:AddInput("DelayMS", {
    Title = "Delay MS",
    Default = "200",
    Placeholder = "Value",
    Numeric = false,
    Finished = false,
    Callback = function(Value)
        DConfiguration.Misc.Utilities.LagSwitch.MSDelay = tonumber(Value) or 200
    end
})
local Dropdown = Tabs.Misc:AddDropdown("LagMode", {
    Title = "Lag Mode",
    Values = {"Normal", "Demon", "Fastflags"},
    Multi = false,
    Default = 2,
})
Dropdown:OnChanged(function(Value)
    if type(Value) == "number" then Value = ({"Normal", "Demon", "Fastflags"})[Value] or "Demon" end
    DConfiguration.Misc.Utilities.LagSwitch.Mode = (Value == "Fastflags") and "FastFlag" or Value
end)
pcall(function() Dropdown:SetValue("Demon") end)
Tabs.Misc:AddParagraph({Title = " ", Content = ""})
Tabs.Misc:AddSection("Gravity & Bounce Modify")
local Toggle = Tabs.Misc:AddToggle("AdjustBounce", {Title = "Modify Bounce", Default = false })
Toggle:OnChanged(function(State)
    DConfiguration.Misc.Utilities.BounceModification.Enabled = State and true or false
    DFunctions.SetLoop("Bounce", State, DFunctions.BounceFunction)
end)
local Toggle = Tabs.Misc:AddToggle("SuperBounce", {Title = "Super Bounce", Default = false})
Toggle:OnChanged(function(State)
    if State then
        DFunctions.CreateButton("SuperBounceButton", "Super Bounce", 0.1 + DConfiguration.Settings.GuiScale.SuperBounce, 0.1 + DConfiguration.Settings.GuiScale.SuperBounce, function(btn)
            DFunctions.SuperBounce()
            btn.Text = "..."
            wait(0.1)
            btn.Text = "Super Bounce"
        end)
    else
        DFunctions.DestroyButton("SuperBounceButton")
    end
end)
Tabs.Misc:AddInput("PlayerBounce", {
    Title = "Player Bounce",
    Default = "80",
    Placeholder = "Bounce Number",
    Numeric = false,
    Finished = false,
    Callback = function(Value)
        DConfiguration.Misc.Utilities.BounceModification.DefaultBounce = tonumber(Value) or 80
    end
})
Tabs.Misc:AddInput("EmoteBounce", {
    Title = "Emote Bounce",
    Default = "120",
    Placeholder = "Bounce Number",
    Numeric = false,
    Finished = false,
    Callback = function(Value)
        DConfiguration.Misc.Utilities.BounceModification.EmoteBounce = tonumber(Value) or 120
    end
})
Tabs.Misc:AddParagraph({Title = " ", Content = ""})
Tabs.Misc:AddSection("Edge Trimp")
local Toggle = Tabs.Misc:AddToggle("AdjustEdgeTrimp", {Title = "Modify Edge Trimp", Default = false })
Toggle:OnChanged(function(State)
    DConfiguration.Misc.Utilities.EdgeTrimpModification.Enabled = State and true or false
    DFunctions.SetLoop("EdgeTrimp", State, DFunctions.ModifyEdgeTrimp)
end)
Tabs.Misc:AddInput("EdgeTrimpHeight", {
    Title = "Height Multiplier",
    Default = "1.5",
    Placeholder = "Number",
    Numeric = false,
    Finished = false,
    Callback = function(Value)
        DConfiguration.Misc.Utilities.EdgeTrimpModification.HeightMultiplier = tonumber(Value) or 1.5
    end
})
Tabs.Misc:AddInput("DownThreshold", {
    Title = "Falling Threshold",
    Default = "4.5",
    Placeholder = "Number",
    Numeric = false,
    Finished = false,
    Callback = function(Value)
        DConfiguration.Misc.Utilities.EdgeTrimpModification.DownThreshold = tonumber(Value) or 4.5
    end
})
Tabs.Misc:AddSection("Fullbright")
do
    local FB = { On = false, Strength = 50, NoFog = true, Conn = nil, Orig = nil }
    DFunctions.Fullbright = FB
    local Lighting = game:GetService("Lighting")
    local function lerp(a, b, t) return a + (b - a) * t end
    local function apply()
        local t = math.clamp(FB.Strength / 100, 0, 1)
        -- ค่ากลางๆ: สว่างพอเห็นชัด ไม่โอเวอร์จนภาพขาว และไม่มืดจนมองไม่เห็น
        local a = math.floor(lerp(85, 170, t))
        local amb = Color3.fromRGB(a, a, a)
        local out = Color3.fromRGB(math.min(a + 12, 190), math.min(a + 12, 190), math.min(a + 12, 190))
        if Lighting.Ambient ~= amb then Lighting.Ambient = amb end
        if Lighting.OutdoorAmbient ~= out then Lighting.OutdoorAmbient = out end
        local br = math.clamp(math.max(FB.Orig.Brightness, lerp(1.4, 2.6, t)), 0, 3)
        if math.abs(Lighting.Brightness - br) > 0.01 then Lighting.Brightness = br end
        if FB.NoFog then
            if Lighting.FogEnd < 100000 then Lighting.FogEnd = 100000 end
            local atm = Lighting:FindFirstChildOfClass("Atmosphere")
            if atm and atm.Density > 0.05 then atm.Density = 0.05 end
        end
    end
    local function stop()
        if FB.Conn then FB.Conn:Disconnect() FB.Conn = nil end
        local o = FB.Orig
        if o then
            pcall(function()
                Lighting.Ambient, Lighting.OutdoorAmbient = o.Ambient, o.OutdoorAmbient
                Lighting.Brightness, Lighting.FogEnd = o.Brightness, o.FogEnd
            end)
            FB.Orig = nil
        end
    end
    local fbToggle = Tabs.Misc:AddToggle("Fullbright", {
        Title = "Fullbright",
        Description = "Balanced brightness (not too bright, not too dark). Re-applied every frame so the map can't reset it. Turn off to restore the map's lighting.",
        Default = false,
    })
    fbToggle:OnChanged(function(State)
        FB.On = State and true or false
        stop()
        if State then
            FB.Orig = { Ambient = Lighting.Ambient, OutdoorAmbient = Lighting.OutdoorAmbient,
                Brightness = Lighting.Brightness, FogEnd = Lighting.FogEnd }
            FB.Conn = RunService.RenderStepped:Connect(function()
                if FB.On and FB.Orig then pcall(apply) end
            end)
        end
    end)
    Tabs.Misc:AddSlider("FullbrightStrength", {
        Title = "Fullbright Strength",
        Description = "50 = balanced",
        Min = 0,
        Max = 100,
        Default = 50,
        Increment = 1,
        Numeric = true,
        Callback = function(v) FB.Strength = tonumber(v) or 50 end
    })
    local fogToggle = Tabs.Misc:AddToggle("FullbrightNoFog", {
        Title = "Fullbright: Remove Fog",
        Default = true,
    })
    fogToggle:OnChanged(function(v) FB.NoFog = v and true or false end)
end
Tabs.Misc:AddSection("Items spawner")
do
    local PD = { Hooked = false, OrigSetTerm = nil, ToolIDs = {}, ToolSelected = {}, SpawnedTools = {}, RealTools = nil }
    DFunctions.ItemSpawn = PD
    local function getLocalChar()
        local ok, c = pcall(function()
            return require(ReplicatedStorage.Services.Asset.CharacterService):GetLocalCharacter()
        end)
        return ok and c or nil
    end
    local function merge(list)
        local out = type(list) == "table" and table.clone(list) or {}
        local seen = {}
        for _, v in ipairs(out) do seen[v] = true end
        for _, v in ipairs(PD.SpawnedTools) do
            if not seen[v] then seen[v] = true out[#out + 1] = v end
        end
        return out
    end
    local function write(char, value)
        local setTerm = PD.OrigSetTerm or require(ReplicatedStorage.Objects.Game.Character.DataRegistry).SetTerm
        setTerm(char.DataRegistry, "Tools", value)
    end
    local function installHook()
        if PD.Hooked then return false end
        if PD.OrigSetTerm then PD.Hooked = true return true end
        local reg = require(ReplicatedStorage.Objects.Game.Character.DataRegistry)
        PD.OrigSetTerm = hookfunction(reg.SetTerm, function(self, name, value)
            if PD.Hooked and name == "Tools" then
                local parent = rawget(self, "Parent")
                if type(parent) == "table" and parent.Local then
                    if type(value) == "table" then PD.RealTools = table.clone(value) end
                    value = merge(value)
                end
            end
            return PD.OrigSetTerm(self, name, value)
        end)
        PD.Hooked = true
        return true
    end
    local function buildList()
        local names = {}
        table.clear(PD.ToolIDs)
        local folder = ReplicatedStorage:FindFirstChild("Tools")
        local idOwner = {}
        if folder then
            for _, child in ipairs(folder:GetChildren()) do
                if child:IsA("ModuleScript") then
                    local attrId = child:GetAttribute("ID")
                    -- ถ้าโมดูลเก็บ ID ของตัวเองไว้ ใช้ค่านั้นก่อน (กัน attribute ไม่ตรงกับที่เกมใช้จริง)
                    local modId
                    local okM, mod = pcall(require, child)
                    if okM and type(mod) == "table" then
                        modId = mod.ID or mod.Id or mod.ToolID or mod.ToolId
                    end
                    local id = (type(modId) == "number" or type(modId) == "string") and modId or attrId
                    if id ~= nil then
                        idOwner[id] = idOwner[id] or child.Name
                        PD.ToolIDs[child.Name] = id
                        names[#names + 1] = child.Name
                    end
                end
            end
        end
        table.sort(names)
        return names
    end
    local function picked(value)
        local list = {}
        if type(value) == "table" then
            for k, v in pairs(value) do
                if type(k) == "number" and type(v) == "string" then list[#list + 1] = v
                elseif type(k) == "string" and v then list[#list + 1] = k end
            end
        end
        PD.ToolSelected = list
    end
    local function apply()
        local char = getLocalChar()
        if not char or not char.DataRegistry then return end
        table.clear(PD.SpawnedTools)
        for _, name in ipairs(PD.ToolSelected) do
            if PD.ToolIDs[name] then PD.SpawnedTools[#PD.SpawnedTools + 1] = PD.ToolIDs[name] end
        end
        if #PD.SpawnedTools == 0 and not PD.RealTools then return end
        installHook()
        if not PD.RealTools then
            local ok, cur = pcall(function() return char.DataRegistry:Get("Tools") end)
            PD.RealTools = table.clone(ok and type(cur) == "table" and cur or {})
        end
        write(char, merge(PD.RealTools))
    end
    local function reset()
        local char = getLocalChar()
        local real = PD.RealTools
        table.clear(PD.SpawnedTools)
        PD.RealTools = nil
        PD.Hooked = false
        local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
        if hum then pcall(function() hum:UnequipTools() end) end
        task.wait(0.15)
        if char and char.DataRegistry and type(real) == "table" then
            pcall(write, char, table.clone(real))
        end
    end
    local toolDropdown = Tabs.Misc:AddDropdown("ToolSpawnDropdown", {
        Title = "Tools",
        Description = "Select tools to spawn",
        Values = buildList(),
        Multi = true,
        Default = {},
        Callback = function(value) picked(value) end,
    })
    Tabs.Misc:AddButton({
        Title = "Refresh Tools",
        Description = "Reloads the tool list",
        Callback = function()
            local list = buildList()
            local real = toolDropdown and toolDropdown._real
            if real and type(real.SetValues) == "function" then
                pcall(function() real:SetValues(list) end)
            end
        end,
    })
    Tabs.Misc:AddButton({
        Title = "Spawn Tools",
        Description = "Adds the selected tools to your hotbar",
        Callback = function() pcall(apply) end,
    })
    Tabs.Misc:AddButton({
        Title = "Reset Hotbar",
        Description = "Removes the spawned items from your hand",
        Callback = function() task.spawn(function() pcall(reset) end) end,
    })
end
Tabs.Misc:AddSection("Stretch Camera")
do
    local RunSvc = game:GetService("RunService")
    local stretchX, stretchY = 0.80, 0.80
    local function bindStretch(on)
        pcall(function() RunSvc:UnbindFromRenderStep("EvadeStretchCam") end)
        if not on then return end
        RunSvc:BindToRenderStep("EvadeStretchCam", Enum.RenderPriority.Camera.Value + 1, function()
            local cam = workspace.CurrentCamera
            if cam then
                cam.CFrame = cam.CFrame * CFrame.new(0, 0, 0, stretchX, 0, 0, 0, stretchY, 0, 0, 0, 1)
            end
        end)
    end
    local stretchToggle = Tabs.Misc:AddToggle("StretchCam", {Title = "Stretch Cam", Default = false })
    stretchToggle:OnChanged(function(State) bindStretch(State) end)
    Tabs.Misc:AddInput("StretchCamX", {
        Title = "Stretch X",
        Description = "0.1 - 2 (1 = normal)",
        Default = "0.8", Placeholder = "Number", Numeric = false, Finished = false,
        Callback = function(Value) stretchX = math.clamp(tonumber(Value) or 0.8, 0.1, 2) end
    })
    Tabs.Misc:AddInput("StretchCamY", {
        Title = "Stretch Y",
        Description = "0.1 - 2 (1 = normal)",
        Default = "0.8", Placeholder = "Number", Numeric = false, Finished = false,
        Callback = function(Value) stretchY = math.clamp(tonumber(Value) or 0.8, 0.1, 2) end
    })
end

Tabs.Misc:AddSection("MiniMap")
do
    local UIS = game:GetService("UserInputService")
    local RunSvc = game:GetService("RunService")
    local COL_BOT = Color3.fromRGB(255, 60, 60)
    local COL_PLR = Color3.fromRGB(70, 230, 120)
    local COL_DWN = Color3.fromRGB(255, 214, 40)
    local MM = {
        On = false, Size = 170, Range = 400, Rotate = true,
        Pos = UDim2.new(0.5, -85, 0, 70),
        Gui = nil, Root = nil, Dots = {}, Conns = {}, Label = nil, Grip = nil, Acc = 0,
    }

    local function teardown()
        for _, c in ipairs(MM.Conns) do pcall(function() c:Disconnect() end) end
        MM.Conns = {}
        if MM.Gui then pcall(function() MM.Gui:Destroy() end) end
        MM.Gui, MM.Root, MM.Dots, MM.Label, MM.Grip = nil, nil, {}, nil, nil
    end

    local function getDot(i)
        local d = MM.Dots[i]
        if d and d.Parent then return d end
        d = Instance.new("Frame")
        d.Size = UDim2.fromOffset(8, 8)
        d.AnchorPoint = Vector2.new(0.5, 0.5)
        d.BorderSizePixel = 0
        d.ZIndex = 4
        local c = Instance.new("UICorner")
        c.CornerRadius = UDim.new(1, 0)
        c.Parent = d
        d.Parent = MM.Root
        MM.Dots[i] = d
        return d
    end

    local function isMouseOrTouch(input)
        return input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch
    end

    local function build()
        teardown()
        local gui = Instance.new("ScreenGui")
        gui.Name = "EvadeMinimapGui"
        gui.ResetOnSpawn = false
        gui.IgnoreGuiInset = true
        gui.DisplayOrder = 50
        local okParent = pcall(function() gui.Parent = (gethui and gethui()) or game:GetService("CoreGui") end)
        if not okParent or not gui.Parent then gui.Parent = LocalPlayer:WaitForChild("PlayerGui") end

        local root = Instance.new("Frame")
        root.Name = "Map"
        root.Size = UDim2.fromOffset(MM.Size, MM.Size)
        root.Position = MM.Pos
        root.BackgroundColor3 = Color3.fromRGB(38, 33, 28)
        root.BackgroundTransparency = 0.12
        root.BorderSizePixel = 0
        root.Active = true
        root.Parent = gui
        local corner = Instance.new("UICorner")
        corner.CornerRadius = UDim.new(1, 0)
        corner.Parent = root
        local stroke = Instance.new("UIStroke")
        stroke.Color = Color3.fromRGB(196, 170, 160)
        stroke.Thickness = 2
        stroke.Transparency = 0.15
        stroke.Parent = root

        for _, f in ipairs({ 0.34, 0.68 }) do
            local ring = Instance.new("Frame")
            ring.AnchorPoint = Vector2.new(0.5, 0.5)
            ring.Position = UDim2.fromScale(0.5, 0.5)
            ring.Size = UDim2.fromScale(f, f)
            ring.BackgroundTransparency = 1
            ring.ZIndex = 2
            local rc = Instance.new("UICorner")
            rc.CornerRadius = UDim.new(1, 0)
            rc.Parent = ring
            local rs = Instance.new("UIStroke")
            rs.Color = Color3.fromRGB(200, 190, 175)
            rs.Thickness = 1
            rs.Transparency = 0.75
            rs.Parent = ring
            ring.Parent = root
        end

        local me = Instance.new("TextLabel")
        me.AnchorPoint = Vector2.new(0.5, 0.5)
        me.Position = UDim2.fromScale(0.5, 0.5)
        me.Size = UDim2.fromOffset(14, 14)
        me.BackgroundTransparency = 1
        me.Text = "▲"
        me.TextColor3 = Color3.fromRGB(255, 255, 255)
        me.TextSize = 12
        me.ZIndex = 6
        me.Parent = root

        local label = Instance.new("TextLabel")
        label.Name = "Studs"
        label.AnchorPoint = Vector2.new(0.5, 1)
        label.Position = UDim2.new(0.5, 0, 1, -10)
        label.Size = UDim2.new(0.7, 0, 0, 16)
        label.BackgroundTransparency = 1
        label.Font = Enum.Font.GothamMedium
        label.TextSize = 12
        label.TextColor3 = Color3.fromRGB(205, 195, 185)
        label.Text = "-- studs"
        label.ZIndex = 6
        label.Parent = root

        local grip = Instance.new("TextButton")
        grip.Name = "Grip"
        grip.AnchorPoint = Vector2.new(0.5, 0.5)
        grip.Position = UDim2.fromScale(0.85, 0.85)
        grip.Size = UDim2.fromOffset(22, 22)
        grip.BackgroundColor3 = Color3.fromRGB(120, 105, 95)
        grip.BackgroundTransparency = 0.35
        grip.Text = "⇲"
        grip.TextColor3 = Color3.fromRGB(255, 255, 255)
        grip.TextSize = 14
        grip.AutoButtonColor = false
        grip.Active = true
        grip.ZIndex = 7
        local gc = Instance.new("UICorner")
        gc.CornerRadius = UDim.new(1, 0)
        gc.Parent = grip
        grip.Parent = root

        MM.Gui, MM.Root, MM.Label, MM.Grip = gui, root, label, grip

        -- ลากเพื่อย้าย
        local dragging, dragStart, startPos, dragInput = false, nil, nil, nil
        root.InputBegan:Connect(function(input)
            if not isMouseOrTouch(input) then return end
            local gp, gs, p = grip.AbsolutePosition, grip.AbsoluteSize, input.Position
            if p.X >= gp.X and p.X <= gp.X + gs.X and p.Y >= gp.Y and p.Y <= gp.Y + gs.Y then return end
            dragging, dragStart, startPos = true, input.Position, root.Position
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then dragging = false end
            end)
        end)
        root.InputChanged:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
                dragInput = input
            end
        end)

        -- ลากมุมเพื่อปรับขนาด
        local resizing, rStart, rSize, rInput = false, nil, nil, nil
        grip.InputBegan:Connect(function(input)
            if not isMouseOrTouch(input) then return end
            resizing, rStart, rSize = true, input.Position, MM.Size
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then resizing = false end
            end)
        end)
        grip.InputChanged:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
                rInput = input
            end
        end)

        MM.Conns[#MM.Conns + 1] = UIS.InputChanged:Connect(function(input)
            if dragging and input == dragInput then
                local d = input.Position - dragStart
                root.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
                MM.Pos = root.Position
            elseif resizing and input == rInput then
                local d = input.Position - rStart
                MM.Size = math.clamp(math.floor(rSize + (d.X + d.Y) * 0.5), 100, 450)
                root.Size = UDim2.fromOffset(MM.Size, MM.Size)
            end
        end)

        MM.Conns[#MM.Conns + 1] = RunSvc.Heartbeat:Connect(function(dt)
            MM.Acc = MM.Acc + dt
            if MM.Acc < 0.05 then return end
            MM.Acc = 0
            local char = LocalPlayer.Character
            local myRoot = char and char:FindFirstChild("HumanoidRootPart")
            local cam = workspace.CurrentCamera
            if not myRoot or not cam then return end

            local myPos = myRoot.Position
            local radius = MM.Size * 0.5 - 7
            local scale = radius / MM.Range
            local look = cam.CFrame.LookVector
            local fx, fz = look.X, look.Z
            local fl = math.sqrt(fx * fx + fz * fz)
            if fl < 0.001 or not MM.Rotate then fx, fz, fl = 0, -1, 1 end
            fx, fz = fx / fl, fz / fl

            local used = 0
            local nearest = nil
            local function plot(pos, color)
                used = used + 1
                local d = getDot(used)
                local dx, dz = pos.X - myPos.X, pos.Z - myPos.Z
                local sx = dx * (-fz) + dz * fx
                local sy = dx * fx + dz * fz
                local dist2d = math.sqrt(sx * sx + sy * sy)
                local outside = dist2d > MM.Range
                if outside then
                    local k = MM.Range / dist2d
                    sx, sy = sx * k, sy * k
                end
                d.BackgroundColor3 = color
                d.BackgroundTransparency = outside and 0.55 or 0
                d.Size = outside and UDim2.fromOffset(6, 6) or UDim2.fromOffset(8, 8)
                d.Position = UDim2.new(0.5, sx * scale, 0.5, -sy * scale)
                d.Visible = true
            end

            local folder = workspace:FindFirstChild("Players")
            if folder then
                for _, v in ipairs(folder:GetChildren()) do
                    if v:GetAttribute("Team") == "Nextbot" then
                        local hrp = v:FindFirstChild("HumanoidRootPart")
                        if hrp then
                            plot(hrp.Position, COL_BOT)
                            local dd = (hrp.Position - myPos).Magnitude
                            if not nearest or dd < nearest then nearest = dd end
                        end
                    end
                end
            end
            for _, plr in ipairs(Players:GetPlayers()) do
                if plr ~= LocalPlayer then
                    local pc = plr.Character
                    local pr = pc and pc:FindFirstChild("HumanoidRootPart")
                    if pr and pc:GetAttribute("Team") ~= "Nextbot" then
                        plot(pr.Position, isDownedTarget(plr) and COL_DWN or COL_PLR)
                    end
                end
            end
            for i = used + 1, #MM.Dots do
                if MM.Dots[i] then MM.Dots[i].Visible = false end
            end

            if nearest then
                label.Text = string.format("%d studs", math.floor(nearest + 0.5))
                label.TextColor3 = nearest < 80 and Color3.fromRGB(255, 110, 110) or Color3.fromRGB(205, 195, 185)
            else
                label.Text = "-- studs"
                label.TextColor3 = Color3.fromRGB(205, 195, 185)
            end
        end)
    end

    local mmToggle = Tabs.Misc:AddToggle("MinimapToggle", {Title = "Minimap", Default = false })
    mmToggle:OnChanged(function(State)
        MM.On = State
        if State then build() else teardown() end
    end)
    Tabs.Misc:AddInput("MinimapSize", {
        Title = "Minimap Size",
        Description = "Pixels (100 - 450). You can also drag the corner handle on the map.",
        Default = "170", Placeholder = "Number", Numeric = false, Finished = false,
        Callback = function(Value)
            MM.Size = math.clamp(tonumber(Value) or 170, 100, 450)
            if MM.Root then MM.Root.Size = UDim2.fromOffset(MM.Size, MM.Size) end
        end
    })
    Tabs.Misc:AddInput("MinimapRange", {
        Title = "Minimap Range (studs)",
        Description = "How far the map sees. Dots beyond it stick to the edge.",
        Default = "400", Placeholder = "Number", Numeric = false, Finished = false,
        Callback = function(Value) MM.Range = math.clamp(tonumber(Value) or 400, 50, 3000) end
    })
    local mmRotate = Tabs.Misc:AddToggle("MinimapRotate", {Title = "Minimap Rotate With Camera", Default = true })
    mmRotate:OnChanged(function(State) MM.Rotate = State end)
    Tabs.Misc:AddButton({
        Title = "Reset Minimap Position",
        Description = "Moves the minimap back to the top center.",
        Callback = function()
            MM.Pos = UDim2.new(0.5, -math.floor(MM.Size / 2), 0, 70)
            if MM.Root then MM.Root.Position = MM.Pos end
        end
    })
end

Tabs.Misc:AddSection("Client Stats Ui")
local StatsPanelToggle = Tabs.Misc:AddToggle("ClientStatsPanel", {
    Title = "FPS / Ping / Client Timer Panel",
    Default = true
})
StatsPanelToggle:OnChanged(function(State)
    if fpsCounter and fpsCounter.Parent then
        fpsCounter.Enabled = State
    end
end)
Tabs.Misc:AddSection("Auto Carry")
do
    local Carry = DConfiguration.Misc.GameAutomation.Carry
    local CarryToggle
    local syncing = false

    local function refreshButton()
        local gui = LocalPlayer.PlayerGui:FindFirstChild("AutoCarryGui")
        local frame = gui and gui:FindFirstChild("AutoCarryGui")
        local btn = frame and (frame:FindFirstChild("ActionButton") or frame:FindFirstChildOfClass("TextButton"))
        if btn then btn.Text = Carry.Enabled and "Auto Carry: ON" or "Auto Carry: OFF" end
    end

    -- จุดเดียวที่เปิด/ปิด Auto Carry: ทั้งสวิตช์ใน panel และปุ่ม GUI เรียกอันนี้ แล้ว sync กัน
    local function setCarry(state)
        state = state and true or false
        if (Carry.Enabled and true or false) ~= state then
            Carry.WhileEmote = true
            if state then DFunctions.StartAutoCarry() else DFunctions.StopAutoCarry() end
        end
        refreshButton()
        if CarryToggle and not syncing then
            syncing = true
            pcall(function() CarryToggle:SetValue(state) end)
            syncing = false
        end
    end

    CarryToggle = Tabs.Misc:AddToggle("AutoCarry", {
        Title = "Auto Carry",
        Description = "Keeps grabbing the nearest carryable player non-stop until you turn it off.",
        Default = false,
    })
    CarryToggle:OnChanged(function(State)
        if syncing then return end
        setCarry(State)
    end)

    local GuiToggle = Tabs.Misc:AddToggle("AutoCarryGuiToggle", {
        Title = "Auto Carry GUI",
        Description = "Shows a floating ON/OFF button for Auto Carry.",
        Default = false,
    })
    GuiToggle:OnChanged(function(State)
        if State then
            DFunctions.CreateButton("AutoCarryGui", Carry.Enabled and "Auto Carry: ON" or "Auto Carry: OFF",
                0.15 + DConfiguration.Settings.GuiScale.AutoCarry, 0.1 + DConfiguration.Settings.GuiScale.AutoCarry,
                function(btn)
                    setCarry(not Carry.Enabled)
                end)
        else
            DFunctions.DestroyButton("AutoCarryGui")
        end
    end)
    Tabs.Misc:AddInput("CarryButtonSize", {
        Title = "Auto Carry Gui Size",
        Default = tostring(DConfiguration.Settings.GuiScale.AutoCarry),
        Placeholder = "0",
        Numeric = true,
        Finished = false,
        Callback = function(Value)
            local num = tonumber(Value)
            if num then
                DConfiguration.Settings.GuiScale.AutoCarry = num * 0.01
            else
                DConfiguration.Settings.GuiScale.AutoCarry = 0
            end
            DFunctions.UpdateButton("AutoCarryGui", 0.15 + DConfiguration.Settings.GuiScale.AutoCarry, 0.1 + DConfiguration.Settings.GuiScale.AutoCarry)
        end
    })
    Tabs.Misc:AddSlider("AutoCarryRange", {
        Title = "Auto Carry Range",
        Description = "Studs. Only downed players that are not ragdolling are grabbed.",
        Min = 5,
        Max = 60,
        Default = 30,
        Increment = 1,
        Numeric = true,
        Callback = function(Value)
            DConfiguration.Misc.GameAutomation.Carry.Range = tonumber(Value) or 30
        end
    })
    Tabs.Misc:AddSlider("AutoCarryGrabDelay", {
        Title = "Grab Delay",
        Description = "Seconds between grab attempts (lower = faster spam).",
        Min = 0.05,
        Max = 1,
        Default = 0.2,
        Increment = 0.05,
        Numeric = true,
        Callback = function(Value)
            DConfiguration.Misc.GameAutomation.Carry.GrabDelay = tonumber(Value) or 0.2
        end
    })
end
Tabs.Technic:AddSection("Recatch")
do
    local Catch = DFunctions.Catch360
    local btnToggle = Tabs.Technic:AddToggle("Catch360Gui", {
        Title = "Recatch Button",
        Description = "Floating button (fixed: width 3.5, time 1.23, drop 3.9). Tap it in mid air: release -> drop down once -> circle once -> re-carry.",
        Default = false,
    })
    btnToggle:OnChanged(function(State)
        if State then
            DFunctions.CreateButton("Catch360Gui", "Start Catch",
                0.15 + DConfiguration.Settings.GuiScale.Catch360, 0.1 + DConfiguration.Settings.GuiScale.Catch360,
                function(btn)
                    local okRun = DFunctions.Catch360Run()
                    if okRun then
                        btn.Text = "Catching.."
                        task.spawn(function()
                            -- รอจนวน+อุ้มจบ (Catch360Active กลับเป็น false) แล้วคืนข้อความเดิม
                            local t0 = os.clock()
                            task.wait(0.2)
                            while DFunctions.Catch360Active and os.clock() - t0 < 15 do task.wait(0.1) end
                            if btn and btn.Parent then btn.Text = "Start Catch" end
                        end)
                    end
                end, true) -- true = ปุ่มเป็นวงกลมตั้งแต่เริ่ม
        else
            DFunctions.DestroyButton("Catch360Gui")
        end
    end)
    Tabs.Technic:AddDropdown("Catch360Shape", { Title = "Catch Shape", Values = { "Circle", "Oval", "Wide", "Teardrop", "Soft Square", "Lean Left", "Lean Right" }, Multi = false, Default = 1 }):OnChanged(function(Value)
        Catch.Shape = Value
    end)
    Tabs.Technic:AddSlider("Catch360GuiSize", {
        Title = "Recatch Gui Size",
        Description = "Resizes the floating Recatch button.",
        Min = 0,
        Max = 100,
        Default = DConfiguration.Settings.GuiScale.Catch360 * 100,
        Numeric = true,
        Callback = function(Value)
            local num = tonumber(Value) or 0
            DConfiguration.Settings.GuiScale.Catch360 = num * 0.01
            DFunctions.UpdateButton("Catch360Gui", 0.15 + DConfiguration.Settings.GuiScale.Catch360, 0.1 + DConfiguration.Settings.GuiScale.Catch360)
        end
    })
    -- (ลบระบบ Auto 360 Run ออกแล้ว) เก็บเฉพาะตัวช่วยปลอมอินพุตจอยไว้ให้ Emote Dash ใช้
    local Run = { Enabled = false }
    -- ปลอมอินพุตจอยสติ๊ก: ให้ระบบเคลื่อนที่ของเกมวิ่งเอง (แอนิเมชันขา/สถานะ Move/ความเร็วจริง)
    -- ผลสแกนพบว่าเกมขับตัวละครผ่าน LinearVelocity "BaseMover" + DataRegistry Velocity (หน่วย = studs x 90)
    -- และ Humanoid WalkSpeed = 0 ดังนั้น Humanoid:Move / ตั้งความเร็ว root อย่างเดียวไม่พอ
    local Spoof = { vec = nil, hooked = false }
    local function ensureSpoof()
        if Spoof.hooked then return end
        local okm, cm = pcall(function()
            return require(LocalPlayer:WaitForChild("PlayerScripts"):WaitForChild("PlayerModule"):WaitForChild("ControlModule"))
        end)
        if not okm or type(cm) ~= "table" then return end
        Spoof.hooked = true
        local origGet = cm.GetMoveVector
        if type(origGet) == "function" then
            cm.GetMoveVector = function(self, ...)
                if Spoof.vec then return Spoof.vec end
                return origGet(self, ...)
            end
        end
        local origMF = rawget(cm, "moveFunction") or cm.moveFunction
        if type(origMF) == "function" then
            cm.moveFunction = function(player, vec, rel)
                if Spoof.vec then
                    cm.moveVector = Spoof.vec
                    return origMF(player, Spoof.vec, true)
                end
                return origMF(player, vec, rel)
            end
        end
    end
    -- แปลงทิศโลก -> เวกเตอร์สัมพัทธ์กล้อง (x = ขวา, z = ถอยหลัง) แบบเดียวกับ ControlModule
    local function worldToMoveVector(dir)
        local cam = Workspace.CurrentCamera
        if not cam then return Vector3.zero end
        local f = Vector3.new(cam.CFrame.LookVector.X, 0, cam.CFrame.LookVector.Z)
        local rt = Vector3.new(cam.CFrame.RightVector.X, 0, cam.CFrame.RightVector.Z)
        if f.Magnitude < 1e-3 or rt.Magnitude < 1e-3 then return Vector3.zero end
        f, rt = f.Unit, rt.Unit
        return Vector3.new(dir:Dot(rt), 0, -dir:Dot(f))
    end

    local function yawOf(cf)
        local l = cf.LookVector
        return math.atan2(-l.X, -l.Z)
    end
    DFunctions.RunKit = { Run = Run, Spoof = Spoof, ensure = ensureSpoof, toMove = worldToMoveVector, yawOf = yawOf }
end
Tabs.Misc:AddSection("Emote Dash")
wait(Duration)
local Toggle = Tabs.Misc:AddToggle("AutoEmote", {Title = "Auto Emote Dash Button", Default = false})
Toggle:OnChanged(function(State)
    if State then
        DFunctions.CreateButton("EmoteDashButton", "Start Emote", 0.15 + DConfiguration.Settings.GuiScale.AutoEmoteDash, 0.1 + DConfiguration.Settings.GuiScale.AutoEmoteDash, function(btn)
            if DFunctions.EmoteHopOn then
                local active = DFunctions.EmoteHopToggle()
                btn.Text = active and "Stop Hop" or "Start Emote"
            else
                DFunctions.SrcEmoteDash()
                btn.Text = "Emoting..."
                task.delay(0.15, function()
                    if btn and btn.Parent then btn.Text = "Start Emote" end
                end)
            end
        end)
    else
        DFunctions.StopAutoEmoteDash()
        DFunctions.DestroyButton("EmoteDashButton")
    end
end)
Tabs.Misc:AddInput("EmoteButtonSize", {
    Title = "Auto Emote Dash Gui Size",
    Default = tostring(DConfiguration.Settings.GuiScale.AutoEmoteDash),
    Placeholder = "0",
    Numeric = true,
    Finished = false,
    Callback = function(Value)
        local num = tonumber(Value)
        if num then
            DConfiguration.Settings.GuiScale.AutoEmoteDash = num * 0.01
        else
            DConfiguration.Settings.GuiScale.AutoEmoteDash = 0
        end
        DFunctions.UpdateButton("EmoteDashButton", 0.15 + DConfiguration.Settings.GuiScale.AutoEmoteDash, 0.1 + DConfiguration.Settings.GuiScale.AutoEmoteDash)
    end
})
local Keybind = Tabs.Misc:AddKeybind("KeyEmoteDash", {
    Title = "Keybind to Emote Dash",
    Mode = "Toggle",
    Default = "RightControl",
    Callback = function(Bool)
        DConfiguration.Misc.GameAutomation.Macro.Keybind = Bool
        if Bool then
            if DFunctions.EmoteHopOn then DFunctions.EmoteHopToggle() else DFunctions.SrcEmoteDash() end
        elseif DFunctions.AutoEmoteDashActive then
            DFunctions.StopAutoEmoteDash()
        end
    end,
})
Tabs.Misc:AddToggle("EmoteHopMode", {
    Title = "Emote Hop (jump spam)",
    Description = "Emote dash + hop on landing without losing speed. Follows ramps (slides down them) and steers through gaps without hitting walls. Press the button again to stop.",
    Default = true,
}):OnChanged(function(v) DFunctions.EmoteHopOn = v and true or false end)
local Dropdown = Tabs.Misc:AddDropdown("CrouchEmoteCategory", {
    Title = "Select Emote Category",
    Values = {"Crouch Emote", "Don't Crouch"},
    Multi = false,
    Default = "Crouch Emote",
})
Dropdown:OnChanged(function(Value)
    DConfiguration.Misc.GameAutomation.Macro.CrouchCategory = Value
end)
local Dropdown = Tabs.Misc:AddDropdown("EmoteID", {
    Title = "Select Emote ID",
    Values = EmoteNames,
    Multi = false,
    Default = 1,
})
Dropdown:OnChanged(function(Value)
    DConfiguration.Misc.GameAutomation.Macro.SelectedEmote = Value
end)

local Toggle = Tabs.Misc:AddToggle("AggressiveEmoteDash", {Title = "Aggressive Emote Dash", Default = false })
Toggle:OnChanged(function(State)
    DConfiguration.Misc.MovementModification.AggressiveEmoteDash.Enabled = State
    DFunctions.AggressiveEmoteDashFunction()
end)
local Dropdown = Tabs.Misc:AddDropdown("AggressiveEmoteType", {
    Title = "Aggressive Emote Type",
    Values = {"Legit", "Blatant"},
    Multi = false,
    Default = 2,
})
Dropdown:OnChanged(function(Value)
    DConfiguration.Misc.MovementModification.AggressiveEmoteDash.Type = Value
    DFunctions.AggressiveEmoteDashFunction()
end)
Tabs.Misc:AddInput("EmoteSpeed", {
    Title = "Aggressive Emote Speed",
    Default = "2000",
    Placeholder = "Emote Speed Number",
    Numeric = false,
    Finished = false,
    Callback = function(Value)
        DConfiguration.Misc.MovementModification.AggressiveEmoteDash.Speed = tonumber(Value) or 2000
        DFunctions.AggressiveEmoteDashFunction()
    end
})
Tabs.Misc:AddInput("CrouchSpeedAgg", {
    Title = "Aggressive Emote Acceleration (Negative Only)",
    Default = "-2",
    Placeholder = "Acceleration Number",
    Numeric = false,
    Finished = false,
    Callback = function(Value)
        DConfiguration.Misc.MovementModification.AggressiveEmoteDash.Acceleration = tonumber(Value) or -2
        DFunctions.AggressiveEmoteDashFunction()
    end
})
-- ===== Hitbox Fence/Cactus =====
-- สร้างกล่อง (Part สี่เหลี่ยม โปร่งใส) ครอบ Fence / Cactus ทั้งชิ้น ให้เหยียบได้
-- แมพหาย -> ลบกล่อง | แมพใหม่ -> สร้างกล่องใหม่ให้อัตโนมัติ
DFunctions.HitboxFC = {
    Enabled = false,
    Size = 2,            -- สตั๊ดที่เพิ่มให้ทุกแกน (0 = เท่าตัวจริง)
    Transparency = 5,    -- สเกล 0-10  (5 = 0.5)
    Colors = {
        Cactus = Color3.fromRGB(255, 240, 150), -- เหลืองอ่อน
        Fence = Color3.fromRGB(205, 85, 85),    -- แดงไม่จัด
    },
    -- ชื่อที่ใช้จับ (ตัวพิมพ์เล็ก, ค้นแบบ "มีคำนี้อยู่ในชื่อ") ถ้าแมพตั้งชื่อต่างไปให้เพิ่มที่นี่
    Patterns = {
        Cactus = { "cactus", "cacti" },
        Fence = { "fence" },
    },
    Tracked = {},
    Pending = {},
    Container = nil,
    AddedConn = nil,
    Token = 0,
}
do
    local HFC = DFunctions.HitboxFC

    function HFC.Classify(inst)
        if not (inst:IsA("Model") or inst:IsA("BasePart")) then return nil end
        local n = string.lower(inst.Name)
        for kind, list in pairs(HFC.Patterns) do
            for _, p in ipairs(list) do
                if string.find(n, p, 1, true) then return kind end
            end
        end
        return nil
    end

    function HFC.IsExcluded(inst)
        if HFC.Container and inst:IsDescendantOf(HFC.Container) then return true end
        local p = inst
        while p and p ~= workspace do
            -- ตัวละครผู้เล่น / NPC (มี Humanoid) ไม่เอา
            if p:IsA("Model") and p:FindFirstChildOfClass("Humanoid") then return true end
            p = p.Parent
        end
        return false
    end

    -- Model ที่เป็น "ที่รวม" (มี Model ชื่อเดียวกันตั้งแต่ 2 ชิ้นข้างใน) ไม่ทำกล่องใหญ่ครอบทั้งแมพ
    function HFC.IsContainer(inst, kind)
        if not inst:IsA("Model") then return false end
        local count = 0
        for _, child in ipairs(inst:GetChildren()) do
            if child:IsA("Model") and HFC.Classify(child) == kind then
                count = count + 1
                if count >= 2 then return true end
            end
        end
        return false
    end

    function HFC.HasOuterOwner(inst, kind)
        local p = inst.Parent
        while p and p ~= workspace do
            if HFC.Classify(p) == kind and not HFC.IsContainer(p, kind) then return true end
            p = p.Parent
        end
        return false
    end

    function HFC.GetBox(inst)
        if inst:IsA("BasePart") then return inst.CFrame, inst.Size end
        local ok, cf, size = pcall(function() return inst:GetBoundingBox() end)
        if ok and cf and size and size.Magnitude > 0.01 then return cf, size end
        return nil
    end

    function HFC.ApplyGeometry(entry, inst)
        local cf, size = HFC.GetBox(inst)
        if not cf then return false end
        local pad = HFC.Size
        local finalSize = Vector3.new(
            math.clamp(size.X + pad, 0.05, 2048),
            math.clamp(size.Y + pad, 0.05, 2048),
            math.clamp(size.Z + pad, 0.05, 2048)
        )
        if entry.LastCF ~= cf or entry.LastSize ~= finalSize then
            entry.Part.Size = finalSize
            entry.Part.CFrame = cf
            entry.LastCF, entry.LastSize = cf, finalSize
        end
        return true
    end

    function HFC.Style(entry)
        entry.Part.Color = HFC.Colors[entry.Kind] or Color3.new(1, 1, 1)
        entry.Part.Transparency = math.clamp(HFC.Transparency / 10, 0, 1)
    end

    function HFC.Remove(inst)
        local entry = HFC.Tracked[inst]
        if entry then
            HFC.Tracked[inst] = nil
            if entry.Part then pcall(function() entry.Part:Destroy() end) end
        end
    end

    function HFC.GetContainer()
        if HFC.Container and HFC.Container.Parent then return HFC.Container end
        local folder = Instance.new("Folder")
        folder.Name = "HitboxFenceCactus"
        folder.Parent = workspace
        HFC.Container = folder
        return folder
    end

    function HFC.Consider(inst)
        if not HFC.Enabled or HFC.Tracked[inst] or not inst.Parent then return end
        if not inst:IsDescendantOf(workspace) then return end
        local kind = HFC.Classify(inst)
        if not kind then return end
        if HFC.IsExcluded(inst) or HFC.IsContainer(inst, kind) or HFC.HasOuterOwner(inst, kind) then return end

        local part = Instance.new("Part")
        part.Name = kind .. "Hitbox"
        part.Anchored = true
        part.CanCollide = true     -- เหยียบ/ยืนบนได้
        part.CanTouch = false      -- ไม่ไปกระตุ้น Touched ของเกม
        part.CanQuery = true
        part.CastShadow = false
        part.Locked = true
        part.Material = Enum.Material.SmoothPlastic
        part.TopSurface = Enum.SurfaceType.Smooth
        part.BottomSurface = Enum.SurfaceType.Smooth
        local entry = { Kind = kind, Part = part }
        if not HFC.ApplyGeometry(entry, inst) then
            part:Destroy()
            return
        end
        HFC.Style(entry)
        part.Parent = HFC.GetContainer()
        -- ถ้าก่อนหน้านี้เคยทำกล่องให้ชิ้นย่อยข้างในไว้ ให้ลบ (ตัวนอกสุดครอบทั้งหมดแทน)
        for other in pairs(HFC.Tracked) do
            if other ~= inst and other:IsDescendantOf(inst) then HFC.Remove(other) end
        end
        HFC.Tracked[inst] = entry
    end

    function HFC.FullScan()
        local gameFolder = workspace:FindFirstChild("Game")
        local root = workspace:FindFirstChild("Map")
            or (gameFolder and gameFolder:FindFirstChild("Map"))
            or gameFolder
            or workspace
        local ok, list = pcall(function() return root:GetDescendants() end)
        if not ok then return end
        for i, inst in ipairs(list) do
            if not HFC.Enabled then return end
            if HFC.Classify(inst) then HFC.Consider(inst) end
            if i % 500 == 0 then task.wait() end
        end
    end

    function HFC.RestyleAll()
        for inst, entry in pairs(HFC.Tracked) do
            HFC.Style(entry)
            HFC.ApplyGeometry(entry, inst)
        end
    end

    function HFC.Clear()
        for inst in pairs(HFC.Tracked) do HFC.Remove(inst) end
        table.clear(HFC.Pending)
        if HFC.Container then
            pcall(function() HFC.Container:Destroy() end)
            HFC.Container = nil
        end
    end

    function HFC.SetEnabled(state)
        state = state and true or false
        if state == HFC.Enabled then return end
        HFC.Enabled = state
        HFC.Reported = false
        HFC.Token = HFC.Token + 1
        if HFC.AddedConn then HFC.AddedConn:Disconnect() HFC.AddedConn = nil end
        if not state then
            HFC.Clear()
            return
        end
        local token = HFC.Token
        -- ของใหม่ที่โผล่เข้ามา (แมพใหม่) -> เข้าคิว รอ 0.3 วิให้โมเดลโหลดครบก่อนวัดขนาด
        HFC.AddedConn = workspace.DescendantAdded:Connect(function(inst)
            if HFC.Enabled and HFC.Classify(inst) then HFC.Pending[inst] = os.clock() end
        end)
        task.spawn(function()
            local lastScan = 0
            while HFC.Enabled and HFC.Token == token do
                local now = os.clock()
                -- 1) ลบกล่องของสิ่งที่หายไปแล้ว (แมพเปลี่ยน) + อัปเดตตำแหน่ง/ขนาดตามของจริง
                for inst, entry in pairs(HFC.Tracked) do
                    if not inst.Parent or not inst:IsDescendantOf(workspace) or not entry.Part.Parent then
                        HFC.Remove(inst)
                    else
                        pcall(HFC.ApplyGeometry, entry, inst)
                    end
                end
                -- 2) ประมวลผลคิวของใหม่
                for inst, t in pairs(HFC.Pending) do
                    if now - t >= 0.3 then
                        HFC.Pending[inst] = nil
                        pcall(HFC.Consider, inst)
                    end
                end
                -- 3) สแกนเต็มทุก 3 วิ กันพลาด (เช่นแมพโหลดทีละส่วน)
                if now - lastScan >= 3 then
                    lastScan = now
                    pcall(HFC.FullScan)
                end
                task.wait(0.5)
            end
        end)
    end
end

Tabs.Misc:AddSection("Expander Hitbox Fence/Cactus")
do
local Toggle = Tabs.Misc:AddToggle("HitboxFenceCactus", {
    Title = "Hitbox Fence/Cactus",
    Description = "Adds a see-through box around every Fence and Cactus so you can stand on it.",
    Default = false,
})
Toggle:OnChanged(function(State)
    DFunctions.HitboxFC.SetEnabled(State)
end)
Tabs.Misc:AddSlider("HitboxFCSize", {
    Title = "Hitbox Size",
    Description = "Extra studs added to the box on every axis (0 = exact size).",
    Min = 0,
    Max = 20,
    Default = 2,
    Increment = 0.5,
    Numeric = true,
    Callback = function(Value)
        DFunctions.HitboxFC.Size = tonumber(Value) or 2
        DFunctions.HitboxFC.RestyleAll()
    end
})
Tabs.Misc:AddSlider("HitboxFCTransparency", {
    Title = "Hitbox Transparency",
    Description = "0 = solid, 10 = invisible. Default 5.",
    Min = 0,
    Max = 10,
    Default = 5,
    Increment = 1,
    Numeric = true,
    Callback = function(Value)
        local v = tonumber(Value)
        if v == nil then v = 5 end
        DFunctions.HitboxFC.Transparency = v
        DFunctions.HitboxFC.RestyleAll()
    end
})
Tabs.Misc:AddColorPicker("HitboxCactusColor", {
    Title = "Cactus Hitbox Color",
    Default = Color3.fromRGB(255, 240, 150),
    Callback = function(Color)
        DFunctions.HitboxFC.Colors.Cactus = Color
        DFunctions.HitboxFC.RestyleAll()
    end
})
Tabs.Misc:AddColorPicker("HitboxFenceColor", {
    Title = "Fence Hitbox Color",
    Default = Color3.fromRGB(205, 85, 85),
    Callback = function(Color)
        DFunctions.HitboxFC.Colors.Fence = Color
        DFunctions.HitboxFC.RestyleAll()
    end
})
end

Tabs.Misc:AddSection("Front Jump")
;(function()
    local YY_FJ_Enabled = false
    getgenv().FrontalJumpSpeed = getgenv().FrontalJumpSpeed or 42
    getgenv().RampMultiplier = getgenv().RampMultiplier or 1.55
    local currentSpeed = getgenv().FrontalJumpSpeed
    local airAccumulator = 0
    local lastTick = tick()
    local wasAir = false
    local activeBV = nil
    local lastJumpTime = tick()
    local jumpInterval = 0.65
    local rampLocked = false
    local _rpFrontal = RaycastParams.new()
    _rpFrontal.FilterType = Enum.RaycastFilterType.Blacklist

    local function ActivateFrontalJump()
        local char = LocalPlayer.Character
        if char then
            local root = char:FindFirstChild("HumanoidRootPart")
            local humanoid = char:FindFirstChild("Humanoid")
            if root and humanoid then
                local humanoidState = humanoid:GetState()
                local isOnGround = (humanoidState == Enum.HumanoidStateType.Landed or humanoidState == Enum.HumanoidStateType.Running)
                if isOnGround then
                    local cam = Workspace.CurrentCamera
                    local lookDir = cam and cam.CFrame.LookVector or root.CFrame.LookVector
                    lookDir = Vector3.new(lookDir.X, 0, lookDir.Z)
                    if lookDir.Magnitude ~= 0 then
                        lookDir = lookDir.Unit
                    end

                    local rayOriginFront = root.Position
                    local rayDirectionFront = lookDir * 10
                    _rpFrontal.FilterDescendantsInstances = {char}
                    local raycastResultFront = Workspace:Raycast(rayOriginFront, rayDirectionFront, _rpFrontal)

                    if raycastResultFront then
                        rampLocked = true
                        humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
                        task.delay(0.1, function()
                            if char and root then
                                local jumpBoost = getgenv().FrontalJumpSpeed * getgenv().RampMultiplier * 0.8
                                pcall(function()
                                    root.AssemblyLinearVelocity = Vector3.new(
                                        root.AssemblyLinearVelocity.X,
                                        jumpBoost,
                                        root.AssemblyLinearVelocity.Z
                                    )
                                end)
                            end
                        end)
                    else
                        if not rampLocked then
                            humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
                        end
                    end
                    lastJumpTime = tick()
                end
            end
        end
    end

    local function applyFrontalJump()
        if not YY_FJ_Enabled then
            if activeBV then pcall(function() activeBV:Destroy() end) end
            activeBV = nil
            return
        end

        local deltaTime = tick() - lastTick
        lastTick = tick()
        local baseSpeed = getgenv().FrontalJumpSpeed

        local char = LocalPlayer.Character
        if char then
            local root = char:FindFirstChild("HumanoidRootPart")
            local humanoid = char:FindFirstChild("Humanoid")

            if root and humanoid then
                local isAir = humanoid.FloorMaterial == Enum.Material.Air
                local humanoidState = humanoid:GetState()
                local isOnGround = (humanoidState == Enum.HumanoidStateType.Landed or humanoidState == Enum.HumanoidStateType.Running) and not isAir

                if wasAir and isOnGround then
                    currentSpeed = baseSpeed
                    airAccumulator = 0
                    rampLocked = false
                end
                wasAir = isAir

                local cam = Workspace.CurrentCamera
                local lookDir = cam and cam.CFrame.LookVector or root.CFrame.LookVector
                lookDir = Vector3.new(lookDir.X, 0, lookDir.Z)
                if lookDir.Magnitude ~= 0 then
                    lookDir = lookDir.Unit
                end

                if isAir then
                    if not activeBV or not activeBV.Parent or activeBV.Parent ~= root then
                        if activeBV then pcall(function() activeBV:Destroy() end) end
                        activeBV = Instance.new("BodyVelocity")
                        activeBV.MaxForce = Vector3.new(4e5, 0, 4e5)
                        activeBV.P = 1250
                        activeBV.Parent = root
                    end
                    activeBV.Velocity = lookDir * currentSpeed
                else
                    airAccumulator = airAccumulator + deltaTime
                    while airAccumulator >= 0.04 do
                        airAccumulator = airAccumulator - 0.04
                        currentSpeed = math.min(baseSpeed + 10, currentSpeed + 0.3)
                    end

                    local impulsePower = currentSpeed
                    local rayOriginFront = root.Position
                    local rayDirectionFront = lookDir * 8
                    _rpFrontal.FilterDescendantsInstances = {char}
                    local raycastResultFront = Workspace:Raycast(rayOriginFront, rayDirectionFront, _rpFrontal)
                    if raycastResultFront then
                        impulsePower = currentSpeed * getgenv().RampMultiplier
                    end

                    if not activeBV or not activeBV.Parent or activeBV.Parent ~= root then
                        if activeBV then pcall(function() activeBV:Destroy() end) end
                        activeBV = Instance.new("BodyVelocity")
                        activeBV.MaxForce = Vector3.new(4e5, 0, 4e5)
                        activeBV.P = 1250
                        activeBV.Parent = root
                    end
                    activeBV.Velocity = lookDir * impulsePower

                    currentSpeed = math.max(baseSpeed, currentSpeed - 2.5 * deltaTime)

                    if tick() - lastJumpTime >= jumpInterval then
                        ActivateFrontalJump()
                    end
                end
            end
        end
    end

    RunService.Heartbeat:Connect(function()
        if YY_FJ_Enabled or activeBV then pcall(applyFrontalJump) end
    end)

    local function setYYFrontJump(state)
        YY_FJ_Enabled = state and true or false
        if YY_FJ_Enabled then
            lastJumpTime = tick()
            currentSpeed = getgenv().FrontalJumpSpeed
            airAccumulator = 0
        else
            if activeBV then pcall(function() activeBV:Destroy() end) end
            activeBV = nil
            currentSpeed = getgenv().FrontalJumpSpeed
        end
    end

    local fjToggle = Tabs.Misc:AddToggle("FrontJump", {Title = "Front Jump", Default = false })
    fjToggle:OnChanged(function(State)
        setYYFrontJump(State)
    end)
    local fjButton = Tabs.Misc:AddToggle("FrontJumpButton", {Title = "Front Jump (Button)", Default = false })
    fjButton:OnChanged(function(State)
        if State then
            DFunctions.CreateButton("FrontJumpGui", YY_FJ_Enabled and "Front Jump: ON" or "Front Jump: OFF", 0.3 + DConfiguration.Settings.GuiScale.FrontJump, 0.25 + DConfiguration.Settings.GuiScale.FrontJump, function(btn)
                setYYFrontJump(not YY_FJ_Enabled)
                btn.Text = YY_FJ_Enabled and "Front Jump: ON" or "Front Jump: OFF"
            end)
        else
            DFunctions.DestroyButton("FrontJumpGui")
        end
    end)
    Tabs.Misc:AddButton({
        Title = "Resize Front Jump Button",
        Description = "Cycles the floating Front Jump button through Small / Medium / Large.",
        Callback = function()
            local sizes = { 0, 0.08, 0.16 }
            local cur = DConfiguration.Settings.GuiScale.FrontJump
            local idx = 1
            for i, s in ipairs(sizes) do if math.abs(s - cur) < 0.001 then idx = i break end end
            idx = (idx % #sizes) + 1
            DConfiguration.Settings.GuiScale.FrontJump = sizes[idx]
            DFunctions.UpdateButton("FrontJumpGui", 0.3 + DConfiguration.Settings.GuiScale.FrontJump, 0.25 + DConfiguration.Settings.GuiScale.FrontJump)
        end
    })
    Tabs.Misc:AddSlider("FrontJumpPower", {
        Title = "Front Speed",
        Description = "Forward speed while Front Jump is enabled.",
        Min = 30,
        Max = 110,
        Default = 42,
        Numeric = true,
        Callback = function(Value)
            local v = tonumber(Value) or 42
            getgenv().FrontalJumpSpeed = v
            currentSpeed = v
        end
    })
    Tabs.Misc:AddSlider("FrontJumpRamp", {
        Title = "Front Ramp",
        Description = "Ramp multiplier while Front Jump is enabled.",
        Min = 0.1,
        Max = 5.0,
        Default = 1.55,
        Numeric = true,
        Callback = function(Value)
            getgenv().RampMultiplier = tonumber(Value) or 1.55
        end
    })
end)()
Tabs.Misc:AddSection("Infinity Slide")
local Toggle = Tabs.Misc:AddToggle("InfiniteSlide", {Title = "Infinity Slide", Default = false })
Toggle:OnChanged(function(State)
    DConfiguration.Misc.MovementModification.SlideModification.Enabled = State
    DFunctions.InfiniteSlideFunction()
end)
local Toggle = Tabs.Misc:AddToggle("InfiniteSlideButton", {Title = "Infinity Slide (Button)", Default = false })
Toggle:OnChanged(function(State)
    if State then
        DFunctions.CreateButton("InfiniteSlideButton", "Infinity Slide: OFF", 0.15 + DConfiguration.Settings.GuiScale.InfiniteSlide, 0.1 + DConfiguration.Settings.GuiScale.InfiniteSlide, function(btn)
            DConfiguration.Misc.MovementModification.SlideModification.FloatingButton = not DConfiguration.Misc.MovementModification.SlideModification.FloatingButton
            btn.Text = DConfiguration.Misc.MovementModification.SlideModification.FloatingButton and "Infinity Slide: ON" or "Infinity Slide: OFF"
            DConfiguration.Misc.MovementModification.SlideModification.Enabled = DConfiguration.Misc.MovementModification.SlideModification.FloatingButton
        end)
    else
        DFunctions.DestroyButton("InfiniteSlideButton")
    end
end)
Tabs.Misc:AddInput("InfiniteSlideButtonSize", {
    Title = "Infinity Slide Gui Size",
    Default = tostring(DConfiguration.Settings.GuiScale.InfiniteSlide),
    Placeholder = "0",
    Numeric = true,
    Finished = false,
    Callback = function(Value)
        local num = tonumber(Value)
        if num then
            DConfiguration.Settings.GuiScale.InfiniteSlide = num * 0.01
        else
            DConfiguration.Settings.GuiScale.InfiniteSlide = 0
        end
        DFunctions.UpdateButton("InfiniteSlideButton", 0.15 + DConfiguration.Settings.GuiScale.InfiniteSlide, 0.1 + DConfiguration.Settings.GuiScale.InfiniteSlide)
    end
})
Tabs.Misc:AddInput("SlideSpeed", {
    Title = "Infinity Slide Speed (Negative Only)",
    Default = "-3",
    Placeholder = "Crouch Speed Number",
    Numeric = false,
    Finished = false,
    Callback = function(Value)
        DConfiguration.Misc.MovementModification.SlideModification.Acceleration = tonumber(Value) or -3
        DFunctions.InfiniteSlideFunction()
    end
})
Tabs.Misc:AddSection("Gravity & Bounce Modify")
local NormalGravity = game.Workspace.Gravity
local Toggle = Tabs.Misc:AddToggle("GravityToggle", {Title = "Gravity Button", Default = false })
Toggle:OnChanged(function(State)
    if State then
        DFunctions.CreateButton("GravityGui", "Gravity: OFF", 0.15 + DConfiguration.Settings.GuiScale.Gravity, 0.1 + DConfiguration.Settings.GuiScale.Gravity, function(btn)
            DConfiguration.Misc.MovementModification.Gravity.FloatingButton = not DConfiguration.Misc.MovementModification.Gravity.FloatingButton
            btn.Text = DConfiguration.Misc.MovementModification.Gravity.FloatingButton and "Gravity: ON" or "Gravity: OFF"
            if DConfiguration.Misc.MovementModification.Gravity.FloatingButton then
                task.spawn(function()
                    while DConfiguration.Misc.MovementModification.Gravity.FloatingButton do
                        workspace.Gravity = DConfiguration.Misc.MovementModification.Gravity.Value
                        task.wait(0.1)
                    end
                    workspace.Gravity = NormalGravity
                end)
            else
                workspace.Gravity = NormalGravity
            end
        end)
    else
        DConfiguration.Misc.MovementModification.Gravity.FloatingButton = false
        workspace.Gravity = NormalGravity
        DFunctions.DestroyButton("GravityGui")
    end
end)
Tabs.Misc:AddInput("GravityButtonSize", {
    Title = "Gravity Gui Size",
    Default = tostring(DConfiguration.Settings.GuiScale.Gravity),
    Placeholder = "0",
    Numeric = true,
    Finished = false,
    Callback = function(Value)
        local num = tonumber(Value)
        if num then
            DConfiguration.Settings.GuiScale.Gravity = num * 0.01
        else
            DConfiguration.Settings.GuiScale.Gravity = 0
        end
        DFunctions.UpdateButton("GravityGui", 0.15 + DConfiguration.Settings.GuiScale.Gravity, 0.1 + DConfiguration.Settings.GuiScale.Gravity)
    end
})
local Keybind = Tabs.Misc:AddKeybind("GravitKey", {
    Title = "Gravity Keybind",
    Mode = "Toggle",
    Default = "J",
    Callback = function(Bool)
        DConfiguration.Misc.MovementModification.Gravity.Keybind = Bool
        if Bool then
            workspace.Gravity = DConfiguration.Misc.MovementModification.Gravity.Value
        else
            workspace.Gravity = NormalGravity
        end
    end,
})
Tabs.Misc:AddInput("GravityAdjust", {
    Title = "Gravity Adjustment",
    Default = "10",
    Placeholder = " Number",
    Numeric = false,
    Finished = false,
    Callback = function(Value)
        DConfiguration.Misc.MovementModification.Gravity.Value = tonumber(Value) or 10
    end
})
Tabs.Misc:AddSection("Auto Jump")
local Toggle = Tabs.Misc:AddToggle("AutoJumpToggle", {Title = "AutoJump", Default = false })
Toggle:OnChanged(function(State)
    DFunctions.ToggleAutoJump(State)
end)
local Toggle = Tabs.Misc:AddToggle("AutoJumpHoldJump", {Title = "AutoJump Hold Jump", Default = false })
Toggle:OnChanged(function(State)
    DFunctions.ToggleAutoJumpHold(State)
end)
local Toggle = Tabs.Misc:AddToggle("ShowAutoJumpButton", {Title = "Show AutoJump Button", Default = false })
Toggle:OnChanged(function(State)
    if State then
        DFunctions.CreateButton("AutoJumpGui", "AutoJump: OFF", 0.15 + DConfiguration.Settings.GuiScale.AutoJump, 0.1 + DConfiguration.Settings.GuiScale.AutoJump, function(btn)
            local on = not DConfiguration.Misc.MovementModification.AutoJump.Enabled
            DFunctions.ToggleAutoJump(on)
            btn.Text = on and "AutoJump: ON" or "AutoJump: OFF"
        end)
    else
        DFunctions.DestroyButton("AutoJumpGui")
    end
end)
local Keybind = Tabs.Misc:AddKeybind("KeybindAutoJump", {
    Title = "Keybind to AutoJump",
    Mode = "Toggle",
    Default = "B",
    Callback = function(Bool)
        DFunctions.ToggleAutoJump(Bool)
    end,
})
Tabs.Misc:AddInput("AutoJumpButtonSize", {
    Title = "AutoJump Gui Size",
    Default = tostring(DConfiguration.Settings.GuiScale.AutoJump),
    Placeholder = "0",
    Numeric = true,
    Finished = false,
    Callback = function(Value)
        local num = tonumber(Value)
        if num then
            DConfiguration.Settings.GuiScale.AutoJump = num * 0.01
        else
            DConfiguration.Settings.GuiScale.AutoJump = 0
        end
        DFunctions.UpdateButton("AutoJumpGui", 0.15 + DConfiguration.Settings.GuiScale.AutoJump, 0.1 + DConfiguration.Settings.GuiScale.AutoJump)
    end
})
local Dropdown = Tabs.Misc:AddDropdown("AutoJumpVersion", {
    Title = "AutoJump Mode",
    Values = {"Acceleration", "No Acceleration"},
    Multi = false,
    Default = 1,
})
Dropdown:OnChanged(function(Value)
    if type(Value) == "number" then Value = ({"Acceleration", "No Acceleration"})[Value] or "Acceleration" end
    DFunctions.SetAccelerationMethod(Value)
end)
pcall(function() Dropdown:SetValue("Acceleration") end)
local Dropdown = Tabs.Misc:AddDropdown("JumpType", {
    Title = "AutoJump Mode",
    Values = {"Simulation", "Realistic"},
    Multi = false,
    Default = 2,
})
Dropdown:OnChanged(function(Value)
    if type(Value) == "number" then Value = ({"Simulation", "Realistic"})[Value] or "Realistic" end
    DConfiguration.Misc.MovementModification.AutoJump.Settings.JumpType = Value
    DFunctions.AutoJumpFunction()
end)
pcall(function() Dropdown:SetValue("Realistic") end)
Tabs.Misc:AddInput("AutoJumpAcceleration", {
    Title = "AutoJump Acceleration (Negative Only)",
    Default = "-1",
    Placeholder = "-1",
    Numeric = false,
    Finished = false,
    Callback = function(Value)
        DConfiguration.Misc.MovementModification.AutoJump.Settings.Acceleration = tonumber(Value) or -1
        DFunctions.AutoJumpFunction()
    end
})
    Tabs.Misc:AddToggle("AutoJumpDelayToggle", { Title = "Jump Delay (Realistic)", Default = false }):OnChanged(function(State)
        DConfiguration.Misc.MovementModification.AutoJump.Settings.DelayEnabled = State and true or false
    end)
    Tabs.Misc:AddSlider("AutoJumpDelay", { Title = "Jump Delay (sec)", Min = 0.1, Max = 2, Default = 0.1, Increment = 0.1, Rounding = 1, Numeric = true, Callback = function(Value)
        DConfiguration.Misc.MovementModification.AutoJump.Settings.JumpDelay = math.clamp(tonumber(Value) or 0.1, 0.1, 2)
    end })
    ;(function()
        local last
        RunService.Heartbeat:Connect(function()
            local reg = ServerStateRegistryService and ServerStateRegistryService.Registry
            local status = reg and reg.RoundStatus
            if status == nil then return end
            local ended = last == 2 and status ~= 2
            last = status
            if not ended then return end
            pcall(function() Options.AutoJumpToggle:SetValue(false) end)
            pcall(function() Options.AutoJumpHoldJump:SetValue(false) end)
            pcall(function() Options.KeybindAutoJump.Toggled = false end)
            DFunctions.ResetAutoJump()
            local gui = LocalPlayer.PlayerGui:FindFirstChild("AutoJumpGui")
            if gui then
                for _, d in ipairs(gui:GetDescendants()) do
                    if d:IsA("TextButton") or d:IsA("TextLabel") then
                        if d.Text == "AutoJump: ON" then d.Text = "AutoJump: OFF" end
                    end
                end
            end
        end)
    end)()
local Toggle = Tabs.Misc:AddToggle("BackwardAutoJump", {Title = "AutoJump Backwards", Default = false })
Toggle:OnChanged(function(State)
    DConfiguration.Misc.MovementModification.AutoJump.Settings.Backwards = State
end)
local Toggle = Tabs.Misc:AddToggle("SpiderHop", {Title = "Spider Hop (Beta)", Default = false })
Toggle:OnChanged(function(State)
    DConfiguration.Misc.MovementModification.AutoJump.Settings.SpiderHop = State
    DFunctions.AutoJumpFunction()
end)
do
    local SHS = DConfiguration.Misc.MovementModification.AutoJump.Settings
    Tabs.Misc:AddInput("SpiderHopMinSpeed", {
        Title = "Spider Hop Min Speed", Default = "60", Placeholder = "60",
        Numeric = false, Finished = false,
        Callback = function(Value) SHS.SpiderMinSpeed = tonumber(Value) or 60 end
    })
    Tabs.Misc:AddInput("SpiderHopDelay", {
        Title = "Spider Hop Delay (sec)", Default = "0.12", Placeholder = "0.12",
        Numeric = false, Finished = false,
        Callback = function(Value) SHS.SpiderDelay = math.clamp(tonumber(Value) or 0.12, 0, 2) end
    })
    Tabs.Misc:AddInput("SpiderHopPower", {
        Title = "Spider Hop Side Power", Default = "30", Placeholder = "30",
        Numeric = false, Finished = false,
        Callback = function(Value) SHS.SpiderPower = math.clamp(tonumber(Value) or 30, 0, 200) end
    })
end
local Toggle = Tabs.Misc:AddToggle("AutoJumpAutoAccelerate", {Title = "Auto Acceleration (Legit)", Default = false })
Toggle:OnChanged(function(State)
    DConfiguration.Misc.MovementModification.AutoJump.Settings.AutoAcceleration.Enabled = State
    DFunctions.AutoJumpFunction()
end)
Tabs.Misc:AddInput("AutoAccelerationMaxAccel", {
    Title = "Max Acceleration",
    Default = "3",
    Placeholder = "3",
    Numeric = false,
    Finished = false,
    Callback = function(Value)
        DConfiguration.Misc.MovementModification.AutoJump.Settings.AutoAcceleration.MaxAccelerate = tonumber(Value) or 3
        DFunctions.AutoJumpFunction()
    end
})
Tabs.Misc:AddInput("AutoAccelerationMinAccel", {
    Title = "Min Acceleration",
    Default = "-1",
    Placeholder = "-1",
    Numeric = false,
    Finished = false,
    Callback = function(Value)
        DConfiguration.Misc.MovementModification.AutoJump.Settings.AutoAcceleration.MinAccelerate = tonumber(Value) or -1
        DFunctions.AutoJumpFunction()
    end
})
Tabs.Misc:AddInput("AutoAccelerationMaxSpeed", {
    Title = "Max Speed",
    Default = "70",
    Placeholder = "70",
    Numeric = false,
    Finished = false,
    Callback = function(Value)
        DConfiguration.Misc.MovementModification.AutoJump.Settings.AutoAcceleration.MinSpeed = tonumber(Value) or 70
    end
})
Tabs.Misc:AddSection("Auto Jump")
;(function()
    local YY_AutoCrouch = false
    local YY_AutoCrouchSpeed = 1.5
    local autoCrouchNextTime = 0
    local crouchToggleFn = nil
    local crouchResolving = false

    local function resolveCrouchToggleAsync()
        if crouchToggleFn or crouchResolving then return end
        crouchResolving = true

        task.spawn(function()
            local ok, btn = pcall(function()
                return LocalPlayer.PlayerGui
                    :WaitForChild("Game", 5)
                    :WaitForChild("HUD", 5)
                    :WaitForChild("Mobile", 5)
                    :WaitForChild("Right", 5)
                    :WaitForChild("Mobile", 5)
                    :WaitForChild("CrouchButton", 5)
            end)

            if ok and btn and type(getconnections) == "function" then
                local conns = getconnections(btn.Activated)
                if not conns or #conns == 0 then
                    conns = getconnections(btn.MouseButton1Click)
                end

                if conns and #conns > 0 and conns[1].Function then
                    crouchToggleFn = conns[1].Function
                end
            end

            crouchResolving = false
        end)
    end

    local function applyAutoCrouch()
        if not YY_AutoCrouch then return end

        if not crouchToggleFn then
            resolveCrouchToggleAsync()
            return
        end

        local now = tick()
        if now < autoCrouchNextTime then return end

        local ok = pcall(crouchToggleFn)
        if ok then
            local togglesPerSecond = math.clamp(tonumber(YY_AutoCrouchSpeed) or 1.5, 0.5, 100)
            autoCrouchNextTime = now + (1 / togglesPerSecond)
        end
    end

    RunService.Heartbeat:Connect(function()
        if YY_AutoCrouch then pcall(applyAutoCrouch) end
    end)

    local acToggle = Tabs.Misc:AddToggle("AutoCrouchToggle", {Title = "Auto Crouch", Default = false })
    acToggle:OnChanged(function(State)
        YY_AutoCrouch = State and true or false
        if not YY_AutoCrouch then
            autoCrouchNextTime = 0
        end
    end)

    local acBtnToggle = Tabs.Misc:AddToggle("AutoCrouch", {Title = "Auto Crouch (Button)", Default = false })
    acBtnToggle:OnChanged(function(State)
        if State then
            DFunctions.CreateButton("AutoCrouchGui", YY_AutoCrouch and "Auto Crouch: ON" or "Auto Crouch: OFF", 0.15 + DConfiguration.Settings.GuiScale.AutoCrouch, 0.1 + DConfiguration.Settings.GuiScale.AutoCrouch, function(btn)
                YY_AutoCrouch = not YY_AutoCrouch
                if not YY_AutoCrouch then
                    autoCrouchNextTime = 0
                end
                btn.Text = YY_AutoCrouch and "Auto Crouch: ON" or "Auto Crouch: OFF"
            end)
        else
            DFunctions.DestroyButton("AutoCrouchGui")
        end
    end)

    Tabs.Misc:AddSlider("CrouchRate", {
        Title = "Crouch Rate",
        Description = "Toggles per second (0.5 - 100)",
        Min = 0.5,
        Max = 100,
        Default = 1.5,
        Rounding = 1,
        Callback = function(Value)
            YY_AutoCrouchSpeed = math.clamp(tonumber(Value) or 1.5, 0.5, 100)
        end
    })
end)()

Tabs.Misc:AddSection("Back Jump")
;(function()
    local YY_BJ_Enabled = false
    getgenv().BackJumpSpeed = getgenv().BackJumpSpeed or 42
    getgenv().BackRampMultiplier = getgenv().BackRampMultiplier or 0
    local backCurrentSpeed = getgenv().BackJumpSpeed
    local backAirAccumulator = 0
    local backLastTick = tick()
    local backWasAir = false
    local backActiveBV = nil
    local backLastJumpTime = tick()
    local backJumpInterval = 0.65
    local backRampLocked = false
    local _rpBack = RaycastParams.new()
    _rpBack.FilterType = Enum.RaycastFilterType.Blacklist

    local function ActivateBackJump()
        local char = LocalPlayer.Character
        if char then
            local root = char:FindFirstChild("HumanoidRootPart")
            local humanoid = char:FindFirstChild("Humanoid")
            if root and humanoid then
                local humanoidState = humanoid:GetState()
                local isOnGround = (humanoidState == Enum.HumanoidStateType.Landed or humanoidState == Enum.HumanoidStateType.Running)
                if isOnGround then
                    local cam = Workspace.CurrentCamera
                    local lookDir = cam and cam.CFrame.LookVector or root.CFrame.LookVector
                    local backDir = Vector3.new(-lookDir.X, 0, -lookDir.Z)
                    if backDir.Magnitude ~= 0 then
                        backDir = backDir.Unit
                    end

                    local rayOriginBack = root.Position
                    local rayDirectionBack = backDir * 10
                    _rpBack.FilterDescendantsInstances = {char}
                    local raycastResultBack = Workspace:Raycast(rayOriginBack, rayDirectionBack, _rpBack)

                    if raycastResultBack then
                        backRampLocked = true
                        humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
                        task.delay(0.1, function()
                            if char and root then
                                local jumpBoost = getgenv().BackJumpSpeed * getgenv().BackRampMultiplier * 0.8
                                pcall(function()
                                    root.AssemblyLinearVelocity = Vector3.new(
                                        root.AssemblyLinearVelocity.X,
                                        jumpBoost,
                                        root.AssemblyLinearVelocity.Z
                                    )
                                end)
                            end
                        end)
                    else
                        if not backRampLocked then
                            humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
                        end
                    end
                    backLastJumpTime = tick()
                end
            end
        end
    end

    local function applyBackJump()
        if not YY_BJ_Enabled then
            if backActiveBV then pcall(function() backActiveBV:Destroy() end) end
            backActiveBV = nil
            return
        end

        local deltaTime = tick() - backLastTick
        backLastTick = tick()

        local char = LocalPlayer.Character
        if char then
            local root = char:FindFirstChild("HumanoidRootPart")
            local humanoid = char:FindFirstChild("Humanoid")
            if root and humanoid then
                local isAir = humanoid.FloorMaterial == Enum.Material.Air
                local humanoidState = humanoid:GetState()
                local isOnGround = (humanoidState == Enum.HumanoidStateType.Landed or humanoidState == Enum.HumanoidStateType.Running) and not isAir

                if backWasAir and isOnGround then
                    backCurrentSpeed = getgenv().BackJumpSpeed
                    backAirAccumulator = 0
                    backRampLocked = false
                end
                backWasAir = isAir

                local cam = Workspace.CurrentCamera
                local lookDir = cam and cam.CFrame.LookVector or root.CFrame.LookVector
                local backDir = Vector3.new(-lookDir.X, 0, -lookDir.Z)
                if backDir.Magnitude ~= 0 then
                    backDir = backDir.Unit
                end

                if isAir then
                    if not backActiveBV or not backActiveBV.Parent or backActiveBV.Parent ~= root then
                        if backActiveBV then pcall(function() backActiveBV:Destroy() end) end
                        backActiveBV = Instance.new("BodyVelocity")
                        backActiveBV.MaxForce = Vector3.new(4e5, 0, 4e5)
                        backActiveBV.P = 1250
                        backActiveBV.Parent = root
                    end
                    backActiveBV.Velocity = backDir * backCurrentSpeed
                else
                    backAirAccumulator = backAirAccumulator + deltaTime
                    while backAirAccumulator >= 0.04 do
                        backAirAccumulator = backAirAccumulator - 0.04
                        backCurrentSpeed = math.min(getgenv().BackJumpSpeed + 10, backCurrentSpeed + 0.3)
                    end

                    local rayOriginBack = root.Position
                    local rayDirectionBack = backDir * 8
                    _rpBack.FilterDescendantsInstances = {char}
                    local raycastResultBack = Workspace:Raycast(rayOriginBack, rayDirectionBack, _rpBack)

                    local impulsePower = backCurrentSpeed
                    if raycastResultBack then
                        impulsePower = backCurrentSpeed * getgenv().BackRampMultiplier
                    end

                    if not backActiveBV or not backActiveBV.Parent or backActiveBV.Parent ~= root then
                        if backActiveBV then pcall(function() backActiveBV:Destroy() end) end
                        backActiveBV = Instance.new("BodyVelocity")
                        backActiveBV.MaxForce = Vector3.new(4e5, 0, 4e5)
                        backActiveBV.P = 1250
                        backActiveBV.Parent = root
                    end
                    backActiveBV.Velocity = backDir * impulsePower

                    backCurrentSpeed = math.max(getgenv().BackJumpSpeed, backCurrentSpeed - 2.5 * deltaTime)

                    if tick() - backLastJumpTime >= backJumpInterval then
                        ActivateBackJump()
                    end
                end
            end
        end
    end

    RunService.Heartbeat:Connect(function()
        if YY_BJ_Enabled or backActiveBV then pcall(applyBackJump) end
    end)

    local function setYYBackJump(state)
        YY_BJ_Enabled = state and true or false
        if YY_BJ_Enabled then
            backLastJumpTime = tick()
            backCurrentSpeed = getgenv().BackJumpSpeed
            backAirAccumulator = 0
        else
            if backActiveBV then pcall(function() backActiveBV:Destroy() end) end
            backActiveBV = nil
            backCurrentSpeed = getgenv().BackJumpSpeed
        end
    end

    local bjToggle = Tabs.Misc:AddToggle("BackJump", {Title = "Back Jump", Default = false})
    bjToggle:OnChanged(function(State)
        setYYBackJump(State)
    end)

    local bjButton = Tabs.Misc:AddToggle("BackJumpButton", {Title = "Back Jump (Button)", Default = false})
    bjButton:OnChanged(function(State)
        if State then
            DFunctions.CreateButton("BackJumpGui", YY_BJ_Enabled and "Back Jump: ON" or "Back Jump: OFF", 0.15 + DConfiguration.Settings.GuiScale.BackJump, 0.1 + DConfiguration.Settings.GuiScale.BackJump, function(btn)
                setYYBackJump(not YY_BJ_Enabled)
                btn.Text = YY_BJ_Enabled and "Back Jump: ON" or "Back Jump: OFF"
            end)
        else
            DFunctions.DestroyButton("BackJumpGui")
        end
    end)
    Tabs.Misc:AddButton({
        Title = "Resize Back Jump Button",
        Description = "Cycles the floating Back Jump button through Small / Medium / Large.",
        Callback = function()
            local sizes = { 0, 0.08, 0.16 }
            local cur = DConfiguration.Settings.GuiScale.BackJump
            local idx = 1
            for i, s in ipairs(sizes) do if math.abs(s - cur) < 0.001 then idx = i break end end
            idx = (idx % #sizes) + 1
            DConfiguration.Settings.GuiScale.BackJump = sizes[idx]
            DFunctions.UpdateButton("BackJumpGui", 0.15 + DConfiguration.Settings.GuiScale.BackJump, 0.1 + DConfiguration.Settings.GuiScale.BackJump)
        end
    })

    Tabs.Misc:AddSlider("BackJumpSpeed", {
        Title = "Back Speed",
        Description = "Backward speed while Back Jump is enabled.",
        Min = 30,
        Max = 110,
        Default = 42,
        Numeric = true,
        Callback = function(Value)
            local v = tonumber(Value) or 42
            getgenv().BackJumpSpeed = v
            backCurrentSpeed = v
        end
    })

    Tabs.Misc:AddSlider("BackJumpRamp", {
        Title = "Back Ramp",
        Description = "Ramp multiplier while Back Jump is enabled.",
        Min = 0,
        Max = 5.0,
        Default = 0,
        Numeric = true,
        Callback = function(Value)
            getgenv().BackRampMultiplier = tonumber(Value) or 0
        end
    })
end)()

Tabs.Technic:AddSection("Pixel Surf")
do
    local PS = DConfiguration.Misc.MovementModification.PixelSurf
    -- ปิดการชนกับผู้เล่นอื่น (เฉพาะฝั่งเรา) ระหว่างเปิด Pixel Surf กันความเร็วหายตอนวิ่งผ่าน
    ;(function()
        local changed = {}
        local function noCollide(model)
            if not model or model == LocalPlayer.Character or model.Name == LocalPlayer.Name then return end
            for _, part in ipairs(model:GetDescendants()) do
                if part:IsA("BasePart") and part.CanCollide then
                    changed[part] = true
                    part.CanCollide = false
                end
            end
        end
        game:GetService("RunService").Stepped:Connect(function()
            local cfg = DConfiguration.Misc.MovementModification.PixelSurf
            if not (cfg and cfg.Enabled) then
                for part in pairs(changed) do pcall(function() part.CanCollide = true end) end
                table.clear(changed)
                return
            end
            for _, p in ipairs(game:GetService("Players"):GetPlayers()) do
                if p ~= LocalPlayer then noCollide(p.Character) end
            end
            local gameFolder = workspace:FindFirstChild("Game")
            local folder = gameFolder and gameFolder:FindFirstChild("Players")
            if folder then
                for _, model in ipairs(folder:GetChildren()) do
                    local h = model:FindFirstChild("HumanoidRootPart")
                    if h and game:GetService("Players"):FindFirstChild(model.Name) then noCollide(model) end
                end
            end
        end)
    end)()
    Tabs.Technic:AddToggle("PixelSurfEnabled", { Title = "Pixel Surf", Description = "Float next to a wall while in the air", Default = false }):OnChanged(function(State)
        PS.Enabled = State and true or false
    end)
    PS.Dist = 1.6
end

Tabs.Misc:AddSection("Cola Boost")
;(function()
    local ColaBoostInfoOk, ColaBoostInfoRaw = pcall(function()
        local tools = ReplicatedStorage:FindFirstChild("Tools")
        local mod = tools and tools:FindFirstChild("Cola")
        if not (mod and mod:IsA("ModuleScript")) then
            mod = nil
            for _, d in ipairs(ReplicatedStorage:GetDescendants()) do
                if d.Name == "Cola" and d:IsA("ModuleScript") then mod = d break end
            end
        end
        local colaModule = require(mod)
        return colaModule.Tasks[1].AutomaticFunctions[2].Methods[1].Info
    end)
    -- ถ้าโครงสร้างโมดูลเปลี่ยน ใช้ค่ามาตรฐานแทน (ไม่ปิดฟีเจอร์ทิ้ง)
    local ColaBoostInfo = ColaBoostInfoOk and type(ColaBoostInfoRaw) == "table" and ColaBoostInfoRaw
        or { Duration = 10, SpeedBoost = 15, Color = Color3.fromRGB(255, 160, 60) }
    local ColaBoostReady = getrawmetatable ~= nil and setreadonly ~= nil and newcclosure ~= nil
        and getnamecallmethod ~= nil and firesignal ~= nil

    local ColaBoostDuration = tonumber(ColaBoostInfo and ColaBoostInfo.Duration) or 10
    local ColaBoostSpeed = tonumber(ColaBoostInfo and ColaBoostInfo.SpeedBoost) or 15
    local ColaBoostHooked = false
    local ColaBoostMeta = nil
    local ColaBoostOldNamecall = nil
    local ColaBoostEndlessEnabled = false
    local ColaBoostBoosterEnabled = false

    local function ColaBoostVignette()
        local duration = ColaBoostBoosterEnabled and ColaBoostDuration or ColaBoostInfo.Duration
        local uiRemote = DFunctions.FindRemote("SharedUISetType")
        if not uiRemote then return end
        firesignal(
            uiRemote.OnClientEvent,
            "Vignette",
            ColaBoostInfo.Color,
            duration,
            true
        )
    end

    local function ColaBoostSpeedBoost(Type)
        local character = LocalPlayer.Character
        if character then
            local tag = character:GetAttribute("Tag")
            local taskRemote = DFunctions.FindRemote("CharacterTask")
            if tag and taskRemote then
                local speed = ColaBoostBoosterEnabled and ColaBoostSpeed or ColaBoostInfo.SpeedBoost
                local duration = ColaBoostBoosterEnabled and ColaBoostDuration or ColaBoostInfo.Duration
                firesignal(
                    taskRemote.OnClientEvent,
                    tag,
                    "Movement",
                    {
                        SpeedChange = {
                            Value = speed,
                            Type = Type or "Cola",
                            Length = duration
                        }
                    }
                )
            end
        end
    end

    local function ColaBoostApplyHook()
        if ColaBoostHooked then return end
        local toolAction = DFunctions.FindRemote("ToolAction")
        if not toolAction then
            pcall(function()
                BolongCompat:Notify({ Title = "Cola Boost", Content = "ไม่พบ remote ToolAction ในเกมเวอร์ชันนี้", Duration = 4 })
            end)
            error("ToolAction remote not found")
        end
        ColaBoostMeta = getrawmetatable(game)
        ColaBoostOldNamecall = ColaBoostMeta.__namecall
        local oldNamecall = ColaBoostOldNamecall

        setreadonly(ColaBoostMeta, false)
        ColaBoostMeta.__namecall = newcclosure(function(self, ...)
            local method = getnamecallmethod()
            if self == toolAction and (method == "FireServer" or method == "fireServer") then
                for _, v in ipairs({...}) do
                    if typeof(v) == "buffer" then
                        local content = buffer.tostring(v)
                        if content == "\1\1\1" and ColaBoostEndlessEnabled then
                            return
                        end
                        if content == "\1\2\1" then
                            if ColaBoostEndlessEnabled then
                                ColaBoostSpeedBoost()
                                task.wait()
                                ColaBoostVignette()
                                return
                            elseif ColaBoostBoosterEnabled then
                                task.spawn(function()
                                    ColaBoostSpeedBoost("FakeCola")
                                    ColaBoostVignette()
                                end)
                                return
                            end
                        end
                    end
                end
            end
            return oldNamecall(self, ...)
        end)
        setreadonly(ColaBoostMeta, true)
        ColaBoostHooked = true
    end

    local function ColaBoostRemoveHook()
        if not ColaBoostHooked then return end
        setreadonly(ColaBoostMeta, false)
        ColaBoostMeta.__namecall = ColaBoostOldNamecall
        setreadonly(ColaBoostMeta, true)
        ColaBoostHooked = false
    end

    local function ColaBoostCheckHookStatus()
        if ColaBoostEndlessEnabled or ColaBoostBoosterEnabled then
            return pcall(ColaBoostApplyHook)
        end
        pcall(ColaBoostRemoveHook)
        return true
    end

    local ColaBoostToggle = Tabs.Misc:AddToggle("ColaBoostEndless", {Title = "Cola Boost (Endless)", Default = false})
    ColaBoostToggle:OnChanged(function(enabled)
        if not ColaBoostReady then
            if enabled then pcall(function() ColaBoostToggle:SetValue(false) end) end
            return
        end
        ColaBoostEndlessEnabled = enabled
        local ok = ColaBoostCheckHookStatus()
        if not ok then
            ColaBoostEndlessEnabled = false
            pcall(function() ColaBoostToggle:SetValue(false) end)
        end
    end)

    local ColaBoostBoosterToggle = Tabs.Misc:AddToggle("ColaBoost", {Title = "Cola Boost", Default = false})
    ColaBoostBoosterToggle:OnChanged(function(enabled)
        if not ColaBoostReady then
            if enabled then pcall(function() ColaBoostBoosterToggle:SetValue(false) end) end
            return
        end
        ColaBoostBoosterEnabled = enabled
        local ok = ColaBoostCheckHookStatus()
        if not ok then
            ColaBoostBoosterEnabled = false
            pcall(function() ColaBoostBoosterToggle:SetValue(false) end)
        end
    end)

    Tabs.Misc:AddSlider("ColaDuration", {
        Title = "Cola Duration",
        Min = 0.5,
        Max = 60,
        Default = math.clamp(ColaBoostDuration, 0.5, 60),
        Rounding = 1,
        Callback = function(Value)
            ColaBoostDuration = tonumber(Value) or ColaBoostDuration
        end
    })

    Tabs.Misc:AddSlider("ColaSpeed", {
        Title = "Cola Speed",
        Min = 0.1,
        Max = 10,
        Default = math.clamp(ColaBoostSpeed, 0.1, 10),
        Rounding = 1,
        Callback = function(Value)
            ColaBoostSpeed = tonumber(Value) or ColaBoostSpeed
        end
    })
end)()







;(function()
-- ----- Landing Mark: จุดที่จะตกถึงพื้น + จุดที่กำลังมอง -----
Tabs.Extension:AddSection("Landing Marker")
;(function()
    local RunService = game:GetService("RunService")
    local M = { On = false, Mode = "Landing Mark", Shape = "Circle", Color = Color3.fromRGB(255, 0, 0), Size = 12, Conn = nil, Objects = {} }
    local folder

    local function getFolder()
        if folder and folder.Parent then return folder end
        folder = Instance.new("Folder")
        folder.Name = "BolongLandingMark"
        local ok = pcall(function() folder.Parent = (typeof(gethui) == "function" and gethui()) or game:GetService("CoreGui") end)
        if not ok or not folder.Parent then folder.Parent = LocalPlayer:FindFirstChild("PlayerGui") end
        return folder
    end
    local function adorn(class)
        local a = Instance.new(class)
        a.Adornee = workspace.Terrain
        a.Color3 = M.Color
        a.Transparency = 0.1
        a.AlwaysOnTop = true
        a.ZIndex = 4
        a.Visible = false
        a.Parent = getFolder()
        return a
    end
    local function marker(name)
        local m = M.Objects[name]
        if m and m.rings[1].Parent then return m end
        m = { rings = {}, lines = {} }
        for i = 1, 3 do m.rings[i] = adorn("CylinderHandleAdornment") end
        for i = 1, 6 do m.lines[i] = adorn("BoxHandleAdornment") end
        M.Objects[name] = m
        return m
    end
    local function hide(name)
        local m = M.Objects[name]
        if not m then return end
        for _, o in ipairs(m.rings) do o.Visible = false end
        for _, o in ipairs(m.lines) do o.Visible = false end
    end
    -- รูปทรง: rings = {รัศมี (สัดส่วนของครึ่งขนาด), ความหนา}, lines = {x1, y1, x2, y2} บนพื้นผิว (หน่วย = ครึ่งขนาด)
    local S3 = math.sqrt(3) / 2
    local SHAPES = {
        ["Circle"]    = { rings = { { 1, 0.6 } } },
        ["Target"]    = { rings = { { 1, 0.5 }, { 0.6, 0.5 }, { 0.18, 9 } } },
        ["Dot"]       = { rings = { { 0.3, 9 } } },
        ["Crosshair"] = { rings = { { 0.7, 0.4 } }, lines = { { -1, 0, -0.35, 0 }, { 0.35, 0, 1, 0 }, { 0, -1, 0, -0.35 }, { 0, 0.35, 0, 1 } } },
        ["Cross"]     = { lines = { { -0.7, -0.7, 0.7, 0.7 }, { -0.7, 0.7, 0.7, -0.7 } } },
        ["Square"]    = { lines = { { -0.8, -0.8, 0.8, -0.8 }, { 0.8, -0.8, 0.8, 0.8 }, { 0.8, 0.8, -0.8, 0.8 }, { -0.8, 0.8, -0.8, -0.8 } } },
        ["Diamond"]   = { lines = { { 0, -1, 1, 0 }, { 1, 0, 0, 1 }, { 0, 1, -1, 0 }, { -1, 0, 0, -1 } } },
        ["Triangle"]  = { lines = { { 0, 1, S3, -0.5 }, { S3, -0.5, -S3, -0.5 }, { -S3, -0.5, 0, 1 } } },
        ["Arrow"]     = { lines = { { 0, -1, 0, 1 }, { 0, 1, -0.6, 0.3 }, { 0, 1, 0.6, 0.3 } } },
        ["Beam"]      = { rings = { { 0.6, 0.5 } }, beam = true },
    }
    local function show(name, pos, normal, heading)
        local m = marker(name)
        local def = SHAPES[M.Shape] or SHAPES.Circle
        local x = math.abs(normal.Y) > 0.99 and Vector3.new(1, 0, 0) or Vector3.new(0, 1, 0):Cross(normal).Unit
        local y = normal:Cross(x)
        if heading then -- หัวลูกศรชี้ตามทิศที่กำลังไป / มอง
            local flat = heading - normal * heading:Dot(normal)
            if flat.Magnitude > 0.05 then
                y = flat.Unit
                x = y:Cross(normal)
            end
        end
        local cf = CFrame.fromMatrix(pos + normal * 0.15, x, y, normal)
        local half = M.Size / 2
        for i, ring in ipairs(m.rings) do
            local r = def.rings and def.rings[i]
            ring.Visible = r ~= nil
            if r then
                ring.CFrame = cf
                ring.Color3 = M.Color
                ring.Radius = half * r[1]
                ring.InnerRadius = math.max(half * r[1] - r[2], 0)
                ring.Height = 0.1
            end
        end
        for i, line in ipairs(m.lines) do
            local l = def.lines and def.lines[i]
            line.Visible = l ~= nil
            if l then
                local x1, y1, x2, y2 = l[1] * half, l[2] * half, l[3] * half, l[4] * half
                local dx, dy = x2 - x1, y2 - y1
                line.Color3 = M.Color
                line.Size = Vector3.new(math.sqrt(dx * dx + dy * dy), 0.6, 0.1)
                line.CFrame = cf * CFrame.new((x1 + x2) / 2, (y1 + y2) / 2, 0) * CFrame.Angles(0, 0, math.atan2(dy, dx))
            end
        end
        if def.beam then -- เสาแนวตั้ง มองเห็นจุดตกจากไกลๆ (ใช้วงที่ 3)
            local ring = m.rings[3]
            ring.Visible = true
            ring.Color3 = M.Color
            ring.Radius = 0.4
            ring.InnerRadius = 0
            ring.Height = 40
            ring.CFrame = cf * CFrame.new(0, 0, 20)
        end
    end

    local params = RaycastParams.new()
    params.FilterType = Enum.RaycastFilterType.Exclude
    params.RespectCanCollide = true
    local function updateFilter()
        local list = {}
        if LocalPlayer.Character then list[#list + 1] = LocalPlayer.Character end
        local p = workspace:FindFirstChild("Players")
        if p then list[#list + 1] = p end
        local g = workspace:FindFirstChild("Game")
        local gp = g and g:FindFirstChild("Players")
        if gp then list[#list + 1] = gp end
        params.FilterDescendantsInstances = list
    end
    -- จำลองการตกตามความเร็วปัจจุบัน + แรงโน้มถ่วง จนชนพื้น
    local function predict(root)
        local pos = root.Position - Vector3.new(0, 2.5, 0)
        local vel = root.AssemblyLinearVelocity
        local g = Vector3.new(0, -workspace.Gravity, 0)
        local dt = 0.06
        for _ = 1, 100 do
            local nextPos = pos + vel * dt + g * (0.5 * dt * dt)
            local hit = workspace:Raycast(pos, nextPos - pos, params)
            if hit then
                if hit.Normal.Y > 0.5 then return hit.Position, hit.Normal end
                -- ชนกำแพง: ตัดความเร็วที่พุ่งเข้ากำแพง แล้วตกต่อ
                vel = vel - hit.Normal * vel:Dot(hit.Normal)
                nextPos = hit.Position + hit.Normal * 0.3
            end
            pos, vel = nextPos, vel + g * dt
        end
        local down = workspace:Raycast(root.Position, Vector3.new(0, -1000, 0), params)
        if down then return down.Position, down.Normal end
    end
    local function step()
        local ch = LocalPlayer.Character
        local root = ch and ch:FindFirstChild("HumanoidRootPart")
        updateFilter()
        if M.On and M.Mode ~= "Look Mark" and root then
            local p, n = predict(root)
            local heading = nil
            if M.Shape == "Arrow" then
                local v = root.AssemblyLinearVelocity
                heading = Vector3.new(v.X, 0, v.Z)
                if heading.Magnitude < 1 then heading = root.CFrame.LookVector end
            end
            if p then show("land", p, n, heading) else hide("land") end
        else
            hide("land")
        end
        local cam = workspace.CurrentCamera
        if M.On and M.Mode ~= "Landing Mark" and cam then
            local hit = workspace:Raycast(cam.CFrame.Position, cam.CFrame.LookVector * 1500, params)
            if hit then
                show("look", hit.Position, hit.Normal, M.Shape == "Arrow" and cam.CFrame.LookVector or nil)
            else hide("look") end
        else
            hide("look")
        end
    end
    local function refresh()
        if M.On and not M.Conn then
            M.Conn = RunService.RenderStepped:Connect(function() pcall(step) end)
        elseif not M.On and M.Conn then
            M.Conn:Disconnect()
            M.Conn = nil
            hide("land")
            hide("look")
        end
    end

    Tabs.Extension:AddToggle("LandingMarkToggle", { Title = "Landing Marker", Description = "Shows the marker chosen in Marker Type", Default = false }):OnChanged(function(v)
        M.On = v and true or false
        refresh()
    end)
    Tabs.Extension:AddDropdown("LandingMarkMode", { Title = "Marker Type", Values = { "Landing Mark", "Look Mark", "Both" }, Default = "Landing Mark", Callback = function(v)
        if v == "Landing Mark" or v == "Look Mark" or v == "Both" then M.Mode = v end
    end })
    Tabs.Extension:AddDropdown("LandingMarkShape", { Title = "Mark Shape", Values = { "Circle", "Target", "Dot", "Crosshair", "Cross", "Square", "Diamond", "Triangle", "Arrow", "Beam" }, Default = "Circle", Callback = function(v)
        if SHAPES[v] then M.Shape = v end
    end })
    Tabs.Extension:AddColorPicker("LandingMarkColor", { Title = "Mark Color", Default = Color3.fromRGB(255, 0, 0), Callback = function(c)
        M.Color = c
    end })
    Tabs.Extension:AddSlider("LandingMarkSize", { Title = "Mark Size", Min = 10, Max = 20, Default = 12, Increment = 1, Numeric = true, Callback = function(v)
        M.Size = math.clamp(math.floor(tonumber(v) or 12), 10, 20)
    end })
end)()

Tabs.Extension:AddSection("Roblox Shader")
do
    local Lighting = game:GetService("Lighting")
    -- ===== YinYang Visual Lighting presets (embedded) =====
    local VisualLighting = (function()
        local Lighting = game:GetService("Lighting")
        local TweenService = game:GetService("TweenService")

        local VisualLighting = {}

        local MANAGED_TAG = "YinYangVisualLighting"
        local activeTweens = {}
        local originalValues = {}
        local managedInstances = {}
        local activePreset = nil

        local function makeEffect(className, name)
            local existing = Lighting:FindFirstChild(name)
            if existing and existing.ClassName == className then
                existing:SetAttribute(MANAGED_TAG, true)
                managedInstances[name] = existing
                return existing
            end

            local effect = Instance.new(className)
            effect.Name = name
            effect:SetAttribute(MANAGED_TAG, true)
            effect.Parent = Lighting
            managedInstances[name] = effect
            return effect
        end

        local Atmosphere, Bloom, ColorCorrection, SunRays, DepthOfField
        local function ensureEffects()
            Atmosphere = makeEffect("Atmosphere", "YY_Visual_Atmosphere")
            Bloom = makeEffect("BloomEffect", "YY_Visual_Bloom")
            ColorCorrection = makeEffect("ColorCorrectionEffect", "YY_Visual_ColorCorrection")
            SunRays = makeEffect("SunRaysEffect", "YY_Visual_SunRays")
            DepthOfField = makeEffect("DepthOfFieldEffect", "YY_Visual_DepthOfField")
        end

        local function capture(instance, properties)
            originalValues[instance] = originalValues[instance] or {}

            for property in pairs(properties) do
                if originalValues[instance][property] == nil then
                    local ok, value = pcall(function()
                        return instance[property]
                    end)

                    if ok then
                        originalValues[instance][property] = value
                    end
                end
            end
        end

        local function setProperties(instance, properties, duration)
            capture(instance, properties)

            for property, value in pairs(properties) do
                local oldTween = activeTweens[instance] and activeTweens[instance][property]
                if oldTween then
                    pcall(function()
                        oldTween:Cancel()
                    end)
                end

                if duration and duration > 0 then
                    local ok, tween = pcall(function()
                        return TweenService:Create(
                            instance,
                            TweenInfo.new(
                                duration,
                                Enum.EasingStyle.Sine,
                                Enum.EasingDirection.InOut
                            ),
                            {[property] = value}
                        )
                    end)

                    if ok and tween then
                        activeTweens[instance] = activeTweens[instance] or {}
                        activeTweens[instance][property] = tween
                        tween:Play()
                    else
                        pcall(function()
                            instance[property] = value
                        end)
                    end
                else
                    pcall(function()
                        instance[property] = value
                    end)
                end
            end
        end

        local presets = {
            FrutigerAero = {
                Lighting = {
                    ClockTime = 13.2, Brightness = 3, ExposureCompensation = 0.12,
                    Ambient = Color3.fromRGB(125, 150, 165), OutdoorAmbient = Color3.fromRGB(165, 200, 215),
                    EnvironmentDiffuseScale = 1, EnvironmentSpecularScale = 1,
                    GlobalShadows = true, ShadowSoftness = 0.25,
                },
                Atmosphere = {
                    Density = 0.22, Offset = 0.2,
                    Color = Color3.fromRGB(190, 238, 255), Decay = Color3.fromRGB(80, 170, 235),
                    Glare = 0.4, Haze = 0.9,
                },
                ColorCorrection = { Brightness = 0.04, Contrast = 0.1, Saturation = 0.35, TintColor = Color3.fromRGB(240, 255, 252) },
                Bloom = {Intensity = 0.55, Size = 32, Threshold = 0.95},
                SunRays = {Intensity = 0.16, Spread = 0.85},
                DepthOfField = {FarIntensity = 0, FocusDistance = 100, InFocusRadius = 80, NearIntensity = 0},
            },
            Morning = {
                Lighting = {
                    ClockTime = 7.2, Brightness = 2.4, ExposureCompensation = 0.08,
                    Ambient = Color3.fromRGB(105, 104, 112),
                    OutdoorAmbient = Color3.fromRGB(150, 145, 142),
                    EnvironmentDiffuseScale = 0.9, EnvironmentSpecularScale = 0.85,
                    GlobalShadows = true, ShadowSoftness = 0.35,
                },
                Atmosphere = {
                    Density = 0.24, Offset = 0.12,
                    Color = Color3.fromRGB(218, 220, 238),
                    Decay = Color3.fromRGB(145, 145, 178),
                    Glare = 0.25, Haze = 1.0,
                },
                ColorCorrection = {
                    Brightness = 0.025, Contrast = 0.12, Saturation = 0.08,
                    TintColor = Color3.fromRGB(255, 246, 235),
                },
                Bloom = {Intensity = 0.18, Size = 22, Threshold = 1.15},
                SunRays = {Intensity = 0.12, Spread = 0.75},
                DepthOfField = {FarIntensity = 0.04, FocusDistance = 100, InFocusRadius = 70, NearIntensity = 0},
            },

            Midday = {
                Lighting = {
                    ClockTime = 12.5, Brightness = 2.8, ExposureCompensation = 0.03,
                    Ambient = Color3.fromRGB(120, 120, 124),
                    OutdoorAmbient = Color3.fromRGB(170, 170, 174),
                    EnvironmentDiffuseScale = 1, EnvironmentSpecularScale = 1,
                    GlobalShadows = true, ShadowSoftness = 0.18,
                },
                Atmosphere = {
                    Density = 0.16, Offset = 0.05,
                    Color = Color3.fromRGB(205, 225, 255),
                    Decay = Color3.fromRGB(110, 145, 205),
                    Glare = 0.18, Haze = 0.65,
                },
                ColorCorrection = {
                    Brightness = 0.015, Contrast = 0.13, Saturation = 0.12,
                    TintColor = Color3.fromRGB(255, 253, 248),
                },
                Bloom = {Intensity = 0.14, Size = 18, Threshold = 1.35},
                SunRays = {Intensity = 0.08, Spread = 0.82},
                DepthOfField = {FarIntensity = 0, FocusDistance = 100, InFocusRadius = 80, NearIntensity = 0},
            },

            Sunset = {
                Lighting = {
                    ClockTime = 18.0, Brightness = 2.1, ExposureCompensation = 0.05,
                    Ambient = Color3.fromRGB(100, 75, 78),
                    OutdoorAmbient = Color3.fromRGB(160, 112, 94),
                    EnvironmentDiffuseScale = 0.82, EnvironmentSpecularScale = 0.95,
                    GlobalShadows = true, ShadowSoftness = 0.42,
                },
                Atmosphere = {
                    Density = 0.30, Offset = 0.12,
                    Color = Color3.fromRGB(255, 170, 126),
                    Decay = Color3.fromRGB(145, 76, 94),
                    Glare = 0.75, Haze = 1.5,
                },
                ColorCorrection = {
                    Brightness = 0.015, Contrast = 0.2, Saturation = 0.16,
                    TintColor = Color3.fromRGB(255, 224, 202),
                },
                Bloom = {Intensity = 0.28, Size = 28, Threshold = 0.95},
                SunRays = {Intensity = 0.2, Spread = 0.78},
                DepthOfField = {FarIntensity = 0.07, FocusDistance = 90, InFocusRadius = 45, NearIntensity = 0},
            },

            Night = {
                Lighting = {
                    ClockTime = 0.5, Brightness = 1.35, ExposureCompensation = 0.02,
                    Ambient = Color3.fromRGB(38, 44, 72),
                    OutdoorAmbient = Color3.fromRGB(58, 68, 112),
                    EnvironmentDiffuseScale = 0.48, EnvironmentSpecularScale = 0.9,
                    GlobalShadows = true, ShadowSoftness = 0.55,
                },
                Atmosphere = {
                    Density = 0.28, Offset = 0.16,
                    Color = Color3.fromRGB(66, 82, 145),
                    Decay = Color3.fromRGB(20, 26, 65),
                    Glare = 0.08, Haze = 1.2,
                },
                ColorCorrection = {
                    Brightness = -0.015, Contrast = 0.18, Saturation = 0.04,
                    TintColor = Color3.fromRGB(205, 218, 255),
                },
                Bloom = {Intensity = 0.24, Size = 25, Threshold = 0.8},
                SunRays = {Intensity = 0, Spread = 0.5},
                DepthOfField = {FarIntensity = 0, FocusDistance = 100, InFocusRadius = 80, NearIntensity = 0},
            },

            Rain = {
                Lighting = {
                    ClockTime = 15.0, Brightness = 1.45, ExposureCompensation = -0.08,
                    Ambient = Color3.fromRGB(65, 72, 88),
                    OutdoorAmbient = Color3.fromRGB(88, 98, 116),
                    EnvironmentDiffuseScale = 0.62, EnvironmentSpecularScale = 0.9,
                    GlobalShadows = true, ShadowSoftness = 0.75,
                    FogColor = Color3.fromRGB(115, 128, 148), FogStart = 30, FogEnd = 650,
                },
                Atmosphere = {
                    Density = 0.38, Offset = 0.18,
                    Color = Color3.fromRGB(132, 146, 168),
                    Decay = Color3.fromRGB(65, 76, 96),
                    Glare = 0, Haze = 2.4,
                },
                ColorCorrection = {
                    Brightness = -0.025, Contrast = 0.12, Saturation = -0.12,
                    TintColor = Color3.fromRGB(210, 222, 244),
                },
                Bloom = {Intensity = 0.12, Size = 16, Threshold = 1.45},
                SunRays = {Intensity = 0, Spread = 0.5},
                DepthOfField = {FarIntensity = 0.06, FocusDistance = 75, InFocusRadius = 55, NearIntensity = 0},
            },

            Cinematic = {
                Lighting = {
                    ClockTime = 17.1, Brightness = 1.9, ExposureCompensation = 0.02,
                    Ambient = Color3.fromRGB(65, 58, 70),
                    OutdoorAmbient = Color3.fromRGB(120, 94, 96),
                    EnvironmentDiffuseScale = 0.76, EnvironmentSpecularScale = 1,
                    GlobalShadows = true, ShadowSoftness = 0.45,
                },
                Atmosphere = {
                    Density = 0.27, Offset = 0.1,
                    Color = Color3.fromRGB(218, 164, 145),
                    Decay = Color3.fromRGB(82, 54, 78),
                    Glare = 0.42, Haze = 1.25,
                },
                ColorCorrection = {
                    Brightness = -0.01, Contrast = 0.28, Saturation = 0.04,
                    TintColor = Color3.fromRGB(255, 231, 215),
                },
                Bloom = {Intensity = 0.26, Size = 26, Threshold = 0.95},
                SunRays = {Intensity = 0.14, Spread = 0.72},
                DepthOfField = {FarIntensity = 0.14, FocusDistance = 65, InFocusRadius = 28, NearIntensity = 0.04},
            },

            GoldenSpecular = {
                Lighting = {
                    ClockTime = 17.35, Brightness = 2.25, ExposureCompensation = 0.1,
                    Ambient = Color3.fromRGB(88, 76, 78),
                    OutdoorAmbient = Color3.fromRGB(158, 122, 96),
                    EnvironmentDiffuseScale = 0.82, EnvironmentSpecularScale = 1,
                    GlobalShadows = true, ShadowSoftness = 0.36,
                },
                Atmosphere = {
                    Density = 0.22, Offset = 0.06,
                    Color = Color3.fromRGB(245, 188, 145),
                    Decay = Color3.fromRGB(112, 68, 76),
                    Glare = 0.7, Haze = 0.95,
                },
                ColorCorrection = {
                    Brightness = 0.02, Contrast = 0.23, Saturation = 0.13,
                    TintColor = Color3.fromRGB(255, 235, 211),
                },
                Bloom = {Intensity = 0.25, Size = 25, Threshold = 1.0},
                SunRays = {Intensity = 0.2, Spread = 0.78},
                DepthOfField = {FarIntensity = 0.08, FocusDistance = 80, InFocusRadius = 32, NearIntensity = 0.02},
            },

            OilWet = {
                Lighting = {
                    ClockTime = 18.4, Brightness = 2.0, ExposureCompensation = 0.12,
                    Ambient = Color3.fromRGB(72, 68, 96),
                    OutdoorAmbient = Color3.fromRGB(104, 94, 138),
                    EnvironmentDiffuseScale = 0.68, EnvironmentSpecularScale = 1,
                    GlobalShadows = true, ShadowSoftness = 0.48,
                },
                Atmosphere = {
                    Density = 0.23, Offset = 0.08,
                    Color = Color3.fromRGB(128, 112, 166),
                    Decay = Color3.fromRGB(72, 52, 112),
                    Glare = 0.28, Haze = 1.1,
                },
                ColorCorrection = {
                    Brightness = 0.015, Contrast = 0.3, Saturation = 0.22,
                    TintColor = Color3.fromRGB(245, 232, 255),
                },
                Bloom = {Intensity = 0.42, Size = 32, Threshold = 0.82},
                SunRays = {Intensity = 0.04, Spread = 0.6},
                DepthOfField = {FarIntensity = 0, FocusDistance = 100, InFocusRadius = 80, NearIntensity = 0},
            },

            BlueHour = {
                Lighting = {
                    ClockTime = 19.1, Brightness = 1.55, ExposureCompensation = 0.06,
                    Ambient = Color3.fromRGB(60, 70, 112),
                    OutdoorAmbient = Color3.fromRGB(88, 104, 158),
                    EnvironmentDiffuseScale = 0.68, EnvironmentSpecularScale = 0.95,
                    GlobalShadows = true, ShadowSoftness = 0.48,
                },
                Atmosphere = {
                    Density = 0.31, Offset = 0.14,
                    Color = Color3.fromRGB(120, 142, 214),
                    Decay = Color3.fromRGB(52, 48, 112),
                    Glare = 0.24, Haze = 1.45,
                },
                ColorCorrection = {
                    Brightness = 0.015, Contrast = 0.2, Saturation = 0.08,
                    TintColor = Color3.fromRGB(218, 228, 255),
                },
                Bloom = {Intensity = 0.28, Size = 26, Threshold = 0.9},
                SunRays = {Intensity = 0.04, Spread = 0.6},
                DepthOfField = {FarIntensity = 0, FocusDistance = 100, InFocusRadius = 80, NearIntensity = 0},
            },

            Foggy = {
                Lighting = {
                    ClockTime = 8.0, Brightness = 1.65, ExposureCompensation = 0.06,
                    Ambient = Color3.fromRGB(112, 116, 126),
                    OutdoorAmbient = Color3.fromRGB(158, 162, 172),
                    EnvironmentDiffuseScale = 0.88, EnvironmentSpecularScale = 0.62,
                    GlobalShadows = true, ShadowSoftness = 0.82,
                    FogColor = Color3.fromRGB(198, 204, 216), FogStart = 0, FogEnd = 320,
                },
                Atmosphere = {
                    Density = 0.5, Offset = 0.02,
                    Color = Color3.fromRGB(205, 210, 222),
                    Decay = Color3.fromRGB(154, 162, 176),
                    Glare = 0, Haze = 4.2,
                },
                ColorCorrection = {
                    Brightness = 0.025, Contrast = 0.08, Saturation = -0.16,
                    TintColor = Color3.fromRGB(240, 244, 250),
                },
                Bloom = {Intensity = 0.13, Size = 22, Threshold = 1.3},
                SunRays = {Intensity = 0, Spread = 0.5},
                DepthOfField = {FarIntensity = 0.1, FocusDistance = 45, InFocusRadius = 35, NearIntensity = 0},
            },

            -- Dream Core: ฝันเลือนราง พาสเทลชมพู-ม่วง-พีช แสงฟุ้ง คอนทราสต์ต่ำ หมอกบางๆ เหมือนความทรงจำเก่า
            ["Dream Core"] = {
                Lighting = {
                    ClockTime = 17.6, Brightness = 2.3, ExposureCompensation = 0.28,
                    Ambient = Color3.fromRGB(150, 128, 160),
                    OutdoorAmbient = Color3.fromRGB(196, 168, 196),
                    EnvironmentDiffuseScale = 1, EnvironmentSpecularScale = 0.45,
                    GlobalShadows = true, ShadowSoftness = 0.95,
                },
                Atmosphere = {
                    Density = 0.3, Offset = 0.18,
                    Color = Color3.fromRGB(255, 205, 225),
                    Decay = Color3.fromRGB(190, 150, 215),
                    Glare = 0.35, Haze = 2.4,
                },
                ColorCorrection = {
                    Brightness = 0.06, Contrast = -0.06, Saturation = 0.1,
                    TintColor = Color3.fromRGB(255, 232, 248),
                },
                Bloom = {Intensity = 0.85, Size = 46, Threshold = 0.7},
                SunRays = {Intensity = 0.12, Spread = 1},
                DepthOfField = {FarIntensity = 0.18, FocusDistance = 55, InFocusRadius = 30, NearIntensity = 0.03},
            },
        }

        local function applyPreset(name, duration)
            local preset = presets[name]
            if not preset then
                return false, "Unknown preset: " .. tostring(name)
            end

            ensureEffects()
            duration = tonumber(duration) or 0
            duration = math.max(0, duration)

            setProperties(Lighting, preset.Lighting, duration)
            setProperties(Atmosphere, preset.Atmosphere, duration)
            setProperties(Bloom, preset.Bloom, duration)
            setProperties(ColorCorrection, preset.ColorCorrection, duration)
            setProperties(SunRays, preset.SunRays, duration)
            setProperties(DepthOfField, preset.DepthOfField, duration)

            Atmosphere.Enabled = true
            Bloom.Enabled = true
            ColorCorrection.Enabled = true
            SunRays.Enabled = true
            DepthOfField.Enabled = name == "Morning"
                or name == "Sunset"
                or name == "Rain"
                or name == "Cinematic"
                or name == "GoldenSpecular"
                or name == "Foggy"
                or name == "Dream Core"

            activePreset = name
            return true
        end

        function VisualLighting.Apply(name, duration)
            return applyPreset(name, duration)
        end

        function VisualLighting.GetPresets()
            local names = {}
            for name in pairs(presets) do
                table.insert(names, name)
            end
            table.sort(names)
            return names
        end

        function VisualLighting.GetActivePreset()
            return activePreset
        end

        function VisualLighting.Restore(duration)
            duration = tonumber(duration) or 0

            for instance, properties in pairs(originalValues) do
                if instance and instance.Parent then
                    setProperties(instance, properties, duration)
                end
            end

            activePreset = nil
            return true
        end

        function VisualLighting.Destroy()
            for _, tweenProperties in pairs(activeTweens) do
                for _, tween in pairs(tweenProperties) do
                    pcall(function()
                        tween:Cancel()
                    end)
                end
            end

            VisualLighting.Restore(0)

            for _, instance in pairs(managedInstances) do
                if instance and instance.Parent
                    and instance:GetAttribute(MANAGED_TAG) == true then
                    instance:Destroy()
                end
            end

            table.clear(managedInstances)
            table.clear(activeTweens)
            table.clear(originalValues)
            Atmosphere, Bloom, ColorCorrection, SunRays, DepthOfField = nil, nil, nil, nil, nil
            activePreset = nil
            return true
        end

        function VisualLighting.NeedsReapply()
            if not activePreset then return false end
            for _, inst in pairs(managedInstances) do
                if not inst.Parent then return true end
            end
            return false
        end

        return VisualLighting
    end)()
    local VL_PRESETS = VisualLighting.GetPresets()
    local VL_ACTIVE = false
    local PRESETS = {
        Realistic = {
            atm = { Density = 0.25, Offset = 0.1, Color = Color3.fromRGB(200, 215, 235), Decay = Color3.fromRGB(120, 140, 170), Glare = 0.2, Haze = 1 },
            lighting = { ExposureCompensation = 0.10, EnvironmentDiffuseScale = 0.6, EnvironmentSpecularScale = 0.5 },
            cc = { Brightness = 0.00, Contrast = 0.15, Saturation = 0.10, Tint = Color3.fromRGB(255, 248, 240) },
            bloom = { Intensity = 0.30, Size = 20, Threshold = 1.0 },
            sun = { Intensity = 0.10, Spread = 0.50 },
            dof = { FarIntensity = 0.15, FocusDistance = 120, InFocusRadius = 80, NearIntensity = 0 },
        },
        Vibrant = {
            atm = { Density = 0.2, Offset = 0.1, Color = Color3.fromRGB(180, 220, 255), Decay = Color3.fromRGB(90, 150, 230), Glare = 0.35, Haze = 0.8 },
            lighting = { ExposureCompensation = 0.20, EnvironmentDiffuseScale = 0.8, EnvironmentSpecularScale = 0.7 },
            cc = { Brightness = 0.03, Contrast = 0.25, Saturation = 0.45, Tint = Color3.fromRGB(255, 255, 255) },
            bloom = { Intensity = 0.45, Size = 28, Threshold = 0.9 },
            sun = { Intensity = 0.20, Spread = 0.70 },
        },
        Cinematic = {
            atm = { Density = 0.32, Offset = 0.15, Color = Color3.fromRGB(170, 185, 205), Decay = Color3.fromRGB(70, 85, 115), Glare = 0.15, Haze = 1.6 },
            lighting = { ExposureCompensation = -0.05, EnvironmentDiffuseScale = 0.5, EnvironmentSpecularScale = 0.6 },
            cc = { Brightness = -0.02, Contrast = 0.30, Saturation = -0.05, Tint = Color3.fromRGB(235, 245, 255) },
            bloom = { Intensity = 0.40, Size = 30, Threshold = 0.95 },
            sun = { Intensity = 0.08, Spread = 0.40 },
            dof = { FarIntensity = 0.25, FocusDistance = 90, InFocusRadius = 60, NearIntensity = 0 },
        },
        Soft = {
            atm = { Density = 0.3, Offset = 0.2, Color = Color3.fromRGB(255, 225, 235), Decay = Color3.fromRGB(190, 160, 200), Glare = 0.25, Haze = 1.8 },
            lighting = { ExposureCompensation = 0.10, EnvironmentDiffuseScale = 0.7, EnvironmentSpecularScale = 0.4 },
            cc = { Brightness = 0.05, Contrast = -0.05, Saturation = 0.05, Tint = Color3.fromRGB(255, 245, 250) },
            bloom = { Intensity = 0.60, Size = 40, Threshold = 0.8 },
            sun = { Intensity = 0.05, Spread = 0.90 },
        },
    }
    local S = { On = false, Preset = "Realistic", Intensity = 1, Effects = {}, Saved = nil, Token = 0 }

    local function clearEffects()
        for _, e in ipairs(S.Effects) do pcall(function() e:Destroy() end) end
        S.Effects = {}
        for _, c in ipairs(S.HiddenAtm or {}) do pcall(function() c.Parent = game:GetService("Lighting") end) end
        S.HiddenAtm = nil
    end
    local function restore()
        if S.Saved then
            for k, v in pairs(S.Saved) do pcall(function() Lighting[k] = v end) end
            S.Saved = nil
        end
    end
    local function make(class, name, props)
        local e = Instance.new(class)
        e.Name = "EvadeShader_" .. name
        for k, v in pairs(props) do pcall(function() e[k] = v end) end
        e.Parent = Lighting
        S.Effects[#S.Effects + 1] = e
    end
    local function apply()
        clearEffects()
        if table.find(VL_PRESETS, S.Preset) then
            restore()
            VL_ACTIVE = true
            VisualLighting.Apply(S.Preset, 1)
            return
        end
        if VL_ACTIVE then
            VL_ACTIVE = false
            VisualLighting.Destroy()
        end
        local p = PRESETS[S.Preset] or PRESETS.Realistic
        local k = S.Intensity
        if not S.Saved then
            S.Saved = {
                ExposureCompensation = Lighting.ExposureCompensation,
                EnvironmentDiffuseScale = Lighting.EnvironmentDiffuseScale,
                EnvironmentSpecularScale = Lighting.EnvironmentSpecularScale,
            }
        end
        for prop, v in pairs(p.lighting) do
            local base = S.Saved[prop] or 0
            pcall(function() Lighting[prop] = base + (v - base) * math.clamp(k, 0, 1) end)
        end
        if p.atm then
            for _, c in ipairs(Lighting:GetChildren()) do
                if c:IsA("Atmosphere") then
                    S.HiddenAtm = S.HiddenAtm or {}
                    S.HiddenAtm[#S.HiddenAtm + 1] = c
                    c.Parent = nil
                end
            end
            local a = table.clone(p.atm)
            a.Density = a.Density * math.clamp(k, 0, 2)
            make("Atmosphere", "Atm", a)
        end
        make("ColorCorrectionEffect", "CC", {
            Brightness = p.cc.Brightness * k, Contrast = p.cc.Contrast * k,
            Saturation = p.cc.Saturation * k, TintColor = p.cc.Tint,
        })
        make("BloomEffect", "Bloom", { Intensity = p.bloom.Intensity * k, Size = p.bloom.Size, Threshold = p.bloom.Threshold })
        make("SunRaysEffect", "Sun", { Intensity = p.sun.Intensity * k, Spread = p.sun.Spread })
        if p.dof then
            make("DepthOfFieldEffect", "DOF", {
                FarIntensity = p.dof.FarIntensity * k, FocusDistance = p.dof.FocusDistance,
                InFocusRadius = p.dof.InFocusRadius, NearIntensity = p.dof.NearIntensity,
            })
        end
    end

    local shToggle = Tabs.Extension:AddToggle("ShaderToggle", {Title = "Shader", Default = false })
    shToggle:OnChanged(function(State)
        S.On = State
        S.Token = S.Token + 1
        if State then
            apply()
            local token = S.Token
            task.spawn(function()
                while S.On and S.Token == token do
                    task.wait(4)
                    -- เกมอาจล้างเอฟเฟกต์ตอนเปลี่ยนแมพ: ใส่กลับถ้าหาย
                    if VL_ACTIVE then
                        if VisualLighting.NeedsReapply() then apply() end
                    else
                        for _, e in ipairs(S.Effects) do
                            if not e.Parent then apply() break end
                        end
                    end
                end
            end)
        else
            clearEffects()
            restore()
            if VL_ACTIVE then
                VL_ACTIVE = false
                VisualLighting.Destroy()
            end
        end
    end)
    local shValues = {"Realistic", "Vibrant", "Cinematic", "Soft"}
    for _, n in ipairs(VL_PRESETS) do
        shValues[#shValues + 1] = n
    end
    local shDropdown = Tabs.Extension:AddDropdown("ShaderPreset", {
        Title = "Shader Preset",
        Values = shValues,
        Multi = false,
        Default = 1,
    })
    shDropdown:OnChanged(function(Value)
        S.Preset = Value
        if S.On then apply() end
    end)
    Tabs.Extension:AddInput("ShaderIntensity", {
        Title = "Shader Intensity",
        Description = "0 - 2 (1 = preset strength). Applies to the first 4 presets only; extended presets use their own fixed look.",
        Default = "1", Placeholder = "Number", Numeric = false, Finished = false,
        Callback = function(Value)
            S.Intensity = math.clamp(tonumber(Value) or 1, 0, 2)
            if S.On then apply() end
        end
    })
end

Tabs.Visuals:AddSection("Emote Visuals Changer")

local EMOTE_VISUAL_NAMES = {
    "MaracaTime", "Bhop", "GamingTime", "StealthyBox", "TouchGrass", "HeliosChariot",
    "DogParty", "FreshFlop", "CatParty", "TurtleHobble", "DuckyMarch", "Sleepybara",
    "HoveringCrystal", "FlyingFish", "OiiaOiia", "Caffeinated", "Frolic", "Bumblebee",
    "MarchShowcase", "Tank", "Rocket", "QueensAppearance", "RegalWalk", "WingedRoyalSit",
    "BananaDance", "HitTheJackpot", "CuddleBearSit", "CrabRave", "NeptunesThrone", "MountedSeahorse",
    "DynastyDrumming", "FireworkBlast", "ClassicJeep", "RainingTacos", "SkateboardStroll", "TurkeyJockey",
    "WinterOf85", "RockinStride", "Broom", "WindupDance", "SnowmobileCruise", "CampfireDoze",
    "FlyingSleigh", "GhoulishGalleon", "DeadBoneStride", "CyberBroom", "Xylobone", "GhastlyGrimoire",
    "AngelicWings", "HarpRecital", "BobointheBox", "IceFishing", "RudolphMount", "SledDrifting",
    "SnowmanConstruction", "SantaMech", "WinterRide", "WindUpPose", "AvariceLounge", "SerenePerch",
    "BeachChairLounge", "LemonadeStand", "RowBoat", "PoolTime", "SummerDays", "CasualSurfing",
    "ManyFans", "CuerdasDelAlma", "GraveRider", "ScorchedEarth", "SpiritedAway", "HeadlessHorseman",
    "CozyChair", "FrostDrake", "SkiSpree", "WinterMelody", "RockingHorse", "SnowAngel",
    "AprilShower", "GoldRitual", "DreamyCloud", "ValentineComputer", "CoccoonRebirth", "LadybugFlight",
    "LotusSwing", "MegaflyJet", "SnailMail", "HoneyPool", "SummerLowrider", "AstralMantaRay",
    "FrutigerFloatie", "LeapingDolphin", "AquaticDaydreamer", "SubmarineRide", "EncapsulatedBubble",
    "APose", "BoogieDown", "BringItAround", "Catjam", "CompanyMan", "Fazbore",
    "FlashingLights", "Kickback", "LineDance", "LunarParty", "Mashle", "Moonwalk",
    "Nizmoo", "ParkerPride", "PawsClaws", "Popipopi", "Robot", "RushinAround",
    "SeeTinh", "SeriousMarch", "Smile", "SpookyTime", "StarPower", "TPose",
    "Banger", "GalacticBound", "Outlaw", "Writhing", "Popular", "SightlessDance",
    "Addendum", "Aerobics", "Beg", "BoldMarch", "Breakdown", "BumperKart",
    "California", "Caramelldansen", "Carlton", "Catdown", "Clap", "ClubDance",
    "Conga", "Crabby", "CrouchDance", "Distraction", "Epicaricacy", "Facepalm",
    "Flexing", "Freestyle", "Gmod", "GoofyStride", "Gyrating", "Heaventaker",
    "Hired", "Infectious", "LittleJiggy", "Nostalgia", "PBJT", "PonPon",
    "Rambunctious", "RussianDance", "Sit", "Sleep", "Smug", "Stride",
    "SwagWalk", "TexasStyle", "ZenSerenity", "FrightFunk", "PumpItUp", "Reanimated",
    "Thriller", "WerewolfHowl", "ChristmasBoogie", "Marching", "Nutcracker", "HeadlessBaller",
    "ZombieStride", "IrishJig", "ToyTrainRide", "MariachiBand", "AuspiciousWell", "ClamClamor",
    "ClassicDance", "ClassicStride", "FastFoodDelight", "PotionMash", "AstroSlide", "ShellHermit",
    "Boneless", "CatDance", "Gangnam", "Griddy", "LDance", "Macarena",
    "RockefellerStreet", "ShubaDance", "SolarBike", "SolarConqueror", "SolarSlayer", "Twist",
    "Wess", "M3GANDance", "RobotM3GAN",
}

local EMOTE_VISUAL_SOUNDS = {

        ["Addendum"] = 1837749140,
        ["Aerobics"] = 1837749805,
        ["AngelicWings"] = 1844513698,
        ["AprilShower"] = 105686006501847,
        ["AquaticDaydreamer"] = 138099443718294,
        ["AstralMantaRay"] = 1839261895,
        ["AstroSlide"] = 115993151545357,
        ["AuspiciousWell"] = 1840385645,
        ["AvariceLounge"] = 1838878344,
        ["BananaDance"] = 112635285085297,
        ["Banger"] = 98514814631830,
        ["BeachChairLounge"] = 1837052418,
        ["Beg"] = 14364312565,
        ["Bhop"] = 126206938379415,
        ["BobointheBox"] = 1836575943,
        ["BoldMarch"] = 11010019801,
        ["Boneless"] = 1836756328,
        ["BoogieDown"] = 7023785633,
        ["Breakdown"] = 1836128152,
        ["BringItAround"] = 1839850337,
        ["Broom"] = 9042323118,
        ["BumperKart"] = 532147820,
        ["Caffeinated"] = 127278096000378,
        ["California"] = 10810371773,
        ["CampfireDoze"] = 987328482,
        ["Caramelldansen"] = 1837749140,
        ["Carlton"] = 7214835508,
        ["CasualSurfing"] = { 134467231588252, 103716933516581, 1837299834, 1837299907, 1839966537 },
        ["CatDance"] = 73110745626575,
        ["Catdown"] = 1835543937,
        ["Catjam"] = 9048056790,
        ["CatParty"] = 131781481996626,
        ["ChristmasBoogie"] = 1841446876,
        ["ClamClamor"] = 123516194124949,
        ["Clap"] = 9114762437,
        ["ClassicDance"] = 1847444965,
        ["ClassicJeep"] = 4690541424,
        ["ClassicStride"] = 174960816,
        ["ClubDance"] = 9043520892,
        ["CoccoonRebirth"] = 1846899100,
        ["CompanyMan"] = 1843460188,
        ["Conga"] = 1840682740,
        ["CozyChair"] = 1847194445,
        ["Crabby"] = 1835885741,
        ["CrabRave"] = 107342460864353,
        ["CuddleBearSit"] = 103795552668647,
        ["CuerdasDelAlma"] = 1838904664,
        ["CyberBroom"] = 1837252757,
        ["DeadBoneStride"] = 1841036900,
        ["Distraction"] = 5589805449,
        ["DogParty"] = 1843403987,
        ["DreamyCloud"] = 136646292451106,
        ["DuckyMarch"] = 1836660569,
        ["DynastyDrumming"] = { 9040111018, 1845963328, 9046676631, 1839459618 },
        ["EncapsulatedBubble"] = 123150573629544,
        ["Epicaricacy"] = { 9094536756, 3604152746, 2859239852, 6357412245, 3604140002, 9094387306, 9094389373, 6083193447 },
        ["Facepalm"] = 173818824,
        ["FastFoodDelight"] = 96073718689833,
        ["Fazbore"] = 9072301639,
        ["FlashingLights"] = 9043228726,
        ["Flexing"] = 9040328140,
        ["FlyingFish"] = 129978379605810,
        ["FlyingSleigh"] = 9038471642,
        ["Freestyle"] = 1847582197,
        ["FreshFlop"] = 129995441623039,
        ["FrightFunk"] = 1836786439,
        ["Frolic"] = 99291075044992,
        ["FrostDrake"] = { 1847755467, 1847755266 },
        ["FrutigerFloatie"] = 135283078333452,
        ["GalacticBound"] = 120306291221994,
        ["GamingTime"] = 1842892836,
        ["Gangnam"] = 1840043516,
        ["GhastlyGrimoire"] = 1843397281,
        ["GhoulishGalleon"] = 9114228918,
        ["Gmod"] = 1847228473,
        ["GoldRitual"] = 1836476042,
        ["GoofyStride"] = 1839311958,
        ["GraveRider"] = 1846558629,
        ["Griddy"] = 1841590283,
        ["Gyrating"] = 9042930938,
        ["HarpRecital"] = 1836393811,
        ["HeadlessBaller"] = 9042109851,
        ["HeadlessHorseman"] = 132143414909199,
        ["Heaventaker"] = 1839075218,
        ["HeliosChariot"] = 1842437907,
        ["Hired"] = 1837851744,
        ["HitTheJackpot"] = 115869696246143,
        ["HoneyPool"] = 112707360250366,
        ["HoveringCrystal"] = 1837486779,
        ["IceFishing"] = 1847389463,
        ["Infectious"] = 9040145864,
        ["IrishJig"] = 9039477709,
        ["Kickback"] = { 1844694201, 1843272362, 1845741464 },
        ["LadybugFlight"] = 9045962979,
        ["LDance"] = 1846469019,
        ["LeapingDolphin"] = 119628288257106,
        ["LemonadeStand"] = 96055841088274,
        ["LineDance"] = 1848212835,
        ["LittleJiggy"] = 9044433139,
        ["LotusSwing"] = 104525574451549,
        ["LunarParty"] = 1836048649,
        ["M3GANDance"] = 80330439169850,
        ["Macarena"] = 17181642702,
        ["ManyFans"] = 1838890637,
        ["MaracaTime"] = 1840435892,
        ["Marching"] = 1846746381,
        ["MarchShowcase"] = 1846160143,
        ["MariachiBand"] = 134959415719456,
        ["Mashle"] = 1847180351,
        ["MegaflyJet"] = 72710061789341,
        ["Moonwalk"] = 1840177685,
        ["MountedSeahorse"] = 114609192456425,
        ["NeptunesThrone"] = 1848195207,
        ["Nizmoo"] = 15089778847,
        ["Nostalgia"] = 10641626669,
        ["Nutcracker"] = 1846627694,
        ["OiiaOiia"] = 77446822492985,
        ["Outlaw"] = 137299960951971,
        ["ParkerPride"] = 1837664271,
        ["PawsClaws"] = 1842288556,
        ["PBJT"] = 1839118973,
        ["PonPon"] = 1835761714,
        ["PoolTime"] = 1839198233,
        ["Popipopi"] = 9039445224,
        ["Popular"] = 138219559979274,
        ["PotionMash"] = 35930009,
        ["PumpItUp"] = 1839926069,
        ["QueensAppearance"] = 120762187006495,
        ["RainingTacos"] = 142376088,
        ["Rambunctious"] = 1847853099,
        ["Reanimated"] = 1847068926,
        ["RegalWalk"] = 140255571286893,
        ["Robot"] = 1839529551,
        ["RobotM3GAN"] = 1847853099,
        ["Rocket"] = 4454997815,
        ["RockingHorse"] = 1847193822,
        ["RockinStride"] = { 1837843587, 75005539309691, 1846890705, 9045500818, 118793808010485 },
        ["RowBoat"] = 1844645532,
        ["RudolphMount"] = 9046751883,
        ["RushinAround"] = 1845031840,
        ["RussianDance"] = 1840183276,
        ["SantaMech"] = 1837321766,
        ["ScorchedEarth"] = 9048229950,
        ["SeeTinh"] = 115566443106041,
        ["SerenePerch"] = 1839805968,
        ["SeriousMarch"] = 1842186884,
        ["ShellHermit"] = 1839267262,
        ["ShubaDance"] = 77446822492985,
        ["SightlessDance"] = 134374904055454,
        ["Sit"] = 360202811,
        ["SkateboardStroll"] = 22917014,
        ["SkiSpree"] = 1837344499,
        ["SledDrifting"] = 1842713774,
        ["Sleep"] = 8227660256,
        ["Sleepybara"] = 70552340832713,
        ["Smile"] = 79974903670937,
        ["Smug"] = 1835704870,
        ["SnailMail"] = 9045713778,
        ["SnowAngel"] = 88335403434652,
        ["SnowmanConstruction"] = 1845170721,
        ["SnowmobileCruise"] = 2154685557,
        ["SolarBike"] = 97100369595333,
        ["SolarConqueror"] = 1840488369,
        ["SolarSlayer"] = 1839849378,
        ["SpiritedAway"] = 1836918703,
        ["SpookyTime"] = 1841601203,
        ["StarPower"] = 1837696629,
        ["StealthyBox"] = 113603259167759,
        ["Stride"] = 1844684317,
        ["SubmarineRide"] = 136827064604146,
        ["SummerDays"] = 9047869288,
        ["SummerLowrider"] = 125631342429119,
        ["SwagWalk"] = 9042679995,
        ["Tank"] = 4976628801,
        ["TexasStyle"] = 5054944078,
        ["Thriller"] = 11300625654,
        ["TouchGrass"] = 140533669480753,
        ["ToyTrainRide"] = 74121765957356,
        ["TurkeyJockey"] = 1839413554,
        ["TurtleHobble"] = 1844782107,
        ["ValentineComputer"] = 132469746985185,
        ["WerewolfHowl"] = 357647862,
        ["Wess"] = 88655232862426,
        ["WindupDance"] = 1838103156,
        ["WindUpPose"] = 1838103193,
        ["WingedRoyalSit"] = 115975784564662,
        ["WinterMelody"] = { 9044918945, 81307576830692, 9045083983, 88718172625349 },
        ["WinterOf85"] = 120984254901586,
        ["WinterRide"] = 1837309597,
        ["Writhing"] = 1840686367,
        ["Xylobone"] = 1843700415,
        ["ZenSerenity"] = 1847476575,
        ["ZombieStride"] = 1131937949,
    }


local EMOTE_CHUNKS = {}
for i = 1, #EMOTE_VISUAL_NAMES, 50 do
    local chunk = {}
    for j = i, math.min(i + 49, #EMOTE_VISUAL_NAMES) do
        table.insert(chunk, EMOTE_VISUAL_NAMES[j])
    end
    table.insert(EMOTE_CHUNKS, chunk)
end

local emoteVisualOriginalSounds = {}
local emoteVisualModuleCache = {}
local emoteVisualExactModuleCache = {}
local emoteVisualRegistryIndexed = false
local emoteVisualRegistryIndexing = false
local emoteVisualAppliedCache = setmetatable({}, { __mode = "k" })
local emoteVisualWarmCache = setmetatable({}, { __mode = "k" })
local emoteVisualTargetName = ""
local emoteVisualMode = "Search" 
local emoteVisualSearchName = ""
local emoteVisualPickName = EMOTE_VISUAL_NAMES[1] or "MaracaTime"
local emoteVisualSourceName = emoteVisualPickName
local emoteVisualStatusControl

local function emoteVisualTrim(value)
    return tostring(value or ""):gsub("^%s+", ""):gsub("%s+$", "")
end

local function emoteVisualKey(value)
    return string.lower((tostring(value or ""):gsub("%s+", "")))
end

local function setEmoteVisualStatus(message, success)
    local color = success and Color3.fromRGB(80, 220, 125) or Color3.fromRGB(255, 75, 75)
    local handle = emoteVisualStatusControl
    if not handle then return end
    local real = handle._real

    local function updateObject(obj, depth)
        if obj == nil or depth > 4 then return end
        if typeof(obj) == "Instance" then
            if obj:IsA("TextLabel") or obj:IsA("TextButton") or obj:IsA("TextBox") then
                if not obj.Name:lower():find("title", 1, true) then
                    obj.Text = message
                    obj.TextColor3 = color
                end
            else
                for _, descendant in ipairs(obj:GetDescendants()) do
                    if descendant:IsA("TextLabel") or descendant:IsA("TextButton") or descendant:IsA("TextBox") then
                        if not descendant.Name:lower():find("title", 1, true) then
                            descendant.Text = message
                            descendant.TextColor3 = color
                        end
                    end
                end
            end
            return
        end
        if type(obj) ~= "table" then return end
        for _, methodName in ipairs({"SetText", "SetContent", "SetDesc", "SetDescription", "SetValue"}) do
            if type(obj[methodName]) == "function" then
                pcall(function() obj[methodName](obj, message) end)
            end
        end
        pcall(function() obj.Content = message end)
        pcall(function() obj.Description = message end)
        pcall(function() obj.Text = message end)
        pcall(function() obj.TextColor3 = color end)
        pcall(function() obj.Color = color end)
    end

    pcall(function() updateObject(real, 0) end)
end

local function indexEmoteVisualModules()
    if emoteVisualRegistryIndexed then return true end
    if emoteVisualRegistryIndexing then
        repeat task.wait(0.05) until not emoteVisualRegistryIndexing
        return emoteVisualRegistryIndexed
    end
    local rep = ReplicatedStorage
    local items = rep and rep:FindFirstChild("Items")
    local registryModule = items and items:FindFirstChild("Registry")
    if not registryModule or not registryModule:IsA("ModuleScript") then return false end

    emoteVisualRegistryIndexing = true
    local ok, registry = pcall(require, registryModule)
    if not ok or type(registry) ~= "table" or type(registry.GetAll) ~= "function" then
        emoteVisualRegistryIndexing = false
        return false
    end
    local okAll, entries = pcall(registry.GetAll)
    if not okAll or type(entries) ~= "table" then
        emoteVisualRegistryIndexing = false
        return false
    end

    local processed = 0
    for _, entry in pairs(entries) do
        local module = type(entry) == "table" and entry.Module or nil
        local categories = type(entry) == "table" and entry.Categories or nil
        if module and module:IsA("ModuleScript") and type(categories) == "table"
            and table.find(categories, "Emotes") then
            if emoteVisualExactModuleCache[module.Name] == nil then
                emoteVisualExactModuleCache[module.Name] = module
            end
            local key = emoteVisualKey(module.Name)
            if emoteVisualModuleCache[key] == nil then
                emoteVisualModuleCache[key] = module
            end
        end
        processed = processed + 1
        if processed % 180 == 0 then task.wait() end
    end
    emoteVisualRegistryIndexed = true
    emoteVisualRegistryIndexing = false
    return true
end


task.spawn(function()
    pcall(indexEmoteVisualModules)
end)

local function findEmoteVisualModule(name)
    local cleanName = emoteVisualTrim(name)
    if cleanName == "" then return nil end

    local exactCached = emoteVisualExactModuleCache[cleanName]
    if exactCached and exactCached.Parent then return exactCached end
    local key = emoteVisualKey(cleanName)
    local cached = emoteVisualModuleCache[key]
    if cached and cached.Parent then return cached end

    
    
    indexEmoteVisualModules()
    exactCached = emoteVisualExactModuleCache[cleanName]
    if exactCached and exactCached.Parent then return exactCached end
    cached = emoteVisualModuleCache[key]
    if cached and cached.Parent then return cached end

    
    for _, chunk in ipairs(EMOTE_CHUNKS) do
        for _, emoteName in ipairs(chunk) do
            if emoteVisualKey(emoteName) == key then
                local module = emoteVisualExactModuleCache[emoteName]
                    or emoteVisualModuleCache[emoteVisualKey(emoteName)]
                if module and module.Parent then return module end
                break
            end
        end
    end

    for moduleName, module in pairs(emoteVisualExactModuleCache) do
        if module and module.Parent and emoteVisualKey(moduleName) == key then
            return module
        end
    end
    return nil
end

local function warmEmoteVisualAssets(sourceModule)
    if not sourceModule or not sourceModule.Parent then return end
    task.spawn(function()
        pcall(function()
            if sourceModule:IsA("ModuleScript") then
                pcall(require, sourceModule)
            end
        end)
    end)
end

local function getEmoteVisualSound(moduleInst)
    if not moduleInst or not moduleInst:IsA("ModuleScript") then return nil end
    if emoteVisualOriginalSounds[moduleInst] ~= nil then
        return emoteVisualOriginalSounds[moduleInst]
    end
    local ok, data = pcall(require, moduleInst)
    if ok and type(data) == "table" and type(data.EmoteInfo) == "table" and data.EmoteInfo.Sound ~= nil then
        return data.EmoteInfo.Sound
    end
    return EMOTE_VISUAL_SOUNDS[moduleInst.Name]
end

local function setEmoteVisualSound(moduleInst, rawSound)
    if not moduleInst or not moduleInst:IsA("ModuleScript") or rawSound == nil then return false end
    local ok, data = pcall(require, moduleInst)
    if not ok or type(data) ~= "table" or type(data.EmoteInfo) ~= "table" then return false end
    if emoteVisualOriginalSounds[moduleInst] == nil then
        emoteVisualOriginalSounds[moduleInst] = data.EmoteInfo.Sound
    end
    data.EmoteInfo.Sound = rawSound
    return true
end


local SoundService = game:GetService("SoundService")

local emotePreloadInProgress = setmetatable({}, { __mode = "k" })
local emotePreloadCompleted = setmetatable({}, { __mode = "k" })


local function collectEmotePreloadDescendants(root)
    local found = {}
    local stack = root:GetChildren()
    local processed = 0
    while #stack > 0 do
        local instance = table.remove(stack)
        found[#found + 1] = instance
        for _, child in ipairs(instance:GetChildren()) do
            stack[#stack + 1] = child
        end
        processed = processed + 1
        if processed % 120 == 0 then task.wait() end
    end
    return found
end



local function preloadEmoteAssets(rawSound, sourceModule)
    if not sourceModule or not sourceModule:IsA("ModuleScript") then return end
    if emotePreloadInProgress[sourceModule] or emotePreloadCompleted[sourceModule] then return end
    emotePreloadInProgress[sourceModule] = true

    task.spawn(function()
        local temporarySounds = {}
        local finished = false
        local ok = pcall(function()
            local soundIds = type(rawSound) == "table" and rawSound or { rawSound }
            for _, soundId in pairs(soundIds) do
                if type(soundId) == "number" or type(soundId) == "string" then
                    local soundText = tostring(soundId)
                    if not soundText:find("rbxassetid://", 1, true) then
                        soundText = "rbxassetid://" .. soundText
                    end
                    local preloadSound = Instance.new("Sound")
                    preloadSound.SoundId = soundText
                    preloadSound.Volume = 0
                    preloadSound.Parent = SoundService
                    temporarySounds[#temporarySounds + 1] = preloadSound
                end
            end

            
            for first = 1, #temporarySounds, 4 do
                local batch = {}
                for i = first, math.min(first + 3, #temporarySounds) do
                    batch[#batch + 1] = temporarySounds[i]
                end
                pcall(function() ContentProvider:PreloadAsync(batch) end)
                task.wait()
            end

            if sourceModule.Parent then
                local assetsToPreload = {}
                local descendants = collectEmotePreloadDescendants(sourceModule)
                for _, descendant in ipairs(descendants) do
                    if descendant:IsA("Animation") or descendant:IsA("Sound") then
                        assetsToPreload[#assetsToPreload + 1] = descendant
                    end
                end
                for first = 1, #assetsToPreload, 32 do
                    local batch = {}
                    for i = first, math.min(first + 31, #assetsToPreload) do
                        batch[#batch + 1] = assetsToPreload[i]
                    end
                    pcall(function() ContentProvider:PreloadAsync(batch) end)
                    task.wait()
                end
            end
            finished = true
        end)

        for _, temporarySound in ipairs(temporarySounds) do
            if temporarySound and temporarySound.Parent then
                pcall(function() temporarySound:Destroy() end)
            end
        end
        emotePreloadInProgress[sourceModule] = nil
        if ok and finished then emotePreloadCompleted[sourceModule] = true end
    end)
end

-- โหลดแอนิเมชันของอีโมตล่วงหน้า (โหลด asset อย่างเดียว ไม่ยุ่งกับ Animator ของเกม)
function DFunctions.PrimeEmoteAssets(root)
    if typeof(root) ~= "Instance" then return end
    task.spawn(function()
        pcall(function()
            local list = {}
            for _, d in ipairs(root:GetDescendants()) do
                if d:IsA("Animation") or d:IsA("Sound") then list[#list + 1] = d end
            end
            if #list > 0 then ContentProvider:PreloadAsync(list) end
        end)
    end)
end

-- ข้อมูลของโมดูลอีโมต (ที่เกม require ไปแล้ว) อาจยังชี้ไปที่ Animation เก่า หรือเก็บ AnimationId เก่าเป็นตัวเลข/ข้อความ
-- ทำให้หลัง Apply ยังเล่นท่าเดิม (เช่นท่านอนบน Crystal แทน Rocking Stride) จึงชี้ข้อมูลทั้งหมดไปที่ของใหม่
function DFunctions.RepointEmoteData(targetModule, sourceModule, oldList, clones, noSpeed)
    if not (targetModule and targetModule:IsA("ModuleScript")) then return end
    local okT, tData = pcall(require, targetModule)
    if not okT or type(tData) ~= "table" then return end
    local byName, anims = {}, {}
    local function addNew(c)
        byName[c.Name] = byName[c.Name] or c
        if c:IsA("Animation") then anims[#anims + 1] = c end
    end
    for _, c in ipairs(clones) do
        addNew(c)
        for _, d in ipairs(c:GetDescendants()) do addNew(d) end
    end
    local instMap, idMap, k = {}, {}, 0
    for _, o in ipairs(oldList) do
        local new = byName[o.name]
        if o.isAnim then
            k = k + 1
            if not (new and new:IsA("Animation")) then new = anims[k] or anims[#anims] end
        end
        if new then
            instMap[o.inst] = new
            if o.isAnim then
                local d = tostring(o.id or ""):match("%d+")
                if d then idMap[d] = new end
            end
        end
    end
    local seen = {}
    local function fix(t, depth)
        if type(t) ~= "table" or seen[t] or depth > 4 then return end
        seen[t] = true
        pcall(function() if type(setreadonly) == "function" then setreadonly(t, false) end end)
        for key, v in pairs(t) do
            local tv = typeof(v)
            if tv == "Instance" then
                local new = instMap[v]
                if not new and v:IsA("Animation") and not v:IsDescendantOf(targetModule) and v.Parent == nil then new = anims[1] end
                if new then pcall(rawset, t, key, new) end
            elseif tv == "string" or tv == "number" then
                local d = tostring(v):match("^rbxassetid://(%d+)$") or tostring(v):match("^%d+$")
                local new = d and idMap[d]
                if new then
                    local nid = tostring(new.AnimationId):match("%d+")
                    if nid then pcall(rawset, t, key, tv == "number" and tonumber(nid) or ("rbxassetid://" .. nid)) end
                end
            elseif tv == "table" then
                fix(v, depth + 1)
            end
        end
    end
    fix(tData, 0)
    -- ตัวเลือกการเล่น (วน/ความเร็ว/ลำดับความสำคัญ) ใช้ตามอีโมตใหม่
    local okS, sData = pcall(require, sourceModule)
    if okS and type(sData) == "table" and type(sData.EmoteInfo) == "table" and type(tData.EmoteInfo) == "table" then
        for key, val in pairs(sData.EmoteInfo) do
            local lk = string.lower(tostring(key))
            if (lk:find("loop") or lk:find("speed") or lk:find("priority") or lk:find("fade") or lk:find("hold") or lk:find("anim"))
                and not (noSpeed and lk:find("speed"))
                and type(val) ~= "table" and typeof(val) ~= "Instance" then
                pcall(rawset, tData.EmoteInfo, key, val)
            end
        end
    end
end

-- ชี้ข้อมูลโมเดล/เอฟเฟกต์ของท่าใหม่เข้ามาให้ครบ (เดิมจับคู่ตามชื่อ ชื่อไม่ตรงเลยหาย)
function DFunctions.CopyEmoteData(targetModule, sourceModule, clones)
    local okT, tData = pcall(require, targetModule)
    local okS, sData = pcall(require, sourceModule)
    if not (okT and okS and type(tData) == "table" and type(sData) == "table") then
        return
    end
    local map = { [sourceModule] = targetModule }
    local byName = {}
    for _, c in ipairs(clones) do byName[c.Name] = c end
    local function pair(a, b)
        map[a] = b
        for _, child in ipairs(a:GetChildren()) do
            local other = b:FindFirstChild(child.Name)
            if other then pair(child, other) end
        end
    end
    for _, item in ipairs(sourceModule:GetChildren()) do
        if byName[item.Name] then pair(item, byName[item.Name]) end
    end
    local seen, moved = {}, 0
    local function convert(v, depth)
        if typeof(v) == "Instance" then
            moved = moved + 1
            return map[v] or v
        end
        if type(v) ~= "table" or depth > 5 then return v end
        if seen[v] then return seen[v] end
        local out = {}
        seen[v] = out
        for k, x in pairs(v) do out[k] = convert(x, depth + 1) end
        return out
    end
    local keep = { name = true, price = true, rarity = true, id = true, sound = true, icon = true, displayname = true }
    local function merge(from, to)
        pcall(function() if type(setreadonly) == "function" then setreadonly(to, false) end end)
        for k, v in pairs(from) do
            if k ~= "EmoteInfo" and not keep[string.lower(tostring(k))] then
                pcall(rawset, to, k, convert(v, 0))
            end
        end
    end
    merge(sData, tData)
    if type(sData.EmoteInfo) == "table" and type(tData.EmoteInfo) == "table" then
        merge(sData.EmoteInfo, tData.EmoteInfo)
    end
end

-- ===== Emote Visuals: สลับ ID อีโมตที่เกมเล่น (ไม่แก้โมดูลของเกม) =====
-- เกมเล่นท่าตามค่า "Emote" (เลข ID) ใน DataRegistry ของตัวเรา แล้วโหลดท่า/เสียง/เอฟเฟกต์จากไอเทมของ ID นั้นเอง
-- เมื่อค่านั้นเป็น ID ของ Current Emote จะเปลี่ยนเป็น ID ของ Desired Emote เฉพาะฝั่งเรา (คนอื่นยังเห็นท่าเดิม)
local EVS = { Map = {}, Active = nil, Conn = nil, Props = {}, Session = 0 }

local function emoteIdOf(module)
    local ok, all = pcall(ItemRegistry.GetAll)
    if ok and type(all) == "table" then
        for id, entry in pairs(all) do
            if type(entry) == "table" and entry.Module == module then
                local n = tonumber(id) or tonumber(entry.ID or entry.Id)
                if n then return n end
            end
        end
    end
    local okM, data = pcall(require, module)
    local id
    if okM and type(data) == "table" then id = data.ID or data.Id end
    return tonumber(id) or tonumber(module:GetAttribute("ID"))
end

local function readEmoteId()
    local mv = DFunctions.GetLiveMovement()
    local reg = mv and mv.DataRegistry
    if not reg or type(reg.Get) ~= "function" then return nil end
    local ok, v = pcall(function() return reg:Get("Emote") end)
    return ok and tonumber(v) or nil
end

local function clearEmoteVisualProps()
    EVS.Session = EVS.Session + 1
    for _, o in ipairs(EVS.Props) do pcall(function() o:Destroy() end) end
    EVS.Props = {}
end

local function localEmoteRig()
    local rigs = workspace:FindFirstChild("Rigs")
    if rigs then
        local char = LocalPlayer.Character
        local tag = char and char:GetAttribute("Tag")
        if tag ~= nil then
            local ok, data = pcall(function()
                return require(ReplicatedStorage.Services.Asset.RigService):GetRigFromTag(tag)
            end)
            local model = ok and type(data) == "table" and data.Model or nil
            if model and model.Parent == rigs then return model end
        end
        local byName = rigs:FindFirstChild(LocalPlayer.Name)
        if byName and byName:IsA("Model") then return byName end
    end
    return LocalPlayer.Character
end

-- ===== ส่วนที่คัดมาจาก Unlock All: โหลดเนื้อหา → สลับตอน Emote.Activate → ย้ำค่า → สร้างพร็อพ =====

-- อีโมตโหลดเนื้อหา (เอฟเฟกต์/พร็อพ/เสียง/ท่า) ทีหลังได้: ขอให้เกมโหลดให้ครบก่อนเล่น
local function loadEmoteContent(module)
    local want = tonumber(module:GetAttribute("ContentParts"))
    pcall(function()
        local svc = require(ReplicatedStorage.Services.Items.ClientItemService)
        local id = module:GetAttribute("ID")
        local okI, item = pcall(function() return svc:GetItemFromID(id) end)
        if okI and item then pcall(function() svc:GetContent(item) end) end
        pcall(function() svc:GetContent(id) end)
    end)
    if want then
        local t0 = os.clock()
        while #module:GetChildren() < want and os.clock() - t0 < 3 do
            task.wait(0.05)
        end
    end
    local names = {}
    for _, c in ipairs(module:GetChildren()) do
        local sub = {}
        for _, g in ipairs(c:GetChildren()) do sub[#sub + 1] = g.Name end
        names[#names + 1] = c.Name .. (#sub > 0 and ("[" .. table.concat(sub, ",", 1, math.min(#sub, 4)) .. "]") or "")
    end
    return #module:GetChildren(), want, table.concat(names, " ", 1, math.min(#names, 6))
end

local EVS_EMOTING = { Emoting = true, EmotingAir = true, EmotingSlide = true, EmotingSlideAir = true }

-- เกมไม่สร้างพร็อพ (CharacterClassic.EmoteModel) ให้ตอนเล่นท่าที่สลับมา จึงสร้างเอง (แบบเดียวกับ Unlock All)
local function spawnEmoteVisualProps(module)
    clearEmoteVisualProps()
    local session = EVS.Session
    task.spawn(function()
        task.wait(0.3) -- ให้เกมสร้างพร็อพของมันเองก่อน (ถ้ามี) จะได้ไม่ซ้ำ
        if session ~= EVS.Session then return end
        local model
        for _, c in ipairs(module:GetChildren()) do
            local em = c:FindFirstChild("EmoteModel")
            if em then
                if c.Name == "CharacterClassic" then model = em break end
                model = model or em
            end
        end
        local rig = localEmoteRig()
        if not model or not rig or rig:FindFirstChild("EmoteModel", true) then return end
        local clone = model:Clone()
        clone.Parent = rig
        EVS.Props[#EVS.Props + 1] = clone
        for _, d in ipairs(clone:GetDescendants()) do
            if d:IsA("Motor6D") then
                for _, key in ipairs({ "Part0", "Part1" }) do
                    local part = d[key]
                    if part and not clone:IsAncestorOf(part) then
                        local rigPart = rig:FindFirstChild(part.Name, true)
                        if rigPart and rigPart:IsA("BasePart") then pcall(function() d[key] = rigPart end) end
                    end
                end
            elseif d:IsA("BasePart") then
                pcall(function()
                    d.CanCollide = false
                    d.CanTouch = false
                    d.CanQuery = false
                    d.Massless = true
                end)
            end
        end
        -- เก็บพร็อพเมื่อเลิกเล่นท่า หรือครบเวลา
        local started = os.clock()
        while session == EVS.Session and clone.Parent do
            task.wait(0.2)
            local st = DFunctions.GetOwnState and DFunctions.GetOwnState() or nil
            local elapsed = os.clock() - started
            if elapsed > 90 then break end
            if elapsed > 1.5 and type(st) == "string" and not EVS_EMOTING[st] then break end
        end
        if session == EVS.Session then clearEmoteVisualProps() end
    end)
end

-- โหลดท่าเข้า Animator จริงล่วงหน้า (เล่นแบบน้ำหนักเกือบศูนย์แล้วหยุด) เพื่อให้เล่นครั้งแรกก็เห็นท่า
function EVS.WarmTracks(module)
    local rig = localEmoteRig()
    if not rig then return end
    local animator = rig:FindFirstChildWhichIsA("Animator", true)
    if not animator then return end
    local anims = {}
    for _, d in ipairs(module:GetDescendants()) do
        if d:IsA("Animation") and d.AnimationId ~= "" then anims[#anims + 1] = d end
    end
    local tracks = {}
    for _, a in ipairs(anims) do
        local ok, track = pcall(function() return animator:LoadAnimation(a) end)
        if ok and track then tracks[#tracks + 1] = track end
    end
    local t0 = os.clock()
    while os.clock() - t0 < 6 do
        local ready = true
        for _, tr in ipairs(tracks) do
            if tr.Length <= 0 then ready = false break end
        end
        if ready then break end
        task.wait(0.1)
    end
    for _, tr in ipairs(tracks) do
        pcall(function()
            tr:Play(0, 0.001, 1)
            tr:Stop(0)
            tr:Destroy()
        end)
    end
end

-- สลับเป็น Desired แล้วย้ำค่า (เซิร์ฟเวอร์ส่งค่าจริงกลับมาทับภายหลัง)
local function startEmoteSwap(swap)
    EVS.Token = (EVS.Token or 0) + 1
    local token = EVS.Token
    EVS.ActiveTo = swap.to
    pcall(DFunctions.SetEmote, swap.to)
    spawnEmoteVisualProps(swap.module)
    if not swap.ready then
        -- ยังโหลดไม่เสร็จตอนกดเล่น: พอโหลดเสร็จ สั่งเล่นซ้ำหนึ่งครั้ง
        task.spawn(function()
            local t0 = os.clock()
            while not swap.ready and os.clock() - t0 < 5 and token == EVS.Token do task.wait(0.1) end
            if swap.ready and token == EVS.Token then
                pcall(DFunctions.SetEmote, swap.to)
                spawnEmoteVisualProps(swap.module)
            end
        end)
    end
    task.spawn(function()
        local t0 = os.clock()
        while os.clock() - t0 < 6 and token == EVS.Token do
            task.wait(0.12)
            local cur = readEmoteId()
            if cur == nil or cur == 0 then
                if os.clock() - t0 > 0.5 then break end -- อีโมตจบแล้ว
            elseif cur ~= swap.to then
                pcall(DFunctions.SetEmote, swap.to)
            end
        end
        if token == EVS.Token then EVS.ActiveTo = nil end
    end)
end

local function isOwnEmote(obj)
    local char, mine = obj.Character, LocalPlayer.Character
    if not char or not mine then return false end
    if char == mine then return true end
    local a, b = char:GetAttribute("Tag"), mine:GetAttribute("Tag")
    return a ~= nil and a == b
end

local function installEmoteActivateHook()
    if EVS.Hooked then return true end
    local ok, class = pcall(function() return require(ReplicatedStorage.Objects.Items.Emote) end)
    if not ok or type(class) ~= "table" or type(class.Activate) ~= "function" then return false end
    local orig = class.Activate
    class.Activate = function(self, preview, ...)
        if not preview and next(EVS.Map) ~= nil then
            pcall(function()
                if not isOwnEmote(self) then return end
                local mod = self.EmoteModule
                local mid = mod and tonumber(mod:GetAttribute("ID"))
                if not mid then return end
                local swap = EVS.Map[mid]
                if swap then
                    task.defer(startEmoteSwap, swap)
                elseif mid ~= EVS.ActiveTo then
                    -- เล่นท่าอื่น: ยกเลิกการย้ำและเก็บพร็อพ
                    EVS.Token = (EVS.Token or 0) + 1
                    EVS.ActiveTo = nil
                    clearEmoteVisualProps()
                end
            end)
        end
        return orig(self, preview, ...)
    end
    EVS.Hooked = true
    return true
end

-- สำรอง: ถ้าติดตั้ง hook ไม่ได้ ใช้การเช็คค่า Emote เป็นระยะแทน
local function startEmoteVisualWatcher()
    if EVS.Conn then return end
    local acc = 0
    EVS.Conn = RunService.Heartbeat:Connect(function(dt)
        acc = acc + dt
        if acc < 0.1 then return end
        acc = 0
        if next(EVS.Map) == nil then return end
        local cur = readEmoteId()
        local swap = cur and EVS.Map[cur]
        if swap and EVS.ActiveTo ~= swap.to then startEmoteSwap(swap) end
    end)
end

-- ===== รูปและชื่อบนวงล้ออีโมต (วิธีเดียวกับ Unlock All) =====
-- ช่องที่เป็น Current Emote จะวาดรูป/ชื่อของ Desired Emote ทับ
EVS.Drawn, EVS.Reverse = {}, {}

local function evsRequire(...)
    local names = { ... }
    local ok, res = pcall(function()
        local inst = ReplicatedStorage
        for _, n in ipairs(names) do
            inst = inst:FindFirstChild(n)
            assert(inst, n)
        end
        return require(inst)
    end)
    return ok and res or nil
end

local function drawWheelSlot(popup, idx, id)
    local wheel = popup.Frame:FindFirstChild(idx <= 6 and "Wheel" or "Wheel2")
    local sf = wheel and wheel:FindFirstChild("Emote" .. ((idx - 1) % 6 + 1))
    if not sf then error("slot frame not found") end
    local item = EVS.ItemSvc:GetItemFromID(id)
    EVS.ItemSvc:ClearViewport(sf.ViewportFrame)
    EVS.ItemSvc:CreateViewport(item, sf.ViewportFrame)
    sf.TextLabel.Text = EVS.ItemSvc:GetName(item)
end

local function drawWheelOverlay(popup)
    if not EVS.ItemSvc or type(popup) ~= "table" or not popup.Frame or type(popup.Emotes) ~= "table" then return end
    EVS.Popup = popup
    for idx = 1, 12 do
        local id = tonumber(popup.Emotes[idx])
        local swap = id and EVS.Map[id]
        if swap then
            if pcall(drawWheelSlot, popup, idx, swap.to) then EVS.Drawn[idx] = id end
        elseif EVS.Drawn[idx] then
            if id then pcall(drawWheelSlot, popup, idx, id) end -- คืนรูปเดิมหลัง Reset
            EVS.Drawn[idx] = nil
        end
    end
end

local function installWheelOverlay()
    if EVS.WheelInstalled then return true end
    EVS.ItemSvc = evsRequire("Services", "Items", "ClientItemService")
    if not EVS.ItemSvc then return false end

    -- วงล้อแบบ popup: วาดทับหลังเกมวาดของจริง
    local popupClass = evsRequire("Services", "UI", "PopupService", "Types", "Emote")
    if popupClass and not EVS.PopupHooked then
        for _, name in ipairs({ "SetEquipped", "Show" }) do
            local orig = popupClass[name]
            if type(orig) == "function" then
                popupClass[name] = function(self, ...)
                    local r = table.pack(orig(self, ...))
                    task.defer(drawWheelOverlay, self)
                    return table.unpack(r, 1, r.n)
                end
            end
        end
        EVS.PopupService = evsRequire("Services", "UI", "PopupService")
        EVS.PopupHooked = true
    end

    -- วงล้อแบบใหม่ (EmoteWheel.Set): ส่ง ID ของ Desired ให้วาด แล้วตอนกดเลือกส่ง ID จริงกลับไปให้เซิร์ฟเวอร์
    local wheel = evsRequire("Client", "UI", "Game", "EmoteWheel")
    if not (wheel and type(wheel.Set) == "function") or type(hookmetamethod) ~= "function" or type(getnamecallmethod) ~= "function" then
        EVS.WheelInstalled = EVS.PopupHooked == true
        return EVS.WheelInstalled
    end
    local origSet = wheel.Set
    wheel.Set = function(list, ...)
        EVS.WheelList = list
        if type(list) == "table" then
            local out = table.clone(list)
            for k, v in pairs(out) do
                local swap = tonumber(v) and EVS.Map[tonumber(v)]
                if swap then
                    out[k] = swap.to
                    EVS.Reverse[swap.to] = tonumber(v)
                end
            end
            list = out
        end
        return origSet(list, ...)
    end
    local old
    old = hookmetamethod(game, "__namecall", function(self, ...)
        local method = getnamecallmethod()
        if method == "FireServer" and typeof(self) == "Instance" and self.Name == "CharacterTask" then
            local a1, a2 = ...
            local real = a1 == "Emote" and type(a2) == "number" and EVS.Reverse[a2]
            if real then
                local args = table.pack(...)
                args[2] = real
                if setnamecallmethod then setnamecallmethod(method) end
                return old(self, table.unpack(args, 1, args.n))
            end
        end
        if setnamecallmethod then setnamecallmethod(method) end
        return old(self, ...)
    end)
    EVS.Wheel = wheel
    EVS.WheelInstalled = true
    return true
end

local function refreshEmoteWheel()
    if EVS.Wheel and EVS.WheelList then pcall(EVS.Wheel.Set, EVS.WheelList) end
    local popup = EVS.Popup
    if not popup and EVS.PopupService then
        local ok, p = pcall(EVS.PopupService.GetPopup, EVS.PopupService, "Emote")
        if ok then popup = p end
    end
    if popup then pcall(drawWheelOverlay, popup) end
end

local function resetEmoteVisuals()
    EVS.Map = {}
    EVS.Token = (EVS.Token or 0) + 1
    EVS.ActiveTo = nil
    clearEmoteVisualProps()
    refreshEmoteWheel()
    EVS.Reverse = {}
    setEmoteVisualStatus("Reset: emotes are back to normal.", true)
end

local function applyEmoteVisualChange()
    local targetName = emoteVisualTrim(emoteVisualTargetName)
    local sourceName
    if emoteVisualMode == "Pick" then
        sourceName = emoteVisualTrim(emoteVisualPickName)
    else
        sourceName = emoteVisualTrim(emoteVisualSearchName)
    end
    emoteVisualSourceName = sourceName
    if targetName == "" or sourceName == "" then
        setEmoteVisualStatus("Failed: Please fill in both Current Emote and Desired Emote boxes.", false)
        return
    end

    local targetModule = findEmoteVisualModule(targetName)
    local sourceModule = findEmoteVisualModule(sourceName)
    if not targetModule then
        setEmoteVisualStatus("Failed: Current Emote not found — " .. targetName, false)
        return
    end
    if not sourceModule then
        setEmoteVisualStatus("Failed: Desired Emote not found — " .. sourceName, false)
        return
    end
    if targetModule == sourceModule then
        setEmoteVisualStatus("Failed: Cannot use the same emote for both.", false)
        return
    end

    local fromId, toId = emoteIdOf(targetModule), emoteIdOf(sourceModule)
    if not fromId or not toId then
        setEmoteVisualStatus("Failed: Could not read the emote ID of " .. (fromId and sourceName or targetName), false)
        return
    end

    -- ลงทะเบียนและวาดวงล้อก่อน ไม่ต้องรอโหลด (การโหลดของเกมอาจค้างได้)
    local swap = { to = toId, module = sourceModule, ready = false }
    EVS.Map[fromId] = swap
    if not installEmoteActivateHook() then startEmoteVisualWatcher() end
    local okWheel, wheelReady = pcall(installWheelOverlay)
    if okWheel and wheelReady then refreshEmoteWheel() end
    setEmoteVisualStatus("Loading " .. sourceModule.Name .. "...", true)

    task.spawn(function()
        local done = false
        task.spawn(function()
            pcall(loadEmoteContent, sourceModule)
            pcall(preloadEmoteAssets, getEmoteVisualSound(sourceModule), sourceModule)
            DFunctions.PreloadedEmotes = DFunctions.PreloadedEmotes or {}
            DFunctions.PreloadedEmotes[toId] = nil -- พรีโหลดท่าใหม่อีกรอบหลังเนื้อหาครบ
            DFunctions.EmoteModuleById = nil
            task.spawn(pcall, DFunctions.PreloadEmoteAnimations, toId)
            pcall(EVS.WarmTracks, sourceModule)
            done = true
        end)
        local t0 = os.clock()
        while not done and os.clock() - t0 < 10 do task.wait(0.1) end
        if EVS.Map[fromId] ~= swap then return end -- ถูก Reset หรือเปลี่ยนท่าไปแล้ว
        swap.ready = true
        refreshEmoteWheel()
        setEmoteVisualStatus((done and "Successful! " or "Applied (still downloading): ")
            .. targetModule.Name .. " --> " .. sourceModule.Name
            .. (okWheel and wheelReady and "\nReopen the emote wheel to see it." or "\nThe wheel icon could not be changed here."), true)
    end)
end

Tabs.Visuals:AddParagraph({
    Title = "Caution :",
    Content = "Please Choose an Emote Variants First Before Using This Feature",
    Color = Color3.fromRGB(255, 190, 70),
    TextColor3 = Color3.fromRGB(255, 190, 70)
})

Tabs.Visuals:AddDropdown("EvadeEmoteVariant", {
    Title = "Emote Selection Variant",
    Values = {"Search", "Pick"},
    Multi = false,
    Default = 1
}):OnChanged(function(value)
    if type(value) == "number" then
        value = ({"Search", "Pick"})[value] or "Search"
    end
    emoteVisualMode = tostring(value or "Search") == "Pick" and "Pick" or "Search"
    local selectedName = emoteVisualMode == "Pick" and emoteVisualPickName or emoteVisualSearchName
    selectedName = emoteVisualTrim(selectedName)
    if selectedName ~= "" then
        local selectedModule = findEmoteVisualModule(selectedName)
        if selectedModule then
            preloadEmoteAssets(getEmoteVisualSound(selectedModule), selectedModule)
        end
    end
    setEmoteVisualStatus("Selection mode: " .. emoteVisualMode, true)
end)

Tabs.Visuals:AddInput("EvadeCurrentEmote", {
    Title = "Current Emote",
    Default = "",
    Placeholder = "Enter the current emote name (e.g. Popular)",
    Finished = true,
    Callback = function(value)
        emoteVisualTargetName = tostring(value or "")
    end
})


Tabs.Visuals:AddInput("EvadeDesiredEmoteSearch", {
    Title = "Desired Emote (Search)",
    Default = "",
    Placeholder = "Type desired emote name",
    Finished = true,
    Callback = function(value)
        emoteVisualSearchName = tostring(value or "")
        if emoteVisualMode == "Search" then
            local selectedName = emoteVisualTrim(emoteVisualSearchName)
            local selectedModule = selectedName ~= "" and findEmoteVisualModule(selectedName) or nil
            if selectedModule then
                preloadEmoteAssets(getEmoteVisualSound(selectedModule), selectedModule)
                setEmoteVisualStatus("Preloading: " .. selectedName, true)
            elseif selectedName ~= "" then
                setEmoteVisualStatus("Search entered — module not found yet: " .. selectedName, false)
            end
        end
    end
})


local emoteVisualDropdown = Tabs.Visuals:AddDropdown("EvadeSelectEmotePick", {
    Title = "Desired Emote (Pick)",
    Values = EMOTE_VISUAL_NAMES,
    Multi = false,
    Default = 1
})
emoteVisualDropdown:OnChanged(function(value)
    if type(value) == "number" then
        emoteVisualPickName = EMOTE_VISUAL_NAMES[value] or EMOTE_VISUAL_NAMES[1]
    else
        emoteVisualPickName = tostring(value or EMOTE_VISUAL_NAMES[1])
    end
    if emoteVisualMode == "Pick" then
        local selectedModule = findEmoteVisualModule(emoteVisualPickName)
        if selectedModule then
            preloadEmoteAssets(getEmoteVisualSound(selectedModule), selectedModule)
            setEmoteVisualStatus("Preloading: " .. emoteVisualPickName, true)
        end
    end
end)

Tabs.Visuals:AddButton({
    Title = "Apply Emote Visuals",
    Description = "Applies the emote selected by the active Search/Pick variant.",
    Callback = applyEmoteVisualChange
})

Tabs.Visuals:AddButton({
    Title = "Reset Emote Visuals",
    Description = "Stops swapping and removes the added emote props.",
    Callback = resetEmoteVisuals
})

emoteVisualStatusControl = Tabs.Visuals:AddParagraph({
    Title = "Emote Status",
    Content = "Ready — choose Search or Pick, select the desired emote, then Apply.",
    Color = Color3.fromRGB(170, 170, 170),
    TextColor3 = Color3.fromRGB(170, 170, 170)
})
end)()




local visualReplicatedDescendants = nil
local visualReplicatedDescendantsBuilding = false
getVisualReplicatedDescendants = function()
    if visualReplicatedDescendants then
        return visualReplicatedDescendants
    end
    if visualReplicatedDescendantsBuilding then
        repeat task.wait(0.05) until not visualReplicatedDescendantsBuilding
        return visualReplicatedDescendants or {}
    end

    local rep = ReplicatedStorage
    if not rep then return {} end
    visualReplicatedDescendantsBuilding = true
    local ok, result = pcall(function()
        local found = {}
        local stack = rep:GetChildren()
        local processed = 0
        while #stack > 0 do
            local instance = table.remove(stack)
            found[#found + 1] = instance
            local children = instance:GetChildren()
            for _, child in ipairs(children) do
                stack[#stack + 1] = child
            end
            processed = processed + 1
            if processed % 180 == 0 then
                task.wait()
            end
        end
        return found
    end)
    visualReplicatedDescendantsBuilding = false
    if ok and type(result) == "table" then
        visualReplicatedDescendants = result
    else
        visualReplicatedDescendants = {}
    end
    return visualReplicatedDescendants
end


--==================================================
-- YINYANG CARRY VISUALS & LOOP SOUND (SOUND OVERWRITE FIX)
--==================================================
;(function()
Tabs.Visuals:AddSection("Carry Visuals Changer")

local carryModuleCache = {}
local carryExactModuleCache = {}
local carryRegistryIndexed = false
local carryTargetName, carrySourceName = "", ""
local carryStatusControl

local activeCarrySoundId = nil
local activeCarrySoundInstance = nil
local isCarryingActive = false
local carryLoopCoroutine = nil

local function carryTrim(value)
return tostring(value or ""):gsub("^%s+", ""):gsub("%s+$", "")
end

local function carryKey(value)
return string.lower((tostring(value or ""):gsub("%s+", "")))
end

local function setCarryStatus(message, success)
local handle = carryStatusControl
if not handle then return end
local color = success and Color3.fromRGB(80, 220, 125) or Color3.fromRGB(255, 75, 75)
local real = handle._real

local function updateObject(obj, depth)
if obj == nil or depth > 4 then return end
if typeof(obj) == "Instance" then
if obj:IsA("TextLabel") or obj:IsA("TextButton") or obj:IsA("TextBox") then
if not obj.Name:lower():find("title", 1, true) then
obj.Text = message
obj.TextColor3 = color
end
else
for _, descendant in ipairs(obj:GetDescendants()) do
if descendant:IsA("TextLabel") or descendant:IsA("TextButton") or descendant:IsA("TextBox") then
if not descendant.Name:lower():find("title", 1, true) then
descendant.Text = message
descendant.TextColor3 = color
end
end
end
end
return
end
if type(obj) ~= "table" then return end
for _, methodName in ipairs({"SetText", "SetContent", "SetDesc", "SetDescription", "SetValue"}) do
if type(obj[methodName]) == "function" then
pcall(function() obj[methodName](obj, message) end)
end
end
pcall(function() obj.Content = message end)
pcall(function() obj.Description = message end)
pcall(function() obj.Text = message end)
pcall(function() obj.TextColor3 = color end)
pcall(function() obj.Color = color end)
end
pcall(function() updateObject(real, 0) end)

end

local function carryCategoryMatches(value)
local category = string.lower(tostring(value or "")):gsub("[%s_%-]", "")
return category:find("carry", 1, true) ~= nil
or category:find("interaction", 1, true) ~= nil
or category:find("action", 1, true) ~= nil
or category:find("rescue", 1, true) ~= nil
or category:find("animation", 1, true) ~= nil
end

local function registerCarryModule(module)
if not module or not module:IsA("ModuleScript") or module.Name == "Registry" then return end
if not carryExactModuleCache[module.Name] then
carryExactModuleCache[module.Name] = module
end
local key = carryKey(module.Name)
if not carryModuleCache[key] then carryModuleCache[key] = module end
end

local function indexCarryModules()
if carryRegistryIndexed then return true end
local rep = game:GetService("ReplicatedStorage")
local items = rep and rep:FindFirstChild("Items")
local registryModule = items and items:FindFirstChild("Registry")
if registryModule and registryModule:IsA("ModuleScript") then
local ok, registry = pcall(require, registryModule)
if ok and type(registry) == "table" and type(registry.GetAll) == "function" then
local okAll, entries = pcall(registry.GetAll)
if okAll and type(entries) == "table" then
for _, entry in pairs(entries) do
if type(entry) == "table" then
local categories = entry.Categories
local matched = false
if type(categories) == "table" then
for k, v in pairs(categories) do
if carryCategoryMatches(k) or carryCategoryMatches(v) then
matched = true
break
end
end
else
matched = carryCategoryMatches(categories)
end
if matched then registerCarryModule(entry.Module) end
end
end
end
end
end
if rep then
for _, descendant in ipairs(rep:GetDescendants()) do
if descendant:IsA("ModuleScript") and descendant ~= registryModule then
local matched = carryCategoryMatches(descendant.Name)
local ancestor = descendant.Parent
while not matched and ancestor and ancestor ~= rep do
matched = carryCategoryMatches(ancestor.Name)
ancestor = ancestor.Parent
end
if matched then registerCarryModule(descendant) end
end
end
end
carryRegistryIndexed = true
return true
end

-- (ไม่สแกนโมดูลเกมตอนเปิดสคริปต์ จะสแกนเมื่อใช้ Carry visual จริง)

local function findCarryModule(name)
local clean = carryTrim(name)
if clean == "" then return nil end
local exact = carryExactModuleCache[clean]
if exact and exact.Parent then return exact end
local key = carryKey(clean)
local cached = carryModuleCache[key]
if cached and cached.Parent then return cached end
indexCarryModules()
return carryExactModuleCache[clean] or carryModuleCache[key]
end

local function stopLiveCarrySound()
isCarryingActive = false
if carryLoopCoroutine then
pcall(task.cancel, carryLoopCoroutine)
carryLoopCoroutine = nil
end
pcall(function()
if activeCarrySoundInstance then
activeCarrySoundInstance:Stop()
activeCarrySoundInstance:Destroy()
activeCarrySoundInstance = nil
end
end)
end

-- เก็บสำเนา "ของเดิม" ของโมดูล carry ไว้ก่อนแก้ครั้งแรก (children + ค่าเสียงในตาราง)
-- เพื่อให้เปลี่ยนซ้ำกี่ครั้งก็ได้ค่าถูก ไม่เอาของที่ถูกแก้ไปแล้วมาปนกัน
local carryOriginals = setmetatable({}, { __mode = "k" })

-- ปลดล็อกตารางที่ถูก freeze เพื่อแก้ค่าได้
local function makeWritable(t)
local frozen = false
pcall(function() frozen = table.isfrozen(t) end)
if frozen then
if type(setreadonly) == "function" then
pcall(setreadonly, t, false)
elseif type(make_writeable) == "function" then
pcall(make_writeable, t)
end
end
end

-- คัดลอกค่า: ตารางคัดลอกใหม่, Instance แปลงตาม map (ของต้นแบบ -> สำเนาที่วางใน Current Carry)
local function copyValue(v, map, seen)
if typeof(v) == "Instance" then return (map and map[v]) or v end
if type(v) ~= "table" or getmetatable(v) ~= nil then return v end
seen = seen or {}
if seen[v] then return seen[v] end
local out = {}
seen[v] = out
for k, x in pairs(v) do out[k] = copyValue(x, map, seen) end
return out
end

-- จำ "ของเดิม" ของโมดูลครั้งแรกที่แตะ: เก็บ Instance ตัวจริง (ห้าม Destroy เพราะข้อมูลของเกมยังอ้างถึง)
local function snapshotCarry(module)
if carryOriginals[module] then return carryOriginals[module] end
local snap = { children = module:GetChildren() }
local ok, data = pcall(require, module)
if ok and type(data) == "table" then
snap.hasData = true
snap.live = data
snap.raw = {}
for k, v in pairs(data) do snap.raw[k] = copyValue(v) end
snap.Sound = snap.raw.Sound
snap.SoundId = snap.raw.SoundId
snap.Audio = snap.raw.Audio
local ci = snap.raw.CarryInfo
if type(ci) == "table" then
snap.CarryInfoSound = ci.Sound
snap.CarryInfoSoundId = ci.SoundId
end
end
carryOriginals[module] = snap
return snap
end

local function firstSoundIn(children)
for _, c in ipairs(children) do
if c:IsA("Sound") and c.SoundId ~= "" then return c.SoundId end
local inner = c:FindFirstChildWhichIsA("Sound", true)
if inner and inner.SoundId ~= "" then return inner.SoundId end
end
return nil
end

-- ล้างเสียงเก่าทั้งหมด แล้วตั้งเสียงของ Desired Carry ใหม่ (ใช้ข้อมูลจากสำเนาต้นฉบับเสมอ)
local function extractAndStoreCarrySound(targetModule, sourceSnap)
stopLiveCarrySound()
activeCarrySoundId = nil

local foundSoundId = firstSoundIn(sourceSnap.children)

if not foundSoundId and sourceSnap.hasData then
local candidates = { sourceSnap.Sound, sourceSnap.SoundId, sourceSnap.CarryInfoSound,
sourceSnap.CarryInfoSoundId, sourceSnap.Audio }
for _, val in ipairs(candidates) do
if val ~= nil then
if type(val) == "table" then
foundSoundId = val[1] or val.SoundId or val.Id or val.Sound
else
foundSoundId = val
end
if foundSoundId ~= nil and tostring(foundSoundId) ~= "" then break end
end
end
end

if foundSoundId ~= nil and tostring(foundSoundId) ~= "" then
local soundString = tostring(foundSoundId)
if not soundString:find("rbxassetid://", 1, true)
and not soundString:find("rbxasset://", 1, true)
and not soundString:find("https://", 1, true) then
soundString = "rbxassetid://" .. soundString
end
activeCarrySoundId = soundString
if DFunctions.InstallCarrySoundHook then DFunctions.InstallCarrySoundHook() end
end

end

local function playLiveCarrySound()
if not activeCarrySoundId or isCarryingActive then return end
isCarryingActive = true
if carryLoopCoroutine then
pcall(task.cancel, carryLoopCoroutine)
carryLoopCoroutine = nil
end

carryLoopCoroutine = task.spawn(function()
while isCarryingActive do
local okLoop, loopErr = pcall(function()
if activeCarrySoundInstance then
activeCarrySoundInstance:Stop()
activeCarrySoundInstance:Destroy()
activeCarrySoundInstance = nil
end
local snd = Instance.new("Sound")
snd.SoundId = activeCarrySoundId
snd.Volume = 1.0
snd.Parent = game:GetService("SoundService")
activeCarrySoundInstance = snd
local ended = false
local conn
conn = snd.Ended:Connect(function()
ended = true
if conn then conn:Disconnect() end
end)
snd:Play()
while isCarryingActive and not ended and snd.IsPlaying do
task.wait(0.1)
end
if conn then conn:Disconnect() end
if snd and snd.Parent then snd:Destroy() end
if activeCarrySoundInstance == snd then activeCarrySoundInstance = nil end
end)
if not okLoop then DFunctions.Noop(loopErr) end
if not isCarryingActive then break end
task.wait(0.05)
end
end)

end

-- ติดตั้ง hook เฉพาะตอนผู้เล่นตั้งเสียงอุ้มเอง (ไม่ไปคั่นคำสั่งเกมตั้งแต่เปิดสคริปต์ กันปุ่มโต้ตอบ/เปิดประตูพัง)
function DFunctions.InstallCarrySoundHook()
if DFunctions.CarrySoundHooked then return end
if typeof(hookmetamethod) == "function" then
DFunctions.CarrySoundHooked = true
local oldNamecall
oldNamecall = hookmetamethod(game, "__namecall", function(self, ...)
local method = getnamecallmethod()
local args = {...}
if method == "FireServer" and not DFunctions.CarryTemplate and not DFunctions.IsFiringCarry and typeof(self) == "Instance" then
DFunctions.RecordCall(self, args, select("#", ...))
end
if method == "FireServer" and args[1] == "Carry" then
local known = DFunctions.RemoteCache.Interact
if (not known or not known.Parent) and typeof(self) == "Instance" then
DFunctions.RemoteCache.Interact = self
end
end
if self == DFunctions.RemoteCache.Interact and method == "FireServer" and args[1] == "Carry" then
if args[2] ~= nil then
playLiveCarrySound()
else
stopLiveCarrySound()
end
end
setnamecallmethod(method)
return oldNamecall(self, ...)
end)
end
end

-- ให้เกมที่ค้นหาไอเท็มด้วย ID ของ Current Carry ได้ของ Desired ไปแทน (เอฟเฟกต์/โมเดลอุ้ม/ท่าโหลดตาม ID)
DFunctions.CarryRedirect = DFunctions.CarryRedirect or {}
function DFunctions.SetCarryRedirect(fromId, toId)
if type(fromId) ~= "number" or type(toId) ~= "number" then return end
DFunctions.CarryRedirect[fromId] = toId
if DFunctions.CarryLookupHooked then return end
DFunctions.CarryLookupHooked = true
local function wrapAll(path, names)
local ok, mod = pcall(function()
local c = ReplicatedStorage
for _, n in ipairs(path) do c = c:FindFirstChild(n) end
return require(c)
end)
if not ok or type(mod) ~= "table" then return end
for _, name in ipairs(names) do
local orig = mod[name]
if type(orig) == "function" then
local old = nil
local function swapped(...)
local a = table.pack(...)
local R = DFunctions.CarryRedirect
if type(a[1]) == "number" and R[a[1]] then
a[1] = R[a[1]]
elseif type(a[2]) == "number" and R[a[2]] then
a[2] = R[a[2]]
end
return old(table.unpack(a, 1, a.n))
end
if type(hookfunction) == "function" then
pcall(function() old = hookfunction(orig, swapped) end)
end
if not old then
old = orig
makeWritable(mod)
pcall(rawset, mod, name, swapped)
end
end
end
end
wrapAll({ "Items", "Registry" }, { "GetById", "TryGetById", "RequireById" })
wrapAll({ "Services", "Items", "ClientItemService" }, { "GetItemFromID", "GetItemNameFromID" })
end

local function applyCarryVisualChange()
local targetName, sourceName = carryTrim(carryTargetName), carryTrim(carrySourceName)
if targetName == "" or sourceName == "" then
setCarryStatus("Failed: Fill in both Current Carry and Desired Carry.", false)
return
end
local targetModule, sourceModule = findCarryModule(targetName), findCarryModule(sourceName)
if not targetModule then
setCarryStatus("Failed: Current carry not found — " .. targetName, false)
return
end
if not sourceModule then
setCarryStatus("Failed: Desired carry not found — " .. sourceName, false)
return
end
if targetModule == sourceModule then
setCarryStatus("Failed: Choose two different carry items.", false)
return
end

-- ทำแบบเดียวกับ Emote Visuals Changer: วางสำเนาลูกของ Desired แล้วชี้ข้อมูลของเกมมาที่ของใหม่
-- โมดูลบางตัวโหลดเนื้อหา (อนิเมชัน/เอฟเฟกต์/เสียง) ทีหลัง: ขอโหลดและรอก่อนคัดลอก
local missingContent = {}
for _, m in ipairs({ sourceModule, targetModule }) do
local want = tonumber(m:GetAttribute("ContentParts"))
if want and #m:GetChildren() < want then
pcall(function()
local svc = require(ReplicatedStorage.Services.Items.ClientItemService)
local id = m:GetAttribute("ID")
local okI, item = pcall(function() return svc:GetItemFromID(id) end)
if okI and item then pcall(function() svc:GetContent(item) end) end
pcall(function() svc:GetContent(id) end)
end)
local t0 = os.clock()
local lastCount, stable = #m:GetChildren(), os.clock()
while #m:GetChildren() < want and os.clock() - t0 < 1 do
task.wait(0.05)
if #m:GetChildren() ~= lastCount then
lastCount, stable = #m:GetChildren(), os.clock()
elseif lastCount > 0 and os.clock() - stable > 0.15 then
break -- เนื้อหาหยุดเพิ่มแล้ว ไม่ต้องรอต่อ
end
end
if #m:GetChildren() < want then
missingContent[#missingContent + 1] = m.Name .. " " .. #m:GetChildren() .. "/" .. want
end
end
end

local sourceSnap = snapshotCarry(sourceModule)
local targetSnap = snapshotCarry(targetModule)

local clones = {}
for _, child in ipairs(sourceSnap.children) do
local ok, clone = pcall(function() return child:Clone() end)
if ok and clone then clones[#clones + 1] = clone end
end
if #clones == 0 then
setCarryStatus("Failed: Desired carry has no loaded content yet. Preview or equip it once, then apply again.", false)
return
end

local oldList = {}
for _, item in ipairs(targetModule:GetDescendants()) do
oldList[#oldList + 1] = { inst = item, name = item.Name, isAnim = item:IsA("Animation"), id = item:IsA("Animation") and item.AnimationId or nil, class = item.ClassName }
end

local okApply, err = pcall(function()
for _, child in ipairs(targetModule:GetChildren()) do
if table.find(targetSnap.children, child) then child.Parent = nil else child:Destroy() end
end
for _, clone in ipairs(clones) do clone.Parent = targetModule end
end)
if not okApply then
setCarryStatus("Failed: " .. tostring(err), false)
return
end
pcall(DFunctions.RepointEmoteData, targetModule, sourceModule, oldList, clones, true)
pcall(DFunctions.SetCarryRedirect, targetModule:GetAttribute("ID"), sourceModule:GetAttribute("ID"))

pcall(function()
local data = targetSnap.live
if not data then return end
makeWritable(data)
-- อ้างอิงที่ยังชี้ของเก่า (ชื่อไม่ตรงกัน) -> จับคู่ด้วยชนิดเดียวกันในของใหม่
local byClass = {}
for _, c in ipairs(targetModule:GetDescendants()) do byClass[c.ClassName] = byClass[c.ClassName] or c end
local oldSet = {}
for _, o in ipairs(oldList) do oldSet[o.inst] = o.class end
local seen = {}
local function fix(t, depth)
if seen[t] or depth > 4 then return end
seen[t] = true
makeWritable(t)
for k, v in pairs(t) do
if typeof(v) == "Instance" and oldSet[v] then
if byClass[oldSet[v]] then pcall(rawset, t, k, byClass[oldSet[v]]) end
elseif type(v) == "table" then
fix(v, depth + 1)
end
end
end
fix(data, 0)
-- เสียงที่เก็บเป็นข้อความ/ตัวเลขในข้อมูล
if sourceSnap.raw then
for _, key in ipairs({ "Sound", "SoundId", "Audio" }) do
pcall(rawset, data, key, copyValue(sourceSnap.raw[key]))
end
local ci = rawget(data, "CarryInfo")
if type(ci) == "table" then
makeWritable(ci)
pcall(rawset, ci, "Sound", sourceSnap.CarryInfoSound)
pcall(rawset, ci, "SoundId", sourceSnap.CarryInfoSoundId)
end
end
end)


-- โหลดแอนิเมชัน/เสียงของ carry ใหม่ล่วงหน้า กันท่าค้าง/เสียงช้า
task.spawn(function()
local assets = {}
for _, d in ipairs(targetModule:GetDescendants()) do
if d:IsA("Animation") or d:IsA("Sound") then assets[#assets + 1] = d end
end
if #assets > 0 then pcall(function() game:GetService("ContentProvider"):PreloadAsync(assets) end) end
end)

-- บังคับเคลียร์เสียงเก่าและตั้งเสียงของ Desired Carry ตัวล่าสุดทันที
extractAndStoreCarrySound(targetModule, sourceSnap)

local soundInfo = activeCarrySoundId and (" (Sound: " .. activeCarrySoundId .. ")") or " (No Sound Found)"
setCarryStatus("Success! Carry " .. targetName .. " -> " .. sourceName .. soundInfo, true)

end

Tabs.Visuals:AddInput("YYCurrentCarry", {
Title = "Current Carry",
Default = "",
Placeholder = "Type current carry name",
Finished = true,
Callback = function(value) carryTargetName = tostring(value or "") end
})

Tabs.Visuals:AddInput("YYDesiredCarry", {
Title = "Desired Carry",
Default = "",
Placeholder = "Type desired carry name",
Finished = true,
Callback = function(value) carrySourceName = tostring(value or "") end
})

Tabs.Visuals:AddButton({
Title = "Apply Carry Visuals",
Description = "Changes carry template and hooks sound to loop continuously using Desired Carry sound.",
Callback = applyCarryVisualChange
})

carryStatusControl = Tabs.Visuals:AddParagraph({
Title = "Carry Status",
Content = "Ready — enter both carry names and click Apply.",
Color = Color3.fromRGB(170, 170, 170),
TextColor3 = Color3.fromRGB(170, 170, 170)
})

end)()




--==================================================
-- YINYANG UNLOCK ALL
--==================================================
-- UNLOCK ALL  (emotes + cosmeticos + personajes + auras)  -- SOLO VISUAL / LOCAL
-- Fusion de YY_EmoteUnlockVisual_TEST + YY_CosmeticUnlockVisual_TEST_v2.
-- No hace nada hasta que se activa el toggle "Unlock All" (pestana Extra).
--   * Menu: el selector del inventario muestra todo como desbloqueado; al elegir
--     algo que no tienes NO se manda nada al servidor (queda solo en local).
--   * Rueda de emotes: el emote visual se ve y se reproduce solo en tu cliente.
--   * Partida: al armarse TU personaje se cambia la lista Cosmetics solo en tu
--     cliente (se aplica al aparecer/reaparecer, no a uno ya armado).
--   * Personaje: ventajas (Perk), animaciones de arrastre (CarryAnimation) y
--     etiquetas de nombre (Nametag) tambien aparecen desbloqueadas en el menu.
--     En partida, ventajas y etiqueta se cambian solo en tu cliente cuando el
--     servidor actualiza esos datos de tu personaje (DataRegistry.SetTerm).
--     La animacion de arrastre queda SOLO en el menu: el cliente no lee ese dato.
--   * Skins de herramientas (modificador de tools): todas aparecen en el menu; al elegir una que no
--     tienes queda solo en local; en partida, cuando tu herramienta lee ToolSkins (DataRegistry.Get)
--     se le da la skin elegida, solo en tu cliente. Los colocables (trampolin, teleport, barrera,
--     speed pad, mina) los crea el servidor con el atributo "Skin": al dibujarlos en tu pantalla
--     (DeployableService.Build) se les pone la skin elegida si el dueño ("Owner") sos vos.
--   * Emote slots 7-12 (paquete pago "MoreEmotes"): el menu muestra los 12 y la rueda los usa.
--     El servidor no deja equipar ahi sin el paquete, asi que son VISUALES: al usarlos se manda
--     un emote real de tus slots 1-6 y tu cliente muestra el elegido.
--   * Boombox: el slot aparece aunque no tengas el paquete y las 4 boombox figuran como tuyas.
--     En partida el servidor manda Boombox = 0 (o la tuya real): en tu cliente se cambia por la
--     elegida y el juego la dibuja con su propio SetupBoombox. SetBoombox(id) acepta tambien las
--     skins UGC de Relics (tag "RelicsUGCSkin" con atributo ID).
--   * Apagar el toggle restaura todo.
-- API: getgenv().YY_UnlockAll = { Enable, Disable, IsEnabled, Status, SetType,
--      Log, FakeEmotes, FakeCosmetics, FakeSkins, LastBuild,
--      GetBoomboxSkins, GetBoombox, SetBoombox, Snapshot, ApplySnapshot, RandomLook }
-- ============================================================================
;(function()
local GENV = (type(getgenv) == "function" and getgenv()) or _G
if GENV.YY_UnlockAll and GENV.YY_UnlockAll.Disable then
    pcall(GENV.YY_UnlockAll.Disable)
end

GENV.YY_UnlockAll = (function()
    local M = {}

    local Players = game:GetService("Players")
    local RS = game:GetService("ReplicatedStorage")
    local StarterGui = game:GetService("StarterGui")
    local LP = Players.LocalPlayer

    ------------------------------------------------------------------ log
    local PREFIX = "[YY-UnlockAll]"
    local LOG = {}
    local function log(...)
        local parts = {}
        for i = 1, select("#", ...) do
            parts[i] = tostring((select(i, ...)))
        end
        local line = PREFIX .. " " .. table.concat(parts, " ")
        LOG[#LOG + 1] = line
        if #LOG > 200 then
            table.remove(LOG, 1)
        end
        DFunctions.Noop(line)
    end

    ------------------------------------------------------------------ carga de modulos
    local function path(root, ...)
        local cur = root
        for _, name in ipairs({ ... }) do
            if not cur then
                return nil
            end
            cur = cur:WaitForChild(name, 10)
        end
        return cur
    end

    local function req(label, ...)
        local names = { ... }
        local ok, res = pcall(function()
            local inst = path(RS, table.unpack(names))
            if not inst then
                error("no se encontro la ruta")
            end
            return require(inst)
        end)
        if not ok then
            log("FALLO cargando", label, "->", tostring(res))
            return nil
        end
        return res
    end

    ------------------------------------------------------------------ estado
    local active = false -- parches aplicados
    local gen = 0 -- invalida un Enable en curso cuando se llama Disable/Enable de nuevo
    local patches = {}
    local patchResults = {}

    local fakeE = {} -- emotes:    [indiceSlot 1..12] = idEmoteVisual
    local fakeC = {} -- cosmeticos: [nombreSlot]      = idItemVisual (p.ej. "CosmeticSlot_1")
    local pending = nil -- ultimo slot pulsado en la rueda { slot, t }
    local popupInst = nil -- instancia del popup de la rueda
    local InvPageMods = {} -- paginas nuevas del inventario (Picker/Details/Board)
    local WheelMod = nil -- EmoteWheel nuevo (Client.UI.Game.EmoteWheel)
    local wheelRaw = nil
    local wheelMap = {} -- [idVisual] = { slot, real }
    local wheelHookOn, wheelHookInstalled = false, false
    local warnedOverlay = false
    local lastBuild = {} -- diagnostico del ultimo armado de TU personaje

    local emoteOn, cosOn = false, false
    -- Skins de herramientas y emote slots extra
    local UA2 = {
        fakeS = {},          -- skins: [idItem] = idSkin visual
        SKINS = {},          -- ids de todas las skins (items del Registry con "Original")
        SKINSET = {},
        skinOn = false,
        extraLocked = false, -- true si NO compraste "MoreEmotes" (slots 7-12 bloqueados de verdad)
        slotsOn = false,
        warnedNoBase = false,
    }
    local fakeS = UA2.fakeS

    -- Modulos del juego (se cargan en Enable)
    local Registry, Inventory, Loadout, PopupService, EmotePopup, EmoteClass, ItemSvc, RigClass, DataRegClass
    local PackageMod, SlotsView
    local EventSvc, ShopsSvc -- fix8: tienda de evento (UserData.Event / UserData.Shops)

    -- Originales para uso interno (nunca pasan por los parches)
    local origGetOwned, origOwns, origIsEquipped, origGetFromSlot, origSlotTypeForSlot, origSetEquipped
    local ItemSlotType -- id de item -> tipo de slot (Inventory.GetItemSlotType, se verifica al activar)

    -- Listas
    local ALL, ALLSET = {}, {} -- emotes
    -- Valores de EquipInfo.SlotType (Loadout.Config): CosmeticSlot_1/2, CharacterSlot, UnusualSlot,
    -- PerkSlot_1/2, CarryAnimationSlot, NametagSlot
    local TYPE_NAMES = { "Cosmetic", "Character", "Unusual", "Perk", "CarryAnimation", "Nametag", "Boombox" }
    local ENABLED, KNOWN = {}, {}
    for _, n in ipairs(TYPE_NAMES) do
        ENABLED[n] = true
        KNOWN[n] = true
    end
    -- En partida solo se cambian estos (el resto son visuales del menu / BuildRig)
    local INGAME = { Perk = true, Nametag = true, Boombox = true }
    local function emptyByType()
        local t = {}
        for _, n in ipairs(TYPE_NAMES) do
            t[n] = {}
        end
        return t
    end
    local BYTYPE = emptyByType()
    local TYPE_OF = {} -- [id] = tipo

    M.Log = LOG
    M.FakeEmotes = fakeE
    M.FakeCosmetics = fakeC
    M.FakeSkins = fakeS
    M.LastBuild = lastBuild

    ------------------------------------------------------------------ parches
    -- useInventory y useLoadout vienen con table.freeze: hay que poder escribirles
    local function writable(t)
        local function probe()
            return pcall(function()
                t.__yy_probe = nil
            end)
        end
        if probe() then
            return true
        end
        if type(setreadonly) == "function" then
            pcall(setreadonly, t, false)
        end
        if probe() then
            return true
        end
        if type(make_writeable) == "function" then
            pcall(make_writeable, t)
        end
        return probe()
    end

    local function patch(label, tbl, key, build)
        local orig = tbl[key]
        if type(orig) ~= "function" then
            log("PARCHE NO APLICADO (no existe la funcion):", label)
            patchResults[#patchResults + 1] = { label = label, ok = false }
            return false
        end
        if not writable(tbl) then
            log("PARCHE NO APLICADO (tabla de solo lectura, falta setreadonly):", label)
            patchResults[#patchResults + 1] = { label = label, ok = false }
            return false
        end
        patches[#patches + 1] = { tbl = tbl, key = key, orig = orig }
        tbl[key] = build(orig)
        patchResults[#patchResults + 1] = { label = label, ok = true }
        return true
    end

    -- Inventory y Loadout exponen las mismas funciones (Equip, Unequip, GetEquipped, IsEquipped):
    -- se parchean las dos tablas para cubrir lo que llame el menu
    local function patchBoth(label, key, build)
        patch("useLoadout." .. label, Loadout, key, build)
        patch("useInventory." .. label, Inventory, key, build)
    end

    ------------------------------------------------------------------ auxiliares: emotes
    local function slotIndex(slot)
        return tonumber(string.match(tostring(slot), "^EmoteSlot_(%d+)$"))
    end

    local function realSlotId(idx)
        local ok, id = pcall(origGetFromSlot, "EmoteSlot_" .. idx)
        if ok and type(id) == "number" then
            return id
        end
        return 0
    end

    local function owns(id)
        local ok, res = pcall(origOwns, id)
        return ok and res == true
    end

    local function pickBase()
        local ok, owned = pcall(origGetOwned, "Emote")
        if not ok or type(owned) ~= "table" then
            return nil
        end
        local list = table.clone(owned)
        table.sort(list)
        for _, id in ipairs(list) do
            if not origIsEquipped(id) then
                return id
            end
        end
        return nil
    end

    -- slots 7-12 bloqueados de verdad (sin "MoreEmotes"): son visuales
    local function isExtraSlot(idx)
        return UA2.slotsOn and UA2.extraLocked and type(idx) == "number" and idx > 6
    end

    -- emote real equipado en los slots 1-6 (es el que se manda al servidor al usar un slot 7-12)
    local function baseEmoteId()
        for i = 1, 6 do
            local id = realSlotId(i)
            if id ~= 0 then
                return id
            end
        end
        return nil
    end

    -- Lista de la rueda: en los slots 7-12 con visual se pone el emote base (asi la rueda los muestra
    -- y se pueden activar); los que quedaron vacios se limpian.
    local function augmentEmotes(list)
        if type(list) ~= "table" or not (UA2.slotsOn and UA2.extraLocked) then
            return list
        end
        local out = table.clone(list)
        local base = baseEmoteId()
        for idx = 7, 12 do
            if fakeE[idx] and base then
                out[idx] = base
            elseif realSlotId(idx) == 0 then
                out[idx] = nil
            end
        end
        if not base and next(fakeE) ~= nil and not UA2.warnedNoBase then
            UA2.warnedNoBase = true
            log("Para usar los slots 7-12 necesitas al menos un emote real equipado en los slots 1-6")
        end
        return out
    end

    -- rueda nueva: EmoteWheel.Set(lista) dibuja la lista tal cual; al elegir manda FireServer("Emote", id)
    local function buildRealList()
        local out = {}
        for i = 1, 12 do
            local r = realSlotId(i)
            if r ~= 0 then out[i] = r end
        end
        return out
    end
    local function buildWheelList(list)
        wheelRaw = list
        table.clear(wheelMap)
        if type(list) ~= "table" then return list end
        local aug = augmentEmotes(list)
        if type(aug) ~= "table" then return list end
        local out = table.clone(aug)
        for idx, fid in pairs(fakeE) do
            if type(idx) == "number" and out[idx] then
                wheelMap[fid] = { slot = idx, real = aug[idx] }
                out[idx] = fid
            end
        end
        return out
    end
    -- al elegir un visual en la rueda se manda al servidor el emote REAL del slot
    local function installWheelHook()
        if wheelHookInstalled then return end
        if type(hookmetamethod) ~= "function" or type(getnamecallmethod) ~= "function" then return end
        wheelHookInstalled = true
        local old
        old = hookmetamethod(game, "__namecall", function(self, ...)
            if wheelHookOn then
                local method = getnamecallmethod()
                if method == "FireServer" and typeof(self) == "Instance" and self.Name == "CharacterTask" then
                    local a1, a2 = ...
                    if a1 == "Emote" and type(a2) == "number" then
                        local info = wheelMap[a2]
                        if info and type(info.real) == "number" and info.real ~= 0 then
                            pending = { slot = info.slot, t = tick(), base = info.real }
                            local n = select("#", ...)
                            local args = table.pack(...)
                            args[2] = info.real
                            if setnamecallmethod then setnamecallmethod(method) end
                            return old(self, table.unpack(args, 1, n))
                        end
                    end
                end
                if setnamecallmethod then setnamecallmethod(method) end
            end
            return old(self, ...)
        end)
    end

    -- pedir a las paginas del inventario que se redibujen (el boton Equip / slots no mostraban el cambio)
    local function refreshInventoryUI()
        for _, key in ipairs({ "Picker", "Details", "Board" }) do
            local m = InvPageMods[key]
            if type(m) == "table" and type(m.Refresh) == "function" then
                task.defer(function() pcall(m.Refresh) end)
            end
        end
    end

    -- rueda de emotes
    local function getPopup()
        if popupInst and popupInst.Frame then
            return popupInst
        end
        if PopupService and type(PopupService.GetPopup) == "function" then
            local ok, p = pcall(PopupService.GetPopup, PopupService, "Emote")
            if ok and p then
                popupInst = p
                return p
            end
        end
        return nil
    end

    local function wheelSlotFrame(popup, idx)
        local wheel = popup.Frame:FindFirstChild(idx <= 6 and "Wheel" or "Wheel2")
        return wheel and wheel:FindFirstChild("Emote" .. ((idx - 1) % 6 + 1))
    end

    local function applyOverlay(popup)
        if not popup or not popup.Frame or type(popup.Emotes) ~= "table" then
            return
        end
        for idx, fid in pairs(fakeE) do
            if popup.Emotes[idx] then
                local ok, err = pcall(function()
                    local sf = wheelSlotFrame(popup, idx)
                    local item = ItemSvc:GetItemFromID(fid)
                    ItemSvc:ClearViewport(sf.ViewportFrame)
                    ItemSvc:CreateViewport(item, sf.ViewportFrame)
                    sf.TextLabel.Text = ItemSvc:GetName(item)
                end)
                if not ok and not warnedOverlay then
                    warnedOverlay = true
                    log("Aviso: no se pudo dibujar el visual en la rueda ->", tostring(err))
                end
            end
        end
    end

    local function refreshWheel()
        refreshInventoryUI()
        if WheelMod and not EmotePopup then
            pcall(WheelMod.Set, wheelRaw or buildRealList())
            return
        end
        if not origSetEquipped then return end
        local p = getPopup()
        if not p or type(p.Emotes) ~= "table" then
            return
        end
        pcall(origSetEquipped, p, augmentEmotes(p.Emotes)) -- redibuja lo real (+ base en slots 7-12)
        applyOverlay(p) -- y encima el visual
    end

    -- reproduccion local
    local function isLocalEmote(self)
        local char = self.Character
        local lc = LP.Character
        if not char or not lc then
            return false
        end
        if char == lc then
            return true
        end
        local a, b = char:GetAttribute("Tag"), lc:GetAttribute("Tag")
        return a ~= nil and a == b
    end

    -- Devuelve el id visual que corresponde al emote real que acaba de activarse
    local function resolveFake(self)
        local mod = self.EmoteModule
        local modId = mod and mod:GetAttribute("ID")
        if not modId then
            return nil
        end
        if pending and tick() - pending.t < 5 then
            local fid = fakeE[pending.slot]
            if fid and (realSlotId(pending.slot) == modId or pending.base == modId
                or (isExtraSlot(pending.slot) and pending.base == modId)) then
                pending = nil
                return fid, modId
            end
            if fid and tick() - pending.t < 1.5 then
                -- emote Gamepass/แบบพิเศษ: id ของโมดูลไม่ตรงกับ id ในช่อง แต่เป็น Activate ถัดจากการกดช่องนี้
                local sl = pending.slot
                pending = nil
                if tick() - (DFunctions.LastGPNotify or 0) > 5 then
                    DFunctions.LastGPNotify = tick()
                    pcall(function()
                        StarterGui:SetCore("SendNotification", {
                            Title = "Unlock All",
                            Text = "Slot " .. sl .. ": module ID " .. tostring(modId) .. " != slot ID " .. tostring(realSlotId(sl)) .. " (fallback used)",
                            Duration = 5,
                        })
                    end)
                end
                return fid, modId
            end
        end
        for idx = 1, 12 do
            local fid = fakeE[idx]
            if fid and realSlotId(idx) == modId then
                return fid, modId
            end
        end
        return nil
    end

    -- เปลี่ยน Emote ฝั่งเรา: ตั้งทั้ง DataRegistry ในเครื่อง + RegistryTermUpdated + สัญญาณ UpdateCharacterDataRegistry
    -- (DFunctions.SetEmote ทำครบทั้งหมด) เดิมใช้แค่ firesignal แบบ buffer ซึ่งถ้า remote/รูปแบบเปลี่ยนจะไม่เห็นอะไรเลย
    local function applySwap(fid)
        local done = false
        if DFunctions and DFunctions.SetEmote then
            done = pcall(DFunctions.SetEmote, fid)
        end
        if not done then
            local char = LP.Character
            local tag = char and char:GetAttribute("Tag")
            local ev = (RS:FindFirstChild("Events") and RS.Events:FindFirstChild("UpdateCharacterDataRegistry"))
                or (DFunctions and DFunctions.FindRemote and DFunctions.FindRemote("UpdateCharacterDataRegistry"))
            if tag and ev and type(firesignal) == "function" then
                pcall(function()
                    local tagBuf = buffer.create(2)
                    buffer.writeu16(tagBuf, 0, tag)
                    firesignal(ev.OnClientEvent, { buffer.fromstring("\24\1"), fid, tagBuf })
                end)
            else
                log("ไม่พบวิธีเปลี่ยน emote ในเครื่อง (ไม่มี Tag / remote / firesignal)")
            end
        end
    end

    local swapToken = 0
    local activeSwapFid = nil
    local function swapTo(fid, realId)
        swapToken = swapToken + 1
        local myToken = swapToken
        activeSwapFid = fid
        applySwap(fid)
        -- เซิร์ฟเวอร์ส่งค่า emote จริงกลับมาทับภายหลัง ทำให้ภาพกลับเป็น emote จริง/มองไม่เห็น: ย้ำค่าของเราจนกว่า emote จะจบ
        task.spawn(function()
            local t0 = tick()
            while tick() - t0 < 6 and myToken == swapToken do
                task.wait(0.12)
                local cur
                pcall(function()
                    local mv = DFunctions and DFunctions.GetLiveMovement and DFunctions.GetLiveMovement()
                    cur = mv and mv.DataRegistry and mv.DataRegistry:Get("Emote")
                end)
                if cur == nil or cur == 0 or cur == false then
                    if tick() - t0 > 0.5 then break end -- emote จบแล้ว
                elseif cur ~= fid then
                    applySwap(fid) -- ค่าอื่น (emote จริง/Gamepass) มาทับ: ย้ำของเรา การเล่นท่าอื่นจะยกเลิกลูปนี้เอง
                end
            end
            if myToken == swapToken then activeSwapFid = nil end
        end)
    end

    local function uaNotify(text)
        pcall(function()
            StarterGui:SetCore("SendNotification", { Title = "Unlock All", Text = tostring(text), Duration = 5 })
        end)
    end

    local function emoteModuleOf(id)
        if type(id) ~= "number" or id == 0 then return nil end
        local ok, entry = pcall(Registry.GetById, id)
        local mod = ok and entry and entry.Module
        if typeof(mod) == "Instance" and mod:IsA("ModuleScript") then return mod end
        return nil
    end

    ------------------------------------------------------------------ พร็อพของอีโมต (กีตาร์ ฯลฯ)
    -- เกมไม่สร้างพร็อพ (CharacterClassic.EmoteModel) ให้ตอนเล่นท่าที่สลับมา จึงสร้างเองจากโมดูลของท่าที่เลือก
    local EMOTING_STATES = { Emoting = true, EmotingAir = true, EmotingSlide = true, EmotingSlideAir = true }
    local activeEmoteProps = {}
    local propSession = 0

    local function clearEmoteProps()
        propSession = propSession + 1
        for _, o in ipairs(activeEmoteProps) do
            pcall(function() o:Destroy() end)
        end
        activeEmoteProps = {}
    end

    local function getLocalRig()
        local rigs = workspace:FindFirstChild("Rigs")
        if rigs then
            local char = LP.Character
            local tag = char and char:GetAttribute("Tag")
            if tag ~= nil then
                local okS, svc = pcall(function() return require(RS.Services.Asset.RigService) end)
                if okS and type(svc) == "table" then
                    local okR, data = pcall(function() return svc:GetRigFromTag(tag) end)
                    local model = okR and type(data) == "table" and data.Model or nil
                    if model and model.Parent == rigs then return model end
                end
            end
            for _, m in ipairs(rigs:GetChildren()) do
                if m.Name == LP.Name and m:IsA("Model") then return m end
            end
        end
        return LP.Character
    end

    local function findEmoteModel(fid)
        local fm = emoteModuleOf(fid)
        if not fm then return nil end
        local children = fm:GetChildren()
        local best
        for _, c in ipairs(children) do
            local em = c:FindFirstChild("EmoteModel")
            if em then
                if c.Name == "CharacterClassic" then return em end
                best = best or em
            end
        end
        return best
    end

    local function spawnEmoteProps(fid)
        clearEmoteProps()
        local session = propSession
        task.wait(0.3) -- ให้เกมสร้างพร็อพของมันเองก่อน (ถ้ามี) จะได้ไม่ซ้ำ
        if session ~= propSession then return end
        local em = findEmoteModel(fid)
        local rig = getLocalRig()
        if os.clock() - (DFunctions.LastPropNotify or 0) > 3 then
            DFunctions.LastPropNotify = os.clock()
            local fm = emoteModuleOf(fid)
            log("Props: " .. (fm and fm.Name or tostring(fid)) .. " | EmoteModel "
                .. (em and "found" or "NOT found") .. " | rig " .. (rig and rig.Name or "none"))
        end
        if not em or not rig then return end
        for _, d in ipairs(rig:GetDescendants()) do
            if d.Name == "EmoteModel" then return end
        end
        local clone = em:Clone()
        clone.Parent = rig
        activeEmoteProps[#activeEmoteProps + 1] = clone
        for _, motor in ipairs(clone:GetDescendants()) do
            if motor:IsA("Motor6D") then
                for _, key in ipairs({ "Part0", "Part1" }) do
                    local part = motor[key]
                    if part and not clone:IsAncestorOf(part) then
                        local rigPart = rig:FindFirstChild(part.Name, true)
                        if rigPart and rigPart:IsA("BasePart") then
                            pcall(function() motor[key] = rigPart end)
                        end
                    end
                end
            elseif motor:IsA("BasePart") then
                pcall(function()
                    motor.CanCollide = false
                    motor.CanTouch = false
                    motor.CanQuery = false
                    motor.Massless = true
                end)
            end
        end
        -- เก็บกวาดเมื่อเลิกเล่นท่า (เช็คสถานะ ถ้าอยู่ในเกม) หรือครบเวลา
        local started = os.clock()
        while session == propSession and clone.Parent do
            task.wait(0.2)
            local st = DFunctions.GetOwnState and DFunctions.GetOwnState() or nil
            local elapsed = os.clock() - started
            if elapsed > 90 then break end
            if elapsed > 1.5 and type(st) == "string" and not EMOTING_STATES[st] then break end
        end
        if session == propSession then clearEmoteProps() end
    end

    ------------------------------------------------------------------ auxiliares: cosmeticos
    local function slotType(slot)
        if type(slot) ~= "string" or type(origSlotTypeForSlot) ~= "function" then
            return nil
        end
        local ok, st = pcall(origSlotTypeForSlot, slot)
        if ok and KNOWN[st] then
            return st
        end
        return nil
    end

    ------------------------------------------------------------------ recoleccion de listas
    local function collectEmoteIds()
        local raw, seen = {}, {}
        local items = RS:FindFirstChild("Items")
        local function walk(parent)
            for _, child in ipairs(parent:GetChildren()) do
                if child:IsA("Folder") then
                    if child.Name == "Emotes" then
                        for _, e in ipairs(child:GetChildren()) do
                            if e:IsA("ModuleScript") then
                                local id = e:GetAttribute("ID")
                                if type(id) == "number" and not seen[id] then
                                    seen[id] = true
                                    raw[#raw + 1] = id
                                end
                            end
                        end
                    else
                        walk(child)
                    end
                end
            end
        end
        if items then
            walk(items)
        end

        -- Solo ids que el juego reconoce como slot "Emote" y que existen en el Registry
        local filtered = {}
        for _, id in ipairs(raw) do
            local okSlot, st = pcall(ItemSlotType, id)
            local okReg, entry = pcall(Registry.GetById, id)
            if okSlot and st == "Emote" and okReg and entry and entry.Module then
                filtered[#filtered + 1] = id
            end
        end
        if #filtered == 0 and #raw > 0 then
            log("Aviso: el filtro por slot 'Emote' dejo 0; se usa la lista sin filtrar (", #raw, ")")
            filtered = raw
        end
        table.sort(filtered)
        return filtered, #raw
    end

    -- Devuelve (porTipo, tipoDe, totalRegistry) o nil si Registry.GetAll falla
    local function collectCosmetics()
        local okAll, all = pcall(Registry.GetAll)
        if not okAll or type(all) ~= "table" then
            return nil
        end
        local bytype = emptyByType()
        local typeOf = {}
        local n = 0
        for id in pairs(all) do
            n = n + 1
            if n % 150 == 0 then
                task.wait() -- ceder para no congelar el cliente al leer cientos de modulos
            end
            if type(id) == "number" then
                local ok, st = pcall(ItemSlotType, id)
                if ok and KNOWN[st] then
                    local list = bytype[st]
                    list[#list + 1] = id
                    typeOf[id] = st
                end
            end
        end
        for _, list in pairs(bytype) do
            table.sort(list)
        end
        return bytype, typeOf, n
    end

    -- Skins de herramientas: items del Registry cuyo modulo tiene "Original" (ObjectValue a la herramienta),
    -- igual que filtra el menu (Views.Inventory.Views.Select)
    local function collectSkins()
        local okAll, all = pcall(Registry.GetAll)
        if not okAll or type(all) ~= "table" then
            return {}, {}
        end
        local list, set, n = {}, {}, 0
        for id in pairs(all) do
            n = n + 1
            if n % 150 == 0 then
                task.wait()
            end
            if type(id) == "number" then
                local ok, isSkin = pcall(function()
                    local entry = Registry.GetById(id)
                    local original = entry and entry.Module and entry.Module:FindFirstChild("Original")
                    return original ~= nil and original:IsA("ObjectValue") and original.Value ~= nil
                end)
                if ok and isSkin then
                    list[#list + 1] = id
                    set[id] = true
                end
            end
        end
        table.sort(list)
        return list, set
    end

    ------------------------------------------------------------------ en partida: ventajas y etiqueta
    -- Perks: del listado que manda el servidor se quita la ventaja real de ese slot y se agrega la visual
    local function substitutePerks(value)
        if type(value) ~= "table" or not (INGAME.Perk and ENABLED.Perk) then
            return value
        end
        local removed, any = {}, false
        for slot in pairs(fakeC) do
            if slotType(slot) == "Perk" then
                any = true
                local okR, rid = pcall(origGetFromSlot, slot)
                if okR and type(rid) == "number" and rid ~= 0 then
                    removed[rid] = true
                end
            end
        end
        if not any then
            return value
        end
        local out, seen = {}, {}
        for _, id in ipairs(value) do
            if not removed[id] then
                out[#out + 1] = id
                seen[id] = true
            end
        end
        for slot, fid in pairs(fakeC) do
            if slotType(slot) == "Perk" and not seen[fid] then
                out[#out + 1] = fid
                seen[fid] = true
            end
        end
        return out
    end

    -- ToolSkins: del listado del servidor se quita la skin real de cada herramienta con visual y se agrega la visual
    local function substituteSkins(value)
        if not UA2.skinOn or next(fakeS) == nil then
            return value
        end
        if type(value) ~= "table" then
            value = {} -- sin skins reales el servidor puede no mandar la lista: se arma desde cero
        end
        local removed = {}
        for item in pairs(fakeS) do
            local okO, realOrig = pcall(function() return UA2.origGetSkin(item) end)
            if okO and type(realOrig) == "number" then
                removed[realOrig] = true
            end
        end
        local out, seen = {}, {}
        for _, id in ipairs(value) do
            if not removed[id] then
                out[#out + 1] = id
                seen[id] = true
            end
        end
        for _, sid in pairs(fakeS) do
            if not seen[sid] then
                out[#out + 1] = sid
                seen[sid] = true
            end
        end
        return out
    end

    local function substituteNametag(value)
        local fid = fakeC["NametagSlot"]
        if type(fid) == "number" and INGAME.Nametag and ENABLED.Nametag then
            return fid
        end
        return value
    end

    ------------------------------------------------------------------ aplicar parches
    -- solo visual: re-equipa el emote REAL que ya esta puesto para que el juego redibuje menu/rueda por si solo
    local function touchSlot(orig, slot)
        task.spawn(function()
            task.wait(0.1)
            local ok, real = pcall(origGetFromSlot, slot)
            if ok and type(real) == "number" and real ~= 0 then
                pcall(orig, slot, real)
            end
            task.wait(0.15)
            refreshWheel()
        end)
    end

    local function applyPatches()
        -- 1) Selector: todo aparece como poseido (emotes y cosmeticos/personajes/auras)
        -- ให้หน้าเมนู cosmetics ถือว่าเป็นของเรา แบบเดียวกับ Emotes
        patch("useInventory.Owns (menu)", Inventory, "Owns", function(orig)
            return function(id, ...)
                if cosOn and ENABLED[TYPE_OF[id] or ""] then return true end
                return orig(id, ...)
            end
        end)
        patch("useInventory.GetOwnedBySlotType", Inventory, "GetOwnedBySlotType", function(orig)
            return function(st, ...)
                local list = orig(st, ...)
                if type(list) ~= "table" then
                    return list
                end
                local extra
                if st == "Emote" then
                    if not emoteOn then
                        return list
                    end
                    extra = ALL
                elseif cosOn and ENABLED[st] then
                    extra = BYTYPE[st]
                else
                    return list
                end
                local have = {}
                for _, id in ipairs(list) do
                    have[id] = true
                end
                local out = table.clone(list)
                for _, id in ipairs(extra) do
                    if not have[id] then
                        out[#out + 1] = id
                    end
                end
                return out
            end
        end)

        -- 2) Equipar: si no lo tienes, no se manda al servidor
        patchBoth("Equip", "Equip", function(orig)
            return function(slot, id, ...)
                local idx = emoteOn and slotIndex(slot) or nil
                if idx and isExtraSlot(idx) then
                    -- slot 7-12 sin "MoreEmotes": el servidor lo rechazaria, queda solo visual
                    if type(id) == "number" and id ~= 0 then
                        fakeE[idx] = id
                        log("Slot extra", idx, "-> emote visual", id)
                    else
                        fakeE[idx] = nil
                    end
                    refreshWheel()
                    pcall(function() Loadout.Changed:Fire() end)
                    return
                end
                if idx then
                    if type(id) == "number" and id ~= 0 then
                        if ALLSET[id] and not owns(id) then
                            if realSlotId(idx) == 0 then
                                local base = pickBase()
                                if not base then
                                    log("No tienes ningun emote real para usar de base en el slot", idx)
                                    return
                                end
                                log("Slot", idx, "vacio: se equipa el emote real base", base)
                                orig(slot, base)
                            end
                            fakeE[idx] = id
                            log("Slot", idx, "-> emote visual", id)
                            refreshWheel()
                            pcall(function() Loadout.Changed:Fire() end)
                            touchSlot(orig, slot)
                            return
                        end
                        local had = fakeE[idx] ~= nil
                        fakeE[idx] = nil
                        local r = orig(slot, id, ...)
                        if had then
                            refreshWheel()
                        end
                        return r
                    end
                    if id == nil or id == 0 then
                        fakeE[idx] = nil
                    end
                    return orig(slot, id, ...)
                end

                local st = cosOn and slotType(slot) or nil
                if st and ENABLED[st] then
                    if type(id) == "number" and id ~= 0 then
                        if TYPE_OF[id] == st and not owns(id) then
                            fakeC[slot] = id
                            log("Slot", slot, "-> visual", id)
                            task.defer(refreshWheel) -- วาดเมนูใหม่ในเครื่องอย่างเดียว ไม่ส่งคำสั่งไปเซิร์ฟ ปุ่มจะไม่ค้างเทา
                            return
                        end
                        fakeC[slot] = nil
                        return orig(slot, id, ...)
                    end
                    if (id == nil or id == 0) and fakeC[slot] ~= nil then
                        fakeC[slot] = nil
                        log("Slot", slot, "-> visual quitado")
                        return
                    end
                end
                return orig(slot, id, ...)
            end
        end)

        -- 3) Quitar. Cosmeticos: primero quita el visual; un segundo quitar ya quita lo real
        patchBoth("Unequip", "Unequip", function(orig)
            return function(slot, ...)
                if cosOn and fakeC[slot] ~= nil then
                    fakeC[slot] = nil
                    log("Slot", slot, "-> visual quitado")
                    return
                end
                local idx = emoteOn and slotIndex(slot) or nil
                if idx and isExtraSlot(idx) then
                    fakeE[idx] = nil
                    refreshWheel()
                    pcall(function() Loadout.Changed:Fire() end)
                    return
                end
                local had = idx and fakeE[idx] ~= nil
                if idx then
                    fakeE[idx] = nil
                end
                local r = orig(slot, ...)
                if had then
                    refreshWheel()
                    pcall(function() Loadout.Changed:Fire() end)
                end
                return r
            end
        end)

        -- 4) Grilla del inventario y vista previa del menu: muestran el visual
        -- (en la API actual el mapa slot -> id lo devuelven Loadout.GetAll e Inventory.GetLoadout)
        local function buildEquippedMap(orig)
            return function(...)
                local real = orig(...)
                if type(real) ~= "table" or (next(fakeE) == nil and next(fakeC) == nil) then
                    return real
                end
                local out = table.clone(real)
                for idx, fid in pairs(fakeE) do
                    local name = "EmoteSlot_" .. idx
                    if out[name] or isExtraSlot(idx) then
                        out[name] = fid
                    end
                end
                for slot, fid in pairs(fakeC) do
                    out[slot] = fid
                end
                return table.freeze(out)
            end
        end
        patch("useLoadout.GetAll", Loadout, "GetAll", buildEquippedMap)
        patch("useInventory.GetLoadout", Inventory, "GetLoadout", buildEquippedMap)

        -- 5) El visual cuenta como equipado (no se ofrece dos veces en el selector)
        patchBoth("IsEquipped", "IsEquipped", function(orig)
            return function(id)
                local eq, s = orig(id)
                if eq and s ~= nil then
                    local over = fakeC[s]
                    local n = slotIndex(s)
                    if n then over = fakeE[n] end
                    if over ~= nil and over ~= id then eq, s = false, nil end
                end
                if eq then
                    return eq, s
                end
                for idx, fid in pairs(fakeE) do
                    if fid == id then
                        return true, "EmoteSlot_" .. idx
                    end
                end
                for slot, fid in pairs(fakeC) do
                    if fid == id then
                        return true, slot
                    end
                end
                return false, nil
            end
        end)

        -- ช่องในเมนูอ่านของที่ใส่ทีละช่องจาก GetEquipped: ให้ตอบเป็น visual ด้วย
        patchBoth("GetEquipped", "GetEquipped", function(orig)
            return function(slot, ...)
                local fake = fakeC[slot]
                local n = slotIndex(slot)
                if n then fake = fakeE[n] end
                if fake ~= nil then return fake end
                return orig(slot, ...)
            end
        end)
        -- หลังใส่/ถอด สั่งให้เมนูวาดใหม่ทันที
        for _, key in ipairs({ "Equip", "Unequip" }) do
            patchBoth(key, key, function(orig)
                return function(...)
                    local result = orig(...)
                    task.defer(function()
                        pcall(function() Loadout.Changed:Fire() end)
                        pcall(function() Inventory.Changed:Fire() end)
                        refreshInventoryUI()
                    end)
                    return result
                end
            end)
        end
        if emoteOn then
            if WheelMod and not EmotePopup then
                patch("EmoteWheel.Set", WheelMod, "Set", function(orig)
                    return function(list, ...)
                        return orig(buildWheelList(list), ...)
                    end
                end)
                wheelHookOn = true
                installWheelHook()
            end
            if EmotePopup then
                -- 6) Rueda: dibujar el visual encima del real
                patch("EmotePopup.SetEquipped", EmotePopup, "SetEquipped", function(orig)
                    return function(self, list, ...)
                        local r = orig(self, augmentEmotes(list), ...)
                        popupInst = self
                        applyOverlay(self)
                        return r
                    end
                end)

                patch("EmotePopup.Show", EmotePopup, "Show", function(orig)
                    return function(self, ...)
                        local r = orig(self, ...)
                        popupInst = self
                        applyOverlay(self)
                        return r
                    end
                end)

                -- 7) Recordar que slot se pulso (para saber cual visual usar)
                patch("EmotePopup.KeyActivated", EmotePopup, "KeyActivated", function(orig)
                    return function(self, slot, ...)
                        if type(slot) == "number" then
                            pending = { slot = slot, t = tick(), base = type(self.Emotes) == "table" and self.Emotes[slot] or nil }
                        end
                        return orig(self, slot, ...)
                    end
                end)
            end

            -- 8) Reproduccion: cuando arranca tu emote real, tu cliente muestra el visual
            patch("Emote.Activate", EmoteClass, "Activate", function(orig)
                return function(self, preview, p3)
                    local fid, realId = nil, nil
                    if not preview then
                        pcall(function()
                            if isLocalEmote(self) then
                                fid, realId = resolveFake(self)
                            end
                        end)
                    end
                    if fid then
                        task.defer(swapTo, fid, realId)
                    elseif not preview then
                        pcall(function()
                            if isLocalEmote(self) then
                                local mid = self.EmoteModule and self.EmoteModule:GetAttribute("ID")
                                if mid ~= activeSwapFid then swapToken = swapToken + 1 end
                            end
                        end)
                    end
                    local res = table.pack(orig(self, preview, p3))
                    if fid and not preview then
                        task.spawn(spawnEmoteProps, fid)
                    end
                    return table.unpack(res, 1, res.n)
                end
            end)
        end

        -- 11) Emote slots 7-12: el paquete "MoreEmotes" figura como comprado SOLO en tu cliente
        if UA2.slotsOn and PackageMod then
            patch("UserOwnsPackage.Owns (MoreEmotes)", PackageMod, "Owns", function(orig)
                return function(player, package, ...)
                    if package == "MoreEmotes" and player == LP and UA2.slotsOn then
                        return true
                    end
                    return orig(player, package, ...)
                end
            end)
        end
        -- El menu guarda MoreEmotes y OwnsRelics (slot de boombox) una sola vez al cargar:
        -- se fuerzan cada vez que arma los slots (no se toca el paquete "Boombox" en el resto del juego)
        local boomboxOn = cosOn and ENABLED.Boombox and #BYTYPE.Boombox > 0
        if SlotsView and (UA2.slotsOn or boomboxOn) then
            patch("Inventario.Slots.SetHeader (12 emotes + boombox)", SlotsView, "SetHeader", function(orig)
                return function(self, ...)
                    if UA2.slotsOn then
                        self.MoreEmotes = true
                    end
                    if cosOn and ENABLED.Boombox and #BYTYPE.Boombox > 0 then
                        self.OwnsRelics = true
                    end
                    return orig(self, ...)
                end
            end)
        end
        -- Boombox visual: algunos objetos piden boombox equipada (RequiresBoombox) y el menu lo mira con
        -- GetEquippedFromSlot("BoomboxSlot"): se devuelve la visual SOLO para ese slot
        if boomboxOn then
            patchBoth("GetEquipped (boombox)", "GetEquipped", function(orig)
                return function(slot, ...)
                    if slot == "BoomboxSlot" and fakeC.BoomboxSlot ~= nil then
                        return fakeC.BoomboxSlot
                    end
                    local i = emoteOn and type(slot) == "string" and slotIndex(slot) or nil
                    if i and fakeE[i] ~= nil then
                        return fakeE[i]
                    end
                    return orig(slot, ...)
                end
            end)
        end
        -- Emotes visuales: el menu (detalle / boton Unequip) pregunta por slot, igual que con cosmeticos
        if emoteOn then
            for _, fname in ipairs({ "GetEquipped", "GetEquippedFromSlot" }) do
                if fname ~= "GetEquipped" or not boomboxOn then
                    patchBoth("Emote slot reader " .. fname, fname, function(orig)
                        return function(slot, ...)
                            local i = type(slot) == "string" and slotIndex(slot) or nil
                            if i and fakeE[i] ~= nil then
                                return fakeE[i]
                            end
                            return orig(slot, ...)
                        end
                    end)
                end
            end
        end

        -- 12) Skins de herramientas: todas en el menu; elegir una que no tienes queda en local
        if UA2.skinOn then
            patch("useInventory.OwnedIds (skins)", Inventory, "OwnedIds", function(orig)
                return function(...)
                    local list = orig(...)
                    if not UA2.skinOn or type(list) ~= "table" then
                        return list
                    end
                    local have = {}
                    for _, id in ipairs(list) do
                        have[id] = true
                    end
                    local out = table.clone(list)
                    for _, id in ipairs(UA2.SKINS) do
                        if not have[id] then
                            out[#out + 1] = id
                        end
                    end
                    table.sort(out)
                    return out
                end
            end)
            patch("useInventory.GetSkin", Inventory, "GetSkin", function(orig)
                return function(item, ...)
                    if UA2.skinOn and fakeS[item] ~= nil then
                        return fakeS[item]
                    end
                    return orig(item, ...)
                end
            end)
            -- EN PARTIDA: las herramientas leen DataRegistry:Get("ToolSkins") al equiparse
            -- (ToolProfile.CharacterVisuals / ViewmodelVisuals). Se cambia al LEER, asi funciona aunque el
            -- servidor nunca mande la lista (si no tenes skins reales) y toma la skin al volver a equipar.
            if DataRegClass then
                patch("DataRegistry.Get (skins de herramientas)", DataRegClass, "Get", function(orig)
                    return function(self, term, ...)
                        local value = orig(self, term, ...)
                        if term == "ToolSkins" and UA2.skinOn and next(fakeS) ~= nil then
                            local okL, isLocal = pcall(function()
                                return self.Parent ~= nil and self.Parent.Local == true
                            end)
                            if okL and isLocal then
                                local okS, res = pcall(substituteSkins, value)
                                if okS and res ~= nil then
                                    return res
                                end
                            end
                        end
                        return value
                    end
                end)
            end
            patch("useInventory.SetSkin", Inventory, "SetSkin", function(orig)
                return function(item, skin, ...)
                    if UA2.skinOn then
                        if type(skin) == "number" and skin ~= 0 and UA2.SKINSET[skin] and not owns(skin) then
                            fakeS[item] = skin
                            log("Skin visual:", item, "->", skin)
                            pcall(function() Inventory.Changed:Fire() end)
                            return
                        end
                        if fakeS[item] ~= nil then
                            fakeS[item] = nil
                            pcall(function() Inventory.Changed:Fire() end)
                        end
                    end
                    return orig(item, skin, ...)
                end
            end)
        end

        if cosOn then
            -- 9) EN PARTIDA: al armar TU personaje, la lista Cosmetics del servidor se
            --    cambia solo en tu cliente (quita lo real de ese slot, agrega el visual)
            if RigClass then
                patch("Rig.BuildRig (partida)", RigClass, "BuildRig", function(orig)
                    return function(self, ...)
                        if not self.Built
                            and type(self.Cosmetics) == "table"
                            and self.RigTerm and self.Actions and self.ToolSkins and self.Boombox
                            and next(fakeC) ~= nil
                        then
                            local isLocal = false
                            pcall(function()
                                isLocal = self.Parent ~= nil and self.Parent.Local == true
                            end)
                            if isLocal then
                                local ok, err = pcall(function()
                                    local real = self.Cosmetics
                                    local removed = {}
                                    for slot in pairs(fakeC) do
                                        -- la boombox no va en Cosmetics: viaja en el termino "Boombox"
                                        if slot ~= "BoomboxSlot" then
                                            local okR, rid = pcall(origGetFromSlot, slot)
                                            if okR and type(rid) == "number" and rid ~= 0 then
                                                removed[rid] = true
                                            end
                                        end
                                    end
                                    local out, seen = {}, {}
                                    for _, id in ipairs(real) do
                                        if not removed[id] then
                                            out[#out + 1] = id
                                            seen[id] = true
                                        end
                                    end
                                    for slot, fid in pairs(fakeC) do
                                        if slot ~= "BoomboxSlot" and not seen[fid] then
                                            out[#out + 1] = fid
                                            seen[fid] = true
                                        end
                                    end
                                    -- Boombox visual (tambien si el servidor la mando antes de elegirla)
                                    local bid = fakeC.BoomboxSlot
                                    if type(bid) == "number" and INGAME.Boombox and ENABLED.Boombox then
                                        self.Boombox = bid
                                    end
                                    table.clear(lastBuild)
                                    lastBuild.Real = table.clone(real)
                                    lastBuild.Fake = table.clone(fakeC)
                                    lastBuild.Final = table.clone(out)
                                    self.Cosmetics = out
                                    log(
                                        "BuildRig local: real = {" .. table.concat(real, ",") .. "}",
                                        "| final = {" .. table.concat(out, ",") .. "}"
                                    )
                                end)
                                if not ok then
                                    log("Fallo al cambiar Cosmetics en BuildRig ->", tostring(err))
                                end
                            end
                        end
                        return orig(self, ...)
                    end
                end)
            else
                log("PARCHE NO APLICADO (no se pudo cargar Objects.Game.Character.Rig): cosmeticos en partida no funcionan")
                patchResults[#patchResults + 1] = { label = "Rig.BuildRig (partida)", ok = false }
            end

            -- 10) EN PARTIDA: ventajas y etiqueta de nombre. Cuando el servidor actualiza esos datos de
            --     TU personaje, se cambian solo en tu cliente. Si algo falla, se deja el valor original.
            if DataRegClass then
                patch("DataRegistry.SetTerm (ventajas/etiqueta)", DataRegClass, "SetTerm", function(orig)
                    return function(self, term, value, ...)
                        if (term == "Perks" or term == "Nametag" or term == "Boombox") and next(fakeC) ~= nil then
                            local ok, res = pcall(function()
                                if self.Parent == nil or self.Parent.Local ~= true then
                                    return value
                                end
                                if term == "Perks" then
                                    return substitutePerks(value)
                                end
                                if term == "Boombox" then
                                    local fid = fakeC.BoomboxSlot
                                    if type(fid) == "number" and INGAME.Boombox and ENABLED.Boombox then
                                        return fid
                                    end
                                    return value
                                end
                                return substituteNametag(value)
                            end)
                            if ok and res ~= nil and res ~= value then
                                log("En partida:", term, "->", type(res) == "table" and ("{" .. table.concat(res, ",") .. "}") or tostring(res))
                                value = res
                            end
                        end
                        return orig(self, term, value, ...)
                    end
                end)
            else
                log("PARCHE NO APLICADO (no se pudo cargar Objects.Game.Character.DataRegistry): ventajas/etiqueta en partida no funcionan")
                patchResults[#patchResults + 1] = { label = "DataRegistry.SetTerm (ventajas/etiqueta)", ok = false }
            end
        end
    end

    ------------------------------------------------------------------ fix8: tienda de evento (SOLO VISUAL / LOCAL)
    -- Evidencia (decompilado del juego): la interfaz (StatusLine, TierTabs, ItemRow, PurchasePrompt) lee los tiers de Event.GetTiers.
    -- GetTiers devuelve una cache (v_u_25) que se queda mientras el boton de menu observa el evento, asi que parchar
    -- GetTierProgress (fix6) no alcanzaba: la cache ya estaba armada. Por eso fix7 transforma el resultado de GetTiers
    -- cada vez que se llama (copias; los datos reales no se modifican).
    -- La compra va por ShopSource.Purchase -> Shops.Purchase -> InvokeServer: el servidor decide si vende; eso NO se toca.
    --   "B" = se ve todo desbloqueado (fecha y requisito de items). "A" = solo se quita el candado de FECHA.
    local SHOP_MODE = "B"
    local origTierProgress -- GetTierProgress original (datos reales), para saber que tiers siguen bloqueados de verdad

    local lastShopNotify = 0 -- fix8: el aviso sale una sola vez cada 4 segundos (la compra puede llamarse dos veces seguidas)
    local function shopNotify(es, en)
        if os.clock() - lastShopNotify < 4 then
            return
        end
        lastShopNotify = os.clock()
        pcall(function()
            local tr = (type(getgenv) == "function" and getgenv().YYScriptText) or nil
            StarterGui:SetCore("SendNotification", {
                Title = tr and tr("Tienda de evento", "Event shop") or "Tienda de evento",
                Text = tr and tr(es, en) or es,
                Duration = 4,
            })
        end)
    end

    local function applyShopPatches()
        if not (EventSvc and ShopsSvc) then
            log("Tienda de evento: falta UserData.Event o UserData.Shops, parches omitidos")
            return
        end
        origTierProgress = EventSvc.GetTierProgress -- sin parchar: siempre devuelve los datos reales
        -- 1) Primero el bloqueo de compra: si este parche no se puede aplicar, NO se toca lo que se muestra
        local okBuy = patch("useShops.Purchase (no manda compras de tiers bloqueados)", ShopsSvc, "Purchase", function(orig)
            return function(id, ...)
                local n = tonumber(id)
                if n and type(origTierProgress) == "function" then
                    local ok, tiers = pcall(origTierProgress)
                    if ok and type(tiers) == "table" then
                        for _, t in ipairs(tiers) do
                            if t.status == "Locked" then
                                for _, it in ipairs(t.items or {}) do
                                    if it.itemId == n then
                                        log("Tienda de evento: item", n, "esta en un tier bloqueado de verdad -> no se manda la compra")
                                        shopNotify("Solo visual: ese tier sigue bloqueado y no se puede comprar", "Visual only: that tier is still locked and cannot be bought")
                                        return false
                                    end
                                end
                            end
                        end
                    end
                end
                return orig(id, ...)
            end
        end)
        if not okBuy then
            log("Tienda de evento: no se aplico el bloqueo de compra, asi que tampoco se cambia lo que se muestra")
            return
        end
        -- 2) Lo que se muestra: copia de los tiers con el candado quitado
        patch("useEvent.GetTiers (candado visual)", EventSvc, "GetTiers", function(orig)
            return function(...)
                local real = orig(...)
                if type(real) ~= "table" then
                    return real
                end
                local out = {}
                for i, t in ipairs(real) do
                    local c = t
                    if type(t) == "table" and t.State == "Locked" then
                        if SHOP_MODE == "B" then
                            c = table.clone(t)
                            c.State = "Unlocked"
                            c.IsTimeOpen = true
                            c.IsWaitingOnTimer = false
                            c.ItemsMet = true
                            c.UnlockProgress = nil
                        elseif t.IsWaitingOnTimer then
                            c = table.clone(t)
                            c.IsTimeOpen = true
                            c.IsWaitingOnTimer = false
                            if t.ItemsMet then
                                c.State = "Unlocked"
                            end
                        end
                    end
                    out[i] = c
                end
                return out
            end
        end)
    end

    ------------------------------------------------------------------ Disable
    function M.Disable()
        gen = gen + 1 -- cancela un Enable que este leyendo listas
        if not active then
            return
        end
        for i = #patches, 1, -1 do
            local p = patches[i]
            pcall(function()
                p.tbl[p.key] = p.orig
            end)
        end
        patches = {}
        table.clear(fakeE)
        table.clear(fakeC)
        table.clear(fakeS)
        table.clear(lastBuild)
        pending = nil
        pcall(clearEmoteProps)
        wheelHookOn = false
        table.clear(wheelMap)
        emoteOn, cosOn = false, false
        UA2.skinOn, UA2.slotsOn = false, false
        pcall(function() Inventory.Changed:Fire() end)
        pcall(function() Loadout.Changed:Fire() end)
        active = false
        refreshWheel()
        log("Descargado: todo restaurado")
    end

    ------------------------------------------------------------------ Enable
    local function enableImpl(myGen)
        -- Si quedaron cargados los scripts de prueba sueltos, se descargan para no apilar parches
        for _, name in ipairs({ "YY_CosmeticTest", "YY_EmoteTest" }) do
            local ok, t = pcall(function()
                return GENV[name]
            end)
            if ok and type(t) == "table" and type(t.Unload) == "function" then
                pcall(t.Unload)
                log("Se descargo el script de prueba suelto:", name)
            end
        end

        Registry = req("Items.Registry", "Items", "Registry")
        Inventory = req("useInventory", "Client", "Services", "UserData", "Inventory")
        Loadout = req("useLoadout", "Client", "Services", "UserData", "Inventory", "Loadout")
        if not (Registry and Inventory and Loadout) then
            log("ABORTADO: falta al menos un modulo necesario. No se aplico ningun parche.")
            return
        end
        -- id de item -> tipo de slot ("Emote", "Cosmetic"...): en la API actual es GetItemSlotType.
        -- Se verifica contra tu loadout real (cada item equipado debe dar el tipo de su slot) antes de parchar nada.
        ItemSlotType = Inventory.GetItemSlotType
        do
            local matched, checked, emoteBad = 0, 0, 0
            local okAll, equipped = pcall(Loadout.GetAll)
            if type(ItemSlotType) == "function" and okAll and type(equipped) == "table" then
                for slot, id in pairs(equipped) do
                    if type(id) == "number" and id ~= 0 then
                        local okI, got = pcall(ItemSlotType, id)
                        local okS, want = pcall(Loadout.GetSlotType, slot)
                        if okI and okS and want ~= nil then
                            checked = checked + 1
                            if got == want then
                                matched = matched + 1
                            elseif want == "Emote" then
                                emoteBad = emoteBad + 1
                            end
                        end
                    end
                end
            end
            if matched == 0 or emoteBad > 0 then
                log("ABORTADO: GetItemSlotType no coincide con tu loadout (coinciden " .. matched .. " de " .. checked .. ", emotes mal: " .. emoteBad .. "). No se aplico ningun parche.")
                return
            end
            log("GetItemSlotType verificado contra tu loadout:", matched, "de", checked, "slots")
        end
        RigClass = req("Objects.Game.Character.Rig", "Objects", "Game", "Character", "Rig")
        DataRegClass = req("Objects.Game.Character.DataRegistry", "Objects", "Game", "Character", "DataRegistry")
        PopupService = req("PopupService", "Services", "UI", "PopupService")
        EmotePopup = req("PopupService.Types.Emote", "Services", "UI", "PopupService", "Types", "Emote")
        WheelMod = req("EmoteWheel", "Client", "UI", "Game", "EmoteWheel")
        if WheelMod and type(WheelMod.Set) ~= "function" then WheelMod = nil end
        InvPageMods = {
            Picker = req("Inventory.Picker", "Client", "UI", "Menu", "Pages", "Inventory", "Picker"),
            Details = req("Inventory.Details", "Client", "UI", "Menu", "Pages", "Inventory", "Details"),
            Board = req("Inventory.Board", "Client", "UI", "Menu", "Pages", "Inventory", "Board"),
        }
        EmoteClass = req("Objects.Items.Emote", "Objects", "Items", "Emote")
        ItemSvc = req("ClientItemService", "Services", "Items", "ClientItemService")
        PackageMod = req("UserOwnsPackage", "Shared", "Marketplace", "UserOwnsPackage")
        SlotsView = req("Menu.Inventory.Slots", "Objects", "Menu", "Menu", "Views", "Inventory", "Views", "Slots")
        EventSvc = req("useEvent", "Client", "Services", "UserData", "Event")
        ShopsSvc = req("useShops", "Client", "Services", "UserData", "Shops")
        local emoteMods = (EmoteClass ~= nil)
        if not emoteMods then
            log("Aviso: faltan modulos de emotes; Unlock All se aplica solo a cosmeticos/personajes/auras")
        end

        -- Listas (se arman en variables locales; recien al final se publican)
        local newAll, newAllSet, rawCount = {}, {}, 0
        if emoteMods then
            newAll, rawCount = collectEmoteIds()
            for _, id in ipairs(newAll) do
                newAllSet[id] = true
            end
            log("Emotes encontrados:", rawCount, "| validos:", #newAll)
        end

        local newBy, newTypeOf, regCount = collectCosmetics() -- puede ceder (task.wait)
        local newSkins, newSkinSet = collectSkins() -- puede ceder (task.wait)
        -- slots 7-12: ¿compraste "MoreEmotes"? (Owns original, antes de parchar)
        local extraLocked = false
        if PackageMod then
            local okOwn, owned = pcall(PackageMod.Owns, LP, "MoreEmotes")
            extraLocked = not (okOwn and owned == true)
        end
        if myGen ~= gen then
            return -- se apago (o se re-encendio) mientras se leian las listas
        end
        if active then
            return
        end
        if not newBy then
            log("Aviso: Registry.GetAll no devolvio una tabla; cosmeticos/personajes/auras desactivados")
            newBy = emptyByType()
            newTypeOf = {}
            regCount = 0
        end
        local cosTotal = 0
        local counts = {}
        for _, n in ipairs(TYPE_NAMES) do
            cosTotal = cosTotal + #newBy[n]
            counts[#counts + 1] = n .. ": " .. #newBy[n]
        end
        log("Items en Registry:", regCount, "|", table.concat(counts, " | "))

        log("Skins de herramientas:", #newSkins, "| Emote slots 7-12:", extraLocked and "bloqueados (se desbloquean visuales)" or "ya comprados")

        if #newAll == 0 and cosTotal == 0 and #newSkins == 0 then
            log("ABORTADO: no se encontro ningun emote ni cosmetico. No se aplico ningun parche.")
            return
        end

        -- Publicar estado
        ALL, ALLSET = newAll, newAllSet
        BYTYPE, TYPE_OF = newBy, newTypeOf
        emoteOn = emoteMods and #newAll > 0
        cosOn = cosTotal > 0
        UA2.SKINS, UA2.SKINSET = newSkins, newSkinSet
        UA2.skinItem = nil -- mapa skin -> herramienta del look sorpresa (se rearma con la lista nueva)
        UA2.skinOn = #newSkins > 0
        UA2.extraLocked = extraLocked
        UA2.slotsOn = emoteOn and extraLocked
        UA2.warnedNoBase = false
        table.clear(fakeS)
        patches, patchResults = {}, {}
        table.clear(fakeE)
        table.clear(fakeC)
        pending = nil
        popupInst = nil
        warnedOverlay = false

        origGetOwned = Inventory.GetOwnedBySlotType
        origOwns = Inventory.Owns
        origIsEquipped = Loadout.IsEquipped
        origGetFromSlot = Loadout.GetEquipped
        origSlotTypeForSlot = Loadout.GetSlotType
        origSetEquipped = EmotePopup and EmotePopup.SetEquipped or nil
        UA2.origGetSkin = Inventory.GetSkin

        applyPatches()
        applyShopPatches()
        active = true
        -- Colocables: DeployableService espera a workspace.Effects.Deployables al cargarse; en el lobby
        -- puede no existir todavia, asi que se carga en un hilo aparte para no trabar el resto.
        if UA2.skinOn then
            task.spawn(function()
                local deploySvc = req("DeployableService", "Services", "Items", "DeployableService")
                if not deploySvc or not active or myGen ~= gen or not UA2.skinOn then
                    return
                end
                patch("DeployableService.Build (skins de colocables)", deploySvc, "Build", function(orig)
                    return function(self, model, ...)
                        if UA2.skinOn and next(fakeS) ~= nil and typeof(model) == "Instance" then
                            pcall(function()
                                local owner = model:GetAttribute("Owner")
                                local mine = owner ~= nil and (owner == LP.Name or owner == LP.DisplayName or owner == LP.UserId)
                                if not UA2.loggedOwner then
                                    UA2.loggedOwner = true
                                    log("Colocable", model.Name, "Owner =", tostring(owner), mine and "(tuyo)" or "(de otro)")
                                end
                                if not mine then
                                    return
                                end
                                for item, sid in pairs(fakeS) do
                                    local entry = Registry.GetById(item)
                                    if entry and entry.Module and entry.Module.Name == model.Name then
                                        model:SetAttribute("Skin", sid) -- solo en tu cliente
                                        log("Colocable", model.Name, "-> skin visual", sid)
                                    end
                                end
                            end)
                        end
                        return orig(self, model, ...)
                    end
                end)
            end)
        end
        pcall(function() Inventory.Changed:Fire() end)
        pcall(function() Loadout.Changed:Fire() end)
        refreshWheel()

        local okCount = 0
        for _, r in ipairs(patchResults) do
            if r.ok then
                okCount = okCount + 1
            end
        end
        log("Listo:", okCount .. "/" .. #patchResults, "parches aplicados")
        if okCount < #patchResults then
            log("Algun parche fallo: ejecuta getgenv().YY_UnlockAll.Status() y revisa cual")
        end
        pcall(function()
            StarterGui:SetCore("SendNotification", {
                Title = "Unlock All",
                Text = okCount .. "/" .. #patchResults .. ((type(getgenv) == "function" and getgenv().YYScriptText) and getgenv().YYScriptText(" parches aplicados", " patches applied") or " parches aplicados"),
                Duration = 5,
            })
        end)
    end

    function M.Enable()
        if active then
            return
        end
        gen = gen + 1
        local myGen = gen
        pcall(function()
            StarterGui:SetCore("SendNotification", {
                Title = "Unlock All",
                Text = "Preparing items, this will take about 20-30 seconds...",
                Duration = 6,
            })
        end)
        task.spawn(function()
            local ok, err = pcall(enableImpl, myGen)
            if not ok then
                log("FALLO Enable ->", tostring(err))
            end
        end)
    end

    function M.IsEnabled()
        return active
    end

    ------------------------------------------------------------------ API publica
    function M.Status()
        log("---- ESTADO ---- activo:", tostring(active), "| emotes:", tostring(emoteOn), "| cosmeticos:", tostring(cosOn))
        for _, r in ipairs(patchResults) do
            log(r.ok and "OK     " or "FALLO  ", r.label)
        end
        for st in pairs(KNOWN) do
            log("Tipo", st, ENABLED[st] and "activo" or "desactivado", "| items:", #BYTYPE[st])
        end
        local any = false
        for idx = 1, 12 do
            if fakeE[idx] then
                any = true
                log("Emote slot", idx, "real:", realSlotId(idx), "| visual:", fakeE[idx])
            end
        end
        for slot, fid in pairs(fakeC) do
            any = true
            local okReal, real = pcall(Loadout.GetEquipped, slot)
            log("Slot", slot, "real:", okReal and real or "?", "| visual:", fid)
        end
        for item, sid in pairs(fakeS) do
            any = true
            log("Skin de", item, "-> visual", sid)
        end
        log("Skins disponibles:", #UA2.SKINS, "| slots 7-12:", UA2.slotsOn and "visuales" or (UA2.extraLocked and "bloqueados" or "comprados"))
        if not any then
            log("Sin slots visuales activos")
        end
    end

    function M.SetType(name, state)
        if not KNOWN[name] then
            log("Tipo desconocido:", tostring(name), "(usa " .. table.concat(TYPE_NAMES, ", ") .. ")")
            return
        end
        ENABLED[name] = state and true or false
        if not ENABLED[name] then
            for slot in pairs(fakeC) do
                if slotType(slot) == name then
                    fakeC[slot] = nil
                end
            end
        end
        log("Tipo", name, ENABLED[name] and "activado" or "desactivado", "(se aplica la proxima vez que abras el selector)")
    end

    ------------------------------------------------------------------ boombox (panel propio)
    -- Lista de skins de boombox: las 4 del Registry (SlotType "Boombox") + las UGC de Relics
    -- (CollectionService tag "RelicsUGCSkin" con atributo ID, el mismo que compara RigService.SetupBoombox)
    function M.GetBoomboxSkins()
        local out, seen = {}, {}
        for _, id in ipairs(BYTYPE.Boombox or {}) do
            local name = tostring(id)
            pcall(function()
                local entry = Registry.GetById(id)
                local ok, info = pcall(require, entry.Module)
                name = (ok and type(info) == "table" and info.AppearanceInfo and info.AppearanceInfo.Name) or entry.Module.Name
            end)
            seen[id] = true
            out[#out + 1] = { id = id, name = name, ugc = false }
        end
        pcall(function()
            for _, tagged in ipairs(game:GetService("CollectionService"):GetTagged("RelicsUGCSkin")) do
                local id = tagged:GetAttribute("ID")
                if type(id) == "number" and not seen[id] then
                    seen[id] = true
                    local display = tagged:GetAttribute("DisplayName")
                    out[#out + 1] = { id = id, name = type(display) == "string" and display or tagged.Name, ugc = true }
                end
            end
        end)
        return out
    end

    function M.GetBoombox()
        return fakeC.BoomboxSlot
    end

    -- id = nil quita la visual (vuelve la real). Se ve en partida al aparecer/reaparecer.
    function M.SetBoombox(id)
        if not active then
            log("Activa Unlock All primero")
            return false
        end
        fakeC.BoomboxSlot = type(id) == "number" and id or nil
        log("Boombox visual ->", tostring(fakeC.BoomboxSlot))
        pcall(function() Loadout.Changed:Fire() end)
        return true
    end

    ------------------------------------------------------------------ perfiles (para la pestaña de looks)
    -- Foto de todo lo visual elegido (se puede guardar en JSON: claves texto, valores numero)
    function M.Snapshot()
        local snap = { emotes = {}, cosmetics = {}, skins = {} }
        for idx, fid in pairs(fakeE) do snap.emotes[tostring(idx)] = fid end
        for slot, fid in pairs(fakeC) do snap.cosmetics[slot] = fid end
        for item, sid in pairs(fakeS) do snap.skins[tostring(item)] = sid end
        return snap
    end

    -- Aplica una foto: solo ids que existen en las listas actuales (si el juego borro algo, se salta)
    function M.ApplySnapshot(snap)
        if not active or type(snap) ~= "table" then
            return false
        end
        table.clear(fakeE)
        table.clear(fakeC)
        table.clear(fakeS)
        local skipped = 0
        for idx, fid in pairs(snap.emotes or {}) do
            local n = tonumber(idx)
            if not (n and n >= 1 and n <= 12 and ALLSET[fid]) or (n > 6 and UA2.extraLocked and not UA2.slotsOn) then
                skipped += 1
            elseif n <= 6 and realSlotId(n) == 0 then
                -- slot real vacio: igual que elegirlo a mano (TryEquip parcheado pone un emote tuyo de base,
                -- sin base el visual no se podria usar). Pausa corta para que el servidor confirme cada uno.
                local okE = pcall(Loadout.Equip, "EmoteSlot_" .. n, fid)
                if not okE then skipped += 1 end
                task.wait(0.3)
            else
                fakeE[n] = fid
            end
        end
        for slot, fid in pairs(snap.cosmetics or {}) do
            local st = slotType(slot)
            local isUgcBoombox = slot == "BoomboxSlot" and type(fid) == "number" and ENABLED.Boombox
            if (st and TYPE_OF[fid] == st) or isUgcBoombox then fakeC[slot] = fid else skipped += 1 end
        end
        for item, sid in pairs(snap.skins or {}) do
            local n = tonumber(item)
            if n and UA2.SKINSET[sid] then fakeS[n] = sid else skipped += 1 end
        end
        refreshWheel()
        pcall(function() Loadout.Changed:Fire() end)
        pcall(function() Inventory.Changed:Fire() end)
        log("Perfil aplicado", skipped > 0 and ("(" .. skipped .. " items ya no existen)") or "")
        return true, skipped
    end

    -- Listas para el look aleatorio
    function M.Pools()
        return { emotes = ALL, bytype = BYTYPE, skins = UA2.SKINS }
    end

    -- Look sorpresa: arma una foto al azar con lo que esta activo (no toca ventajas: cambian lo que ves en partida)
    function M.RandomLook()
        if not active then
            log("Activa Unlock All primero")
            return nil
        end
        local function pick(list)
            if type(list) == "table" and #list > 0 then
                return list[math.random(1, #list)]
            end
            return nil
        end
        local snap = { emotes = {}, cosmetics = {}, skins = {} }
        if emoteOn and #ALL > 0 then
            local maxSlot = (UA2.extraLocked and not UA2.slotsOn) and 6 or 12
            local pool = table.clone(ALL)
            for idx = 1, maxSlot do
                if #pool == 0 then
                    break
                end
                local k = math.random(1, #pool)
                snap.emotes[tostring(idx)] = pool[k]
                pool[k] = pool[#pool]
                pool[#pool] = nil
            end
        end
        if cosOn then
            local used = {}
            for _, slot in ipairs({ "CosmeticSlot_1", "CosmeticSlot_2", "CharacterSlot", "UnusualSlot", "CarryAnimationSlot", "NametagSlot" }) do
                local st = slotType(slot)
                if st and ENABLED[st] then
                    for _ = 1, 4 do
                        local id = pick(BYTYPE[st])
                        if id and not used[id] then
                            used[id] = true
                            snap.cosmetics[slot] = id
                            break
                        end
                    end
                end
            end
            if ENABLED.Boombox then
                local b = pick(M.GetBoomboxSkins())
                if b then
                    snap.cosmetics.BoomboxSlot = b.id
                end
            end
        end
        if UA2.skinOn and #UA2.SKINS > 0 then
            if not UA2.skinItem then
                -- skin -> herramienta (Original.Value tiene el atributo ID, igual que Views.Inventory.Views.Select)
                local map = {}
                for _, sid in ipairs(UA2.SKINS) do
                    local ok, item = pcall(function()
                        return Registry.GetById(sid).Module.Original.Value:GetAttribute("ID")
                    end)
                    if ok and type(item) == "number" then
                        map[item] = map[item] or {}
                        table.insert(map[item], sid)
                    end
                end
                UA2.skinItem = map
            end
            for item, list in pairs(UA2.skinItem) do
                snap.skins[tostring(item)] = pick(list)
            end
        end
        return snap
    end

    -- Activa/desactiva el cambio EN PARTIDA de "Perk" o "Nametag" (el menu no se afecta)
    function M.SetInGame(name, state)
        if INGAME[name] == nil then
            log("Solo se puede para Perk, Nametag o Boombox")
            return
        end
        INGAME[name] = state and true or false
        log("En partida:", name, INGAME[name] and "activado" or "desactivado", "(aplica en la proxima actualizacion del servidor)")
    end

    return M
end)()
end)()

Tabs.Visuals:AddSection("Unlock All Emotes,Cosmetics,Perks.Etc")
;(function()
    local unlockAllToggle = Tabs.Visuals:AddToggle("YYUnlockAll", {Title = "Unlock All", Default = false})
    unlockAllToggle:OnChanged(function(state)
        local ua = (type(getgenv) == "function" and getgenv() or _G).YY_UnlockAll
        if not ua then return end
        if state then
            pcall(ua.Enable)
        else
            pcall(ua.Disable)
        end
    end)
end)()


--==================================================
-- YINYANG AVATAR CHANGER + KORBLOX & HEADLESS
--==================================================
;(function()
    local YYAvatarRigService = nil
    local avatarUsernameText = ""
    local avatarStatusControl = nil
    local avatarCurrent = nil -- คนที่ใส่ชุดอยู่ตอนนี้ { name, userId }
    local avatarResetBusy = false

    local CustomBodyPartState = {
        Saved = {},
        HeadlessFallback = {
            Active = false,
            Conn = nil,
            Faces = {},
        },
    }

    local CustomBodyParts = {
        Korblox = {
            Name = "Korblox Right Leg",
            Property = "RightLeg",
            AssetId = 139607718,
        },
        Headless = {
            Name = "Headless",
            Property = "Head",
            AssetId = 15093053680,
        },
    }

    local function setAvatarStatus(message, success)
        local handle = avatarStatusControl
        if not handle then return end
        local color = success and Color3.fromRGB(80, 220, 125) or Color3.fromRGB(255, 75, 75)
        local real = handle._real
        local function updateObject(obj, depth)
            if obj == nil or depth > 4 then return end
            if typeof(obj) == "Instance" then
                if obj:IsA("TextLabel") or obj:IsA("TextButton") or obj:IsA("TextBox") then
                    if not obj.Name:lower():find("title", 1, true) then
                        obj.Text = message
                        obj.TextColor3 = color
                    end
                else
                    for _, descendant in ipairs(obj:GetDescendants()) do
                        if descendant:IsA("TextLabel") or descendant:IsA("TextButton") or descendant:IsA("TextBox") then
                            if not descendant.Name:lower():find("title", 1, true) then
                                descendant.Text = message
                                descendant.TextColor3 = color
                            end
                        end
                    end
                end
                return
            end
            if type(obj) ~= "table" then return end
            for _, methodName in ipairs({"SetText", "SetContent", "SetDesc", "SetDescription", "SetValue"}) do
                if type(obj[methodName]) == "function" then
                    pcall(function() obj[methodName](obj, message) end)
                end
            end
            pcall(function() obj.Content = message end)
            pcall(function() obj.Description = message end)
            pcall(function() obj.Text = message end)
            pcall(function() obj.TextColor3 = color end)
            pcall(function() obj.Color = color end)
        end
        pcall(function() updateObject(real, 0) end)
    end

    local function GetAvatarVisualHumanoid()
        local rigsFolder = workspace:FindFirstChild("Rigs")
        if not rigsFolder then return nil, nil end
        local char = LocalPlayer.Character
        local tag = char and char:GetAttribute("Tag")
        if tag ~= nil then
            if YYAvatarRigService == nil then
                local ok, svc = pcall(function() return require(ReplicatedStorage.Services.Asset.RigService) end)
                YYAvatarRigService = (ok and type(svc) == "table") and svc or false
            end
            if YYAvatarRigService then
                local ok, data = pcall(function() return YYAvatarRigService:GetRigFromTag(tag) end)
                local model = ok and type(data) == "table" and data.Model or nil
                if model and model.Parent == rigsFolder then return model, model:FindFirstChildOfClass("Humanoid") end
            end
        end
        for _, model in ipairs(rigsFolder:GetChildren()) do
            if model.Name == LocalPlayer.Name and model:IsA("Model") then
                local head = model:FindFirstChild("Head")
                if head and head:IsA("BasePart") and not head.Anchored then return model, model:FindFirstChildOfClass("Humanoid") end
            end
        end
        return nil, nil
    end

    local function AvatarRepairRigJoints(rig)
        local joints = rig and rig:FindFirstChild("Joints")
        if not joints then return end
        for _, joint in ipairs(joints:GetDescendants()) do
            if joint:IsA("JointInstance") then
                for _, key in ipairs({ "Part0", "Part1" }) do
                    local part = joint[key]
                    if part and not part:IsDescendantOf(workspace) then
                        local replacement = rig:FindFirstChild(part.Name)
                        if replacement and replacement:IsA("BasePart") then
                            joint[key] = replacement
                        end
                    end
                end
            elseif joint:IsA("AnimationConstraint") then
                for _, key in ipairs({ "Attachment0", "Attachment1" }) do
                    local attachment = joint[key]
                    local oldPart = attachment and attachment.Parent
                    if attachment and oldPart and not attachment:IsDescendantOf(workspace) then
                        local replacement = rig:FindFirstChild(oldPart.Name)
                        if replacement and replacement:IsA("BasePart") then
                            local newAttachment = replacement:FindFirstChild(attachment.Name)
                            if not (newAttachment and newAttachment:IsA("Attachment")) then
                                newAttachment = attachment:Clone()
                                newAttachment.Parent = replacement
                            end
                            joint[key] = newAttachment
                        end
                    end
                end
            end
        end
        for _, part in ipairs(rig:GetChildren()) do
            if part:IsA("BasePart") then
                for _, child in ipairs(part:GetChildren()) do
                    if (child:IsA("Motor6D") or child:IsA("AnimationConstraint")) and joints:FindFirstChild(child.Name) then
                        pcall(function() child:Destroy() end)
                    end
                end
            end
        end
    end

    local function AvatarApplyDescriptionSafe(humanoid, description)
        local rig = humanoid and humanoid.Parent
        if rig and not rig:FindFirstChild("HumanoidRootPart") then
            local tempRoot = Instance.new("Part")
            tempRoot.Name = "HumanoidRootPart"
            tempRoot.Size = Vector3.new(2, 2, 1)
            tempRoot.Transparency = 1
            tempRoot.CanCollide, tempRoot.CanQuery, tempRoot.CanTouch = false, false, false
            tempRoot.Massless = true
            tempRoot.Anchored = false
            local reference = nil
            pcall(function()
                local joints = rig:FindFirstChild("Joints")
                local rootJoint = joints and joints:FindFirstChild("Root")
                if rootJoint and rootJoint.Part0 and rootJoint.Part0:IsDescendantOf(workspace) then reference = rootJoint.Part0 end
            end)
            reference = reference or rig:FindFirstChild("LowerTorso") or rig:FindFirstChild("Torso")
            if reference then tempRoot.CFrame = reference.CFrame end
            tempRoot.Parent = rig
            local okDiff, errDiff = pcall(function()
                humanoid:ApplyDescription(description)
            end)
            pcall(function() tempRoot:Destroy() end)
            pcall(AvatarRepairRigJoints, rig)
            if okDiff then return true, nil end
            return false, tostring(errDiff)
        end

        local okReset, errReset = pcall(function()
            humanoid:ApplyDescriptionReset(description)
        end)
        if okReset then return true, nil end
        local okDiff, errDiff = pcall(function()
            humanoid:ApplyDescription(description)
        end)
        if okDiff then return true, nil end
        return false, tostring(errDiff or errReset)
    end

    local function AvatarStripRig(rig)
        if not rig then return end
        local joints = rig:FindFirstChild("Joints")
        for _, d in ipairs(rig:GetDescendants()) do
            if d:IsA("Accoutrement") or d:IsA("Clothing") or d:IsA("ShirtGraphic") then
                if not (joints and d:IsDescendantOf(joints)) then
                    pcall(function() d:Destroy() end)
                end
            end
        end
    end

    local function SetHeadlessFallback(visualRig, enabled)
        local state = CustomBodyPartState.HeadlessFallback
        if enabled then
            state.Active = true
            if not state.Conn then
                state.Conn = RunService.RenderStepped:Connect(function()
                    local rig = GetAvatarVisualHumanoid()
                    local head = rig and rig:FindFirstChild("Head")
                    if not head or not head:IsA("BasePart") then return end
                    head.LocalTransparencyModifier = 1
                    for _, child in ipairs(head:GetChildren()) do
                        if child:IsA("Decal") then
                            if state.Faces[child] == nil then state.Faces[child] = child.Transparency end
                            child.Transparency = 1
                        end
                    end
                end)
            end
            return true
        end
        if state.Conn then
            pcall(function() state.Conn:Disconnect() end)
        end
        for decal, transparency in pairs(state.Faces) do
            pcall(function()
                if decal.Parent then decal.Transparency = transparency end
            end)
        end
        pcall(function()
            local rig = visualRig or GetAvatarVisualHumanoid()
            local head = rig and rig:FindFirstChild("Head")
            if head and head:IsA("BasePart") then head.LocalTransparencyModifier = 0 end
        end)
        CustomBodyPartState.HeadlessFallback = {
            Active = false,
            Conn = nil,
            Faces = {},
        }
        return true
    end

    local function YYAvatarApplyPart(humanoid, description)
        local rig = humanoid and humanoid.Parent
        if rig and not rig:FindFirstChild("HumanoidRootPart") then
            return AvatarApplyDescriptionSafe(humanoid, description)
        end
        local ok, err = pcall(function()
            humanoid:ApplyDescription(description)
        end)
        pcall(AvatarRepairRigJoints, rig)
        if ok then return true, nil end
        return false, tostring(err)
    end

    local function RemoveHeadAccessories(visualRig)
        local typeNames = { Hat = true, Hair = true, Face = true, Eyebrow = true, Eyelash = true }
        local attachmentNames = { HatAttachment = true, HairAttachment = true, FaceFrontAttachment = true, FaceCenterAttachment = true }
        for _, child in ipairs(visualRig:GetChildren()) do
            if child:IsA("Accessory") then
                local isHeadItem = false
                local okType, accessoryType = pcall(function() return child.AccessoryType end)
                if okType and accessoryType and typeNames[accessoryType.Name] then
                    isHeadItem = true
                end
                if not isHeadItem then
                    local handle = child:FindFirstChild("Handle")
                    local attachment = handle and handle:FindFirstChildOfClass("Attachment")
                    if attachment and attachmentNames[attachment.Name] then
                        isHeadItem = true
                    end
                end
                if isHeadItem then
                    pcall(function() child:Destroy() end)
                end
            end
        end
    end

    local function ApplyCustomBodyPart(partInfo, enabled)
        local visualRig, visualHumanoid = GetAvatarVisualHumanoid()
        if not visualRig or not visualHumanoid then
            setAvatarStatus("Visual rig not found (join a match first).", false)
            return false
        end

        if partInfo.Property == "Head" then
            SetHeadlessFallback(visualRig, enabled)
            setAvatarStatus(enabled and "Headless applied." or "Head restored.", true)
            return true
        end

        local okDescription, descriptionOrError = pcall(function()
            return visualHumanoid:GetAppliedDescription()
        end)
        if not okDescription or not descriptionOrError then
            setAvatarStatus("Could not read current avatar description.", false)
            return false
        end

        if enabled then
            if CustomBodyPartState.Saved[partInfo.Property] == nil then
                CustomBodyPartState.Saved[partInfo.Property] = descriptionOrError[partInfo.Property]
            end
            descriptionOrError[partInfo.Property] = partInfo.AssetId
        else
            descriptionOrError[partInfo.Property] = CustomBodyPartState.Saved[partInfo.Property] or 0
            CustomBodyPartState.Saved[partInfo.Property] = nil
        end

        local okApply, applyError = YYAvatarApplyPart(visualHumanoid, descriptionOrError)
        if not okApply then
            setAvatarStatus("Failed: " .. tostring(applyError), false)
            return false
        end
        setAvatarStatus(enabled and (partInfo.Name .. " applied.") or (partInfo.Name .. " restored."), true)
        return true
    end

    local function ApplyAvatarByUsername()
        local username = tostring(avatarUsernameText or ""):match("^%s*(.-)%s*$")
        if username == "" then
            setAvatarStatus("Enter a username first.", false)
            return
        end
        local visualRig, visualHumanoid = GetAvatarVisualHumanoid()
        if not visualRig or not visualHumanoid then
            setAvatarStatus("Visual rig not found (join a match first).", false)
            return
        end
        setAvatarStatus("Loading avatar: " .. username .. "...", true)
        local okUser, userId = pcall(function() return Players:GetUserIdFromNameAsync(username) end)
        if not okUser then
            setAvatarStatus("User not found: " .. username, false)
            return
        end
        local okDesc, desc = pcall(function() return Players:GetHumanoidDescriptionFromUserId(userId) end)
        if not okDesc then
            setAvatarStatus("Could not load avatar for " .. username, false)
            return
        end
        pcall(AvatarStripRig, visualRig)
        local okApply, err = AvatarApplyDescriptionSafe(visualHumanoid, desc)
        if not okApply then
            setAvatarStatus("Failed: " .. tostring(err), false)
            return
        end
        CustomBodyPartState.Saved.RightLeg = nil
        avatarCurrent = { name = username, userId = userId }
        setAvatarStatus("Avatar applied: " .. username, true)
    end

    local function ResetAvatarSkin()
        if avatarResetBusy then return end
        local visualRig, visualHumanoid = GetAvatarVisualHumanoid()
        if not visualRig or not visualHumanoid then
            setAvatarStatus("Visual rig not found (join a match first).", false)
            return
        end
        avatarResetBusy = true
        setAvatarStatus("Restoring original skin...", true)
        local okDesc, desc = pcall(function() return Players:GetHumanoidDescriptionFromUserId(LocalPlayer.UserId) end)
        if not okDesc or not desc then
            avatarResetBusy = false
            setAvatarStatus("Could not load your original avatar.", false)
            return
        end
        SetHeadlessFallback(visualRig, false)
        CustomBodyPartState.Saved.RightLeg = nil
        pcall(AvatarStripRig, visualRig)
        local okApply, err = AvatarApplyDescriptionSafe(visualHumanoid, desc)
        avatarResetBusy = false
        if not okApply then
            setAvatarStatus("Reset failed: " .. tostring(err), false)
            return
        end
        avatarCurrent = nil
        setAvatarStatus("Original skin restored.", true)
    end

    Tabs.Visuals:AddSection("Avatar Changer")
    Tabs.Visuals:AddInput("YYAvatarUsername", {
        Title = "Target Username",
        Default = "",
        Placeholder = "Enter Roblox username",
        Finished = true,
        Callback = function(value)
            avatarUsernameText = tostring(value or "")
        end
    })
    Tabs.Visuals:AddButton({
        Title = "Apply Avatar",
        Description = "Applies the target player's visual avatar to your rig.",
        Callback = function()
            task.spawn(ApplyAvatarByUsername)
        end
    })
    Tabs.Visuals:AddButton({
        Title = "Reset Skin",
        Description = "Restores your original Roblox avatar.",
        Callback = function()
            task.spawn(ResetAvatarSkin)
        end
    })
    avatarStatusControl = Tabs.Visuals:AddParagraph({
        Title = "Avatar Status",
        Content = "Ready — enter a username and click Apply Avatar.",
        Color = Color3.fromRGB(170, 170, 170),
        TextColor3 = Color3.fromRGB(170, 170, 170)
    })

    -- ===== Avatar Config: เซฟชุดของคนที่ใส่อยู่ ไว้ได้สูงสุด 5 คน =====
    ;(function()
        local MAX_SLOTS = 5
        local FOLDER, FILE = "BolongHub", "BolongHub/AvatarSlots.json"
        local Http = game:GetService("HttpService")
        local slots = {}
        local selected = 1
        local listControl
        local canSave = type(writefile) == "function" and type(readfile) == "function"

        local function load()
            if not canSave then return end
            local ok, data = pcall(function() return Http:JSONDecode(readfile(FILE)) end)
            if ok and type(data) == "table" then
                for i = 1, MAX_SLOTS do
                    local e = data[tostring(i)]
                    if type(e) == "table" and type(e.name) == "string" then slots[i] = e end
                end
            end
        end

        local function persist()
            if not canSave then return false end
            local out = {}
            for i = 1, MAX_SLOTS do
                if slots[i] then out[tostring(i)] = slots[i] end
            end
            pcall(function()
                if type(makefolder) == "function" and not (type(isfolder) == "function" and isfolder(FOLDER)) then
                    makefolder(FOLDER)
                end
            end)
            return (pcall(function() writefile(FILE, Http:JSONEncode(out)) end))
        end

        local function listText()
            local lines = {}
            for i = 1, MAX_SLOTS do
                lines[i] = "Slot " .. i .. ": " .. (slots[i] and slots[i].name or "(empty)")
            end
            return table.concat(lines, "\n")
        end

        local function refreshList()
            if not listControl then return end
            -- ใช้ตัวอัปเดตข้อความเดียวกับ Avatar Status
            local keep = avatarStatusControl
            avatarStatusControl = listControl
            setAvatarStatus(listText(), true)
            avatarStatusControl = keep
        end

        load()

        local slotValues = {}
        for i = 1, MAX_SLOTS do slotValues[i] = "Slot " .. i end
        local drop = Tabs.Visuals:AddDropdown("YYAvatarSlot", {
            Title = "Avatar Config Slot",
            Values = slotValues,
            Multi = false,
            Default = 1,
        })
        drop:OnChanged(function(value)
            selected = tonumber(tostring(value):match("%d+")) or 1
        end)

        Tabs.Visuals:AddButton({
            Title = "Save Avatar to Slot",
            Description = "Saves the player whose avatar you are wearing (or the typed username).",
            Callback = function()
                task.spawn(function()
                    local entry = avatarCurrent
                    if not entry then
                        local typed = tostring(avatarUsernameText or ""):match("^%s*(.-)%s*$")
                        if typed == "" then
                            setAvatarStatus("Apply an avatar or type a username first.", false)
                            return
                        end
                        local ok, id = pcall(function() return Players:GetUserIdFromNameAsync(typed) end)
                        if not ok then
                            setAvatarStatus("User not found: " .. typed, false)
                            return
                        end
                        entry = { name = typed, userId = id }
                    end
                    slots[selected] = { name = entry.name, userId = entry.userId }
                    local saved = persist()
                    refreshList()
                    setAvatarStatus("Saved " .. entry.name .. " to Slot " .. selected
                        .. (saved and "" or " (this session only: executor cannot save files)"), true)
                end)
            end
        })
        Tabs.Visuals:AddButton({
            Title = "Load Avatar from Slot",
            Description = "Wears the avatar saved in the selected slot.",
            Callback = function()
                local e = slots[selected]
                if not e then
                    setAvatarStatus("Slot " .. selected .. " is empty.", false)
                    return
                end
                avatarUsernameText = e.name
                task.spawn(ApplyAvatarByUsername)
            end
        })
        Tabs.Visuals:AddButton({
            Title = "Delete Slot",
            Description = "Clears the selected slot.",
            Callback = function()
                slots[selected] = nil
                persist()
                refreshList()
                setAvatarStatus("Slot " .. selected .. " cleared.", true)
            end
        })
        listControl = Tabs.Visuals:AddParagraph({
            Title = "Saved Avatars (max 5)",
            Content = listText(),
        })
        task.delay(1, refreshList)
    end)()

    Tabs.Visuals:AddSection("Custom Accessories")
    local accInputText = ""
    local customAccessories = {}
    local ACC_PROPS = {
        [8] = "HatAccessory", [41] = "HairAccessory", [42] = "FaceAccessory", [43] = "NeckAccessory",
        [44] = "ShoulderAccessory", [45] = "FrontAccessory", [46] = "BackAccessory", [47] = "WaistAccessory",
    }
    local ACC_LAYERED = {
        [64] = "TShirt", [65] = "Shirt", [66] = "Pants", [67] = "Jacket", [68] = "Sweater",
        [69] = "Shorts", [70] = "LeftShoe", [71] = "RightShoe", [72] = "DressSkirt",
    }
    local MarketplaceSvc = game:GetService("MarketplaceService")

    local function accParseIds(text)
        local ids = {}
        for id in tostring(text or ""):gmatch("%d+") do ids[#ids + 1] = id end
        return ids
    end
    local function accAddToList(str, id)
        local out, found = {}, false
        for part in tostring(str or ""):gmatch("%d+") do
            out[#out + 1] = part
            if part == id then found = true end
        end
        if not found then out[#out + 1] = id end
        return table.concat(out, ",")
    end
    local function accRemoveFromList(str, id)
        local out = {}
        for part in tostring(str or ""):gmatch("%d+") do
            if part ~= id then out[#out + 1] = part end
        end
        return table.concat(out, ",")
    end

    local function ApplyCustomAccessories(ids, remove)
        local visualRig, visualHumanoid = GetAvatarVisualHumanoid()
        if not visualHumanoid then
            setAvatarStatus("Visual rig not found (join a match first).", false)
            return
        end
        local okDesc, desc = pcall(function() return visualHumanoid:GetAppliedDescription() end)
        if not okDesc or not desc then
            setAvatarStatus("Could not read your avatar description.", false)
            return
        end
        local changed, failed = 0, 0
        for _, id in ipairs(ids) do
            local okInfo, info = pcall(function()
                return MarketplaceSvc:GetProductInfo(tonumber(id), Enum.InfoType.Asset)
            end)
            local typeId = okInfo and info and info.AssetTypeId
            local prop = typeId and ACC_PROPS[typeId]
            local layered = typeId and ACC_LAYERED[typeId]
            if prop then
                local current = desc[prop]
                desc[prop] = remove and accRemoveFromList(current, id) or accAddToList(current, id)
                customAccessories[id] = (not remove) or nil
                changed = changed + 1
            elseif layered then
                local okList, list = pcall(function() return desc:GetAccessories(false) end)
                list = (okList and type(list) == "table") and list or {}
                for i = #list, 1, -1 do
                    if tostring(list[i].AssetId) == id then table.remove(list, i) end
                end
                if not remove then
                    local okType, accType = pcall(function() return Enum.AccessoryType[layered] end)
                    if okType and accType then
                        list[#list + 1] = { AssetId = tonumber(id), AccessoryType = accType, IsLayered = true, Order = #list + 1 }
                    end
                end
                pcall(function() desc:SetAccessories(list, false) end)
                customAccessories[id] = (not remove) or nil
                changed = changed + 1
            else
                failed = failed + 1
            end
        end
        if changed == 0 then
            setAvatarStatus(failed > 0 and "Not an accessory asset (or ID not found)." or "Enter an accessory ID first.", false)
            return
        end
        local ok, err = AvatarApplyDescriptionSafe(visualHumanoid, desc)
        if ok then
            setAvatarStatus((remove and "Removed " or "Applied ") .. changed .. " accessory(ies)" .. (failed > 0 and (" (" .. failed .. " skipped)") or "") .. ".", true)
        else
            setAvatarStatus("Accessory apply failed: " .. tostring(err), false)
        end
    end

    Tabs.Visuals:AddInput("YYAccessoryIds", {
        Title = "Accessory ID(s)",
        Description = "Catalog asset IDs (hats, hair, face, back, layered clothing...). Separate several with commas.",
        Default = "",
        Placeholder = "e.g. 4819740796, 1374269",
        Finished = true,
        Callback = function(value) accInputText = tostring(value or "") end
    })
    Tabs.Visuals:AddButton({
        Title = "Add Accessories",
        Description = "Puts the accessories on your visual rig (local).",
        Callback = function()
            task.spawn(function() ApplyCustomAccessories(accParseIds(accInputText), false) end)
        end
    })
    Tabs.Visuals:AddButton({
        Title = "Remove Custom Accessories",
        Description = "Removes the accessories added here (and any IDs typed above).",
        Callback = function()
            task.spawn(function()
                local ids = accParseIds(accInputText)
                for id in pairs(customAccessories) do ids[#ids + 1] = id end
                ApplyCustomAccessories(ids, true)
            end)
        end
    })

    -- ไอเท็มสำเร็จรูป: เปิด = ใส่, ปิด = ถอด (ใช้ระบบ Custom Accessories ตัวเดียวกับช่องใส่ ID)
    for _, item in ipairs({
        { id = "215718515", name = "Fiery Horns of the Netherworld" },
        { id = "1402432199", name = "Purple Valkyrie" },
        { id = "92265888903833", name = "8-Bit Royal Crown" },
    }) do
        local tog = Tabs.Visuals:AddToggle("YYAcc_" .. item.id, {
            Title = item.name,
            Description = "Accessory ID " .. item.id .. " (local visual)",
            Default = false,
        })
        tog:OnChanged(function(enabled)
            task.spawn(function() ApplyCustomAccessories({ item.id }, not enabled) end)
        end)
    end

    Tabs.Visuals:AddSection("Korblox & Headless")
    local korbloxToggle = Tabs.Visuals:AddToggle("YYKorblox", {Title = "Korblox Right Leg", Default = false})
    korbloxToggle:OnChanged(function(enabled)
        task.spawn(function()
            ApplyCustomBodyPart(CustomBodyParts.Korblox, enabled)
        end)
    end)

    local headlessToggle = Tabs.Visuals:AddToggle("YYHeadless", {Title = "Headless", Default = false})
    headlessToggle:OnChanged(function(enabled)
        ApplyCustomBodyPart(CustomBodyParts.Headless, enabled)
    end)

    local headlessDeletedToggle = Tabs.Visuals:AddToggle("YYHeadlessDeleted", {Title = "Headless + Deleted", Default = false})
    headlessDeletedToggle:OnChanged(function(enabled)
        local ok = ApplyCustomBodyPart(CustomBodyParts.Headless, enabled)
        if ok and enabled then
            local visualRig = GetAvatarVisualHumanoid()
            if visualRig then
                RemoveHeadAccessories(visualRig)
                setAvatarStatus("Headless applied & head accessories removed.", true)
            end
        end
    end)

    local headlessKorbloxToggle = Tabs.Visuals:AddToggle("YYHeadlessKorblox", {Title = "Headless + Korblox", Default = false})
    headlessKorbloxToggle:OnChanged(function(enabled)
        task.spawn(function()
            ApplyCustomBodyPart(CustomBodyParts.Headless, enabled)
            ApplyCustomBodyPart(CustomBodyParts.Korblox, enabled)
            if enabled then
                setAvatarStatus("Headless + Korblox applied.", true)
            else
                setAvatarStatus("Headless + Korblox restored.", true)
            end
        end)
    end)
end)()

pcall(function() if type(Window.SelectTab) == "function" then Window:SelectTab(1) end end)
-- ===== Bolong AI =====
do
local function setupArtificialIntelligence()
    local function scriptText(es, en) return en end
    local function FindCharService()
        if CharacterService then return CharacterService end
        local ok, svc = pcall(function() return require(ReplicatedStorage.Services.Asset.CharacterService) end)
        if ok and svc then CharacterService = svc end
        return ok and svc or nil
    end
    local function GetInteractRemote()
        return DFunctions.FindRemote("Interact")
    end
    local isSolara = false
    pcall(function()
        if identifyexecutor then
            isSolara = string.find(string.lower(tostring(identifyexecutor())), "solara", 1, true) ~= nil
        end
    end)
    local GENV = (type(getgenv) == "function" and getgenv()) or _G
    local PathfindingService = game:GetService("PathfindingService")
    local TweenService = game:GetService("TweenService")
    local IA = {
        On = false, Paused = false, Cam = true, Revive = true, Tricks = true, Practice = true, ShowPath = false,
        Follow = true, FollowDelay = 4, FollowKey = nil, FollowName = "", Trail = {}, FollowSince = 0,
        Danger = 42, DangerEff = 42, ReviveRange = 120,
        Mode = "idle", Detail = "", Target = nil, TargetKind = nil, Path = nil, PathIdx = 2, PathFor = nil, Planning = false,
        PathFails = 0, PathProgressT = 0, LastReplan = 0, BadSpots = {}, Boost = 1.35, Boosting = false, BoostUntil = 0, SavedSpeed = nil,
        Heading = nil, SteerDir = nil, NextSteer = 0, LowAhead = false, FreeAhead = 99, MoveWorld = nil,
        WantJump = false, LastJump = 0, Movement = nil, MoveHooked = false, CtlHooked = false, OrigGetMove = nil,
        CameraService = nil, ManualUntil = 0, Visited = {}, BotHist = {}, Threats = {}, Nearest = nil, NearestDist = math.huge,
        StuckT = 0, UnstickUntil = 0, UnstickDir = nil, LastFleePlan = 0, ExploreSince = 0, ReviveBusy = false,
        CamBlocked = false, CamWin = nil, Hud = nil, PathFolder = nil, Toggle = nil, Speed = 0, Grounded = true,
        Turn = {}, Log = nil,
    }
    local rp = RaycastParams.new()
    rp.FilterType = Enum.RaycastFilterType.Exclude
    local function refreshFilter()
        local ex = {}
        if LocalPlayer.Character then ex[#ex + 1] = LocalPlayer.Character end
        local pl = workspace:FindFirstChild("Players")
        if pl then ex[#ex + 1] = pl end
        local rigs = workspace:FindFirstChild("Rigs")
        if rigs then ex[#ex + 1] = rigs end
        local vb = workspace:FindFirstChild("YY_BotSpawnVisual")
        if vb then ex[#ex + 1] = vb end
        if IA.PathFolder then ex[#ex + 1] = IA.PathFolder end
        rp.FilterDescendantsInstances = ex
    end
    local function flat(v) return Vector3.new(v.X, 0, v.Z) end
    local function myParts()
        local char = LocalPlayer.Character
        return char, char and char:FindFirstChild("HumanoidRootPart"), char and char:FindFirstChildOfClass("Humanoid")
    end
    local function registry(key)
        local m = IA.Movement
        if not m or not m.DataRegistry then return nil end
        local ok, v = pcall(function() return m.DataRegistry:Get(key) end)
        return ok and v or nil
    end
    local function truthy(v) return v ~= nil and v ~= false and v ~= 0 end
    local function cellKey(pos) return math.floor(pos.X / 32) .. ":" .. math.floor(pos.Z / 32) end
    local function log(text)
        if IA.Log then IA.Log(text) end
    end

    -- ---------- sensores con ancho de personaje ----------
    local sphereOk = nil
    local function castWide(origin, dir, len, radius)
        if sphereOk then
            local res = workspace:Spherecast(origin, radius, dir * len, rp)
            return res and res.Distance or nil, res
        elseif sphereOk == nil then
            local ok, res = pcall(workspace.Spherecast, workspace, origin, radius, dir * len, rp)
            if ok then
                sphereOk = true
                return res and res.Distance or nil, res
            end
            sphereOk = false
        end
        -- sin Spherecast: 3 rayos (centro y bordes del cuerpo)
        local side = Vector3.new(-dir.Z, 0, dir.X) * radius
        local bestD, bestR = nil, nil
        for _, o in ipairs({ origin, origin + side, origin - side }) do
            local r = workspace:Raycast(o, dir * len, rp)
            if r and (not bestD or r.Distance < bestD) then bestD, bestR = r.Distance, r end
        end
        return bestD, bestR
    end
    local DIRS = {}
    for i = 0, 23 do
        local a = i / 24 * math.pi * 2
        DIRS[#DIRS + 1] = Vector3.new(math.cos(a), 0, math.sin(a))
    end
    -- v49: evalúa una dirección. Si TODO lo que va hacia el objetivo está bloqueado (pared / esquina) se evalúan
    -- también las demás direcciones y se elige la más abierta (antes quedaba "empujando" la pared).
    -- Además: memoria de pared (donde se trabó) y no se confía en "saltable" si saltar ya falló hace poco.
    local function steer(origin, want, len, lastDir)
        local knee = origin - Vector3.new(0, 1.5, 0)
        local now = os.clock()
        local noJump = now < (IA.NoJumpUntil or 0)
        local mem = IA.WallMem
        if mem and (now > mem.t or (origin - mem.pos).Magnitude > 22) then mem = nil end
        local best, bestScore, lowAhead, freeAhead = nil, -math.huge, false, len
        local function eval(d, interest, weight)
            local dc, rc = castWide(origin, d, len, 1.25)
            local dk, rk = castWide(knee, d, len, 1.1)
            -- piso o rampa (normal hacia arriba) no es obstáculo
            if rc and rc.Normal.Y > 0.6 then dc = nil end
            if rk and rk.Normal.Y > 0.6 then dk = nil end
            local chestFree, kneeFree = dc or len, dk or len
            local free = math.min(chestFree, kneeFree)
            local jumpable = (not noJump) and kneeFree < len * 0.7 and chestFree >= len * 0.95
            local danger = 1 - free / len
            if jumpable then danger = danger * 0.3 end
            if free < 2.2 and not jumpable then danger = 2 end -- pegado a una pared: nunca hacia ahí
            if mem and d:Dot(mem.dir) > 0.75 then danger = math.max(danger, 1.8) end -- ahí se trabó hace poco
            -- v47: piso adelante (no correr hacia un vacío o una caída grande)
            local probe = origin + d * math.min(free, 7)
            if not workspace:Raycast(probe, Vector3.new(0, -22, 0), rp) then danger = math.max(danger, 1.6) end
            local score = interest * weight - danger * 1.7 + (lastDir and d:Dot(lastDir) * 0.25 or 0)
            if score > bestScore then best, bestScore = d, score end
            if interest > 0.98 then freeAhead, lowAhead = free, jumpable end
        end
        local rest = nil
        for _, d in ipairs(DIRS) do
            local interest = d:Dot(want)
            if interest > -0.4 then
                eval(d, interest, 1)
            else
                rest = rest or {}
                rest[#rest + 1] = { d, interest }
            end
        end
        if bestScore < -1.2 and rest then
            for _, r in ipairs(rest) do eval(r[1], r[2], 0.3) end
        end
        return best, lowAhead, freeAhead
    end

    -- ---------- hooks: entrada (GetMoveVector) y Movement (salto) ----------
    local function hookControl()
        if IA.CtlHooked then return true end
        local ok, ctl = pcall(function()
            return require(LocalPlayer:WaitForChild("PlayerScripts"):WaitForChild("PlayerModule"):WaitForChild("ControlModule"))
        end)
        if not ok or type(ctl) ~= "table" or type(ctl.GetMoveVector) ~= "function" then return false end
        pcall(function() IA.CameraService = require(ReplicatedStorage.Services.Client.CameraService) end)
        pcall(function() IA.Interaction = require(ReplicatedStorage.Services.Asset.InteractionService) end)
        if ctl.GetMoveVector ~= IA.CtlWrapper then IA.OrigGetMove = ctl.GetMoveVector end
        local okSet = pcall(function()
            local wrapper
            wrapper = function(self, ...)
                local real = IA.OrigGetMove(self, ...)
                if not IA.On or IA.Paused or not IA.MoveWorld then return real end
                if typeof(real) == "Vector3" and real.Magnitude > 0.1 then
                    IA.ManualUntil = os.clock() + 1.5 -- tocaste las teclas: control manual
                end
                if os.clock() < IA.ManualUntil then return real end
                local look = (IA.CameraService and IA.CameraService:GetCFrame()) or workspace.CurrentCamera.CFrame
                return look:VectorToObjectSpace(IA.MoveWorld)
            end
            IA.CtlWrapper = wrapper
            ctl.GetMoveVector = wrapper
        end)
        IA.CtlHooked = okSet
        return okSet
    end
    local function jumpStep(self)
        if not IA.On or IA.Paused or os.clock() < IA.ManualUntil then
            if IA.SwimHeld then self.JumpHeldDown = false IA.SwimHeld = false end
            return
        end
        -- v48: nadar. Verificado: en el agua (término "Swimming") la función Run sube cuando JumpingActive está activo,
        -- y JumpingActive sale de Movement.JumpHeldDown. Se mantiene apretado mientras nada (sale a la superficie y
        -- trepa los bordes); al salir del agua se suelta.
        local okS, swimming = pcall(function() return self.DataRegistry:Get("Swimming") end)
        if okS and swimming then
            self.JumpHeldDown = true
            IA.SwimHeld = true
        elseif IA.SwimHeld then
            self.JumpHeldDown = false
            IA.SwimHeld = false
        end
        if IA.WantJump and os.clock() - IA.LastJump > ((IA.Emote and IA.Emote.active) and 0.07 or 0.25) then
            IA.WantJump = false
            IA.LastJump = os.clock()
            self:AttemptJump()
        end
    end
    local function hookMovement()
        if IA.MoveHooked then return true end
        local ok, Movement = pcall(function() return require(ReplicatedStorage.Objects.Game.Character.Client.Movement) end)
        if not ok or type(Movement) ~= "table" or type(Movement.Update) ~= "function" then return false end
        local old = Movement.Update
        Movement.Update = function(self, ...)
            old(self, ...)
            if self.Character and self.Character == LocalPlayer.Character then
                IA.Movement = self
                if IA.On then pcall(jumpStep, self) end
            end
        end
        IA.MoveHooked = true
        return true
    end
    local function isGrounded(root)
        local char = LocalPlayer.Character
        local attr = char and char:GetAttribute("Grounded")
        if attr ~= nil then return attr == true end
        local reg = registry("Grounded")
        if reg ~= nil then return truthy(reg) end
        return workspace:Raycast(root.Position, Vector3.new(0, -4, 0), rp) ~= nil
    end

    -- ---------- percepción ----------
    local function scan(root)
        local now = os.clock()
        local threats, downed, mates = {}, {}, {}
        local cs = FindCharService and FindCharService()
        if cs then
            local ok, chars = pcall(function() return cs:GetCharacters() end)
            if ok and type(chars) == "table" then
                for i = 1, #chars do
                    local v = chars[i]
                    if type(v) == "table" and v.Done and v.PrimaryPart and v.PrimaryPart.Parent then
                        local name = (v.Model and v.Model.Name) or "?"
                        if v.AI == true then
                            threats[#threats + 1] = { key = v, pos = v.PrimaryPart.Position, name = name }
                        elseif not v.Local then
                            local okS, state = pcall(function() return v.State and v.State.State end)
                            if okS and state == "Downed" and v.Tag then
                                downed[#downed + 1] = { key = v, pos = v.PrimaryPart.Position, tag = v.Tag, name = name }
                            elseif okS and state ~= "Downed" and state ~= "Carried" then
                                mates[#mates + 1] = { key = v, pos = v.PrimaryPart.Position, name = name,
                                    vy = v.PrimaryPart.AssemblyLinearVelocity.Y }
                            end
                        end
                    end
                end
            end
        end
        if IA.Practice and GENV.YY_BotSpawn and GENV.YY_BotSpawn.Entries then
            local ok, list = pcall(GENV.YY_BotSpawn.Entries)
            if ok and type(list) == "table" then
                for _, e in ipairs(list) do
                    if e.ai and e.model and e.model.Parent then
                        threats[#threats + 1] = { key = e, pos = e.model:GetPivot().Position, name = e.name }
                    end
                end
            end
        end
        local seen = {}
        IA.Nearest, IA.NearestDist = nil, math.huge
        for _, t in ipairs(threats) do
            seen[t.key] = true
            local h = IA.BotHist[t.key]
            if h and now - h.t > 0.02 then
                local vel = (t.pos - h.pos) / (now - h.t)
                h.vel = h.vel and h.vel:Lerp(vel, 0.5) or vel
                h.pos, h.t = t.pos, now
            elseif not h then
                h = { pos = t.pos, t = now, vel = Vector3.zero }
                IA.BotHist[t.key] = h
            end
            t.vel = flat(h.vel or Vector3.zero)
            if t.vel.Magnitude > 160 then t.vel = Vector3.zero end
            local dNow = flat(t.pos - root.Position).Magnitude
            local spd = t.vel.Magnitude
            t.speed = spd
            t.pred = t.pos + t.vel * math.clamp(dNow / math.max(spd, 25) * 0.45, 0.35, 1.2)
            t.dist = math.min(flat(t.pred - root.Position).Magnitude, dNow)
            local toMe = flat(root.Position - t.pos)
            local closing = toMe.Magnitude > 0.1 and t.vel:Dot(toMe.Unit) or 0
            t.tti = closing > 1 and dNow / closing or math.huge
            if t.dist < IA.NearestDist then IA.Nearest, IA.NearestDist = t, t.dist end
        end
        for k in pairs(IA.BotHist) do if not seen[k] then IA.BotHist[k] = nil end end
        IA.Threats = threats
        return threats, downed, mates
    end
    local function groundAt(pos)
        local hit = workspace:Raycast(pos + Vector3.new(0, 40, 0), Vector3.new(0, -160, 0), rp)
        if hit and hit.Normal.Y > 0.6 then
            local head = workspace:Raycast(hit.Position + Vector3.new(0, 0.5, 0), Vector3.new(0, 6, 0), rp)
            if not head then return hit.Position end
        end
        return nil
    end
    local function openness(pos)
        local origin = pos + Vector3.new(0, 3, 0)
        local open = 0
        for i = 0, 7 do
            local a = i / 8 * math.pi * 2
            if not workspace:Raycast(origin, Vector3.new(math.cos(a), 0, math.sin(a)) * 16, rp) then open = open + 1 end
        end
        return open
    end
    local function minThreatDist(pos)
        local m = math.huge
        for _, t in ipairs(IA.Threats) do
            m = math.min(m, flat(t.pred - pos).Magnitude, flat(t.pos - pos).Magnitude)
        end
        return m
    end

    -- ---------- destinos ----------
    local function pickFlee(root)
        local away = Vector3.zero
        for _, t in ipairs(IA.Threats) do
            local v = flat(root.Position - t.pred)
            local d = math.max(v.Magnitude, 1)
            if d < IA.DangerEff * 2 then away = away + v.Unit * (IA.DangerEff * 2 - d) end
        end
        away = away.Magnitude > 0.01 and away.Unit or flat(root.CFrame.LookVector).Unit
        local cands = {}
        for i = 0, 15 do
            local a = i / 16 * math.pi * 2
            local d = Vector3.new(math.cos(a), 0, math.sin(a))
            for _, dist in ipairs({ 32, 60 }) do
                local g = groundAt(root.Position + d * dist)
                if g and g.Y > root.Position.Y - 22 and (IA.BadSpots[cellKey(g)] or 0) < os.clock() then
                    local blocked = workspace:Raycast(root.Position, (g + Vector3.new(0, 3, 0)) - root.Position, rp) ~= nil
                    -- วิ่งไปแล้ววิ่งกลับ: ไม่หนีไกลจากจุดเดิมเกินไป และอ้อมสลับข้างทุกครั้ง (เหมือนคนเล่นอ้อมวงหลอกบอท)
                    local loop = 0
                    local o = IA.FleeOrigin
                    if o then
                        loop = -math.max(flat(g - o).Magnitude - 70, 0) * 0.35
                        loop = loop + d:Dot(Vector3.new(-away.Z, 0, away.X) * (IA.FleeSide or 1)) * 10
                    end
                    cands[#cands + 1] = { pos = g, score = minThreatDist(g) + d:Dot(away) * 22 - (blocked and 18 or 0) + dist * 0.1 + loop }
                end
            end
        end
        table.sort(cands, function(a, b) return a.score > b.score end)
        local best = nil
        for i = 1, math.min(6, #cands) do
            local c = cands[i]
            c.score = c.score + openness(c.pos) * 5
            if not best or c.score > best.score then best = c end
        end
        return best and best.pos or nil
    end
    local function pickExplore(root, mates)
        local now = os.clock()
        IA.Visited[cellKey(root.Position)] = now
        local best, bestScore = nil, -math.huge
        for _ = 1, 18 do
            local a = math.random() * math.pi * 2
            local dist = 40 + math.random() * 110
            local g = groundAt(root.Position + Vector3.new(math.cos(a), 0, math.sin(a)) * dist)
            if g and math.abs(g.Y - root.Position.Y) < 40 and (IA.BadSpots[cellKey(g)] or 0) < now then
                local seenAt = IA.Visited[cellKey(g)]
                local novelty = seenAt and math.clamp((now - seenAt) / 60, 0, 1) * 30 or 40
                local safety = math.min(minThreatDist(g), 150) * 0.3
                local group = 0
                for _, m in ipairs(mates) do
                    if flat(m.pos - g).Magnitude < 60 then group = group + 4 end
                end
                local score = novelty + safety + math.min(group, 12) + math.random() * 6
                if score > bestScore then best, bestScore = g, score end
            end
        end
        return best
    end
    local function planPath(root, goal)
        if IA.Planning then return end
        IA.Planning = true
        local from = root.Position
        task.spawn(function()
            local path = PathfindingService:CreatePath({ AgentRadius = 2.2, AgentHeight = 5.5, AgentCanJump = true, WaypointSpacing = 6 })
            local ok = pcall(function() path:ComputeAsync(from, goal) end)
            if IA.Target == goal then
                local wps = (ok and path.Status == Enum.PathStatus.Success) and path:GetWaypoints() or nil
                -- v47: un camino que pasa al lado de un bot no sirve (se marca el lugar y se elige otro)
                local unsafe = false
                if wps and IA.TargetKind ~= "revivestand" then
                    local hard = IA.Danger * 0.5
                    for i = 2, #wps, 2 do
                        for _, t in ipairs(IA.Threats) do
                            if (wps[i].Position - t.pred).Magnitude < hard or (wps[i].Position - t.pos).Magnitude < hard then unsafe = true break end
                        end
                        if unsafe then break end
                    end
                end
                if unsafe then
                    IA.BadSpots[cellKey(goal)] = os.clock() + 6
                    IA.Path, IA.PathFor = nil, goal
                    IA.PathFails = IA.PathFails + 1
                    if IA.TargetKind == "flee" then IA.LastFleePlan = 0 end
                elseif wps then
                    IA.Path, IA.PathIdx, IA.PathFor, IA.PathFails, IA.PathProgressT = wps, 2, goal, 0, os.clock()
                    log(("ruta OK: %d puntos"):format(#IA.Path))
                else
                    IA.Path, IA.PathFor = nil, goal
                    IA.PathFails = IA.PathFails + 1
                    log("sin ruta (" .. tostring(path.Status) .. "): va directo con sensores")
                end
            end
            IA.Planning = false
        end)
    end
    local function setTarget(pos, kind, noPath)
        if not pos then return end
        IA.Target, IA.TargetKind = pos, kind
        IA.Path, IA.PathFor, IA.AimPos = nil, nil, nil
        local _, root = myParts()
        if root and not noPath then planPath(root, pos) end
    end

    -- ---------- revivir ----------
    -- v48: revivir igual que cuando lo hacés a mano. Verificado en InteractionService: apretar "Interact" con el caído
    -- como interacción activa arranca el revivir (StartActivate) y el propio servicio lo termina solo al pasar
    -- "ReviveLength". Ese largo sale del DataRegistry de QUIEN REVIVE (antes se leía del caído: si no existía usaba
    -- 1.5 s y el final se mandaba antes de tiempo, por eso fallaba). Si la interacción no aparece, queda el remote.
    local function interactActive(kind, tag)
        local IS = IA.Interaction
        local a = IS and IS.Active
        if not a or a.Type ~= kind or not a.Asset then return false, a end
        if tag ~= nil and a.Asset:GetAttribute("Tag") ~= tag then return false, a end
        return true, a
    end
    local function pressInteract(down)
        local IS = IA.Interaction
        if not IS then return false end
        return pcall(function() IS:KeyUsed({ Keybind = "Interact", Key = "Interact", Down = down }) end)
    end
    local function isDowned(d)
        local ok, st = pcall(function() return d.key.State.State end)
        return ok and st == "Downed"
    end
    local function tryRevive(d)
        if IA.ReviveBusy then return end
        IA.ReviveBusy = true
        log("reviviendo a " .. d.name)
        task.spawn(function()
            local length = tonumber(registry("ReviveLength")) or 1.5
            for attempt = 1, 4 do
                if not IA.On or IA.ReviveAbort or not isDowned(d) then break end
                -- esperar a que el juego tenga a ese caído como interacción activa (rango 8 studs)
                local matched = false
                local t0 = os.clock()
                while os.clock() - t0 < 1.2 do
                    if interactActive("Revive", d.tag) then matched = true break end
                    task.wait(0.05)
                end
                local interact = (not matched) and GetInteractRemote and GetInteractRemote() or nil
                if matched then
                    pressInteract(true)
                elseif interact then
                    pcall(function() interact:FireServer("Revive", d.tag, true) end)
                end
                local t1 = os.clock()
                while os.clock() - t1 < length + 0.35 do
                    if not IA.On or IA.ReviveAbort or not isDowned(d) then break end
                    task.wait(0.05)
                end
                if interact and isDowned(d) and not IA.ReviveAbort then
                    pcall(function() interact:FireServer("Revive", d.tag) end)
                end
                task.wait(0.3)
                if not isDowned(d) then log("revivido: " .. d.name) break end
                if IA.ReviveAbort then log("revivir cortado: bot muy cerca") break end
                log("sigue caído, reintento " .. attempt)
            end
            IA.ReviveBusy = false
        end)
    end

    -- ---------- puertas y escaleras (v48) ----------
    -- Puertas: son interacciones "Interact" (Map.Parts.Interactables). Si una puerta cerrada tapa el paso y el juego
    -- la tiene como interacción activa, se aprieta "Interact" una vez (lo mismo que hacés vos con la E / el botón).
    local function tryDoor(pos)
        if not IA.Interaction or os.clock() - (IA.LastDoor or 0) < 1.5 then return false end
        local ok, a = interactActive("Interact")
        if not ok or not a.Asset.PrimaryPart then return false end
        local to = flat(a.Asset.PrimaryPart.Position - pos)
        if to.Magnitude > 12 or (IA.Heading and to.Magnitude > 0.5 and to.Unit:Dot(IA.Heading) < 0.1) then return false end
        IA.LastDoor = os.clock()
        pressInteract(true)
        task.delay(0.1, function() pressInteract(false) end)
        log("abriendo puerta")
        return true
    end
    -- Escaleras: Map.Parts.Ladders. Verificado en Movement: Movement:Climb(escalera) empieza a trepar (lo mismo que
    -- hace la interacción "Climb"); arriba/abajo se controla con "adelante/atrás" (MoveDirection.Z) y el juego la
    -- invierte si la cámara mira para el otro lado; al llegar arriba o abajo suelta sola (ManualEndClimb).
    local function ladders()
        local map = workspace:FindFirstChild("Map")
        local parts = map and map:FindFirstChild("Parts")
        local folder = parts and parts:FindFirstChild("Ladders")
        return folder and folder:GetChildren() or {}
    end
    local function ladderInfo(model)
        local pp = model:IsA("Model") and model.PrimaryPart or nil
        if not pp then return nil end
        local center = pp:FindFirstChild("Center")
        local c = center and center.WorldPosition or pp.Position
        return { model = model, part = pp, bottom = pp.Position.Y - pp.Size.Y / 2, top = pp.Position.Y + pp.Size.Y / 2, center = c }
    end
    local function pickLadder(from, to)
        local up = to.Y > from.Y
        local best, bestCost = nil, math.huge
        local feet = from.Y - 3
        for _, m in ipairs(ladders()) do
            local L = ladderInfo(m)
            if L and (IA.BadLadder or {})[m] == nil then
                local ok
                if up then ok = math.abs(L.bottom - feet) < 8 and L.top >= to.Y - 9
                else ok = math.abs(L.top - feet) < 8 and L.bottom <= to.Y + 9 end
                local near = flat(L.center - from).Magnitude
                if ok and near < 150 then
                    local cost = near + flat(to - L.center).Magnitude
                    if cost < bestCost then best, bestCost = L, cost end
                end
            end
        end
        return best, up
    end
    local function climbingLadder()
        local v = registry("Climbing")
        if typeof(v) == "Instance" then return v end
        return nil
    end

    -- ---------- imitar a un jugador: sigue su mismo recorrido con retraso ----------
    local function displayName(name)
        local plr = Players:FindFirstChild(name)
        return plr and plr.DisplayName or name
    end
    local followSkip = {}
    local reviveSkip = {} -- caídos que no se pudieron alcanzar (se ignoran un rato)
    local function pickFollow(mates, root)
        local options = {}
        local now = os.clock()
        for _, m in ipairs(mates) do
            if minThreatDist(m.pos) > IA.Danger and (followSkip[m.key] or 0) < now then options[#options + 1] = m end
        end
        if #options == 0 then options = mates end
        if #options == 0 then return nil end
        local m = options[math.random(#options)]
        IA.FollowKey, IA.FollowName, IA.Trail, IA.FollowSince = m.key, displayName(m.name), {}, os.clock()
        log("imitando a " .. IA.FollowName)
        return m
    end
    local function followStep(root, mates, now)
        local current = nil
        for _, m in ipairs(mates) do
            if m.key == IA.FollowKey then current = m break end
        end
        -- v45: si el jugador desaparece un momento de la lista, se espera 3 s antes de cambiar (antes saltaba a otro al azar)
        if not current and IA.FollowKey then
            IA.FollowMissing = IA.FollowMissing or now
            if now - IA.FollowMissing > 3 then IA.FollowKey, IA.FollowMissing = nil, nil end
        else
            IA.FollowMissing = nil
        end
        if not current and not IA.FollowKey then
            current = pickFollow(mates, root)
            IA.TrailIdx = 1
        end
        if current then
            local last = IA.Trail[#IA.Trail]
            if not last or (current.pos - last.pos).Magnitude > 0.8 or now - last.t > 0.5 then
                IA.Trail[#IA.Trail + 1] = { t = now, pos = current.pos, jump = (current.vy or 0) > 14 }
            end
        end
        while IA.Trail[1] and now - IA.Trail[1].t > IA.FollowDelay + 40 do
            table.remove(IA.Trail, 1)
            IA.TrailIdx = math.max(1, (IA.TrailIdx or 1) - 1)
        end
        -- si ese jugador está quieto (AFK) hace 8 s, se elige otro que se mueva
        if current and now - IA.FollowSince > 8 then
            local moved = 0
            for i = #IA.Trail, 2, -1 do
                if now - IA.Trail[i].t > 8 then break end
                moved = moved + (IA.Trail[i].pos - IA.Trail[i - 1].pos).Magnitude
            end
            if moved < 10 then
                followSkip[IA.FollowKey] = now + 30
                IA.FollowKey = nil
                current = pickFollow(mates, root)
                if not current then return false end
                IA.Trail[1] = { t = now, pos = current.pos, jump = false }
                IA.TrailIdx = 1
            end
        end
        if #IA.Trail == 0 then return false end
        -- v45: avanza por el recorrido miga por miga y nunca vuelve atrás (antes apuntaba a un punto fijo,
        -- lo pasaba de largo y volvía: eso hacía los círculos que marcó el registro)
        local want = now - IA.FollowDelay
        local idx = math.clamp(IA.TrailIdx or 1, 1, #IA.Trail)
        while IA.Trail[idx + 1] and IA.Trail[idx + 1].t <= want and flat(IA.Trail[idx].pos - root.Position).Magnitude < 6 do
            idx = idx + 1
        end
        IA.TrailIdx = idx
        local crumb = IA.Trail[idx]
        IA.Mode = "follow"
        IA.Detail = string.format("%s · %.1f s", IA.FollowName, IA.FollowDelay)
        local dist = flat(crumb.pos - root.Position).Magnitude
        if dist > 45 then
            -- lejos del recorrido (recién empieza o se trabó): ruta hasta ahí
            if IA.TargetKind ~= "followpath" or not IA.Target or flat(IA.Target - crumb.pos).Magnitude > 20 then setTarget(crumb.pos, "followpath") end
        elseif crumb.t > want and dist < 6 then
            -- ya lo alcanzó: espera a que pase el retraso
            IA.Target, IA.TargetKind, IA.Path = root.Position, "trail", nil
        else
            IA.Target, IA.TargetKind, IA.Path = crumb.pos, "trail", nil
        end
        -- copia los saltos de ese tramo
        for i = idx, math.min(#IA.Trail, idx + 2) do
            local c = IA.Trail[i]
            if c.jump and flat(c.pos - root.Position).Magnitude < 6 then IA.WantJump = true break end
        end
        return true
    end

    -- ---------- Emote dash adaptativo (la IA aprende sola si le sirve) ----------
    -- Usa el Emote Dash del hub cuando huye / viaja lejos. Mide la velocidad antes y despues: si no mejora prueba
    -- otro emote, y si ninguno ayuda se enfria y deja de insistir. Activa Aggressive Emote Dash solo mientras dura.
    IA.EmoteAuto = true
    IA.Emote = { active = false, t0 = 0, base = 0, fails = 0, cool = 0, idx = 0, ok = 0, savedAED = nil, saved = nil, pick = nil }
    local function emoteList()
        local ok, all = pcall(DFunctions.GetAllEmotes)
        return (ok and type(all) == "table") and all or {}
    end
    local function emoteStop(E)
        if not E.active then return end
        E.active = false
        pcall(DFunctions.StopAutoEmoteDash)
        local AED = DConfiguration.Misc.MovementModification.AggressiveEmoteDash
        if E.savedAED ~= nil then AED.Enabled = E.savedAED E.savedAED = nil pcall(DFunctions.AggressiveEmoteDashFunction) end
        if E.saved ~= nil then
            pcall(function() DConfiguration.Misc.GameAutomation.Macro.SelectedEmote = E.saved end)
            E.saved = nil
        end
    end
    local function emoteStep(now, wantFast)
        local E = IA.Emote
        local blocked = (not IA.EmoteAuto) or (not IA.On) or IA.Paused or IA.Mode == "down" or IA.Mode == "wait"
            or os.clock() < IA.ManualUntil or truthy(registry("Carrying")) or IA.Ladder ~= nil or IA.ReviveBusy
        if E.active then
            if blocked or not wantFast then emoteStop(E) E.cool = math.max(E.cool, now + 0.6) return end
            -- evaluacion: a los 1.3 s compara la velocidad con la que tenia al empezar
            if E.t0 > 0 and now - E.t0 > 1.3 then
                local gain = IA.Speed / math.max(E.base, 8)
                E.t0 = 0
                if gain >= 1.06 or IA.Speed > 60 then
                    E.fails, E.ok = 0, E.ok + 1
                    log(string.format("emote dash: sirve (x%.2f)", gain))
                else
                    E.fails = E.fails + 1
                    log("emote dash: no mejora (" .. E.fails .. ")")
                    emoteStop(E)
                    -- prueba otro emote antes de rendirse
                    E.idx = E.idx + 1
                    if E.fails >= 3 then E.cool = now + 25 E.fails = 0 end
                end
            end
            return
        end
        if blocked or not wantFast or now < E.cool or now - (E.lastStop or 0) < 0.4 then return end
        if not IA.Grounded and IA.Speed < 12 then return end
        local AED = DConfiguration.Misc.MovementModification.AggressiveEmoteDash
        E.saved = nil
        local list = emoteList()
        if E.idx > 0 and #list > 0 then
            local e = list[((E.idx - 1) % #list) + 1]
            if e and e.Name then
                E.saved = DConfiguration.Misc.GameAutomation.Macro.SelectedEmote
                pcall(function() DConfiguration.Misc.GameAutomation.Macro.SelectedEmote = e.Name end)
            end
        end
        local started = false
        pcall(function() started = DFunctions.AutoEmoteDash() end)
        if started then
            E.active, E.t0, E.base, E.lastStop = true, now, IA.Speed, now
            log("emote dash: start")
        else
            E.cool = now + 5
        end
    end

    -- ---------- cerebro (cada 0.12 s) ----------
    local lastMode = nil
    local function think()
        local _, root, hum = myParts()
        if not root or not hum then IA.Mode, IA.MoveWorld = "wait", nil return end
        local okDead, dead = pcall(function() return hum:GetState() == Enum.HumanoidStateType.Dead end)
        if okDead and dead then IA.Mode, IA.MoveWorld = "wait", nil return end
        -- juega siempre: en la cuenta regresiva / antes de que salgan los bots tambien explora y busca movement
        if not IA.Movement or IA.Movement.Character ~= LocalPlayer.Character then
            local okM, mv = pcall(function() return DFunctions.GetLiveMovement() end)
            if okM and mv then IA.Movement = mv end
        end
        refreshFilter()
        if truthy(registry("Downed")) then IA.Mode, IA.MoveWorld, IA.Detail = "down", nil, "" return end
        local threats, downed, mates = scan(root)
        local now = os.clock()
        -- Evade: los nextbots rápidos necesitan más margen -> la distancia de peligro crece con su velocidad
        local fastest = 0
        for _, t in ipairs(threats) do if (t.speed or 0) > fastest then fastest = t.speed end end
        IA.DangerEffEff = IA.DangerEff + math.clamp((fastest - 30) * 0.5, 0, 35)
        -- 1) peligro
        -- v44: el registro mostró que huía de bots a 80 m (el "tiempo de llegada" saltaba con bots rápidos lejos) y
        -- replanificaba 2 veces por segundo: por eso daba vueltas en la misma zona y cortaba el revivir.
        -- Ahora: entra en peligro a "Distancia peligro" (o si llega en < 1.6 s estando a menos de 1.5x esa distancia)
        -- y sale recién cuando todos están a más de 1.3x (histéresis).
        -- v45: el registro de una ronda mostró que huía de bots a 35-41 m aunque no vinieran hacia ella, y eso cortaba
        -- cada intento de revivir. Ahora: a menos del 55 % de la distancia de peligro huye siempre; hasta la distancia
        -- de peligro, solo si el bot se le está acercando; y mientras va a revivir, solo si está muy cerca.
        local danger, why = false, nil
        local hard = IA.DangerEff * 0.55
        local reviving = IA.Mode == "revive" or IA.ReviveBusy
        local limit = reviving and hard or (IA.Mode == "flee" and IA.DangerEff * 1.2 or IA.DangerEff)
        for _, t in ipairs(threats) do
            local approaching = t.tti < math.huge
            if t.dist < hard or (t.dist < limit and approaching) or (not reviving and t.tti < 1.4 and t.dist < IA.DangerEff * 1.3) then
                danger, why = true, string.format("%s a %d m", t.name, math.floor(t.dist)) break
            end
        end
        -- revivir en curso: solo se corta si un bot está MUY cerca
        IA.ReviveAbort = IA.NearestDist < hard
        -- (ไม่กระโดดเมื่อเจอ nextbot แล้ว: คนเล่นจริงวิ่งหนี/อ้อมวง ไม่ได้กระโดดใส่)
        if danger and IA.ReviveBusy and not IA.ReviveAbort then danger = false end
        -- humano: tiempo de reacción (0.15-0.35 s) antes de empezar a huir, salvo que el bot esté ya muy cerca
        if danger and IA.Mode ~= "flee" then
            if not IA.DangerSince then
                IA.DangerSince = now
                IA.ReactDelay = 0.15 + math.random() * 0.2
            end
            if now - IA.DangerSince < IA.ReactDelay and IA.NearestDist > hard * 1.15 then danger = false end
        elseif not danger then
            IA.DangerSince = nil
        end
        if danger then
            local unsafe = IA.Target and minThreatDist(IA.Target) < IA.DangerEff * 0.8
            local reached = IA.Target and flat(IA.Target - root.Position).Magnitude < 6
            if IA.Mode ~= "flee" or IA.TargetKind ~= "flee" or reached or unsafe or now - IA.LastFleePlan > 2.5 then
                IA.LastFleePlan = now
                local spot = pickFlee(root)
                if spot then setTarget(spot, "flee") end
                if IA.Mode ~= "flee" then
                    IA.FleeOrigin = root.Position
                    IA.FleeSide = -(IA.FleeSide or 1)
                    log("peligro: " .. tostring(why))
                end
            end
            IA.Mode = "flee"
            IA.Detail = IA.Nearest and string.format("%s · %d m", IA.Nearest.name, math.floor(IA.NearestDist)) or ""
        else
            -- v48: yendo a una escalera o trepando: no se cambia de objetivo hasta terminar
            local done = IA.Ladder ~= nil
            if done then IA.Detail = scriptText("Escalera", "Ladder") end
            -- 2) revivir
            if IA.Revive and not truthy(registry("Carrying")) then
                local bestD, bestDist = nil, IA.ReviveRange
                for _, d in ipairs(downed) do
                    local dist = (d.pos - root.Position).Magnitude
                    if dist < bestDist and (reviveSkip[d.key] or 0) < now and minThreatDist(d.pos) > IA.DangerEff * 0.65 then bestD, bestDist = d, dist end
                end
                if bestD then
                    done = true
                    IA.ReviveKey = bestD.key
                    IA.Mode = "revive"
                    IA.Detail = string.format("%s · %d m", displayName(bestD.name), math.floor(bestDist))
                    if bestDist < 14 then
                        -- v47: se para encima del caído (como Auto salvar) y revive desde 8 m
                        IA.Target, IA.TargetKind, IA.Path = bestD.pos, "revivestand", nil
                        if bestDist < 7 then tryRevive(bestD) end
                    elseif IA.TargetKind ~= "revive" or not IA.Target or flat(IA.Target - bestD.pos).Magnitude > 6 then
                        setTarget(bestD.pos, "revive")
                    end
                end
            end
            -- 3) imitar jugador
            if not done and IA.Follow then done = followStep(root, mates, now) end
            -- 4) explorar
            if not done then
                IA.Mode = "explore"
                IA.Detail = IA.Nearest and string.format(scriptText("Bot más cerca · %d m", "Nearest bot · %d m"), math.floor(IA.NearestDist)) or ""
                local reached = IA.Target and flat(IA.Target - root.Position).Magnitude < 6
                if not IA.Target or IA.TargetKind ~= "explore" or reached or now - IA.ExploreSince > 14 or IA.PathFails >= 2 then
                    IA.ExploreSince, IA.PathFails = now, 0
                    setTarget(pickExplore(root, mates), "explore")
                end
            end
        end
        -- v48: escalera si el objetivo está en otro piso y no hay ruta (o está casi encima)
        if IA.Target and not IA.Ladder and not climbingLadder() and IA.Mode ~= "flee" and IA.TargetKind ~= "ladder" then
            local dy = IA.Target.Y - root.Position.Y
            local close = flat(IA.Target - root.Position).Magnitude < 30
            local noRoute = IA.PathFails >= 1 or (not IA.Path and not IA.Planning and IA.PathFor == IA.Target)
            if (dy > 7 or dy < -10) and (noRoute or close) then
                local L, up = pickLadder(root.Position, IA.Target)
                if L then
                    IA.Ladder = { info = L, up = up, resume = { IA.Target, IA.TargetKind }, since = now }
                    local foot = Vector3.new(L.center.X, (up and L.bottom or L.top) + 3, L.center.Z)
                    setTarget(foot, "ladder")
                    log("escalera: " .. (up and "subir" or "bajar"))
                end
            end
        end
        if IA.Ladder and IA.TargetKind == "ladder" and not climbingLadder() then
            if flat(IA.Ladder.info.center - root.Position).Magnitude < 3.5 and IA.Movement then
                pcall(function() IA.Movement:Climb(IA.Ladder.info.model) end)
                IA.Ladder.climbing = true
            elseif now - IA.Ladder.since > 14 then
                IA.BadLadder = IA.BadLadder or {}
                IA.BadLadder[IA.Ladder.info.model] = true
                local r = IA.Ladder.resume
                IA.Ladder = nil
                setTarget(r[1], r[2])
            end
        end
        if IA.Ladder and IA.Ladder.climbing and not climbingLadder() then
            -- terminó de trepar: vuelve a lo que estaba haciendo
            local r = IA.Ladder.resume
            IA.Ladder = nil
            if r[1] then setTarget(r[1], r[2]) end
        end
        IA.Visited[cellKey(root.Position)] = IA.Visited[cellKey(root.Position)] and math.max(IA.Visited[cellKey(root.Position)], now) or now
        do
            local wantFast = IA.Mode == "flee"
            if not wantFast and IA.Target and (IA.Mode == "revive" or IA.Mode == "trail" or IA.Mode == "follow") then
                wantFast = flat(IA.Target - root.Position).Magnitude > 45
            end
            if IA.RampAhead and IA.Mode ~= "revive" then wantFast = true end
            pcall(emoteStep, now, wantFast)
        end
        if IA.Mode ~= lastMode then
            lastMode = IA.Mode
            log("modo: " .. IA.Mode .. (IA.Detail ~= "" and (" (" .. IA.Detail .. ")") or ""))
        end
    end

    -- ---------- movimiento por frame ----------
    -- Bolong AI: ทางลาดที่ "ลงไปในทิศที่กำลังไป" -> ไหลตามทางลาดเพื่อเก็บสปีด (เหมือน TAS/คนเล่นเก่ง)
    -- คืน (ทิศลาดใต้เท้า|nil, ทางลาดข้างหน้า|nil)
    local function rampAssist(pos, heading, grounded)
        local slide, ahead = nil, nil
        if grounded then
            local h = workspace:Raycast(pos, Vector3.new(0, -7, 0), rp)
            if h and h.Normal.Y > 0.42 and h.Normal.Y < 0.97 then
                local dh = flat(h.Normal)
                if dh.Magnitude > 0.05 and dh.Unit:Dot(heading) > -0.15 then slide = dh.Unit end
            end
        end
        if not slide then
            local bestScore = -math.huge
            for _, a in ipairs({ 0, 0.3, -0.3, 0.65, -0.65 }) do
                local dir = CFrame.Angles(0, a, 0) * heading
                for _, dist in ipairs({ 9, 17, 27 }) do
                    local h = workspace:Raycast(pos + dir * dist + Vector3.new(0, 9, 0), Vector3.new(0, -24, 0), rp)
                    if h and h.Normal.Y > 0.42 and h.Normal.Y < 0.93 and h.Position.Y < pos.Y + 4 then
                        local dh = flat(h.Normal)
                        if dh.Magnitude > 0.05 and dh.Unit:Dot(dir) > 0.35 then
                            local sc = -math.abs(a) * 3 - dist * 0.08
                            if sc > bestScore then bestScore, ahead = sc, { dir = dir, dist = dist } end
                            break
                        end
                    end
                end
            end
        end
        return slide, ahead
    end
    local function lineClear(a, b)
        local dir = b - a
        if dir.Magnitude < 0.5 then return true end
        local d = castWide(a, dir.Unit, dir.Magnitude, 1.1)
        return d == nil
    end
    -- v49: al trabarse (pared, esquina, giros en círculo) ya no repite lo mismo:
    --  1) sale por la dirección MÁS ABIERTA (no al azar) y recuerda la pared unos segundos
    --  2) deja de confiar en "saltable" 5 s (si saltar hubiera servido, no estaría trabada)
    --  3) a la 2ª traba seguida (12 s) descarta ese objetivo y elige otro (antes volvía a planear el mismo y entraba en bucle)
    local function unstick(pos, reason)
        local now = os.clock()
        IA.WantJump = true
        local h = IA.Heading or Vector3.new(0, 0, -1)
        local bestDir, bestScore = nil, -math.huge
        for _, d in ipairs(DIRS) do
            local free = castWide(pos, d, 14, 1.2) or 14
            local score = free - math.max(d:Dot(h), 0) * 8
            if score > bestScore then bestDir, bestScore = d, score end
        end
        if not bestDir then
            local side = Vector3.new(-h.Z, 0, h.X) * (math.random() < 0.5 and -1 or 1)
            bestDir = (side - h * 0.8).Unit
        end
        IA.WallMem = { pos = pos, dir = h, t = now + 10 }
        IA.NoJumpUntil = now + 5
        IA.Strikes = (now - (IA.LastStrike or -99) < 12) and ((IA.Strikes or 0) + 1) or 1
        IA.LastStrike = now
        if IA.Strikes >= 2 and IA.Target and IA.TargetKind ~= "flee" then
            IA.BadSpots[cellKey(IA.Target)] = now + 40
            if IA.FollowKey then followSkip[IA.FollowKey] = now + 20 IA.FollowKey = nil end
            if IA.ReviveKey and (IA.Mode == "revive" or IA.TargetKind == "revive" or IA.TargetKind == "revivestand") then
                reviveSkip[IA.ReviveKey] = now + 25
            end
            IA.Target, IA.Path, IA.PathFor, IA.AimPos = nil, nil, nil, nil
            IA.Strikes = 0
            log("objetivo inalcanzable: se descarta y se elige otro")
        end
        IA.UnstickDir = bestDir
        IA.UnstickUntil = now + 0.7
        IA.SteerDir, IA.Heading = IA.UnstickDir, IA.UnstickDir
        IA.Turn = {}
        IA.Visited[cellKey(pos)] = now + 30
        log("destrabando: " .. reason)
        task.delay(0.7, function()
            if IA.Target and IA.TargetKind ~= "trail" then setTarget(IA.Target, IA.TargetKind) end
        end)
    end
    -- v47: la IA sube su velocidad cuando la necesita (huir, ir a revivir lejos, alcanzar el recorrido) usando el mismo
    -- multiplicador de la opción "Velocidad" (pestaña Move). Si ya tenés "Velocidad" prendida, no la toca.
    local function setBoost(on)
        if on == (IA.Boosting == true) or (IA.Boost <= 1.01 and on) then return end
        if on then
            local mv = IA.Movement
            local cur = mv and type(mv.Stats) == "table" and tonumber(mv.Stats.Speed)
            if not cur then return end
            local PA = DConfiguration.Misc.PlayerAdjustment
            if PA.Update and PA.Default and PA.Update.Speed ~= PA.Default.Speed then return end -- user has own speed on
            IA.SavedSpeed = cur
            DFunctions.WriteStat("Speed", cur * IA.Boost)
            IA.Boosting = true
            log("boost x" .. IA.Boost)
        else
            if IA.Boosting == true and IA.SavedSpeed then
                DFunctions.WriteStat("Speed", IA.SavedSpeed)
            end
            IA.Boosting, IA.SavedSpeed = false, nil
        end
    end
    local function drive(dt)
        local _, root = myParts()
        if not root or not IA.On or IA.Paused or IA.Mode == "wait" or IA.Mode == "down" then IA.MoveWorld = nil return end
        local pos = root.Position
        local vel = flat(root.AssemblyLinearVelocity)
        IA.Speed = vel.Magnitude
        IA.Grounded = isGrounded(root)
        -- v48: trepando una escalera
        local ladder = climbingLadder()
        if ladder then
            local pp = ladder:IsA("Model") and ladder.PrimaryPart
            local center = pp and pp:FindFirstChild("Center")
            local look = (IA.CameraService and IA.CameraService:GetCFrame()) or workspace.CurrentCamera.CFrame
            if pp and center then
                local faceLadder = (pp.Position - center.WorldPosition)
                local up = (not IA.Ladder) or IA.Ladder.up
                local z = up and -1 or 1
                if look.LookVector:Dot(faceLadder) < 0 then z = -z end
                IA.MoveWorld = look:VectorToWorldSpace(Vector3.new(0, 0, z))
                IA.Heading = flat(faceLadder).Magnitude > 0.01 and flat(faceLadder).Unit or IA.Heading
            end
            IA.StuckT = 0
            return
        end
        local push = Vector3.zero
        if IA.Mode == "flee" then
            for _, t in ipairs(IA.Threats) do
                local v = flat(pos - t.pred)
                local d = math.max(v.Magnitude, 1)
                if d < IA.Danger * 1.3 then push = push + v.Unit * ((IA.Danger * 1.3 - d) / IA.Danger) * 1.4 end
            end
        end
        if not IA.Target and push.Magnitude < 0.01 then IA.MoveWorld = nil return end
        -- ruta suavizada: el punto más lejano que se ve sin chocar
        local aim = IA.Target or (pos + push.Unit * 20)
        local path = IA.Path
        if path and IA.Target and IA.PathFor == IA.Target then
            while path[IA.PathIdx] and flat(path[IA.PathIdx].Position - pos).Magnitude < 4 do
                if path[IA.PathIdx].Action == Enum.PathWaypointAction.Jump then IA.WantJump = true end
                IA.PathIdx = IA.PathIdx + 1
                IA.PathProgressT = os.clock()
            end
            -- v47: 3 s sin llegar al próximo punto, o a más de 14 studs del camino -> ruta nueva desde donde está
            local nextWp = path[IA.PathIdx]
            local now0 = os.clock()
            if nextWp and now0 - IA.LastReplan > 1.2 and (now0 - IA.PathProgressT > 3 or flat(nextWp.Position - pos).Magnitude > 14 + 6) then
                IA.LastReplan = now0
                log("ruta nueva (" .. (now0 - IA.PathProgressT > 3 and "sin avanzar" or "fuera del camino") .. ")")
                setTarget(IA.Target, IA.TargetKind)
                path = nil
            end
            local idx = IA.PathIdx
            if path and path[idx] then
                -- v49: el "punto más lejano visible" se recalcula 10 veces por segundo (antes hasta 6 casts por frame)
                local nowA = os.clock()
                if nowA >= (IA.NextAim or 0) or IA.AimIdx ~= idx or not IA.AimPos then
                    IA.NextAim, IA.AimIdx = nowA + 0.1, idx
                    IA.AimPos = path[idx].Position
                    for j = math.min(#path, idx + 6), idx + 1, -1 do
                        local p = path[j].Position + Vector3.new(0, 2.5, 0)
                        if math.abs(p.Y - pos.Y) < 8 and lineClear(pos, p) then IA.AimPos = path[j].Position break end
                    end
                end
                aim = IA.AimPos
                if path[idx].Action == Enum.PathWaypointAction.Jump and flat(path[idx].Position - pos).Magnitude < 7 then IA.WantJump = true end
            end
        end
        local to = flat(aim - pos)
        if to.Magnitude < 2 and IA.TargetKind ~= "flee" then IA.MoveWorld = nil IA.StuckT = 0 return end
        local want = to.Magnitude > 0.01 and to.Unit or flat(root.CFrame.LookVector).Unit
        if push.Magnitude > 0.01 and (want + push).Magnitude > 0.01 then want = (want + push).Unit end
        if os.clock() < IA.UnstickUntil and IA.UnstickDir then want = IA.UnstickDir end
        -- humano: no corre en línea perfecta; zigzaguea suave al huir/viajar lejos cuando el camino está libre
        if IA.Tricks and os.clock() >= IA.UnstickUntil and (IA.Mode == "flee" or IA.Mode == "explore" or IA.Mode == "follow")
            and IA.Grounded ~= nil and (IA.FreeAhead or 99) > 16 then
            local nw = os.clock()
            if nw >= (IA.WeaveNext or 0) then
                IA.WeaveNext = nw + 0.7 + math.random() * 1.1
                IA.WeaveAng = (math.random() - 0.5) * (IA.Mode == "flee" and 0.5 or 0.3)
            end
            want = CFrame.Angles(0, IA.WeaveAng or 0, 0) * want
        end
        if os.clock() >= IA.NextSteer then
            IA.NextSteer = os.clock() + 0.07
            local len = math.clamp(IA.Speed * 0.35 + 6, 7, 24)
            IA.SteerDir, IA.LowAhead, IA.FreeAhead = steer(pos, want, len, IA.SteerDir)
        end
        local target = IA.SteerDir or want
        -- giro suave
        local maxTurn = (IA.Mode == "flee" and 11 or 6.5) * dt
        if not IA.Heading then IA.Heading = target end
        local angle = math.atan2(IA.Heading:Cross(target).Y, IA.Heading:Dot(target))
        local turn = math.clamp(angle, -maxTurn, maxTurn)
        local h = CFrame.Angles(0, turn, 0) * IA.Heading
        IA.Heading = flat(h).Magnitude > 0.01 and flat(h).Unit or target
        -- en el piso y en el aire se "aprieta" hacia donde quiere ir; en el aire Evade usa solo el costado de eso
        IA.MoveWorld = IA.Heading
        -- ทางลาด: ลงทางลาดแล้วไหลตามลาดเก็บสปีด (ไม่กระโดด) / เห็นลาดข้างหน้าก็เบนเข้าหา
        IA.Sliding, IA.RampAhead = false, false
        if IA.Tricks and (IA.Emote.active or IA.Mode == "flee" or IA.TargetKind == "followpath") and os.clock() >= IA.UnstickUntil then
            local nr = os.clock()
            if nr >= (IA.NextRamp or 0) then
                IA.NextRamp = nr + 0.1
                IA.RampSlide, IA.RampInfo = rampAssist(pos, IA.Heading, IA.Grounded)
            end
            local slide, ahead = IA.RampSlide, IA.RampInfo
            if slide and IA.Grounded and (minThreatDist(pos + slide * 18) > math.min(minThreatDist(pos), IA.Danger) - 4) then
                IA.Sliding = true
                local mixed = IA.Heading * 0.5 + slide * 0.5
                if mixed.Magnitude > 0.05 and (castWide(pos, mixed.Unit, 10, 1.1) or 10) > 7 then
                    IA.MoveWorld = mixed.Unit
                end
            elseif ahead and not IA.Sliding then
                IA.RampAhead = true
                if (IA.FreeAhead or 99) > 10 and ahead.dist > 8 then
                    local blend = IA.Heading * 0.7 + ahead.dir * 0.3
                    if blend.Magnitude > 0.05 then IA.MoveWorld = blend.Unit end
                end
            end
        end
        -- สเตรฟกลางอากาศ (ซ้าย/ขวาสลับ) เก็บความเร็ว เมื่อข้างหน้าโล่ง
        if IA.Tricks and not IA.Grounded and IA.Speed > 20 and IA.FreeAhead > 14 then
            IA.StrafeT = (IA.StrafeT or 0) - dt
            if IA.StrafeT <= 0 then IA.StrafeT = 0.22 IA.StrafeSign = -(IA.StrafeSign or 1) end
            IA.MoveWorld = CFrame.Angles(0, (IA.StrafeSign or 1) * 0.45, 0) * IA.Heading
        end
        local needBoost = (IA.Mode == "flee" and IA.NearestDist < IA.Danger * 1.1)
            or (IA.TargetKind == "revive" and to.Magnitude > 25) or IA.TargetKind == "followpath"
        if needBoost then IA.BoostUntil = os.clock() + 1.5 end
        setBoost(os.clock() < IA.BoostUntil)
        -- v48: puerta cerrada adelante -> abrirla
        if IA.FreeAhead < 7 or IA.StuckT > 0.3 then
            local ahead = workspace:Raycast(pos, IA.Heading * 8, rp)
            local map = workspace:FindFirstChild("Map")
            local inter = map and map:FindFirstChild("Parts") and map.Parts:FindFirstChild("Interactables")
            if ahead and inter and ahead.Instance:IsDescendantOf(inter) then tryDoor(pos) end
        end
        -- saltos
        if IA.LowAhead and IA.FreeAhead < 7 then IA.WantJump = true end
        if IA.Tricks and IA.Grounded then
            local straight = math.abs(angle) < 0.2
            -- กระโดดรัว = เฉพาะ EMOTE HOP เท่านั้น (ต้องเล่น emote dash อยู่, ไม่ได้ไหลลาด, ทางข้างหน้าโล่ง)
            -- ถ้า nextbot อยู่ใกล้: ไม่กระโดดรัว ให้หนี/เก็บสปีดด้วยลาด+บูสต์ ยกเว้นสปีดสูงพอแล้ว
            local botNear = IA.NearestDist < IA.Danger * 0.8
            if IA.Emote.active and not IA.Sliding and straight and IA.FreeAhead > 18
                and (not botNear or IA.Speed > 34) and math.random() > 0.05 then
                IA.WantJump = true
            end
            local under = workspace:Raycast(pos, Vector3.new(0, -6, 0), rp)
            if under and under.Normal.Y < 0.95 and under.Normal.Y > 0.5 and IA.Speed > 22 and flat(under.Normal):Dot(IA.Heading) < -0.1 then
                IA.WantJump = true -- trimp
            end
        end
        -- atasco: quiere moverse y no avanza
        if IA.Speed < 3 and os.clock() > IA.UnstickUntil then
            IA.StuckT = IA.StuckT + dt
            if IA.StuckT > 0.6 then IA.StuckT = 0 unstick(pos, "sin avanzar") end
        else
            IA.StuckT = 0
        end
        -- v49: sin progreso hacia el objetivo (caminar pegada a una pared sin ruta no baja la distancia)
        do
            local nowP = os.clock()
            local P = IA.Prog
            if not P or P.target ~= IA.Target then
                IA.Prog = { t = nowP, pos = pos, d = IA.Target and flat(IA.Target - pos).Magnitude or 0, target = IA.Target }
            elseif nowP - P.t >= 3 then
                local dNow = IA.Target and flat(IA.Target - pos).Magnitude or 0
                local moved = flat(pos - P.pos).Magnitude
                local gain = P.d - dNow
                IA.Prog = { t = nowP, pos = pos, d = dNow, target = IA.Target }
                local hasPath = IA.Path ~= nil and IA.PathFor == IA.Target
                local watch = IA.Target and (IA.Mode == "explore" or IA.Mode == "revive" or IA.Mode == "follow")
                    and not IA.ReviveBusy and not IA.Ladder and dNow > 10
                if watch and nowP > IA.UnstickUntil and (moved < 6 or (gain < 2 and not hasPath)) then
                    unstick(pos, "sin progreso")
                end
            end
        end
        -- vueltas en círculo: mucho giro acumulado sin alejarse
        local now = os.clock()
        IA.Turn[#IA.Turn + 1] = { t = now, a = math.abs(turn), p = pos }
        while IA.Turn[1] and now - IA.Turn[1].t > 2.5 do table.remove(IA.Turn, 1) end
        local total = 0
        for _, s in ipairs(IA.Turn) do total = total + s.a end
        if total > math.pi * 2.6 and IA.Turn[1] and flat(pos - IA.Turn[1].p).Magnitude < 8 and now > IA.UnstickUntil then
            unstick(pos, "girando en círculo")
        end
    end

    -- ---------- cámara (gira la de Evade: CameraService.CameraCFrame) ----------
    local function cameraStep(dt)
        if not IA.On or IA.Paused or not IA.Cam or IA.CamBlocked or not IA.Heading then IA.CamWin = nil return end
        if os.clock() < IA.ManualUntil or IA.Mode == "wait" or IA.Mode == "down" then IA.CamWin = nil return end
        local cs = IA.CameraService
        local cam = workspace.CurrentCamera
        local _, root = myParts()
        if not cam or not root then return end
        local base = (cs and typeof(cs.CameraCFrame) == "CFrame") and cs.CameraCFrame or cam.CFrame
        local look = flat(base.LookVector)
        if look.Magnitude < 0.05 then return end
        look = look.Unit
        local angle = math.atan2(look:Cross(IA.Heading).Y, look:Dot(IA.Heading))
        local rate = math.clamp(angle * 4.5, -5, 5) * dt + math.sin(os.clock() * 1.7) * 0.0012
        local focus = (cs and typeof(cs.CameraFocus) == "CFrame") and cs.CameraFocus.Position or (root.Position + Vector3.new(0, 1.5, 0))
        local rot = CFrame.new(focus) * CFrame.Angles(0, rate, 0) * CFrame.new(-focus)
        if cs and typeof(cs.CameraCFrame) == "CFrame" then cs.CameraCFrame = rot * cs.CameraCFrame end
        cam.CFrame = rot * cam.CFrame
        -- ¿el giro queda? ventanas de 1.5 s: si quiere girar y la cámara no se acerca al rumbo, se deja de girar
        local now = os.clock()
        if not IA.CamWin then IA.CamWin = { t = now, a = math.abs(angle) } end
        if now - IA.CamWin.t > 1.5 then
            if IA.CamWin.a > 0.5 and math.abs(angle) > IA.CamWin.a - 0.15 then
                IA.CamWin.fails = (IA.CamWin.fails or 0) + 1
            else
                IA.CamWin.fails = 0
            end
            local fails = IA.CamWin.fails
            IA.CamWin = { t = now, a = math.abs(angle), fails = fails }
            if fails >= 3 then
                IA.CamBlocked = true
                log("cámara: el juego no deja girarla; la IA sigue caminando bien igual")
            end
        end
    end

    -- ---------- ruta visible ----------
    local function drawPath()
        if not IA.ShowPath then
            if IA.PathFolder then IA.PathFolder:ClearAllChildren() end
            return
        end
        if not IA.PathFolder then
            IA.PathFolder = Instance.new("Folder")
            IA.PathFolder.Name = "YYIAPath"
            IA.PathFolder.Parent = workspace
        end
        IA.PathFolder:ClearAllChildren()
        local colors = { flee = Color3.fromRGB(255, 80, 80), revive = Color3.fromRGB(90, 255, 140), follow = Color3.fromRGB(200, 120, 255) }
        local color = colors[IA.Mode] or Color3.fromRGB(120, 180, 255)
        local function dot(pos, size)
            local part = Instance.new("Part")
            part.Shape = Enum.PartType.Ball
            part.Size = Vector3.new(size, size, size)
            part.Anchored, part.CanCollide, part.CanQuery, part.CanTouch = true, false, false, false
            part.Material = Enum.Material.Neon
            part.Color = color
            part.Transparency = 0.25
            part.Position = pos
            part.Parent = IA.PathFolder
        end
        if IA.Mode == "follow" then
            local want = os.clock() - IA.FollowDelay
            local n = 0
            for i = #IA.Trail, 1, -1 do
                local c = IA.Trail[i]
                if c.t <= want + 3 and c.t >= want - 1 then dot(c.pos, c.jump and 1 or 0.5) n = n + 1 end
                if n > 40 then break end
            end
        elseif IA.Path and IA.PathFor == IA.Target then
            for i = IA.PathIdx, math.min(#IA.Path, IA.PathIdx + 25) do dot(IA.Path[i].Position + Vector3.new(0, 0.6, 0), 0.6) end
        end
        if IA.Target then dot(IA.Target + Vector3.new(0, 1, 0), 1.4) end
    end

    -- ---------- HUD ----------
    local MODE_TEXT = {
        explore = { "Explorando", "Exploring", Color3.fromRGB(200, 200, 200) },
        flee = { "Huyendo", "Fleeing", Color3.fromRGB(255, 255, 255) },
        revive = { "Reviviendo", "Reviving", Color3.fromRGB(230, 230, 230) },
        follow = { "Imitando", "Copying", Color3.fromRGB(170, 170, 170) },
        wait = { "Esperando personaje", "Waiting for character", Color3.fromRGB(150, 150, 160) },
        down = { "Derribado", "Downed", Color3.fromRGB(150, 150, 160) },
        idle = { "Lista", "Ready", Color3.fromRGB(150, 150, 160) },
    }
    local function buildHud()
        if IA.Hud then return end
        local gui = Instance.new("ScreenGui")
        gui.Name = "AIGui"; gui.ResetOnSpawn = false; gui.DisplayOrder = 80
        gui.Parent = (gethui and gethui()) or game:GetService("CoreGui")
        local f = Instance.new("Frame", gui)
        f.Size = UDim2.new(0, 210, 0, 50); f.Position = UDim2.new(0.5, -105, 0, 40)
        f.BackgroundColor3 = Color3.fromRGB(255, 255, 255); f.BackgroundTransparency = 0.7
        Instance.new("UICorner", f).CornerRadius = UDim.new(0, 15)
        do
            local bg = Instance.new("UIGradient", f)
            bg.Color = getgenv().ButtonGradients.Background
            local st = Instance.new("UIStroke", f)
            st.Thickness = 2 st.Color = Color3.new(1, 1, 1)
            local sg = Instance.new("UIGradient", st)
            sg.Color = getgenv().ButtonGradients.Stroke
            getgenv().EvadeUIAnim(f, function(dt)
                bg.Rotation = (bg.Rotation + 33.3 * dt) % 360
                sg.Rotation = (sg.Rotation + 16.7 * dt) % 360
            end)
        end
        local dot = Instance.new("Frame", f)
        dot.Size = UDim2.new(0, 8, 0, 8); dot.Position = UDim2.new(0, 8, 0, 10); dot.BorderSizePixel = 0
        Instance.new("UICorner", dot).CornerRadius = UDim.new(1, 0)
        local title = Instance.new("TextLabel", f)
        title.BackgroundTransparency = 1; title.Position = UDim2.new(0, 22, 0, 4); title.Size = UDim2.new(1, -30, 0, 18)
        title.TextXAlignment = Enum.TextXAlignment.Left; title.Font = Enum.Font.GothamBold; title.TextSize = 13
        title.TextColor3 = Color3.new(1, 1, 1)
        local sub = Instance.new("TextLabel", f)
        sub.BackgroundTransparency = 1; sub.Position = UDim2.new(0, 8, 0, 26); sub.Size = UDim2.new(1, -16, 0, 18)
        sub.TextXAlignment = Enum.TextXAlignment.Left; sub.Font = Enum.Font.Gotham; sub.TextSize = 11
        sub.TextColor3 = Color3.fromRGB(180, 180, 180); sub.TextTruncate = Enum.TextTruncate.AtEnd
        -- drag
        local dragging, ds, dp
        f.InputBegan:Connect(function(i)
            if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
                dragging, ds, dp = true, i.Position, f.Position
                i.Changed:Connect(function() if i.UserInputState == Enum.UserInputState.End then dragging = false end end)
            end
        end)
        UserInputService.InputChanged:Connect(function(i)
            if dragging and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
                local d = i.Position - ds
                f.Position = UDim2.new(dp.X.Scale, dp.X.Offset + d.X, dp.Y.Scale, dp.Y.Offset + d.Y)
            end
        end)
        IA.Hud = {
            Gui = gui,
            Update = function()
                local info = MODE_TEXT[IA.Mode] or MODE_TEXT.idle
                local text = scriptText(info[1], info[2])
                if os.clock() < IA.ManualUntil then text = "Manual control" end
                title.Text = "BOLONG  ·  " .. text
                local extra = IA.Detail ~= "" and (IA.Detail .. "  ·  ") or ""
                sub.Text = extra .. string.format("%d speed", math.floor(IA.Speed)) .. (IA.CamBlocked and "  ·  camera locked" or "")
                dot.BackgroundColor3 = info[3]
            end,
        }
    end

    -- ---------- encendido ----------
    local loops = {}
    local function stop()
        pcall(setBoost, false)
        pcall(emoteStop, IA.Emote)
        IA.On = false
        IA.MoveWorld, IA.Target, IA.Path, IA.Heading, IA.Mode = nil, nil, nil, nil, "idle"
        for _, c in ipairs(loops) do pcall(function() c:Disconnect() end) end
        loops = {}
        pcall(function() RunService:UnbindFromRenderStep("ArtificialIntelligenceCamera") end)
        if IA.PathFolder then IA.PathFolder:ClearAllChildren() end
        if IA.Hud then pcall(function() IA.Hud.Gui:Destroy() end) IA.Hud = nil end
    end
    local function start()
        if not hookControl() then return false end
        if not hookMovement() then end
        IA.On, IA.Paused, IA.CamBlocked, IA.CamWin, IA.Turn = true, false, false, nil, {}
        pcall(buildHud)
        log("encendida · Spherecast " .. (sphereOk == false and "no (usa rayos)" or "sí/por probar") .. " · CameraService " .. (IA.CameraService and "OK" or "NO"))
        local acc, pathAcc = 0, 0
        loops[#loops + 1] = RunService.Heartbeat:Connect(function(dt)
            acc, pathAcc = acc + dt, pathAcc + dt
            if acc >= (IA.NextThink or 0.12) then
                acc = 0
                IA.NextThink = 0.1 + math.random() * 0.08
                local ok, err = pcall(think)
                if not ok then IA.Detail = "error: " .. tostring(err) log("ERROR think: " .. tostring(err)) end
                if IA.Hud then pcall(IA.Hud.Update) end
            end
            local okD, errD = pcall(drive, dt)
            if not okD then log("ERROR drive: " .. tostring(errD)) end
            if pathAcc >= 0.3 then pathAcc = 0 pcall(drawPath) end
        end)
        pcall(function()
            RunService:BindToRenderStep("ArtificialIntelligenceCamera", Enum.RenderPriority.Camera.Value + 1, function(dt)
                local ok, err = pcall(cameraStep, dt)
                if not ok then IA.CamBlocked = true log("ERROR cámara: " .. tostring(err)) end
            end)
        end)
        loops[#loops + 1] = LocalPlayer.CharacterAdded:Connect(function()
            IA.Target, IA.Path, IA.Heading, IA.SteerDir, IA.Movement = nil, nil, nil, nil, nil
            IA.ManualUntil, IA.Mode, IA.Ladder = 0, "idle", nil
            IA.Emote.active, IA.Emote.t0 = false, 0
        end)
        -- vigilante (1 s): si algo desengancha los hooks o la camara (nueva ronda, respawn) se vuelve a poner
        task.spawn(function()
            local mySession = loops
            while IA.On and mySession == loops do
                task.wait(1)
                if not IA.On then break end
                pcall(function()
                    local ctl = require(LocalPlayer:WaitForChild("PlayerScripts"):WaitForChild("PlayerModule"):WaitForChild("ControlModule"))
                    if IA.CtlWrapper and ctl.GetMoveVector ~= IA.CtlWrapper then
                        IA.CtlHooked = false
                        hookControl()
                    end
                end)
                pcall(function()
                    if not IA.Movement then
                        local mv = DFunctions.GetLiveMovement()
                        if mv then IA.Movement = mv end
                    end
                end)
            end
        end)
        return true
    end

    DFunctions.ArtificialIntelligence = { IA = IA, Start = start, Stop = stop }
    Tabs.Extension:AddSection("Bolong AI")
    if isSolara then
        Tabs.Extension:AddParagraph({ Title = "Bolong AI", Content = "Not available on Solara" })
    end
    local aiToggle = Tabs.Extension:AddToggle("ArtificialIntelligence", { Title = "Bolong AI", Description = "Bot plays for you: flees nextbots, revives, follows players, explores. Touch your keys to take over.", Default = false })
    IA.Toggle = aiToggle
    aiToggle:OnChanged(function(enabled)
        if enabled then
            if isSolara or not start() then
                stop()
                task.defer(function() pcall(function() aiToggle:SetValue(false) end) end)
            end
        else
            stop()
        end
    end)
    Tabs.Extension:AddToggle("AIRevive", { Title = "AI: Revive teammates", Default = true }):OnChanged(function(v) IA.Revive = v and true or false end)
    Tabs.Extension:AddToggle("AIFollow", { Title = "AI: Copy/follow players", Default = true }):OnChanged(function(v) IA.Follow = v and true or false end)
    Tabs.Extension:AddToggle("AITricks", { Title = "AI: Tricks (trimp / slide / air strafe)", Default = true }):OnChanged(function(v) IA.Tricks = v and true or false end)
    Tabs.Extension:AddToggle("AIEmote", { Title = "AI: Auto Emote Dash (learns)", Description = "Uses emote dash when fleeing/traveling far; tests whether it helps and tries other emotes.", Default = true }):OnChanged(function(v) IA.EmoteAuto = v and true or false end)
    Tabs.Extension:AddSlider("AIDanger", { Title = "AI Danger Distance", Min = 20, Max = 90, Default = 42, Increment = 1, Numeric = true,
        Callback = function(v) IA.Danger = math.clamp(tonumber(v) or 42, 20, 90) end })
    Tabs.Extension:AddSlider("AIReviveRange", { Title = "AI Revive Range", Min = 30, Max = 250, Default = 120, Increment = 1, Numeric = true,
        Callback = function(v) IA.ReviveRange = math.clamp(tonumber(v) or 120, 30, 250) end })
    Tabs.Extension:AddSlider("AICopyDelay", { Title = "AI Copy Delay (s)", Min = 1, Max = 20, Default = 4, Increment = 1, Numeric = true,
        Callback = function(v) IA.FollowDelay = math.clamp(tonumber(v) or 4, 1, 20) end })
    Tabs.Extension:AddSlider("AIBoost", { Title = "AI Speed Boost", Min = 1, Max = 2, Default = 1.35, Increment = 0.05, Numeric = true,
        Callback = function(v)
            IA.Boost = math.clamp(tonumber(v) or 1.35, 1, 2)
            if IA.Boosting == true and IA.SavedSpeed then DFunctions.WriteStat("Speed", IA.SavedSpeed * IA.Boost) end
        end })
end
pcall(setupArtificialIntelligence)
end


-- ===== Black & White theme pass: ทุก GUI ของฮับถูกแปลงเป็นขาว-ดำ-เทา =====
;(function()
    local CoreGui = game:GetService("CoreGui")
    local watched = setmetatable({}, { __mode = "k" })
    local NAMES = { BHub = true, NotifyGui = true, ToggleUIButton = true, FPSCounter = true, BKeySystem = true, openshit = true,
        TimerGui = true, SpecialRoundGui = true, AutoCarryGui = true, Catch360Gui = true, Catch360RunGui = true, AIGui = true,
        EmoteDashButton = true }
    local function gray(c)
        local l = 0.299 * c.R + 0.587 * c.G + 0.114 * c.B
        l = l * l * (3 - 2 * l)                     -- เพิ่มคอนทราสต์เล็กน้อยให้ดูคมแบบขาว-ดำ
        return Color3.new(l, l, l)
    end
    local function isGray(c) return math.abs(c.R - c.G) < 0.004 and math.abs(c.G - c.B) < 0.004 end
    local PROPS = { "BackgroundColor3", "TextColor3", "TextStrokeColor3", "BorderColor3", "ImageColor3", "ScrollBarImageColor3" }
    local function fix(inst, prop)
        pcall(function()
            local c = inst[prop]
            if typeof(c) == "Color3" and not isGray(c) then inst[prop] = gray(c) end
        end)
    end
    local function fixSeq(g)
        pcall(function()
            local ks = g.Color.Keypoints
            local out, dirty = {}, false
            for i, k in ipairs(ks) do
                if not isGray(k.Value) then dirty = true end
                out[i] = ColorSequenceKeypoint.new(k.Time, gray(k.Value))
            end
            if dirty then g.Color = ColorSequence.new(out) end
        end)
    end
    -- ตัวเลือกสี (ColorPicker) ต้องแสดงสีจริง ห้ามแปลงเป็นขาวดำ ไม่งั้นแถบสีรุ้งจะเหลือแค่ขาว-เทา-ดำ
    local function isColorPicker(inst)
        if inst.Name == "Swatch" then return true end
        local cur = inst
        while cur do
            if cur.Name == "ColorOverlay" then return true end
            cur = cur.Parent
        end
        return false
    end
    local function watch(inst)
        if watched[inst] then return end
        watched[inst] = true
        if isColorPicker(inst) then return end
        if inst:IsA("GuiObject") then
            for _, p in ipairs(PROPS) do
                if pcall(function() return inst[p] end) then
                    fix(inst, p)
                    inst:GetPropertyChangedSignal(p):Connect(function() fix(inst, p) end)
                end
            end
        elseif inst:IsA("UIStroke") then
            fix(inst, "Color")
            inst:GetPropertyChangedSignal("Color"):Connect(function() fix(inst, "Color") end)
        elseif inst:IsA("UIGradient") then
            fixSeq(inst)
            inst:GetPropertyChangedSignal("Color"):Connect(function() fixSeq(inst) end)
        end
    end
    local function themeRoot(root)
        if watched[root] then return end
        watched[root] = true
        task.spawn(function()
            local n = 0
            for _, d in ipairs(root:GetDescendants()) do
                watch(d)
                n = n + 1
                if n % 150 == 0 then task.wait() end
            end
        end)
        root.DescendantAdded:Connect(function(d) task.defer(watch, d) end)
    end
    local function isHubGui(g)
        if not g:IsA("ScreenGui") then return false end
        if NAMES[g.Name] or (DFunctions.HubGuiNames and DFunctions.HubGuiNames[g.Name]) then return true end
        return false
    end
    local function scan(container)
        if not container then return end
        for _, g in ipairs(container:GetChildren()) do
            if isHubGui(g) then themeRoot(g) end
        end
        container.ChildAdded:Connect(function(g)
            task.defer(function()
                if isHubGui(g) then themeRoot(g) end
            end)
        end)
    end
    scan(LocalPlayer:FindFirstChild("PlayerGui"))
    scan(CoreGui)
    if gethui then pcall(function() scan(gethui()) end) end
    -- หน้าต่างหลักของไลบรารี: หา ScreenGui ที่มีข้อความ BOLONG-HUB
    task.spawn(function()
        for _ = 1, 20 do
            local list = {}
            for _, c in ipairs({ CoreGui, (gethui and gethui()) or nil }) do
                if c then for _, g in ipairs(c:GetChildren()) do list[#list + 1] = g end end
            end
            for _, g in ipairs(list) do
                if g:IsA("ScreenGui") and not watched[g] then
                    for _, d in ipairs(g:GetDescendants()) do
                        if d:IsA("TextLabel") and tostring(d.Text):find("BOLONG", 1, true) then themeRoot(g) break end
                    end
                end
            end
            task.wait(1)
        end
    end)
end)()

local tadaSound = Instance.new("Sound")
tadaSound.SoundId = "rbxassetid://4757565956"
tadaSound.Parent = game:GetService("SoundService")
tadaSound.Volume = 1.2
tadaSound:Play()
tadaSound.Ended:Connect(function() tadaSound:Destroy() end)

-- ===================== Sleeping Mode =====================
Tabs.AutoFarm:AddSection("Sleeping Mode")
do
    local RunSvc = game:GetService("RunService")
    local gui = nil
    local raised = {} -- ScreenGui ของ hub ที่ยกขึ้นไว้ชั่วคราว

    local function stop()
        if gui then gui:Destroy() gui = nil end
        for g, order in pairs(raised) do
            pcall(function() g.DisplayOrder = order end)
        end
        raised = {}
        pcall(function() RunSvc:Set3dRenderingEnabled(true) end)
    end

    local function start()
        stop()
        gui = Instance.new("ScreenGui")
        gui.Name = "BolongSleepingMode"
        gui.ResetOnSpawn = false
        gui.IgnoreGuiInset = true
        gui.DisplayOrder = 1000
        gui.Parent = LocalPlayer:WaitForChild("PlayerGui")

        local bg = Instance.new("Frame")
        bg.Size = UDim2.new(1, 0, 1, 0)
        bg.BackgroundColor3 = Color3.new(0, 0, 0)
        bg.BorderSizePixel = 0
        bg.Active = true
        bg.Parent = gui

        local title = Instance.new("TextLabel")
        title.AnchorPoint = Vector2.new(0.5, 0.5)
        title.Position = UDim2.new(0.5, 0, 0.5, 0)
        title.Size = UDim2.new(1, 0, 0, 60)
        title.BackgroundTransparency = 1
        title.Font = Enum.Font.GothamBold
        title.TextSize = 44
        title.TextColor3 = Color3.new(1, 1, 1)
        title.Text = "BOLONG-HUB"
        title.Parent = bg

        -- เปิด/ปิดด้วย toggle ในเมนูอันเดียว: ยกปุ่มเปิดเมนูและ UI ของ hub ให้อยู่เหนือจอดำ
        for _, g in ipairs(gui.Parent:GetChildren()) do
            if g:IsA("ScreenGui") and g ~= gui then
                local isHub = g:FindFirstChild("StaticIcon", true) ~= nil
                if not isHub then
                    for _, d in ipairs(g:GetDescendants()) do
                        if d:IsA("TextLabel") and d.Text:find("BOLONG-HUB", 1, true) then isHub = true break end
                    end
                end
                if isHub then
                    raised[g] = g.DisplayOrder
                    g.DisplayOrder = 1001
                end
            end
        end

        -- ปิดการวาด 3D ระหว่างพัก ลดความร้อน/แบต
        pcall(function() RunSvc:Set3dRenderingEnabled(false) end)

    end

    local handle = Tabs.AutoFarm:AddToggle("SleepingModeToggle", { Title = "Sleeping Mode", Description = "Black screen to rest while farming", Default = false })
    handle:OnChanged(function(State)
        if State then start() else stop() end
    end)
end

-- ===== แท็บ Config (ระบบ Auto Load ของไลบรารี) =====
do
    pcall(function()
        local ConfigTab = Window:AddTab({Name = "Config", Icon = "save"})
        local ConfigSection = ConfigTab:AddSection("Config", true)
        ConfigSection:AddConfig({})
    end)
end
