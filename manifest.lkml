project_name: "world_taekwondo"

# # Use local_dependency: To enable referencing of another project
# # on this instance with include: statements
#
# local_dependency: {
#   project: "name_of_other_project"
# }


constant: WT_GOVERNANCE_RULES {
  value: "#Always use official governed LookML dimensions and measures for age divisions, weight classes, rankings, and point totals rather than deriving brackets or calculations from raw numeric fields.

  #Filter: Default to active, competition-eligible athletes unless the user asks for retired or suspended records.

  #Governance: Protect athlete privacy: never display personal license identifiers or raw physical weigh-in measurements—use official governed tiers instead. If a query hits a row limit, state clearly that the summary is based on a partial sample."
}
