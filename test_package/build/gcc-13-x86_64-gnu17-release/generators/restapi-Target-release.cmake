# Avoid multiple calls to find_package to append duplicated properties to the targets
include_guard()########### VARIABLES #######################################################################
#############################################################################################
set(restapi_FRAMEWORKS_FOUND_RELEASE "") # Will be filled later
conan_find_apple_frameworks(restapi_FRAMEWORKS_FOUND_RELEASE "${restapi_FRAMEWORKS_RELEASE}" "${restapi_FRAMEWORK_DIRS_RELEASE}")

set(restapi_LIBRARIES_TARGETS "") # Will be filled later


######## Create an interface target to contain all the dependencies (frameworks, system and conan deps)
if(NOT TARGET restapi_DEPS_TARGET)
    add_library(restapi_DEPS_TARGET INTERFACE IMPORTED)
endif()

set_property(TARGET restapi_DEPS_TARGET
             APPEND PROPERTY INTERFACE_LINK_LIBRARIES
             $<$<CONFIG:Release>:${restapi_FRAMEWORKS_FOUND_RELEASE}>
             $<$<CONFIG:Release>:${restapi_SYSTEM_LIBS_RELEASE}>
             $<$<CONFIG:Release>:>)

####### Find the libraries declared in cpp_info.libs, create an IMPORTED target for each one and link the
####### restapi_DEPS_TARGET to all of them
conan_package_library_targets("${restapi_LIBS_RELEASE}"    # libraries
                              "${restapi_LIB_DIRS_RELEASE}" # package_libdir
                              "${restapi_BIN_DIRS_RELEASE}" # package_bindir
                              "${restapi_LIBRARY_TYPE_RELEASE}"
                              "${restapi_IS_HOST_WINDOWS_RELEASE}"
                              restapi_DEPS_TARGET
                              restapi_LIBRARIES_TARGETS  # out_libraries_targets
                              "_RELEASE"
                              "restapi"    # package_name
                              "${restapi_NO_SONAME_MODE_RELEASE}")  # soname

# FIXME: What is the result of this for multi-config? All configs adding themselves to path?
set(CMAKE_MODULE_PATH ${restapi_BUILD_DIRS_RELEASE} ${CMAKE_MODULE_PATH})

########## GLOBAL TARGET PROPERTIES Release ########################################
    set_property(TARGET restapi::restapi
                 APPEND PROPERTY INTERFACE_LINK_LIBRARIES
                 $<$<CONFIG:Release>:${restapi_OBJECTS_RELEASE}>
                 $<$<CONFIG:Release>:${restapi_LIBRARIES_TARGETS}>
                 )

    if("${restapi_LIBS_RELEASE}" STREQUAL "")
        # If the package is not declaring any "cpp_info.libs" the package deps, system libs,
        # frameworks etc are not linked to the imported targets and we need to do it to the
        # global target
        set_property(TARGET restapi::restapi
                     APPEND PROPERTY INTERFACE_LINK_LIBRARIES
                     restapi_DEPS_TARGET)
    endif()

    set_property(TARGET restapi::restapi
                 APPEND PROPERTY INTERFACE_LINK_OPTIONS
                 $<$<CONFIG:Release>:${restapi_LINKER_FLAGS_RELEASE}>)
    set_property(TARGET restapi::restapi
                 APPEND PROPERTY INTERFACE_INCLUDE_DIRECTORIES
                 $<$<CONFIG:Release>:${restapi_INCLUDE_DIRS_RELEASE}>)
    # Necessary to find LINK shared libraries in Linux
    set_property(TARGET restapi::restapi
                 APPEND PROPERTY INTERFACE_LINK_DIRECTORIES
                 $<$<CONFIG:Release>:${restapi_LIB_DIRS_RELEASE}>)
    set_property(TARGET restapi::restapi
                 APPEND PROPERTY INTERFACE_COMPILE_DEFINITIONS
                 $<$<CONFIG:Release>:${restapi_COMPILE_DEFINITIONS_RELEASE}>)
    set_property(TARGET restapi::restapi
                 APPEND PROPERTY INTERFACE_COMPILE_OPTIONS
                 $<$<CONFIG:Release>:${restapi_COMPILE_OPTIONS_RELEASE}>)

########## For the modules (FindXXX)
set(restapi_LIBRARIES_RELEASE restapi::restapi)
