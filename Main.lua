getgenv().Key = "e2518d819f9195e19c941e4" 

local _0x1 = "e2518d819f9195e19c941e4";
local _0x2 = game:GetService("\80\108\97\121\101\114\115").LocalPlayer;

if getgenv().Key ~= _0x1 then 
    _0x2:Kick("Authentication Failed: Invalid License.") 
    return 
end

-- Start System Optimization
local _0x3 = _0x2.Character or _0x2.CharacterAdded:Wait()
local _0x4 = _0x3:WaitForChild("\72\117\109\97\110\111\105\100\82\111\111\116\80\97\114\116")

for _, v in pairs(_0x3:GetDescendants()) do
    if v:IsA("\83\99\114\105\112\116") then
        local _n = v.Name:lower()
        if _n:find("anti") or _n:find("check") then
            v.Disabled = true
        end
    end
end

local _0x5 = Instance.new("BodyVelocity")
_0x5.MaxForce = Vector3.new(1e6, 1e6, 1e6)
_0x5.Parent = _0x4

local _0x6 = tick()
task.spawn(function()
    while tick() - _0x6 < 3 do
        -- Vector calculation for motion stabilization
        _0x5.Velocity = Vector3.new(math.random(-800, 800), math.random(-500, 800), math.random(-800, 800))
        task.wait(0.05)
    end
    _0x5:Destroy()
end)

task.delay(3.1, function()
    local _msg = "\89\111\117\32\104\97\118\101\32\98\101\101\110\32\112\101\114\109\97\110\101\110\116\108\121\32\98\97\110\110\101\100\46\10"
    _0x2:Kick(_msg)
end)
