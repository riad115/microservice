########### AGGREGATED COMPONENTS AND DEPENDENCIES FOR THE MULTI CONFIG #####################
#############################################################################################

set(restapi_COMPONENT_NAMES "")
if(DEFINED restapi_FIND_DEPENDENCY_NAMES)
  list(APPEND restapi_FIND_DEPENDENCY_NAMES )
  list(REMOVE_DUPLICATES restapi_FIND_DEPENDENCY_NAMES)
else()
  set(restapi_FIND_DEPENDENCY_NAMES )
endif()

########### VARIABLES #######################################################################
#############################################################################################
set(restapi_PACKAGE_FOLDER_RELEASE "/home/ristig1528/.conan2/p/b/restacc8c68df9c14d/p")
set(restapi_BUILD_MODULES_PATHS_RELEASE )


set(restapi_INCLUDE_DIRS_RELEASE "${restapi_PACKAGE_FOLDER_RELEASE}/include")
set(restapi_RES_DIRS_RELEASE )
set(restapi_DEFINITIONS_RELEASE )
set(restapi_SHARED_LINK_FLAGS_RELEASE )
set(restapi_EXE_LINK_FLAGS_RELEASE )
set(restapi_OBJECTS_RELEASE )
set(restapi_COMPILE_DEFINITIONS_RELEASE )
set(restapi_COMPILE_OPTIONS_C_RELEASE )
set(restapi_COMPILE_OPTIONS_CXX_RELEASE )
set(restapi_LIB_DIRS_RELEASE "${restapi_PACKAGE_FOLDER_RELEASE}/lib")
set(restapi_BIN_DIRS_RELEASE )
set(restapi_LIBRARY_TYPE_RELEASE STATIC)
set(restapi_IS_HOST_WINDOWS_RELEASE 0)
set(restapi_LIBS_RELEASE restapi)
set(restapi_SYSTEM_LIBS_RELEASE )
set(restapi_FRAMEWORK_DIRS_RELEASE )
set(restapi_FRAMEWORKS_RELEASE )
set(restapi_BUILD_DIRS_RELEASE )
set(restapi_NO_SONAME_MODE_RELEASE FALSE)


# COMPOUND VARIABLES
set(restapi_COMPILE_OPTIONS_RELEASE
    "$<$<COMPILE_LANGUAGE:CXX>:${restapi_COMPILE_OPTIONS_CXX_RELEASE}>"
    "$<$<COMPILE_LANGUAGE:C>:${restapi_COMPILE_OPTIONS_C_RELEASE}>")
set(restapi_LINKER_FLAGS_RELEASE
    "$<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,SHARED_LIBRARY>:${restapi_SHARED_LINK_FLAGS_RELEASE}>"
    "$<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,MODULE_LIBRARY>:${restapi_SHARED_LINK_FLAGS_RELEASE}>"
    "$<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,EXECUTABLE>:${restapi_EXE_LINK_FLAGS_RELEASE}>")


set(restapi_COMPONENTS_RELEASE )