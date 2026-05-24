project "Sandbox"
    location "Sandbox"
    kind "ConsoleApp"
    language "C++"
    cppdialect "C++17"
    staticruntime "off"

    targetdir ("bin/%{cfg.buildcfg}-%{cfg.system}-%{cfg.architecture}/%{prj.name}")
    objdir    ("bin-int/%{cfg.buildcfg}-%{cfg.system}-%{cfg.architecture}/%{prj.name}")

    files { "%{prj.name}/src/**.h", "%{prj.name}/src/**.cpp" }

    includedirs { "Helix/src" }

    links { "Helix" }

    filter "system:windows"
        systemversion "latest"
        defines "HX_PLATFORM_WINDOWS"

    filter "configurations:Debug"
        defines "HX_DEBUG"
        runtime "Debug"
        symbols "On"

    filter "configurations:Release"
        defines "HX_RELEASE"
        runtime "Release"
        optimize "On"

    filter "configurations:Dist"
        defines "HX_DIST"
        runtime "Release"
        optimize "On"
