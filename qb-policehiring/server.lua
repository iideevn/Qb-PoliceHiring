local QBCore = exports['qb-core']:GetCoreObject()

RegisterNetEvent("police:hiring:hiringPlayer", function(targetId, grade, rankLabel)
    local src     = source
    local xPlayer = QBCore.Functions.GetPlayer(src)
    local tPlayer = QBCore.Functions.GetPlayer(targetId)

    if not xPlayer then
        TriggerClientEvent("QBCore:Notify", src, "خطأ في بياناتك كلاعب.", "error")
        return
    end

    local playerGrade = xPlayer.PlayerData.job.grade.level

    if not Config.CanHire[playerGrade] then
        TriggerClientEvent("QBCore:Notify", src, "ما عندك صلاحيات للتوظيف.", "error")
        return
    end

    if not tPlayer then
        TriggerClientEvent("QBCore:Notify", src, "ما تم العثور على اللاعب بالآيدي هذا.", "error")
        return
    end

    if not grade then
        TriggerClientEvent("QBCore:Notify", src, "الرتبة غير صحيحة.", "error")
        return
    end

    local canSet = false
    for _, rank in ipairs(Config.Ranks or {}) do
        if rank.grade == grade then
            canSet   = true
            rankLabel = rankLabel or rank.label
            break
        end
    end

    if not canSet then
        TriggerClientEvent("QBCore:Notify", src, "لا يمكنك توظيف بهذه الرتبة.", "error")
        return
    end

    local tJob = tPlayer.PlayerData.job
    local fullName = (tPlayer.PlayerData.charinfo and
                      (tPlayer.PlayerData.charinfo.firstname .. " " .. tPlayer.PlayerData.charinfo.lastname))
                      or tPlayer.PlayerData.name
                      or ("ID " .. targetId)

    tPlayer.Functions.SetJob(Config.JobName, grade)

    TriggerClientEvent("police:hiring:client:ShowTargetInfo", src, fullName, rankLabel or tostring(grade))
    TriggerClientEvent("QBCore:Notify", src,
        "تم توظيف " .. fullName .. " برتبة: " .. (rankLabel or tostring(grade)), "success")

    TriggerClientEvent("QBCore:Notify", targetId,
        "تم توظيفك في الشرطة برتبة: " .. (rankLabel or tostring(grade)), "success")
end)
