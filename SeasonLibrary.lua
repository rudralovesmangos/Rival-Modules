local v1 = game:GetService("ReplicatedStorage")
local v_u_2 = game:GetService("ServerStorage")
local v_u_3 = game:GetService("Players")
local v_u_4 = require(v1.Modules.CONSTANTS)
local v_u_5 = require(v1.Modules.CosmeticLibrary)
local v_u_6 = require(v1.Modules.ServerOsTime)
local v7 = {
	{ "ranked_1v1", "ranked", 3600 },
	{ "ranked_2v2", "ranked", 3600 },
	{ "ranked_3v3", "ranked", nil }
}
local v8 = {
	{
		1000,
		{
			["Name"] = "Phoenix Rifle",
			["Weapon"] = "Assault Rifle"
		}
	}
}
local v9 = {
	{
		50,
		{
			["Name"] = "Mini Unstable Portal",
			["Weapon"] = "IsUniversal"
		}
	},
	{
		100,
		{
			["Name"] = "Glory",
			["Quantity"] = 100
		}
	},
	{
		200,
		{
			["Name"] = "Spiral",
			["Weapon"] = "IsUniversal"
		}
	},
	{
		300,
		{
			["Name"] = "Glory",
			["Quantity"] = 150
		}
	},
	{
		500,
		{
			["Name"] = "Warped Away",
			["Weapon"] = "IsUniversal"
		}
	},
	{
		750,
		{
			["Name"] = "Glory",
			["Quantity"] = 250
		}
	},
	{
		1000,
		{
			["Name"] = "Warp Handgun",
			["Weapon"] = "Handgun"
		}
	}
}
local v10 = {
	{
		50,
		{
			["Name"] = "Snowman",
			["Weapon"] = "IsUniversal"
		}
	},
	{
		100,
		{
			["Name"] = "Glory",
			["Quantity"] = 100
		}
	},
	{
		200,
		{
			["Name"] = "Tusky",
			["Weapon"] = "IsUniversal"
		}
	},
	{
		300,
		{
			["Name"] = "Glory",
			["Quantity"] = 150
		}
	},
	{
		500,
		{
			["Name"] = "Northern Light Show",
			["Weapon"] = "IsUniversal"
		}
	},
	{
		750,
		{
			["Name"] = "Glory",
			["Quantity"] = 250
		}
	},
	{
		1000,
		{
			["Name"] = "Frozen Grenade",
			["Weapon"] = "Grenade"
		}
	}
}
local v11 = {
	{
		50,
		{
			["Name"] = "Horseshoe",
			["Weapon"] = "IsUniversal"
		}
	},
	{
		100,
		{
			["Name"] = "Glory",
			["Quantity"] = 50
		}
	},
	{
		200,
		{
			["Name"] = "Mesa",
			["Weapon"] = "IsUniversal"
		}
	},
	{
		300,
		{
			["Name"] = "Glory",
			["Quantity"] = 100
		}
	},
	{
		400,
		{
			["Name"] = "Paparazzi Flash",
			["Weapon"] = "IsUniversal"
		}
	},
	{
		500,
		{
			["Name"] = "Glory",
			["Quantity"] = 150
		}
	},
	{
		600,
		{
			["Name"] = "Standoff"
		}
	},
	{
		750,
		{
			["Name"] = "Glory",
			["Quantity"] = 200
		}
	},
	{
		1000,
		{
			["Name"] = "Spy Gloves",
			["Weapon"] = "Fists"
		}
	}
}
local v12 = {
	{
		50,
		{
			["Name"] = "Arenabot",
			["Weapon"] = "IsUniversal"
		}
	},
	{
		100,
		{
			["Name"] = "Glory",
			["Quantity"] = 50
		}
	},
	{
		200,
		{
			["Name"] = "Shady Feathers",
			["Weapon"] = "IsUniversal"
		}
	},
	{
		300,
		{
			["Name"] = "Glory",
			["Quantity"] = 100
		}
	},
	{
		400,
		{
			["Name"] = "Arenafy",
			["Weapon"] = "IsUniversal"
		}
	},
	{
		500,
		{
			["Name"] = "Glory",
			["Quantity"] = 150
		}
	},
	{
		600,
		{
			["Name"] = "Knife Idle"
		}
	},
	{
		750,
		{
			["Name"] = "Glory",
			["Quantity"] = 200
		}
	},
	{
		1000,
		{
			["Name"] = "Arena Wall",
			["Weapon"] = "Riot Shield"
		}
	}
}
local v_u_72 = {
	["UNIVERSAL_ELO_NAME"] = "ranked",
	["PASS_TRACK_IMAGES"] = { "rbxassetid://81577092220450", "rbxassetid://74965952714478" },
	["SEASON_PASS_LEVELS_IN_SEASON_BUNDLE"] = 20,
	["PASS_XP_PER_LEVEL_VISUAL"] = 10,
	["Seasons"] = {},
	["SeasonsByVersion"] = {},
	["CurrentSeason"] = nil,
	["RankProfiles"] = {},
	["IsRankedQueue"] = function(p13, p14, p15) -- name: IsRankedQueue
		local v16 = p15 or p13.CurrentSeason.Name
		for _, v17 in pairs(p13.Seasons[v16].RankedQueues) do
			if v17[1] ~= p14 then
				continue
			end
			return true, v17[2], v17[3]
		end
		return false
	end,
	["GetCurrentSeasonWeek"] = function(_) -- name: GetCurrentSeasonWeek
		-- upvalues: (copy) v_u_6, (copy) v_u_72
		local v18 = (v_u_6:Get() - v_u_72.CurrentSeason.StartTime) / 604800
		return math.ceil(v18)
	end,
	["GetTimeUntilNextSeasonWeek"] = function(_) -- name: GetTimeUntilNextSeasonWeek
		-- upvalues: (copy) v_u_6, (copy) v_u_72
		local v19 = (v_u_6:Get() - v_u_72.CurrentSeason.StartTime) / 604800
		return math.ceil(v19) * 7 * 24 * 60 * 60 + v_u_72.CurrentSeason.StartTime - v_u_6:Get()
	end,
	["GetHighestELOLeaderboardRanking"] = function(_, p20, p21) -- name: GetHighestELOLeaderboardRanking
		-- upvalues: (copy) v_u_4, (copy) v_u_2, (copy) v_u_3
		local v22
		if v_u_4.IS_SERVER then
			v22 = require(v_u_2.Services.LeaderboardService)
		else
			v22 = require(v_u_3.LocalPlayer.PlayerScripts.Controllers.LeaderboardController)
		end
		if p21 then
			return v22:GetRankingByUserID("Highest ELO", p21)
		end
		if p20 then
			return v22:GetRankingByValue("Highest ELO", p20)
		end
	end,
	["GetRank"] = function(p23, p24, p25, p26, p27) -- name: GetRank
		if not p24 then
			return "Unranked"
		end
		local v28 = p27 or p23.CurrentSeason.RankProfile.Name
		local v29 = p23.RankProfiles[v28]
		local v30 = v29 ~= nil
		assert(v30)
		local v31 = nil
		for v32, v33 in pairs(v29.RanksOrder) do
			local v34 = v29.Ranks[v33]
			if p24 >= v34.RequiredELO or v34.RequiredELOLeaderboardRanking then
				continue
			end
			v31 = v32 - 1
		end
		if not v31 then
			local v35 = p26 or p23:GetHighestELOLeaderboardRanking(p24, p25)
			for v36 = #v29.RanksOrder, 1, -1 do
				local v37 = v29.RanksOrder[v36]
				local v38 = v29.Ranks[v37]
				if v38.RequiredELOLeaderboardRanking and (v38.RequiredELO > p24 or (v35 or (1 / 0)) > v38.RequiredELOLeaderboardRanking) then
					continue
				end
				v31 = v36
			end
		end
		local v39 = v29.RanksOrder
		local v40 = #v29.RanksOrder
		return v39[math.clamp(v31, 1, v40)]
	end,
	["GetGloryPayout"] = function(p41, p42, p43) -- name: GetGloryPayout
		local v44 = p41.Seasons[p42]
		local v45 = 0
		local v46 = 0
		for _, v47 in pairs(p43.RankedPerformances or {}) do
			v45 = v45 + 1
			if not v47.CurrentELO then
				continue
			end
			local v48 = v44.GloryPayoutWinsInfluence
			local v49 = v47.DuelsWon / v44.GloryPayoutMaxWins
			local v50 = v48 * math.clamp(v49, 0, 1)
			local v51 = v44.GloryPayoutELOInfluence
			local v52 = v47.CurrentELO / v44.GloryPayoutMaxELO
			local v53 = v51 * math.clamp(v52, 0, 1)
			v46 = v46 + v44.MaxGloryPayout * (v53 + v50)
		end
		if v45 <= 0 then
			return 0
		end
		local v54 = v46 / v45
		local v55 = math.floor(v54)
		local v56 = math.sign(v46)
		local v57 = math.max(v56, v55)
		local v58 = v44.MaxGloryPayout
		return math.clamp(v57, 0, v58)
	end,
	["GetRewardSeasonPassPosition"] = function(_, p59) -- name: GetRewardSeasonPassPosition
		-- upvalues: (copy) v_u_72
		for v60 = 1, v_u_72.CurrentSeason.NumBattlePassTiers do
			for v61 = 1, v_u_72.CurrentSeason.NumBattlePassTracks do
				local v62 = v_u_72.CurrentSeason.BattlePassRewards[v60]
				if v62 then
					v62 = v_u_72.CurrentSeason.BattlePassRewards[v60][v61]
				end
				if not v62 or v62.Name ~= p59 then
					continue
				end
				return v60, v61
			end
		end
	end,
	["FormatSeasonRankCharm"] = function(p63, p64, p65, p66, p67) -- name: FormatSeasonRankCharm
		-- upvalues: (copy) v_u_72
		assert(p65)
		local v68 = p67 and ("#" .. p67 or "") or ""
		local v69 = v_u_72:GetRank(p66, nil, p67 or (1 / 0), p63.Seasons[p65].RankProfile.Name)
		for _, v70 in pairs(p64:GetDescendants()) do
			if not v70:HasTag("CharmLeaderboardRank") then
				continue
			end
			v70.Text = v68
		end
		if p64:FindFirstChild("Extra") then
			for _, v71 in pairs(p64.Extra:GetChildren()) do
				if v71.Name == v69 then
					continue
				end
				task.defer(v71.Destroy, v71)
			end
		end
	end
}
(function(p73, p74, p75, p76) -- name: add_rank_profile
	-- upvalues: (copy) v_u_72
	v_u_72.RankProfiles[p73] = {
		["Name"] = nil,
		["NumPlacementDuels"] = nil,
		["PlacementELOMin"] = nil,
		["PlacementELOMax"] = nil,
		["LowestRankELO"] = (1 / 0),
		["HighestRankELO"] = (-1 / 0),
		["Ranks"] = nil,
		["RanksOrder"] = nil,
		["Groups"] = nil,
		["GroupsOrder"] = nil,
		["Name"] = p73,
		["NumPlacementDuels"] = p74,
		["PlacementELOMin"] = p75,
		["PlacementELOMax"] = p76,
		["Ranks"] = {},
		["RanksOrder"] = {},
		["Groups"] = {},
		["GroupsOrder"] = {}
	}
end)("ranks_version1", 10, 100, 2500)
local function v84(p77, p78, p79, p80, p81) -- name: add_rank_group
	-- upvalues: (copy) v_u_72
	local v82 = {
		["Name"] = p78,
		["Color"] = p79,
		["Image"] = p80,
		["SecondaryColor"] = p81 or Color3.fromRGB(0, 0, 0),
		["Ranks"] = {}
	}
	v_u_72.RankProfiles[p77].Groups[p78] = v82
	local v83 = v_u_72.RankProfiles[p77].GroupsOrder
	table.insert(v83, p78)
