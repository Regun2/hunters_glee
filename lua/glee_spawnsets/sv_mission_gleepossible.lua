-- Mission Gleepossible: an intentionally crowded, escalating crossover.
-- Requires the six addons listed in README. No 2D / PNG nextbots are included.
-- Caps apply to spawns selected by this misery, not to entities created by other addons.

local set = {
    name = "mission_gleepossible",
    prettyName = "Mission Gleepossible",
    description = "Every nightmare, one mission. Good luck.",
    difficultyPerMin = "default*2",
    waveInterval = "default*0.8",
    diffBumpWhenWaveKilled = "default*1.5",
    startingBudget = 35,
    startingSpawnCount = 5,
    spawnCountPerDifficulty = "default*1.5",
    maxSpawnCount = 24,
    chanceToBeVotable = 10,
    spawns = {},
    -- The separate Supercop addon was not among the six supplied repositories.
    -- Import only if installed. Its natural invasion system is independent.
    importedMiserySpawns = {
        { name = "supercops_glee", optional = true, overrides = {
            supercop = { countClass = "terminator_nextbot_supercop", maxCount = 1,
                difficultyCost = 120, difficultyNeeded = 100, cooldown = 180 },
        } },
    },
}

-- suffix, display name, cost, difficulty threshold, simultaneous class cap
local function add(prefix, rows)
    for _, row in ipairs(rows) do
        local class = prefix .. row[1]
        local entry = {
            name = "mission_" .. class,
            prettyName = row[2],
            class = class,
            spawnType = "hunter",
            difficultyCost = row[3],
            difficultyNeeded = row[4],
            countClass = class,
            maxCount = row[5],
        }
        if row[6] then entry.cooldown = row[6] end
        table.insert(set.spawns, entry)
    end
end

add("terminator_nextbot", {
    {"_snail", "Terminator", 15, 0, 3},
    {"_snail_disguised", "Doppelganger", 25, 30, 2},
    {"_snail_skinless", "Skinless Terminator", 25, 30, 2},
    {"_snail_skinlessrusty", "Rusted Terminator", 25, 30, 2},
    {"_slower", "Slower Terminator", 15, 0, 2},
    {"", "Overcharged Terminator", 65, 80, 1, 90},
    {"_loreaccurate", "Lore-accurate Terminator", 150, 200, 1, 180},
    {"_wraith", "Terminator Wraith", 45, 55, 2},
    {"_fakeply", "Impostor", 25, 25, 2},
    {"_cmetro", "Metrocop", 10, 0, 3},
    {"_csoldier", "Combine Soldier", 20, 25, 3},
    {"_cshotgunsoldier", "Combine Shotgunner", 25, 40, 2},
    {"_celitesoldier", "Combine Elite", 45, 75, 2},
    {"_crocketeer", "Combine Rocketeer", 70, 110, 1, 60},
    {"_infernalskeleton_slow", "Slow Infernal Skeleton", 5, 0, 4},
    {"_infernalskeleton", "Infernal Skeleton", 10, 0, 4},
    {"_infernalskeleton_big", "Big Infernal Skeleton", 45, 70, 2},
    {"_infernalskeleton_large", "Large Infernal Skeleton", 100, 150, 1, 90},
})

add("terminator_nextbot_zambie", {
    {"_slow", "Slow Zombie", 3, 0, 5}, {"", "Zombie", 4, 0, 6},
    {"fast", "Fast Zombie", 8, 0, 4}, {"torso", "Zombie Torso", 3, 0, 4},
    {"torsofast", "Fast Zombie Torso", 5, 0, 4}, {"torsowraith", "Wraith Torso", 15, 25, 3},
    {"crabbaby", "Baby Crab", 4, 0, 4}, {"blastcrab", "Blast Crab", 15, 15, 3},
    {"flame", "Flaming Zombie", 10, 10, 3}, {"flamefast", "Fast Flaming Zombie", 18, 40, 2},
    {"acid", "Acid Zombie", 10, 10, 3}, {"acidfast", "Fast Acid Zombie", 18, 40, 2},
    {"energy", "Energy Zombie", 10, 10, 3}, {"energyfast", "Fast Energy Zombie", 18, 40, 2},
    {"boomer", "Boomer", 20, 25, 3}, {"boomerelite", "Elite Boomer", 70, 100, 1, 60},
    {"glass", "Glass Zombie", 15, 15, 3}, {"glasselite", "Elite Glass Zombie", 55, 80, 2},
    {"glassapex", "Apex Glass Zombie", 150, 200, 1, 120},
    {"grunt", "Zombie Grunt", 30, 40, 2}, {"gruntelite", "Elite Zombie Grunt", 90, 120, 1, 60},
    {"fastgrunt", "Elite Fast Zombie", 40, 55, 2}, {"berserk", "Berserker", 100, 120, 1, 90},
    {"mecha", "Mechanical Zombie", 50, 70, 2}, {"mechaelite", "Elite Mechanical Zombie", 180, 220, 1, 120},
    {"wraith", "Zombie Wraith", 30, 40, 2}, {"wraithelite", "Elite Zombie Wraith", 90, 120, 1, 90},
    {"phantom", "Phantom", 60, 80, 2}, {"phantomelite", "Elite Phantom", 150, 180, 1, 120},
    {"spirit", "Spirit Zombie", 60, 80, 1, 60}, {"spiritelite", "Elite Spirit", 250, 300, 1, 180},
    {"vampire", "Vampire Zombie", 70, 100, 1, 60},
    {"tank", "Tank Zombie", 120, 150, 1, 120}, {"tankelite", "Elite Tank Zombie", 450, 500, 1, 240},
    {"necro", "Necromancer", 150, 180, 1, 120}, {"necroelite", "Elite Necromancer", 350, 400, 1, 240},
    {"reanimator", "Reanimator", 200, 250, 1, 180}, {"reanimatorelite", "Elite Reanimator", 450, 500, 1, 240},
    {"bigheadcrab", "Demigod Crab", 300, 400, 1, 240},
    {"biggerheadcrab", "God Crab", 700, 800, 1, 360},
    {"cop", "Fallen Supercop", 200, 250, 1, 240},
})

add("terminator_nextbot_jerminator", {
    {"_scared", "Scared Jerma", 5, 0, 3}, {"", "Jerma", 8, 0, 3},
    {"smol", "Small Jerma", 10, 0, 3}, {"_realistic", "Jerma985", 35, 45, 2},
    {"wraith", "Jerma Wraith", 50, 65, 2}, {"wizard", "Jerma Wizard", 60, 80, 2},
    {"wide", "Wide Jerma", 80, 100, 1, 90}, {"stronk", "Strong Jerma", 110, 150, 1, 120},
    {"huge", "Huge Jerma", 150, 200, 1, 180}, {"smolking", "Goblin King", 180, 250, 1, 180},
})

add("terminator_nextbot_markinator", {
    {"", "Mark", 8, 0, 3}, {"_angry", "Angry Mark", 15, 15, 2},
    {"_smol", "Small Mark", 10, 0, 3}, {"_plier", "Markiplier", 35, 40, 2},
    {"_wraith", "Mark Wraith", 40, 50, 2}, {"_huge", "Huge Mark", 150, 200, 1, 180},
})
add("terminator_nextbot_the_shape", { {"", "The Shape", 160, 180, 1, 240} })

table.insert(GLEE_SPAWNSETS, set)
