# REST API Microservice

A modern C++ library for building REST API microservices.

## Description

This project provides a Conan package that implements REST API functionality as a reusable C++ library. It is designed for cross-platform use (Windows, Linux, macOS) and supports multiple compilers and architectures.

## Project Structure

```
├── include/          # Public headers
├── src/              # Source implementation
├── lib/              # Dependency build scripts
│   └── build_dependency.sh   # Installs cpprestsdk on Ubuntu
├── test_package/     # Conan test package
└── conanfile.py      # Conan recipe
```

## Build

The project uses [Conan](https://conan.io) for dependency management and CMake for building.

```bash
conan create .
```

### Ubuntu: Install cpprestsdk

For Ubuntu, run the dependency installer before building:

```bash
./lib/build_dependency.sh
```

## Author

riad akram
