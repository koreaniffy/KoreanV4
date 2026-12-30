local commit
pcall(function()
	commit = readfile('koreanv4/profiles/commit.txt')
end)

local function wipe(path)
	if isfolder(path) then
		for _, item in listfiles(path) do
			wipe(item)
		end
		pcall(delfolder, path)
	elseif isfile(path) then
		pcall(delfile, path)
	end
end

if isfolder('koreanv4') then
	wipe('koreanv4')
end

pcall(function()
	game:GetService('StarterGui'):SetCore('SendNotification', {
		Title = 'KoreanV4',
		Text = 'deleted koreanv4, reinjecting now',
		Duration = 4
	})
end)

task.wait(0.67)

loadstring(game:HttpGet('https://raw.githubusercontent.com/koreaniffy/KoreanV4/'..(commit or 'main')..'/main.lua', true))()
