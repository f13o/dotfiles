rex.action({
	name = "switch_to_project",
	title = "Switch to Project Session",
	args = { name = "string", dir = "string" },
	run = function(_, args)
		local sessions = assert(rex.call("session.list"))
		for _, session in ipairs(sessions.sessions) do
			if session.label == args.name then
				rex.client.queue("session.select", { session_id = session.session_id })
				return
			end
		end

		local session = assert(rex.call("session.create", {
			label = args.name,
			initial_windows = {
				{
					layout = rex.layout.block({
						flavor = "com.superlogical.terminal.shell",
						options = { cwd = args.dir:gsub("^~/", os.getenv("HOME") .. "/") },
					}),
				},
			},
		}))
		rex.client.queue("session.select", { session_id = session.session_id })
	end,
})

local config_home = os.getenv("XDG_CONFIG_HOME") or os.getenv("HOME") .. "/.config"
local file = io.open(config_home .. "/rex/projects.json", "r")
if not file then
	return
end
local contents = file:read("*a")
file:close()
local projects = assert(rex.json.decode(contents))

rex.action({
	name = "pick_project",
	title = "Pick Project",
	run = function()
		local items = {}
		for project, dir in pairs(projects) do
			table.insert(items, { id = project, subtitle = dir, icon = "folder" })
		end
		table.sort(items, function(a, b)
			return a.id < b.id
		end)
		local name = rex.ui.pick({ title = "Switch to Project", placeholder = "Filter projects", items = items })
		if not name then
			return
		end

		local _, err = rex.invoke("switch_to_project", { name = name, dir = projects[name] })
		if err then
			error(err, 0)
		end
	end,
})

rex.bind("ctrl+shift+p", "pick_project")
if projects.dotfiles then
	rex.bind("ctrl+shift+0", "switch_to_project", { name = "dotfiles", dir = projects.dotfiles })
end
