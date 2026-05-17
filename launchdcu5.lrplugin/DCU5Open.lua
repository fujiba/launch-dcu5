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

	if args ~= "" then
		local cmd = "open -b " .. PluginData.dcu5BundleId .. args
		logger:trace("execute: " .. cmd)
		local rc = LrTasks.execute(cmd)
		logger:trace("execute rc: " .. tostring(rc))
	else
		logger:trace("No photos selected, launching app without images.")
		local cmd = "open -b " .. PluginData.dcu5BundleId
		local rc = LrTasks.execute(cmd)
	end
end)
