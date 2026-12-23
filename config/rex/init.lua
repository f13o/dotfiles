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

rex.bind("ctrl+shift+0", "switch_to_project", { name = "dotfiles", dir = "~/ws/p/dotfiles" })
