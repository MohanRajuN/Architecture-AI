#pragma once
#include "homestudio/types.hpp"
#include <string>
#include <vector>

namespace homestudio {
struct LearningConsent {
    Id projectId;
    bool allowLocalIndexing{false};
    bool allowModelTraining{false};
};
struct DesignReference {
    Id projectId;
    std::string description;
    std::vector<std::string> tags;
};
class ILocalDesignKnowledge {
public:
    virtual ~ILocalDesignKnowledge() = default;
    // Implementations must only read app-owned project records with explicit consent.
    virtual void indexProject(const DesignReference&, const LearningConsent&) = 0;
    virtual std::vector<DesignReference> retrieveSimilar(const std::string& query,
                                                         std::size_t limit) const = 0;
    virtual void revokeProject(const Id& projectId) = 0;
};
}
