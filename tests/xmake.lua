-- Add Google Test package
add_requires("gtest v1.18.0", {configs = {main = true}})

-- Add test target
target("example-cuda-xmake-tests")
    set_targetdir("$(builddir)/bin")
    set_kind("binary")
    set_languages("cxx20")
    add_files("*.cpp")
    add_deps("example_cuda_xmake_lib")
    add_packages("gtest", "cuda")
    on_load(function (target)
        import("detect.sdks.find_cuda")
        local cuda = find_cuda()
        if cuda and cuda.includedirs then
            target:add("includedirs", cuda.includedirs)
        end
    end)
