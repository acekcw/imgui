
project "Imgui"
	kind "StaticLib"
	language "C++"
	warnings "off"

	targetdir ("bin/" .. outputdir .. "/%{prj.name}")
	objdir ("bin-int/" .. outputdir .. "/%{prj.name}")

	files
	{
        "imconfig.h",
        "imgui.h",
        "imgui.cpp",
        "imgui_draw.cpp",
        "imgui_internal.h",
        "imgui_widgets.cpp",
        "imstb_rectpack.h",
        "imstb_textedit.h",
        "imstb_truetype.h",
        "imgui_demo.cpp"
    }

	filter "system:windows"
		systemversion "latest"
		staticruntime "Off"

	filter "configurations:Debug"
		runtime "Debug"
		symbols "On"
        optimize "Off"

	filter "configurations:Release"
		runtime "Release"
		symbols "On"
        optimize "Speed"

    filter "configurations:Dist"
		runtime "Release"
		symbols "Off"
        optimize "Speed"
