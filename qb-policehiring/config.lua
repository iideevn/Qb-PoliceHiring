Config = {}

Config.JobName = "police"

 Config.UseTarget = true

Config.Target = {
    distance = 2.0,                  
    label = 'Police Hiring',     
}

Config.MinBossGrade = 8             

Config.HiringPoints = {
    vector3(476.31826782227, -974.1533203125, 36.722526550293),    
    vector3(470.23880004883, -974.16217041016, 36.722545623779),   
    vector3(464.14123535156, -974.16101074219, 36.722526550293), 
    vector3(428.98596191406, -975.07720947266, 36.687301635742),
    vector3(428.93069458008, -979.84729003906, 36.6708984375),
    vector3(462.27105712891, -986.08721923828, 36.672962188721),
    vector3(462.32382202148, -982.22576904297, 36.68936920166),

}

Config.CanHire = {
    [8]  = true, 
    [9]  = true, 
    [10] = true, 
    [11] = true, 
    [12] = true, 
}

Config.Ranks = {
    { label = 'Cadet',               grade = 0 },
    { label = 'Officer One',         grade = 1 },
    { label = 'Officer Two',         grade = 2 },
    { label = 'Officer Three',       grade = 3 },
    { label = 'Senior Officer',      grade = 4 },
    { label = 'Senior Lead Officer', grade = 5 },
    { label = 'Sergeant',            grade = 6 },
    { label = 'First Sergeant',      grade = 7 },
}
