# Python expressions appended to buildbot-master's `configurators` list.
# Shared with checks/buildbot-discovery-cadence, which evaluates them.
{ githubProjectsRefreshInterval, protectCiData }:
[
  "GithubProjectsRefreshConfigurator(${toString githubProjectsRefreshInterval})"
  "PrivateCiDataAuthzConfigurator(${if protectCiData then "True" else "False"})"
]
