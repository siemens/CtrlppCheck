
set(CMAKE_INCLUDE_CURRENT_DIR ON)
set(CMAKE_AUTOMOC OFF)

if (NOT ${USE_MATCHCOMPILER_OPT} STREQUAL "Off")
    find_package(PythonInterp)
    if (NOT ${PYTHONINTERP_FOUND})
        message(WARNING "No python interpreter found. Therefore, the match compiler is switched off.")
        set(USE_MATCHCOMPILER_OPT "Off")
    endif()
endif()

# The match compiler script is not shipped in this repository.
if (NOT ${USE_MATCHCOMPILER_OPT} STREQUAL "Off")
    if (NOT EXISTS "${PROJECT_SOURCE_DIR}/tools/matchcompiler.py")
        message(WARNING "${PROJECT_SOURCE_DIR}/tools/matchcompiler.py not found. Therefore, the match compiler is switched off.")
        set(USE_MATCHCOMPILER_OPT "Off")
    endif()
endif()
