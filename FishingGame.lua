-- Fishing Game --
local plrs, rs, stui
plrs = game:GetService("Players")
rs = game:GetService("RunService")
stui = game:GetService("StarterGui")

local plr
plr = plrs.LocalPlayer
_G.atFishing = nil

function stay_mid()
  local ui = plr:FindFirstChild("PlayerGui")
  if ui and ui:FindFirstChild("MainGui") then
    local fish = ui.MainGui:FindFirstChild("Fishing")
    if fish and fish:FindFirstChild("BarFrame") then
      fish.BarFrame.Bar.Position = UDim2.new(0.5, 0, 0.5, 0)
    end
  end
end

_G.atFishing = rs.RenderStepped:Connect(stay_mid)
stui:SetCore("SendNotification", {
    Title = "Auto Fishing",
    Text = "Auto Holding: ON",
    Duration = 1.25
}) task.wait(120)
plr:Kick("Disconnected...")
