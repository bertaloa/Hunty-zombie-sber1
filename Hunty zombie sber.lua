local P, W, R, G, T = game:GetService("Players"), game:GetService("Workspace"), game:GetService("RunService"), game:GetService("CoreGui"), game:GetService("Teams")
local I = Instance
local V, N, M, A, S, L = false, false, false, false, 80, false

local X = I.new("ScreenGui", G) X.Name="SBER_MENU"
local Y = I.new("TextButton") 
Y.Size=UDim2.new(0,120,0,40)
Y.Position=UDim2.new(0,20,0,200)
Y.Text="SBER MENU"
Y.BackgroundColor3=Color3.fromRGB(0,162,255)
Y.TextColor3=Color3.fromRGB(255,255,255)
Y.TextScaled=true
Y.Active=true
Y.Draggable=true
Y.Parent=X

local Z = I.new("Frame")
Z.Size=UDim2.new(0,350,0,300)
Z.Position=UDim2.new(0.5,-175,0.5,-150)
Z.BackgroundColor3=Color3.fromRGB(20,20,40)
Z.Visible=false
Z.Active=true
Z.Draggable=true
Z.Parent=X

local H = I.new("TextLabel")
H.Size=UDim2.new(1,0,0,40)
H.Position=UDim2.new(0,0,0,0)
H.BackgroundTransparency=1
H.Font=Enum.Font.SourceSansBold
H.TextScaled=true
H.Text="SBER HUB"
H.TextColor3=Color3.fromRGB(0,200,255)
H.Parent=Z

local function T1(Name,YPos,GetF,SetF,ApplyF)
    local Btn=I.new("TextButton")
    Btn.Size=UDim2.new(0,260,0,30)
    Btn.Position=UDim2.new(0,20,0,YPos)
    Btn.BackgroundColor3=Color3.fromRGB(0,100,200)
    Btn.TextColor3=Color3.new(1,1,1)
    Btn.Text=Name.." [OFF]"
    Btn.Parent=Z
    Btn.MouseButton1Click:Connect(function()
        local val=not GetF()
        SetF(val)
        Btn.Text=Name.." ["..(val and "ON" or "OFF").."]"
        if ApplyF then ApplyF(val) end
    end)
end

R.RenderStepped:Connect(function()
    local C=P.LocalPlayer.Character
    if C and C:FindFirstChildOfClass("Humanoid") and V then
        C.Humanoid.WalkSpeed=N
    end
end)

local function T2(E)
    if E then
        R.Stepped:Connect(function()
            local C=P.LocalPlayer.Character
            if C then
                for _,p in pairs(C:GetDescendants()) do
                    if p:IsA("BasePart") then p.CanCollide=false end
                end
            end
        end)
    end
end

R.RenderStepped:Connect(function()
    if M then
        for _,mob in pairs(W:GetDescendants()) do
            if mob:IsA("Model") and mob:FindFirstChild("HumanoidRootPart") then
                local plr=P:GetPlayerFromCharacter(mob)
                if not plr then
                    local H=mob:FindFirstChild("SBER_HIGHLIGHT")
                    if not H then
                        H=I.new("Highlight")
                        H.Adornee=mob
                        H.FillColor=Color3.fromRGB(0,255,0)
                        H.FillTransparency=0.5
                        H.OutlineTransparency=1
                        H.Name="SBER_HIGHLIGHT"
                        H.Parent=mob
                    end
                end
            end
        end
    else
        for _,mob in pairs(W:GetDescendants()) do
            local H=mob:FindFirstChild("SBER_HIGHLIGHT")
            if H then H:Destroy() end
        end
    end
end)

local function T3(E)
    _G.SBER_ATTACK=E
    task.spawn(function()
        while _G.SBER_ATTACK do
            task.wait()
            local C=P.LocalPlayer.Character
            local HRP=C and C:FindFirstChild("HumanoidRootPart")
            local Hum=C and C:FindFirstChildOfClass("Humanoid")
            local MyTeam=P.LocalPlayer.Team
            if HRP and Hum and Hum.Health>0 then
                for _,mob in pairs(W:GetDescendants()) do
                    if mob:IsA("Model") and mob:FindFirstChild("HumanoidRootPart") then
                        local plr=P:GetPlayerFromCharacter(mob)
                        if not plr or plr.Team~=MyTeam then
                            HRP.CFrame=mob.HumanoidRootPart.CFrame
                        end
                    end
                end
            end
        end
    end)
end

T1("WalkSpeed",50,function() return V end,function(v) V=v end)
T1("Noclip",90,function() return L end,function(v) L=v T2(v) end)
T1("ESP Mobs",130,function() return M end,function(v) M=v end)
T1("Attack Mob",170,function() return A end,function(v) A=v T3(v) end)

Y.MouseButton1Click:Connect(function()
    Z.Visible=not Z.Visible
end)