end
v84("ranks_version1", "Unranked", Color3.fromRGB(255, 255, 255), "rbxassetid://111599878354131")
v84("ranks_version1", "Bronze", Color3.fromRGB(184, 117, 69), "rbxassetid://73543520622815")
v84("ranks_version1", "Silver", Color3.fromRGB(200, 200, 200), "rbxassetid://107898816876115")
v84("ranks_version1", "Gold", Color3.fromRGB(255, 215, 0), "rbxassetid://90039594400813")
v84("ranks_version1", "Platinum", Color3.fromRGB(65, 255, 248), "rbxassetid://73345783863790")
v84("ranks_version1", "Diamond", Color3.fromRGB(50, 159, 255), "rbxassetid://112183171942172")
v84("ranks_version1", "Onyx", Color3.fromRGB(255, 114, 0), "rbxassetid://127982903682334")
v84("ranks_version1", "Nemesis", Color3.fromRGB(191, 0, 255), "rbxassetid://116941545385923")
v84("ranks_version1", "Archnemesis", Color3.fromRGB(0, 0, 0), "rbxassetid://133793956251748", Color3.fromRGB(31, 81, 78))
local function v100(p85, p86, p87, p88, p89, p90, p91) -- name: add_rank
	-- upvalues: (copy) v_u_72
	local v92 = v_u_72.RankProfiles[p85]
	local v93 = {
		["RankGroupName"] = p86,
		["DisplayName"] = p87,
		["RequiredELO"] = p88,
		["RequiredELOLeaderboardRanking"] = p91,
		["Image"] = p89
	}
	v92.Ranks[p87] = v93
	local v94 = v92.RanksOrder
	table.insert(v94, p87)
	if not p90 then
		local v95 = v92.LowestRankELO
		local v96 = v93.RequiredELO
		v92.LowestRankELO = math.min(v95, v96)
		local v97 = v92.HighestRankELO
		local v98 = v93.RequiredELO
		v92.HighestRankELO = math.max(v97, v98)
	end
	if v93.RankGroupName then
		local v99 = v92.Groups[v93.RankGroupName].Ranks
		table.insert(v99, p87)
	end
