#pragma once
#include "homestudio/types.hpp"
#include <optional>
#include <vector>

namespace homestudio {
struct WallSegment {
    Id id;
    Vec2 start;
    Vec2 end;
    double thicknessMetres{0.15};
    double heightMetres{2.8};
    std::optional<Id> materialId;
};
struct RoomLoop { Id id; std::vector<Vec2> vertices; };
struct GeometryValidation {
    bool valid{};
    std::vector<std::string> errors;
    double signedAreaSquareMetres{};
};
class IGeometryKernel {
public:
    virtual ~IGeometryKernel() = default;
    virtual GeometryValidation validateRoom(const RoomLoop&) const = 0;
    virtual double distanceMetres(Vec2 a, Vec2 b) const = 0;
    virtual std::vector<WallSegment> wallsForRoom(const RoomLoop&, double thickness, double height) const = 0;
};
class IMeasurementService {
public:
    virtual ~IMeasurementService() = default;
    virtual Measurement calibrateFromReference(double pixelDistance, double knownMetres) const = 0;
    virtual bool withinTolerance(const Measurement&, double toleranceMetres) const = 0;
};
}
