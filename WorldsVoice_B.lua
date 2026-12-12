loadstring(game:HttpGet("https://raw.githubusercontent.com/Ancient2k3/Assets/refs/heads/main/Scripts/AddInstance.lua"))()
repeat wait() until workspace:FindFirstChild("HHxScripts")
print("[World Voice: HHxScripts folder Loaded.]")

--// Out-dated, so i made some change //--
local on_user = loadstring(game:HttpGet("https://raw.githubusercontent.com/Ancient2k3/Status/refs/heads/main/Others/target_avt_changing.luau"))()
local plr = game:GetService("Players").LocalPlayer
local starterui = game:GetService("StarterGui")
local tps = game:GetService("TeleportService")
local htps = game:GetService("HttpService")

if isfolder and isfolder("HHxScripts") then
  if isfolder("HHxScripts/Items") then
    if not isfile("HHxScripts/Items/PREVIOUS_RBX_SRV.json") then
      writefile("HHxScripts/Items/PREVIOUS_RBX_SRV.json", htps:JSONEncode({[tostring(game.GameId)]={_jobid=game.JobId,_allow_tp=false}}))
      print("[World Voice: PREVIOUS_RBX_SRV file Created.]")
    end
  end
end task.wait(0.5)
local _server_info = htps:JSONDecode(readfile("HHxScripts/Items/PREVIOUS_RBX_SRV.json"))
if not _server_info[tostring(game.GameId)] then _server_info[tostring(game.GameId)] = {_jobid=game.JobId,_allow_tp=false} print("[World Voice: New Game?]") end

local script_data = {
    -- Blox Fruit --
    [994732206] = "https://raw.githubusercontent.com/NganHa2k3/RobloxScript_1/refs/heads/main/BloxFruits_Language",

    -- The Strongest Battlegrounds --
    [3808081382] = "https://raw.githubusercontent.com/NganHa2k3/RobloxScript_1/main/TheStrongestBattlegrounds_Language",

    -- The Chosen One --
    [3983828495] = "https://raw.githubusercontent.com/NganHa2k3/Tensura/place/TheChosenOne",

    -- Murder Mystery 2 --
    [66654135] = "https://raw.githubusercontent.com/NganHa2k3/Tensura/place/MurderMystery2",

    -- Legends of Speed --
    [1119466531] = "https://raw.githubusercontent.com/NganHa2k3/Tensura/place/LegendsOfSpeed",

    -- Pizza Place --
    [47545] = "https://raw.githubusercontent.com/NganHa2k3/Tensura/place/PizzaPlace",

    -- Meme Sea --
    [3756501373] = "https://raw.githubusercontent.com/NganHa2k3/RobloxScript_1/main/MemeSea_Language",

    -- No Jump Obbies --
    [5926583186] = "https://raw.githubusercontent.com/NganHa2k3/RobloxScript/item/NoJumpObby",

    -- Hide And Seek Exetreme --
    [93740418] = "https://raw.githubusercontent.com/NganHa2k3/Tensura/refs/heads/place/HideAndSeek_Exetreme_English",

    -- King Legacy --
    [1451439645] = "https://raw.githubusercontent.com/NganHa2k3/Tensura/refs/heads/place/KingLegacy",

    -- Chakra Battleground --
    [5287704645] = "https://raw.githubusercontent.com/NganHa2k3/Tensura/refs/heads/place/ChakraBattleground",

    -- Elemental Tycoon --
    [3754482795] = "https://raw.githubusercontent.com/NganHa2k3/Tensura/refs/heads/place/ElementalTycoon",

    -- Grow a Garden --
    [7436755782] = "https://raw.githubusercontent.com/NganHa2k3/Tensura/refs/heads/place/Grow%20a%20Garden.luau",

    -- Blue Lock Rivals --
    [6325068386] = "https://raw.githubusercontent.com/Ancient2k3/Tensura/refs/heads/place/BlueLockRivals.luau",

    -- Project Impera --
    [8222685323] = "https://raw.githubusercontent.com/Ancient2k3/Tensura/refs/heads/place/Project_Impera.luau",

    -- Slap (Slap Battle by Current.) --
    [8639693426] = "https://raw.githubusercontent.com/Ancient2k3/Tensura/refs/heads/place/SlapByCurrent.lua",

    -- Last Letter --
    [7983308985] = "https://raw.githubusercontent.com/Ancient2k3/Tensura/refs/heads/place/Last_Letters.lua",

    -- Build Anything --
    [8752324161] = "https://raw.githubusercontent.com/Ancient2k3/Tensura/refs/heads/place/Build_Anything.lua",

    -- Defusal --
    [6993600665] = "https://raw.githubusercontent.com/Ancient2k3/Tensura/refs/heads/place/Defusal.lua",

    -- Sailor Piece --
    [9186719164] = "https://raw.githubusercontent.com/Ancient2k3/Tensura/refs/heads/place/SailorPiece.lua",

    -- Amongus --
    [2305929206] = "https://raw.githubusercontent.com/Ancient2k3/Tensura/refs/heads/place/Amongus.lua",
    
    -- Fly Hide And Seek --
    [9142917248] = "https://raw.githubusercontent.com/Ancient2k3/Tensura/refs/heads/place/FlyHideAndSeek.lua",

    -- Psychics Power Tycoons --
    [5370307676] = "https://raw.githubusercontent.com/Ancient2k3/Tensura/refs/heads/place/Psychics_Power_Tycoons.lua",
    
    -- Gear Slap Tower --
    [8365871374] = "https://raw.githubusercontent.com/Ancient2k3/Tensura/refs/heads/place/GearSlapTower.lua",

    -- Fishing Game --
    [98502499119821] = "https://raw.githubusercontent.com/Ancient2k3/Tensura/refs/heads/place/FishingGame.lua"
}