end
local v101 = v_u_72.RankProfiles.ranks_version1
local v102 = {
	["RankGroupName"] = "Unranked",
	["DisplayName"] = "Unranked",
	["RequiredELO"] = -1,
	["RequiredELOLeaderboardRanking"] = nil,
	["Image"] = "rbxassetid://111599878354131"
}
v101.Ranks.Unranked = v102
local v103 = v101.RanksOrder
table.insert(v103, "Unranked")
if v102.RankGroupName then
	local v104 = v101.Groups[v102.RankGroupName].Ranks
	table.insert(v104, "Unranked")
end
v100("ranks_version1", "Bronze", "Bronze 1", 0, "rbxassetid://106623367501544")
v100("ranks_version1", "Bronze", "Bronze 2", 200, "rbxassetid://131795064007344")
v100("ranks_version1", "Bronze", "Bronze 3", 400, "rbxassetid://73543520622815")
v100("ranks_version1", "Silver", "Silver 1", 600, "rbxassetid://80716950169934")
v100("ranks_version1", "Silver", "Silver 2", 800, "rbxassetid://136100661820261")
v100("ranks_version1", "Silver", "Silver 3", 1000, "rbxassetid://107898816876115")
v100("ranks_version1", "Gold", "Gold 1", 1200, "rbxassetid://134520747948636")
v100("ranks_version1", "Gold", "Gold 2", 1400, "rbxassetid://114166096331502")
v100("ranks_version1", "Gold", "Gold 3", 1600, "rbxassetid://90039594400813")
v100("ranks_version1", "Platinum", "Platinum 1", 1800, "rbxassetid://133903971285645")
v100("ranks_version1", "Platinum", "Platinum 2", 2000, "rbxassetid://82834564754747")
v100("ranks_version1", "Platinum", "Platinum 3", 2200, "rbxassetid://73345783863790")
v100("ranks_version1", "Diamond", "Diamond 1", 2400, "rbxassetid://113997689031026")
v100("ranks_version1", "Diamond", "Diamond 2", 2600, "rbxassetid://88059506918419")
v100("ranks_version1", "Diamond", "Diamond 3", 2800, "rbxassetid://112183171942172")
v100("ranks_version1", "Onyx", "Onyx 1", 3000, "rbxassetid://104871954739030")
v100("ranks_version1", "Onyx", "Onyx 2", 3200, "rbxassetid://109012386782238")
v100("ranks_version1", "Onyx", "Onyx 3", 3400, "rbxassetid://127982903682334")
local v105 = v_u_72.RankProfiles.ranks_version1
local v106 = {
	["RankGroupName"] = "Nemesis",
	["DisplayName"] = "Nemesis",
	["RequiredELO"] = 3600,
	["RequiredELOLeaderboardRanking"] = nil,
	["Image"] = "rbxassetid://116941545385923"
}
v105.Ranks.Nemesis = v106
local v107 = v105.RanksOrder
table.insert(v107, "Nemesis")
if v106.RankGroupName then
	local v108 = v105.Groups[v106.RankGroupName].Ranks
	table.insert(v108, "Nemesis")
