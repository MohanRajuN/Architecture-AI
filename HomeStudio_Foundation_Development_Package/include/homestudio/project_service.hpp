#pragma once
#include "homestudio/types.hpp"
#include <filesystem>
#include <memory>
#include <string>
#include <vector>

namespace homestudio {
struct ProjectSummary { Id id; std::string name; std::string updatedUtc; };
struct ProjectCreateRequest {
    std::string name;
    UnitSystem units{UnitSystem::Metric};
    std::filesystem::path appOwnedRelativePath;
};
class IProjectRepository {
public:
    virtual ~IProjectRepository() = default;
    virtual Id create(const ProjectCreateRequest&) = 0;
    virtual std::vector<ProjectSummary> list() const = 0;
    virtual bool erase(const Id&) = 0;
};
class IProjectService {
public:
    virtual ~IProjectService() = default;
    virtual Id createProject(const ProjectCreateRequest&) = 0;
    virtual std::vector<ProjectSummary> recentProjects(std::size_t limit) const = 0;
    virtual void saveCheckpoint(const Id& projectId) = 0;
};
}
