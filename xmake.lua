-- Specify the project details
set_project("example-cuda-xmake")
set_version("0.0.1")

-- Add CUDA support
add_requires("cuda", {system = true})

-- Compile CUDA translation units separately so nvcc only receives the CUDA standard.
target("example_cuda_xmake_cuda")
    set_targetdir("build/lib")
    set_kind("static")
    set_policy("build.cuda.devlink", true)
    set_languages("cxx17")
    add_includedirs("include", {public = true})
    add_files("src/**.cu")
    add_packages("cuda")
    add_links("cudart", "cublas")
    add_cugencodes("sm_75", "sm_80", "sm_86", "sm_89", "sm_90")

-- Define the target for the C++ library
target("example_cuda_xmake_lib")
    set_targetdir("build/lib")
    set_kind("static")
    set_languages("cxx20")
    add_includedirs("include", {public = true})
    add_files("src/**.cpp|main.cpp")
    add_deps("example_cuda_xmake_cuda")
    add_packages("cuda")

-- Define the target for the executable
target("example-cuda-xmake")
    set_targetdir("build/bin")
    set_kind("binary")
    set_languages("cxx20")
    add_files("src/main.cpp")
    add_deps("example_cuda_xmake_lib")
    add_packages("cuda")

-- Add the tests
includes("tests")
