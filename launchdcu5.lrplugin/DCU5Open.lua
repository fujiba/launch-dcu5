require 'PluginData'
local LrLogger = import("LrLogger")
local LrTasks = import("LrTasks")
local LrApplication = import("LrApplication")

local logger = LrLogger(PluginData.loggerFileName)
if PluginData.useLogging then
	logger:enable("logfile")
end

LrTasks.startAsyncTask(function()
	logger:trace("*** DCU5Launcher menu item selected [" .. os.date() .."]")

	local catalog = LrApplication.activeCatalog()
	local photos = catalog:getTargetPhotos()

	local args = ""
	for _, photo in ipairs(photos) do
		local path = photo:getRawMetadata("path")
		if path then
			args = args .. ' "' .. path .. '"'
		end
	end

	local cmd
	if WIN_ENV then
		local LrPrefs = import("LrPrefs")
		local prefs = LrPrefs.prefsForPlugin()
		local exePath = prefs.dcu5WinPath or PluginData.dcu5WinPath or "C:\\Program Files\\PENTAX\\Digital Camera Utility 5\\DigitalCameraUtility5.exe"
		cmd = 'start "" "' .. exePath .. '"' .. args
	else
		cmd = "open -b " .. PluginData.dcu5BundleId .. args
	end

	if args == "" then
		logger:trace("No photos selected, launching app without images.")
	end

	logger:trace("execute: " .. cmd)
	local rc = LrTasks.execute(cmd)
	logger:trace("execute rc: " .. tostring(rc))
end)
