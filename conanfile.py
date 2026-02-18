import json
import os

from conan import ConanFile
from conan.tools.cmake import CMakeToolchain, CMake, cmake_layout, CMakeDeps

# #region agent log
LOG_PATH = "/home/ristig1528/workarea/github_repos/rest_api_microservice/.cursor/debug-e157b3.log"
def _agent_log(location, message, data, hypothesis_id):
    with open(LOG_PATH, "a") as f:
        f.write(json.dumps({"sessionId": "e157b3", "location": location, "message": message, "data": data, "hypothesisId": hypothesis_id, "timestamp": __import__("time").time_ns() // 1_000_000}) + "\n")
# #endregion


class restapiRecipe(ConanFile):
    name = "restapi"
    version = "1.0"
    package_type = "library"

    # Optional metadata
    #license = "<Put the package license here>"
    author = "riad akram"
    #url = "<Package recipe repository url here, for issues about the package>"
    description = "Modern C++ micro-service implementation REST API"
    #topics = ("<Put some tag here>", "<here>", "<and here>")

    # Binary configuration
    settings = "os", "compiler", "build_type", "arch"
    options = {"shared": [True, False], "fPIC": [True, False]}
    default_options = {"shared": False, "fPIC": True}

    # Sources are located in the same place as this recipe, copy them to the recipe
    exports_sources = "CMakeLists.txt", "src/*", "include/*"

    def config_options(self):
        if self.settings.os == "Windows":
            self.options.rm_safe("fPIC")

    def configure(self):
        if self.options.shared:
            self.options.rm_safe("fPIC")

    def layout(self):
        cmake_layout(self)
    
    def generate(self):
        deps = CMakeDeps(self)
        deps.generate()
        tc = CMakeToolchain(self)
        tc.generate()

    def build(self):
        cmake = CMake(self)
        cmake.configure()
        cmake.build()

    def package(self):
        cmake = CMake(self)
        cmake.install()

    def package_info(self):
        self.cpp_info.libs = ["restapi"]
        self.cpp_info.includedirs = ["include"]