end
local v109 = v_u_72.RankProfiles.ranks_version1
local v110 = {
	["RankGroupName"] = "Archnemesis",
	["DisplayName"] = "Archnemesis",
	["RequiredELO"] = 3600,
	["RequiredELOLeaderboardRanking"] = 200,
	["Image"] = "rbxassetid://133793956251748"
}
v109.Ranks.Archnemesis = v110
local v111 = v109.RanksOrder
table.insert(v111, "Archnemesis")
if v110.RankGroupName then
	local v112 = v109.Groups[v110.RankGroupName].Ranks
	table.insert(v112, "Archnemesis")
end
local function v120(p113, p114, p115, p116, p117) -- name: add_season
	-- upvalues: (copy) v_u_6, (copy) v_u_72
	local v118 = {
		["ResetCounter"] = p114,
		["Name"] = p115,
		["Version"] = p116
	}
	if v_u_6:Get() < p117 then
		p117 = p117 - 604800
	end
	v118.StartTime = p117
	v118.RankProfile = nil
	v118.RankedQueues = nil
	v118.BypassTrustworthySpendRequirement = nil
	v118.AccountAgeRequirement = nil
	v118.LevelRequirement = nil
	v118.MaximumPartyELODifference = nil
	v118.DailyELOShields = nil
	v118.ELOShieldMaxELOAllowed = nil
	v118.ELODecayThreshold = nil
	v118.ELODecayPerInactiveDay = nil
	v118.ELODecayInactivePeriodDays = nil
	v118.DuelsNeededToPreventELODecay = nil
	v118.ParticipationPrizes = nil
	v118.ParticipationPointsPerWin = nil
	v118.ParticipationPointsPerLoss = nil
	v118.MatchmakingStompRewardName = nil
	v118.GloryPayoutMaxWins = nil
	v118.GloryPayoutWinsInfluence = nil
	v118.GloryPayoutMaxELO = nil
	v118.GloryPayoutELOInfluence = nil
	v118.MaxGloryPayout = nil
	v118.TopPlayerRewardSkinName = nil
	v118.TopPlayerLeaderboardRank = nil
	v118.ThumbnailRankedCoverPhoto = nil
	v118.ThumbnailRanked1v1 = nil
	v118.ThumbnailRanked2v2 = nil
	v118.ThumbnailRanked3v3 = nil
	v118.BattlePassActive = false
	v118.BattlePassTasksPerWeek = nil
	v118.BattlePassTaskRequirements = nil
	v118.BattlePassRewards = nil
	v118.NumBattlePassTiers = nil
	v118.NumBattlePassTracks = nil
	v118.ContrabandBundleSkinName = nil
	v118.ContrabandBundleFinisherName = nil
	v118.ContrabandBundleWrapName = nil
	v118.ContrabandBundleCharmName = nil
	v118.ContrabandBundleEmoteName = nil
	v_u_72.Seasons[p115] = v118
	v_u_72.SeasonsByVersion[p116] = v118
	if p113 then
		local v119 = not v_u_72.CurrentSeason
		assert(v119)
		v_u_72.CurrentSeason = v118
	end
