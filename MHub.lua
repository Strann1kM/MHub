--[[
                            M HUB PROJECT
                Created by: M
                Version: Freemium Ultra
                No Key System - Full Access
                Copyright © 2026 M Team - All Rights Reserved.
]]--

local Directory = "https://raw.githubusercontent.com/flazhy/QuantumOnyx/refs/heads/main/Games"
local Scripts = {
    Free = {
        [994732206] = Directory .. "/BloxFruits.lua",
        [9186719164] = Directory .. "/SailorPiece.lua",
        [8191429227] = Directory .. "/CutTrees.lua",
    }
}

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local LocalPlayer = Players.LocalPlayer
local Mouse = LocalPlayer:GetMouse()
local gameId = game.GameId

local function Tween(obj, props, t, style, dir)
    style = style or Enum.EasingStyle.Quint
    dir = dir or Enum.EasingDirection.Out
    TweenService:Create(obj, TweenInfo.new(t, style, dir), props):Play()
end

local function Protect(gui)
    local env = (getgenv and getgenv()) or _G
    if env.HIDEUI then
        gui.Parent = env.HIDEUI
    elseif gethui then
        gui.Parent = gethui()
    elseif syn and syn.protect_gui then
        syn.protect_gui(gui)
        gui.Parent = game:GetService("CoreGui")
    else
        gui.Parent = game:GetService("CoreGui")
    end
end

local function New(class, props, parent)
    local inst = Instance.new(class)
    for k, v in pairs(props) do
        if k ~= "Children" and k ~= "Parent" then
            pcall(function() inst[k] = v end)
        end
    end
    if props.Children then
        for _, c in ipairs(props.Children) do
            pcall(function() c.Parent = inst end)
        end
    end
    inst.Parent = props.Parent or parent
    return inst
end

local function CircleRipple(btn, mx, my)
    task.spawn(function()
        btn.ClipsDescendants = true
        local nx = mx - btn.AbsolutePosition.X
        local ny = my - btn.AbsolutePosition.Y
        local sz = math.max(btn.AbsoluteSize.X, btn.AbsoluteSize.Y) * 1.6
        local c = New("ImageLabel", {
            Name = "Ripple",
            Image = "rbxassetid://266543268",
            ImageColor3 = Color3.fromRGB(255, 255, 255),
            ImageTransparency = 0.82,
            BackgroundTransparency = 1,
            ZIndex = btn.ZIndex + 5,
            Size = UDim2.new(0, 0, 0, 0),
            Position = UDim2.new(0, nx, 0, ny),
        }, btn)
        Tween(c, { Size = UDim2.new(0, sz, 0, sz), Position = UDim2.new(0.5, -sz/2, 0.5, -sz/2) }, 0.45, Enum.EasingStyle.Quad)
        Tween(c, { ImageTransparency = 1 }, 0.45, Enum.EasingStyle.Linear)
        task.wait(0.46)
        c:Destroy()
    end)
end

local function LoadGameScript()
    local url = Scripts.Free[gameId]
    if not url then
        warn("[M Hub] No script for GameId: " .. tostring(gameId))
        return
    end
    local ok, err = pcall(function()
        loadstring(game:HttpGet(url))()
    end)
    if not ok then
        warn("[M Hub] Error: " .. tostring(err))
    end
end

