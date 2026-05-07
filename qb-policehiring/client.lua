local QBCore = exports['qb-core']:GetCoreObject()

CreateThread(function()
    if not Config.UseTarget then return end

    if not exports.interact or not exports.interact.AddInteraction then
        print('[police_hiring] interact resource not found or AddInteraction missing')
        return
    end

    local dist  = (Config.Target and tonumber(Config.Target.distance)) or 2.0
    local label = (Config.Target and Config.Target.label) or 'Police Hiring'

    for i, v in ipairs(Config.HiringPoints or {}) do
        local x = v.x or v[1]
        local y = v.y or v[2]
        local z = v.z or v[3]
        if x and y and z then
            local id = ('police_hiring_%d_%d'):format(math.floor(x), math.floor(y))

            exports.interact:AddInteraction({
                coords      = vector3(x, y, z),
                distance    = dist,
                interactDst = 1.0,
                id          = id,
                name        = 'police_hiring',
                groups      = {
                    [Config.JobName] = Config.MinBossGrade or 0,
                },
                options = {
                    {
                        type        = 'client',
                        event       = 'police:hiring:openMenu',
                        label       = label,
                        canInteract = function()
                            local Player = QBCore.Functions.GetPlayerData()
                            if not Player or Player.job.name ~= Config.JobName then
                                return false
                            end
                            local grade = Player.job.grade.level
                            return Config.CanHire[grade] == true
                        end,
                    },
                },
            })
        end
    end
end)



local nuiOpen = false

local function OpenHiringNui()
    local Player = QBCore.Functions.GetPlayerData()
    if not Player or Player.job.name ~= Config.JobName then
        QBCore.Functions.Notify("You are not a police officer!", "error")
        return
    end

    local grade = Player.job.grade.level
    if not Config.CanHire[grade] then
        QBCore.Functions.Notify("You do not have hiring privileges.", "error")
        return
    end

    local ranks = {}
    for i, rank in ipairs(Config.Ranks or {}) do
        ranks[#ranks+1] = {
            label = rank.label,
            grade = rank.grade,
        }
    end

    SetNuiFocus(true, true)
    nuiOpen = true

    SendNUIMessage({
        action = "open",
        title  = "Police Recruitment List",
        ranks  = ranks
    })
end

RegisterNetEvent("police:hiring:openMenu", function()
    if nuiOpen then return end
    OpenHiringNui()
end)

RegisterNUICallback("close", function(data, cb)
    SetNuiFocus(false, false)
    nuiOpen = false
    cb("ok")
end)

RegisterNUICallback("hirePlayer", function(data, cb)
    local targetId = tonumber(data.id)
    local selectedGrade = tonumber(data.grade)
    local selectedLabel = data.label

    if not targetId or not selectedGrade then
        QBCore.Functions.Notify("Make sure to enter the ID and rank correctly.", "error")
        cb("error")
        return
    end

    TriggerServerEvent("police:hiring:hiringPlayer", targetId, selectedGrade, selectedLabel)

    SetNuiFocus(false, false)
    nuiOpen = false

    cb("ok")
end)

RegisterNetEvent("police:hiring:client:ShowTargetInfo", function(fullName, rankLabel)
    QBCore.Functions.Notify("Player found: " .. fullName .. " | Rank: " .. rankLabel, "success")
end)

CreateThread(function()
    while true do
        if nuiOpen then
            if IsControlJustPressed(0, 322) or IsControlJustPressed(0, 177) then -- ESC / BACKSPACE
                SetNuiFocus(false, false)
                nuiOpen = false
                SendNUIMessage({ action = "forceClose" })
            end
        end
        Wait(0)
    end
end)
