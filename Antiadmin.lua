_G.kick = false

local Pedo = {
    80905262,
    451082957,
    1833865091,
    1135910299,
    1619950875,
    1581720092,
    1661505948,
    679804290,
    520944,
    43247021,
    2350183594,
    1338963426,
    1276541545,
    587649463,
    245586741,
    174941504,
    136099207,
    94825741,
    358051152,
    529455640,
    281482099,
    355207559,
    5084487,
    928623624,
    30049170,
    474452017,
    110183124,
    1216587424,
    513583299,
    2361317975,
    52478375,
    1137403348,
    4447020775,
    571687119,
    8695097097,
    106625686,
    2237203708,
    8135643777,



}

local Players = game:GetService("Players")
local localPlayer = Players.LocalPlayer

local function isBlocked(id)
    for _, v in ipairs(Pedo) do
        if id == v then
            return true
        end
    end
    return false
end

for _, plr in ipairs(Players:GetPlayers()) do
    if plr ~= localPlayer and isBlocked(plr.UserId) then
        localPlayer:Kick("Admin is in the server")
        break
    end
end

Players.PlayerAdded:Connect(function(plr)
    if isBlocked(plr.UserId) then
        localPlayer:Kick("แอดมินเข้าเซิฟไอ้สัส มึงไม่ได้โดนแบนอันนี้ Anti แบน")
    end
end)