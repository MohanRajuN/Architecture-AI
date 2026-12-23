#pragma once
#include "homestudio/types.hpp"
#include <optional>
#include <string>
#include <vector>

namespace homestudio {
struct CatalogueQuery {
    std::string text;
    std::optional<std::string> category;
    std::optional<std::string> brand;
    std::size_t limit{50};
};
struct MaterialRecord {
    Id id;
    std::string name;
    std::string category;
    std::optional<ColorRGBA> previewColor;
    std::optional<Id> sourceId;
    LicenceClass licence{LicenceClass::Unknown};
};
struct PaintColorRecord {
    Id id;
    Id brandId;
    std::string code;
    std::string name;
    std::optional<ColorRGBA> srgbApproximation;
    std::string catalogueEdition;
    LicenceClass licence{LicenceClass::Unknown};
};
class ICatalogueRepository {
public:
    virtual ~ICatalogueRepository() = default;
    virtual std::vector<MaterialRecord> searchMaterials(const CatalogueQuery&) const = 0;
    virtual std::vector<PaintColorRecord> searchPaint(const CatalogueQuery&) const = 0;
};
class IAssetImportService {
public:
    virtual ~IAssetImportService() = default;
    virtual ImportStatus validateAndStage(const std::string& userSelectedFile) = 0;
    virtual void approveForLocalLibrary(const Id& stagedAssetId, const Id& licenceRecordId) = 0;
};
}
