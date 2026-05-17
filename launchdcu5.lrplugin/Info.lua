--[[
Copyright 2019 T.Fujiba All Rights Reserved.
--]]

dcu5MenuItems = {
	{
	title = LOC("$$$/DCU5Open/ExportMenuTitle=Launch Digitail Camera Utility 5"),
	file = "DCU5Open.lua",
	enableWhen = "photosAvailable"
},
}

return {
	LrSdkVersion = 3.0,

	LrToolkitIdentifier = 'net.fujiba.lrplugin.dcu5launcher',
	LrPluginName = LOC("$$$/DCU5Open/PluginName=Launch DCU5"),
	LrLibraryMenuItems = dcu5MenuItems,
	LrExportMenuItems = dcu5MenuItems,

	VERSION = { major = 0, minor = 1, revision = 0, build = 1 },
}
