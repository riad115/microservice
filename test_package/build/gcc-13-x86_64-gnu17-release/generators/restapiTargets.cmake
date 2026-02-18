# Load the debug and release variables
file(GLOB DATA_FILES "${CMAKE_CURRENT_LIST_DIR}/restapi-*-data.cmake")

foreach(f ${DATA_FILES})
    include(${f})
endforeach()

# Create the targets for all the components
foreach(_COMPONENT ${restapi_COMPONENT_NAMES} )
    if(NOT TARGET ${_COMPONENT})
        add_library(${_COMPONENT} INTERFACE IMPORTED)
        message(${restapi_MESSAGE_MODE} "Conan: Component target declared '${_COMPONENT}'")
    endif()
endforeach()

if(NOT TARGET restapi::restapi)
    add_library(restapi::restapi INTERFACE IMPORTED)
    message(${restapi_MESSAGE_MODE} "Conan: Target declared 'restapi::restapi'")
endif()
# Load the debug and release library finders
file(GLOB CONFIG_FILES "${CMAKE_CURRENT_LIST_DIR}/restapi-Target-*.cmake")

foreach(f ${CONFIG_FILES})
    include(${f})
endforeach()