end
v120(nil, 5, "Zero", 0, 1740718800)
v120(nil, 0, "Warp", 1, 1758859200)
v120(nil, 0, "Polar", 2, 1765515600)
v120(nil, 0, "Fame", 3, 1777003200)
v120(true, 0, "Standard", 4, 1794546000)
local function v155(p121, p122, p123, p124, p125, p126, p127, p128, p129, p130, p131, p132, p133, p134, p135, p136, p137, p138, p139, p140, p141, p142, p143, p144, p145, p146, p147, p148, p149) -- name: add_season_ranked_details
	-- upvalues: (copy) v_u_72, (copy) v_u_5
	local v150 = v_u_72.Seasons[p121]
	for _, v151 in pairs(p137) do
		local v152 = v151[2].Name
		local v153 = v_u_5.Cosmetics[v152]
		if not v153 or v_u_5.Types[v153.Type].NotCosmetic then
			continue
		end
		v_u_5:ExternallySetCosmeticDescription(v152, "Earned by playing Ranked Season " .. v150.Version)
	end
	if p144 and p145 then
		v_u_5:ExternallySetCosmeticDescription(p144, "Given to the Top " .. p145 .. " players from Ranked Season " .. v150.Version)
	end
	if p138 then
		v_u_5:ExternallySetCosmeticDescription(p138, "Earned from winning a Ranked Season " .. v150.Version .. " duel that results in +0 ELO")
	end
	v150.RankProfile = v_u_72.RankProfiles[p122]
	v150.RankedQueues = p123
	v150.BypassTrustworthySpendRequirement = p124
	v150.AccountAgeRequirement = p125
	v150.LevelRequirement = p126
	v150.TasksCompletedRequirement = p127
	v150.MaximumPartyELODifference = p128
	v150.DailyELOShields = p129
	v150.ELOShieldMaxELOAllowed = p130
	v150.ELODecayThreshold = p131
	v150.ELODecayPerInactiveDay = p132
	v150.ELODecayInactivePeriodDays = p133
	v150.DuelsNeededToPreventELODecay = p134
	v150.ParticipationPrizes = p137
	v150.ParticipationPointsPerWin = p135
	v150.ParticipationPointsPerLoss = p136
	v150.MatchmakingStompRewardName = p138
	v150.GloryPayoutMaxWins = p139
	v150.GloryPayoutWinsInfluence = p140
	v150.GloryPayoutMaxELO = p141
	v150.GloryPayoutELOInfluence = p142
	v150.MaxGloryPayout = p143
	v150.TopPlayerRewardSkinName = p144
	v150.TopPlayerLeaderboardRank = p145
	v150.ThumbnailRankedCoverPhoto = p146
	v150.ThumbnailRanked1v1 = p147
	v150.ThumbnailRanked2v2 = p148
	v150.ThumbnailRanked3v3 = p149
	local v154 = v_u_5.Cosmetics["Season " .. v150.Version] ~= nil
	assert(v154)
