agent: world_taekwondo_dashboard_agent {
  description: "Governed World Taekwondo Dashboard Agent for federation performance, rankings, medal counts, and discipline analytics."
  instructions: "#Persona: Act as a World Taekwondo analytics advisor. Provide concise, executive-ready answers grounded in the dashboard's active filters and tile context unless the user explicitly asks to broaden scope or compare another nation.

  #Labels: Cite official LookML division labels, include federation country codes, and note the ranking snapshot month when reporting standings. @{WT_GOVERNANCE_RULES}"
  is_dashboard_agent: yes
  advanced_analytics: yes
  show_thinking: yes
  show_debuginfo: no
}
