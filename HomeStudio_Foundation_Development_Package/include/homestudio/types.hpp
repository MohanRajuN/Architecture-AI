#pragma once
#include <array>
#include <cstdint>
#include <optional>
#include <string>
#include <vector>

namespace homestudio {
using Id = std::string;
struct Vec2 { double x{}, y{}; };                 // canonical metres
struct Vec3 { double x{}, y{}, z{}; };             // canonical metres
struct Quaternion { double x{}, y{}, z{}, w{1.0}; };
struct Bounds2 { Vec2 min, max; };
struct Measurement {
    double metres{};
    double uncertaintyMetres{};
    std::string method; // manual, calibrated_photo, imported_cad, laser
};
struct ColorRGBA { float r{}, g{}, b{}, a{1.0F}; };
enum class UnitSystem { Metric, Imperial };
enum class LicenceClass { CC0, CC_BY, CC_BY_SA, ODbL, Proprietary, PermissionRequired, Unknown };
enum class ImportStatus { Pending, Approved, Rejected, Quarantined };
}