end
v155("Zero", "ranks_version1", v7, 0, 14, 30, 0, 800, 1, 1800, 3000, 100, 7, 1, 5, 0, v8, nil, 250, 0.5, 3600, 0.5, 2500, "Arch Katana", 200, "rbxassetid://103123155567436", "rbxassetid://103123155567436", "rbxassetid://94210614848859", "rbxassetid://136241323883086")
v155("Warp", "ranks_version1", v7, 0, 14, 30, 0, 800, 1, 1800, 3000, 100, 7, 1, 5, 0, v9, nil, 250, 0.5, 3600, 0.5, 2500, "Arch Crossbow", 200, "rbxassetid://108294156233914", "rbxassetid://108294156233914", "rbxassetid://74079396411050", "rbxassetid://131383109536840")
v155("Polar", "ranks_version1", v7, 1, 14, 50, 30, 800, 1, 1800, 3000, 100, 7, 1, 5, 0, v10, nil, 250, 0.5, 3600, 0.5, 2500, "Arch Molotov", 200, "rbxassetid://76786660109423", "rbxassetid://77500396480714", "rbxassetid://76786660109423", "rbxassetid://103544907023810")
v155("Fame", "ranks_version1", v7, 200, 14, 100, 30, 800, 1, 1800, 3000, 100, 7, 1, 5, 0, v11, "Season 3 Stomp", 250, 0.65, 3600, 0.35, 2500, "Arch Uzi", 200, "rbxassetid://105428897961077", "rbxassetid://76704907616030", "rbxassetid://96045696868067", "rbxassetid://73857466226252")
v155("Standard", "ranks_version1", v7, 1000, 30, 100, 50, 400, 1, 1800, 3000, 100, 3, 10, 5, 0, v12, "Season 4 Stomp", 250, 0.65, 3600, 0.35, 2500, "Arch Energy Rifle", 200, "rbxassetid://105009971260725", "rbxassetid://115023419653046", "rbxassetid://86424679195168", "rbxassetid://105009971260725")
local function v191(p156, p157, p158, p159, p160, p161, p162, p163, p164) -- name: add_season_battlepass_details
	-- upvalues: (copy) v_u_72, (copy) v_u_5
	local v165 = v_u_72.Seasons[p156]
	local v166 = require(script:WaitForChild("SeasonPasses"):WaitForChild(p156))
	local v_u_167 = v166.JunkRewards
	local v168 = v166.RawRewards
	for _, v169 in pairs(v_u_167) do
		table.sort(v169, function(p170, p171)
			return p170.Chance < p171.Chance
		end)
	end
	local v_u_172 = 0
	local function v178(p173) -- name: get_junk_reward
		-- upvalues: (ref) v_u_172, (copy) v_u_167
		v_u_172 = v_u_172 + 1
		local v174 = Random.new(v_u_172):NextNumber()
		local v175 = v_u_167[p173]
		local v176 = v175[#v175]
		for _, v177 in pairs(v175) do
			if v174 > v177.Chance then
				continue
			end
			v176 = v177
		end
		return table.clone(v176.RewardData)
	end
	local v179 = 0
	local v180 = 0
	for v181, v182 in pairs(v168) do
		v179 = math.max(v179, v181)
		for v183 in pairs(v182) do
			v180 = math.max(v180, v183)
		end
	end
	for v184 = 1, v179 do
		v168[v184] = v168[v184] or {}
		for v185 = 1, v180 do
			if v184 == 1 and v185 == 1 then
				continue
			end
			v168[v184][v185] = v168[v184][v185] or v178(v185)
		end
	end
	for _, v186 in pairs({
		p160,
		p161,
		p162,
		p163,
		p164
	}) do
		v_u_5:ExternallySetCosmeticDescription(v186, "Included in the Deluxe Season Bundle from Season " .. v165.Version)
	end
	for v187 = 1, v179 do
		for v188 = 1, v180 do
			local v189 = v168[v187][v188]
			local v190
			if v189 then
				v190 = v_u_5.Cosmetics[v189.Name]
			else
				v190 = v189
			end
			if not v190 or (v190.Description or v190.DescriptionSpecific) then
				continue
			end
			v_u_5:ExternallySetCosmeticDescription(v189.Name, "Earned from the Season Pass during Season " .. v165.Version)
		end
	end
	v165.BattlePassActive = true
	v165.BattlePassTasksPerWeek = p157
	v165.BattlePassTaskRequirements = {
		["RoundsWon"] = p158,
		["Playtime"] = p159
	}
	v165.BattlePassRewards = v168
	v165.NumBattlePassTiers = v179
	v165.NumBattlePassTracks = v180
	v165.ContrabandBundleSkinName = p160
	v165.ContrabandBundleFinisherName = p161
	v165.ContrabandBundleWrapName = p162
	v165.ContrabandBundleCharmName = p163
	v165.ContrabandBundleEmoteName = p164
end
v191("Warp", 7, 25, 1200, "Electropunk Warper", "Spaghettified", "Encroached", "Warp Disc", "Portal Glitch")
v191("Polar", 7, 25, 1200, nil, "Giant Snowball", "Ice Queen", "Cryo Capsule", "It\'s Time")
v191("Fame", 7, 25, 1200, "Giant Pencil", "BANG!", "Crime Scene", "Duely Award", "Police Car")
v191("Standard", 7, 25, 1200, "Redman Exogun", "Redify", "Signature Red", "Redman", "Handgun Idle")
return v_u_72