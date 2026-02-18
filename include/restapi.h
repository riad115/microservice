#pragma once

#include <vector>
#include <string>


#ifdef _WIN32
  #define RESTAPI_EXPORT __declspec(dllexport)
#else
  #define RESTAPI_EXPORT
#endif

RESTAPI_EXPORT void restapi();
RESTAPI_EXPORT void restapi_print_vector(const std::vector<std::string> &strings);
