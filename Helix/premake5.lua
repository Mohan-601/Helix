project "Helix"
    location "Helix"
    kind "SharedLib"
    language "C++"
    cppdialect "C++17"
    staticruntime "off"

    targetdir ("bin/%{cfg.buildcfg}-%{cfg.system}-%{cfg.architecture}/%{prj.name}")
    objdir    ("bin-int/%{cfg.buildcfg}-%{cfg.system}-%{cfg.architecture}/%{prj.name}")

    files { "%{prj.name}/src/**.h", "%{prj.name}/src/**.cpp" }

    includedirs { "%{prj.name}/src" }

    filter "system:windows"
        systemversion "latest"
        defines { "HX_PLATFORM_WINDOWS", "HX_BUILD_DLL" }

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