local function ShowMainUI()
    local SG = Instance.new("ScreenGui")
    SG.Name = "M_Hub_" .. tostring(math.random(1e6))
    SG.ZIndexBehavior = Enum.ZIndexBehavior.Global
    SG.ResetOnSpawn = false
    SG.IgnoreGuiInset = true
    Protect(SG)

    local Backdrop = New("Frame", {
        BackgroundColor3 = Color3.fromRGB(0, 0, 0),
        BackgroundTransparency = 0.40,
        BorderSizePixel = 0,
        Size = UDim2.new(1, 0, 1, 0),
        ZIndex = 200,
        Parent = SG,
    })

    local W, H = 400, 280
    local Card = New("Frame", {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0.5, 0, 0.5, 0),
        Size = UDim2.new(0, 0, 0, 0),
        BackgroundColor3 = Color3.fromRGB(8, 3, 18),
        BackgroundTransparency = 0.15,
        BorderSizePixel = 0,
        ZIndex = 201,
        ClipsDescendants = true,
        Parent = SG,
        Children = {
            New("UICorner", { CornerRadius = UDim.new(0, 14) }),
            New("UIStroke", {
                Color = Color3.fromRGB(200, 80, 255),
                Transparency = 0.40,
                Thickness = 1.5,
                ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
            }),
        }
    })

    -- Градиентный фон
    New("Frame", {
        BackgroundColor3 = Color3.fromRGB(100, 30, 200),
        BackgroundTransparency = 0.85,
        BorderSizePixel = 0,
        Position = UDim2.new(0, -80, 0, -80),
        Size = UDim2.new(0, 250, 0, 250),
        ZIndex = 201,
        Parent = Card,
        Children = { New("UICorner", { CornerRadius = UDim.new(1, 0) }) }
    })
    New("Frame", {
        BackgroundColor3 = Color3.fromRGB(50, 10, 130),
        BackgroundTransparency = 0.88,
        BorderSizePixel = 0,
        Position = UDim2.new(1, -120, 1, -120),
        Size = UDim2.new(0, 200, 0, 200),
        ZIndex = 201,
        Parent = Card,
        Children = { New("UICorner", { CornerRadius = UDim.new(1, 0) }) }
    })

    -- Шапка
    local Header = New("Frame", {
        BackgroundColor3 = Color3.fromRGB(9, 4, 20),
        BorderSizePixel = 0,
        Size = UDim2.new(1, 0, 0, 50),
        ZIndex = 202,
        Parent = Card,
        Children = {
            New("UICorner", { CornerRadius = UDim.new(0, 14) }),
        }
    })

    -- Аватарка с буквой M
    local Avatar = New("Frame", {
        BackgroundColor3 = Color3.fromRGB(160, 50, 230),
        BackgroundTransparency = 0.15,
        BorderSizePixel = 0,
        Position = UDim2.new(0, 12, 0.5, -16),
        Size = UDim2.new(0, 32, 0, 32),
        ZIndex = 203,
        Parent = Header,
        Children = {
            New("UICorner", { CornerRadius = UDim.new(1, 0) }),
            New("UIStroke", {
                Color = Color3.fromRGB(200, 100, 255),
                Transparency = 0.40,
                Thickness = 1.5,
                ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
            }),
            New("TextLabel", {
                BackgroundTransparency = 1,
                Size = UDim2.new(1, 0, 1, 0),
                Font = Enum.Font.FredokaOne,
                Text = "M",
                TextColor3 = Color3.fromRGB(255, 255, 255),
                TextSize = 20,
                TextXAlignment = Enum.TextXAlignment.Center,
                TextYAlignment = Enum.TextYAlignment.Center,
                ZIndex = 204,
            }),
        }
    })

    New("TextLabel", {
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 52, 0, 5),
        Size = UDim2.new(1, -130, 1, 0),
        Font = Enum.Font.FredokaOne,
        Text = "M HUB — Freemium",
        TextColor3 = Color3.fromRGB(220, 195, 255),
        TextSize = 16,
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 203,
        Parent = Header
    })

    New("Frame", {
        AnchorPoint = Vector2.new(1, 0.5),
        BackgroundColor3 = Color3.fromRGB(30, 60, 20),
        BackgroundTransparency = 0.30,
        BorderSizePixel = 0,
        Position = UDim2.new(1, -12, 0.5, 0),
        Size = UDim2.new(0, 80, 0, 20),
        ZIndex = 203,
        Parent = Header,
        Children = {
            New("UICorner", { CornerRadius = UDim.new(0, 5) }),
            New("UIStroke", {
                Color = Color3.fromRGB(80, 220, 110),
                Transparency = 0.45,
                Thickness = 1,
                ApplyStrokeMode = Enum.ApplyStrokeMode.Border
            }),
            New("TextLabel", {
                BackgroundTransparency = 1,
                Size = UDim2.new(1, 0, 1, 0),
                Font = Enum.Font.GothamBold,
                Text = "FREE",
                TextColor3 = Color3.fromRGB(130, 255, 160),
                TextSize = 10,
                TextXAlignment = Enum.TextXAlignment.Center,
                ZIndex = 204
            }),
        }
    })

    -- Разделитель
    New("Frame", {
        BackgroundColor3 = Color3.fromRGB(160, 80, 230),
        BackgroundTransparency = 0.60,
        BorderSizePixel = 0,
        Position = UDim2.new(0, 0, 0, 50),
        Size = UDim2.new(1, 0, 0, 1),
        ZIndex = 202,
        Parent = Card,
        Children = { New("UIGradient", {
            Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 1),
                NumberSequenceKeypoint.new(0.1, 0),
                NumberSequenceKeypoint.new(0.9, 0),
                NumberSequenceKeypoint.new(1, 1)
            })
        }) }
    })

    -- Информация об игре
    local gameName = "Unknown"
    pcall(function()
        gameName = game:GetService("MarketplaceService"):GetProductInfo(game.PlaceId).Name
    end)

    New("TextLabel", {
        BackgroundTransparency = 1,
        Position = UDim2.new(0.5, -120, 0, 70),
        Size = UDim2.new(0, 240, 0, 18),
        Font = Enum.Font.GothamBold,
        Text = "Game: " .. gameName,
        TextColor3 = Color3.fromRGB(180, 155, 215),
        TextSize = 12,
        TextXAlignment = Enum.TextXAlignment.Center,
        ZIndex = 202,
        Parent = Card
    })

    New("TextLabel", {
        BackgroundTransparency = 1,
        Position = UDim2.new(0.5, -120, 0, 90),
        Size = UDim2.new(0, 240, 0, 16),
        Font = Enum.Font.Gotham,
        Text = "Version: M-Hub v3.0 (No Key)",
        TextColor3 = Color3.fromRGB(140, 115, 180),
        TextSize = 11,
        TextXAlignment = Enum.TextXAlignment.Center,
        ZIndex = 202,
        Parent = Card
    })

    -- Кнопка "ЗАГРУЗИТЬ"
    local BtnY = 120
    local LoadBtn = New("TextButton", {
        BackgroundColor3 = Color3.fromRGB(120, 40, 210),
        BackgroundTransparency = 0.20,
        BorderSizePixel = 0,
        Position = UDim2.new(0.5, -70, 0, BtnY),
        Size = UDim2.new(0, 140, 0, 40),
        AutoButtonColor = false,
        Text = "ЗАГРУЗИТЬ ХАБ",
        Font = Enum.Font.FredokaOne,
        TextColor3 = Color3.fromRGB(255, 255, 255),
        TextSize = 16,
        ZIndex = 202,
        Parent = Card,
        Children = {
            New("UICorner", { CornerRadius = UDim.new(0, 8) }),
            New("UIStroke", {
                Color = Color3.fromRGB(200, 100, 255),
                Transparency = 0.30,
                Thickness = 1.5,
                ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
            }),
        }
    })

    LoadBtn.MouseEnter:Connect(function()
        Tween(LoadBtn, { BackgroundTransparency = 0.05 }, 0.12)
    end)
    LoadBtn.MouseLeave:Connect(function()
        Tween(LoadBtn, { BackgroundTransparency = 0.20 }, 0.16)
    end)

    LoadBtn.MouseButton1Click:Connect(function()
        CircleRipple(LoadBtn, Mouse.X, Mouse.Y)
        LoadBtn.Text = "ЗАГРУЗКА..."
        LoadBtn.TextColor3 = Color3.fromRGB(150, 255, 150)
        task.spawn(function()
            LoadGameScript()
            LoadBtn.Text = "ГОТОВО ✓"
            LoadBtn.TextColor3 = Color3.fromRGB(100, 255, 100)
            task.wait(1.2)
            Tween(Card, {
                Size = UDim2.new(0, W * 0.4, 0, H * 0.4),
                BackgroundTransparency = 0.80,
            }, 0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.In)
            Tween(Backdrop, { BackgroundTransparency = 1 }, 0.25, Enum.EasingStyle.Quint)
            task.delay(0.30, function()
                SG:Destroy()
            end)
        end)
    end)

    -- Социальные иконки
    local SY = BtnY + 50
    New("TextLabel", {
        BackgroundTransparency = 1,
        Position = UDim2.new(0.5, -50, 0, SY),
        Size = UDim2.new(0, 100, 0, 14),
        Font = Enum.Font.GothamBold,
        Text = "M COMMUNITY",
        TextColor3 = Color3.fromRGB(200, 170, 65),
        TextSize = 9,
        TextXAlignment = Enum.TextXAlignment.Center,
        ZIndex = 202,
        Parent = Card
    })

    -- Анимация появления
    Tween(Backdrop, { BackgroundTransparency = 0.40 }, 0.3, Enum.EasingStyle.Quint)
    Tween(Card, {
        Size = UDim2.new(0, W, 0, H),
        BackgroundTransparency = 0.15,
    }, 0.4, Enum.EasingStyle.Back, Enum.EasingDirection.Out)

    -- Автоматическая загрузка через 2 секунды (без нажатия кнопки)
    task.delay(2, function()
        if SG and SG.Parent then
            LoadBtn.Text = "АВТО-ЗАГРУЗКА..."
            LoadBtn.TextColor3 = Color3.fromRGB(150, 255, 150)
            task.spawn(function()
                LoadGameScript()
                LoadBtn.Text = "ГОТОВО ✓"
                LoadBtn.TextColor3 = Color3.fromRGB(100, 255, 100)
                task.wait(1.0)
                Tween(Card, {
                    Size = UDim2.new(0, W * 0.4, 0, H * 0.4),
                    BackgroundTransparency = 0.80,
                }, 0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.In)
                Tween(Backdrop, { BackgroundTransparency = 1 }, 0.25, Enum.EasingStyle.Quint)
                task.delay(0.30, function()
                    SG:Destroy()
                end)
            end)
        end
    end)
end

-- ЗАПУСК
task.spawn(function()
    ShowMainUI()
end)

print("===== M HUB ULTRA ЗАГРУЖЕН =====")
print("БЕЗ КЛЮЧЕЙ | ПОЛНЫЙ ДОСТУП")
print("АВАТАР: M")
print("АВТО-ЗАГРУЗКА ЧЕРЕЗ 2 СЕКУНДЫ")
print("==================================")
