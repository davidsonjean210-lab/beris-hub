-- BERIS HUB FIXED

local player = game.Players.LocalPlayer

-- GUI
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "BerisHub"
screenGui.Parent = player:WaitForChild("PlayerGui")

local frame = Instance.new("Frame")
frame.Parent = screenGui
frame.Size = UDim2.new(0, 200, 0, 250)
frame.Position = UDim2.new(0.05, 0, 0.3, 0)
frame.BackgroundColor3 = Color3.fromRGB(30,30,30)

local function crearBoton(texto, posicionY)
    local boton = Instance.new("TextButton")
    boton.Parent = frame
    boton.Size = UDim2.new(1, 0, 0, 40)
    boton.Position = UDim2.new(0, 0, posicionY, 0)
    boton.Text = texto
    boton.BackgroundColor3 = Color3.fromRGB(50,50,50)
    boton.TextColor3 = Color3.fromRGB(255,255,255)
    return boton
end

local tp = crearBoton("TP (Guardar)", 0)
local tp2 = crearBoton("TP2 (Ir)", 0.2)
local tras = crearBoton("TRAS (Noclip)", 0.4)
local regenBtn = crearBoton("REGEN (Vida)", 0.6)
local moneyBtn = crearBoton("INGRESOS ($)", 0.8)

local savedPosition = nil
local noclip = false
local regen = false
local moneyBoost = false

local function getCharacter()
    return player.Character or player.CharacterAdded:Wait()
end

tp.MouseButton1Click:Connect(function()
    local character = getCharacter()
    local hrp = character:FindFirstChild("HumanoidRootPart")
    if hrp then
        savedPosition = hrp.Position
    end
end)

tp2.MouseButton1Click:Connect(function()
    local character = getCharacter()
    local hrp = character:FindFirstChild("HumanoidRootPart")
    if hrp and savedPosition then
        hrp.CFrame = CFrame.new(savedPosition)
    end
end)

tras.MouseButton1Click:Connect(function()
    noclip = not noclip
end)

regenBtn.MouseButton1Click:Connect(function()
    regen = not regen
end)

moneyBtn.MouseButton1Click:Connect(function()
    moneyBoost = not moneyBoost
end)

game:GetService("RunService").RenderStepped:Connect(function()
    local character = player.Character
    if character then
        if noclip then
            for _, part in pairs(character:GetDescendants()) do
                if part:IsA("BasePart") then
                    part.CanCollide = false
                end
            end
        end

        if regen then
            local humanoid = character:FindFirstChildOfClass("Humanoid")
            if humanoid then
                humanoid.Health = humanoid.Health + 1
            end
        end

        if moneyBoost then
            local stats = player:FindFirstChild("leaderstats")
            if stats then
                for _, stat in pairs(stats:GetChildren()) do
                    if stat:IsA("IntValue") then
                        stat.Value = stat.Value + 1
                    end
                end
            end
        end
    end
end)
