-- DCU5 Plugin Manager Settings
-- Configurable DCU5 executable path for Windows
require 'PluginData'
local LrView = import 'LrView'
local LrPrefs = import 'LrPrefs'
local LrDialogs = import 'LrDialogs'
local LrTasks = import 'LrTasks'

return {
	sectionsForTopOfDialog = function(f, propertyTable)
		local bind = LrView.bind
		local prefs = LrPrefs.prefsForPlugin()

		if WIN_ENV then
			-- Windows: allow user to configure DCU5 exe path
			if not prefs.dcu5WinPath then
				prefs.dcu5WinPath = PluginData.dcu5WinPath
			end

			return {
				{
					title = LOC "$$$/DCU5/Settings/WindowsTitle=DCU5 Settings (Windows)",
					bind_to_object = prefs,
					f:row {
						f:static_text {
							title = LOC "$$$/DCU5/Settings/DCU5ExecutablePath=DCU5 Executable Path:",
							alignment = 'right',
							width = LrView.share('label_width'),
						},
						f:edit_field {
							value = bind('dcu5WinPath'),
							fill_horizontal = 1,
							width_in_chars = 40,
						},
						f:push_button {
							title = LOC "$$$/DCU5/Settings/BrowseButton=Browse...",
							action = function()
								LrTasks.startAsyncTask(function()
									local result = LrDialogs.runOpenPanel({
										title = LOC "$$$/DCU5/Settings/SelectDCU5=Select Digital Camera Utility 5 Executable",
										canChooseFiles = true,
										canChooseDirectories = false,
										allowsMultipleSelection = false,
										fileTypes = "exe",
									})
									if result and #result > 0 then
										prefs.dcu5WinPath = result[1]
									end
								end)
							end
						},
					},
				},
			}
		else
			-- macOS: uses bundle ID, no configuration needed
			return {
				{
					title = LOC "$$$/DCU5/Settings/MacTitle=DCU5 Settings (macOS)",
					f:row {
						f:static_text {
							title = LOC "$$$/DCU5/Settings/MacInfo=macOS uses the application bundle ID (com.pentax.Digital-Camera-Utility-5) to launch. No configuration needed.",
						},
					},
				},
			}
		end
	end,
}