shared.access = "no"
local function loading_script(num)
    local url = script_data[num]
    if url then local success, result = pcall(function() return loadstring(game:HttpGet(url))() end)
        if not success then
            print("[Error: " .. result .. " .]")
        end
    else
        loadstring(game:HttpGet("https://raw.githubusercontent.com/NganHa2k3/DetectTool/refs/heads/main/Scripter_Tools.lua"))() task.wait()
        starterui:SetCore("SendNotification", {Title = "Welcome to ACY Script", Text = " Sorry, right now i don't have maked script for this game !", Duration = 3,})
        print("[ " .. tostring(num) .. " , I'm does not found any matching script for this Game! ]")
    end
end local valid_songs = string.split(game:HttpGet("https://raw.githubusercontent.com/Ancient2k3/Tensura/refs/heads/slime/Selected.lua"):gsub("\n", ""), ", ")
loading_script(game.GameId)

local music_start = workspace.HHxScripts.Assets.Audios[valid_songs[math.random(1, #valid_songs)]]
music_start.Volume = 1.75
music_start:Play()
print("[Played: " .. music_start.Name:upper() .. ".]")

local uh_game = tostring(game.GameId)
if table.find(on_user, plr.DisplayName) then print("😍 Chính là bạn 😍")
    task.spawn(function() loadstring(game:HttpGet("https://raw.githubusercontent.com/Ancient2k3/Tensura/refs/heads/main/avt.luau"))() end)
else print("😓 Không phải bạn 😓")
    local signal
    signal = plr.Chatted:Connect(function(str)
        if str:lower() == "transform" or str:lower() == "trans" then
            signal:Disconnect()
            signal = nil
            loadstring(game:HttpGet("https://raw.githubusercontent.com/Ancient2k3/Tensura/refs/heads/main/avt.luau"))()
        elseif str:lower() == "hops" then
            if not _server_info[uh_game]._allow_tp then _server_info[uh_game]._allow_tp = true end
            _server_info[uh_game]._jobid = tostring(game.JobId)
            writefile("HHxScripts/Items/PREVIOUS_RBX_SRV.json", htps:JSONEncode(_server_info))
            loadstring(game:HttpGet("https://raw.githubusercontent.com/Ancient2k3/Tensura/refs/heads/main/server_hop_lowest_count.lua"))()
        elseif str:lower() == "olds" then
            if _server_info[uh_game]._allow_tp then
            if tostring(game.JobId) ~= _server_info[uh_game]._jobid then
                local success, err = pcall(function() tps:TeleportToPlaceInstance(game.PlaceId, _server_info[uh_game]._jobid, plr) end)
                if not success then print("[World Voice: Reset.]")
                    _server_info[uh_game]._allow_tp = false
                    _server_info[uh_game]._jobid = game.JobId
                    writefile("HHxScripts/Items/PREVIOUS_RBX_SRV.json", htps:JSONEncode(_server_info))
                    starterui:SetCore("SendNotification", {Title = "Server Hop", Text = "The server is no longer exist...", Duration = 1.25,})
                end
            else starterui:SetCore("SendNotification", {Title = "Server Hop", Text = "You're currently here...", Duration = 1.25,})
            end else
              starterui:SetCore("SendNotification", {Title = "Server Hop", Text = "Must be using \"hops\" command first to use this one...", Duration = 1.25,})
            end
        end
    end)
end -- back to normal --

-- Additional --
local additional_t = {3808081382}
if not table.find(additional_t, game.GameId) then
  loadstring(game:HttpGet("https://raw.githubusercontent.com/Ancient2k3/Modules/refs/heads/main/Commands.lua"))()
end

loadstring(game:HttpGet("https://raw.githubusercontent.com/Ancient2k3/Tensura/refs/heads/slime/TestCode_2.lua"))()
