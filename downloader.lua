local _args = ...
if type(_args) ~= "table" then _args = {} end

local isfile = isfile or function(file)
	local suc, res = pcall(function() return readfile(file) end)
	return suc and res ~= nil and res ~= ''
end
local delfile = delfile or function(file) writefile(file, '') end

local function downloadFile(path, func)
	if not isfile(path) then
		local suc, res = pcall(function()
			return game:HttpGet('https://raw.githubusercontent.com/koreaniffy/KoreanV4/'..readfile('koreanv4/profiles/commit.txt')..'/'..select(1, path:gsub('koreanv4/', '')), true)
		end)
		if not suc or res == '404: Not Found' then error(res) end
		if path:find('%.lua') then
			res = '--This watermark is used to delete the file if its cached, remove it to make the file persist after vape updates.\n'..res
		end
		writefile(path, res)
	end
	return (func or readfile)(path)
end

local function wipeFolder(path)
	if not isfolder(path) then return end
	for _, file in listfiles(path) do
		if file:find('loader') then continue end
		if isfile(file) and select(1, readfile(file):find('--This watermark is used to delete the file if its cached, remove it to make the file persist after vape updates.')) == 1 then
			delfile(file)
		end
	end
end

for _, folder in {'koreanv4', 'koreanv4/games', 'koreanv4/profiles', 'koreanv4/assets', 'koreanv4/libraries', 'koreanv4/guis'} do
	if not isfolder(folder) then makefolder(folder) end
end

if not isfile('koreanv4/profiles/commit.txt') then
	writefile('koreanv4/profiles/commit.txt', 'main')
end

local function downloadPremadeProfiles(commit)
	local httpService = game:GetService('HttpService')
	if not isfolder('koreanv4/profiles/premade') then
		makefolder('koreanv4/profiles/premade')
	end
	local success, response = pcall(function()
		return game:HttpGet('https://api.github.com/repos/koreaniffy/KoreanV4/contents/profiles/premade?ref=' .. commit)
	end)
	if success and response then
		local ok, files = pcall(function() return httpService:JSONDecode(response) end)
		if ok and type(files) == 'table' then
			for _, old in listfiles('koreanv4/profiles/premade') do
				pcall(function() if isfile(old) then delfile(old) end end)
			end
			for _, file in pairs(files) do
				if file.name and file.name:find('.txt') and file.name ~= 'commit.txt' then
					local baseName = (file.name:match('^(.-)%.txt$') or file.name):gsub('%d+$', '')
					local fileId = (game.GameId == 2619619496) and game.GameId or game.PlaceId
					local filePath = 'koreanv4/profiles/premade/' .. baseName .. tostring(fileId) .. '.txt'
					local ds, dc = pcall(function() return game:HttpGet(file.download_url, true) end)
					if ds and dc and dc ~= '404: Not Found' then writefile(filePath, dc) end
				end
			end
		end
	end
end

if not shared.VapeDeveloper then
	local commit = isfile('koreanv4/profiles/commit.txt') and readfile('koreanv4/profiles/commit.txt') or ''
	local latest = isfile('koreanv4/profiles/latest.txt') and readfile('koreanv4/profiles/latest.txt') or ''
	if #commit ~= 40 then
		local ok, res = pcall(function()
			return game:HttpGet('https://api.github.com/repos/koreaniffy/KoreanV4/commits/main', true)
		end)
		if ok and res then
			local h = res:match('"sha":"([a-f0-9]+)"')
			if h and #h == 40 then commit = h end
		end
		if #commit ~= 40 then commit = 'main' end
		latest = commit
		pcall(writefile, 'koreanv4/profiles/latest.txt', latest)
	elseif #latest == 40 and latest ~= commit then
		commit = latest
	end
	task.spawn(function()
		local ok, res = pcall(function()
			return game:HttpGet('https://api.github.com/repos/koreaniffy/KoreanV4/commits/main', true)
		end)
		if ok and res then
			local h = res:match('"sha":"([a-f0-9]+)"')
			if h and #h == 40 then
				pcall(writefile, 'koreanv4/profiles/latest.txt', h)
			end
		end
	end)
	if commit ~= 'main' and (isfile('koreanv4/profiles/commit.txt') and readfile('koreanv4/profiles/commit.txt') or '') ~= commit then
		wipeFolder('koreanv4')
		wipeFolder('koreanv4/games')
		wipeFolder('koreanv4/guis')
		pcall(function() if isfile('koreanv4/guis/new.lua') then delfile('koreanv4/guis/new.lua') end end)
		wipeFolder('koreanv4/libraries')
	end
	local oldCommit = isfile('koreanv4/profiles/commit.txt') and readfile('koreanv4/profiles/commit.txt') or ''
	writefile('koreanv4/profiles/commit.txt', commit)
	local needPremade = (oldCommit ~= commit)
	if not needPremade then
		needPremade = true
		if isfolder('koreanv4/profiles/premade') then
			for _ in listfiles('koreanv4/profiles/premade') do
				needPremade = false
				break
			end
		end
	end
	if needPremade then
		pcall(downloadPremadeProfiles, commit)
	end
end

return loadstring(downloadFile('koreanv4/main.lua'), 'main')({
	Closet = _args.Closet,
})
