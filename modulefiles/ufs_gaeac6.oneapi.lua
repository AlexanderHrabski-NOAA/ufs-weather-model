help([[
  This module loads libraries required for building and running UFS Weather Model 
  on the NOAA RDHPC machine Gaea C6 using Intel-2023.2.0.
]])

whatis([===[Loads libraries needed for building the UFS Weather Model on Gaea C6]===])

prepend_path("MODULEPATH", "/gpfs/f6/sfs-cpu/world-shared/Alexander.Hrabski/fms+yaml/spack-stack/envs/unified-env.fmsplusyaml/modules/Core")

stack_intel_ver=os.getenv("stack_intel_ver") or "2025.2.1"
load(pathJoin("stack-intel-oneapi-compilers", stack_intel_ver))

-- Cray's own "intel/2025.2" compiler-family hook (loaded as a prereq above)
-- strips the intel-oneapi-compilers hierarchy path this env just added to
-- MODULEPATH, so it has to be re-added here before stack-cray-mpich is visible.
prepend_path("MODULEPATH", "/gpfs/f6/sfs-cpu/world-shared/Alexander.Hrabski/fms+yaml/spack-stack/envs/unified-env.fmsplusyaml/modules/intel-oneapi-compilers/2025.2.1")

stack_cray_mpich_ver=os.getenv("stack_cray_mpich_ver") or "8.1.32"
load(pathJoin("stack-cray-mpich", stack_cray_mpich_ver))

cmake_ver=os.getenv("cmake_ver") or "3.31.8"
load(pathJoin("cmake", cmake_ver))

load("ufs_common")

nccmp_ver=os.getenv("nccmp_ver") or "1.9.0.1"
load(pathJoin("nccmp", nccmp_ver))

unload("darshan-runtime")
unload("cray-libsci")

setenv("I_MPI_CC", "icx")
setenv("I_MPI_CXX", "icpx")
setenv("I_MPI_FC", "ifx")
setenv("CC","cc")
setenv("CXX","CC")
setenv("FC","ftn")

setenv("CMAKE_Platform","gaeac6.oneapi")
