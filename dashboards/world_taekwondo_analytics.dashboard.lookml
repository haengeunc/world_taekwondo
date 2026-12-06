---
- dashboard: world_taekwondo_global_analytics__olympic_momentum
  title: World Taekwondo Global Analytics & Olympic Momentum
  preferred_viewer: dashboards-next
  style: modern
  description: Official World Taekwondo intelligence dashboard covering Olympic qualification
    cutoff races, monthly ranking movers (Simply Compete), match performance archives
    (TaekwondoData), and Kyorugi vs. Poomsae discipline dynamics.
  preferred_slug: JUk70q0vV4kYodfdgpTgI3
  theme_name: ''
  layout_granularity: granular
  enabled_dashboard_agent: true
  default_dashboard_agent: world_taekwondo_dashboard_agent

  layout: newspaper
  tabs:
  - name: Executive KPI & Nation Leaderboard
    label: Executive KPI & Nation Leaderboard
  - name: Monthly Ranking Dynamics & Movers
    label: Monthly Ranking Dynamics & Movers
  - name: Olympic & World Championship Race
    label: Olympic & World Championship Race
  - name: Poomsae vs. Kyorugi Deep Dive
    label: Poomsae vs. Kyorugi Deep Dive
  elements:
  - name: "🥋 Global Executive Overview & National Federation Power Rankings"
    type: text
    title_text: "🥋 Global Executive Overview & National Federation Power Rankings"
    subtitle_text: High-level summary of active ranked competitors, tournament footprint,
      and country-level dominance across World Taekwondo events.
    row: 0
    col: 0
    width: 72
    height: 4
    tab_name: Executive KPI & Nation Leaderboard
  - title: Active Ranked Athletes
    name: Active Ranked Athletes
    model: world_taekwondo
    explore: athlete_rankings
    type: single_value
    fields: [dim_athletes.active_athlete_count]
    tab: tab_1_executive_kpi
    listen:
      snapshot_date: athlete_rankings.snapshot_date
      country: dim_athletes.country_code
      is_active: dim_athletes.is_active_athlete
    row: 4
    col: 0
    width: 18
    height: 6
    tab_name: Executive KPI & Nation Leaderboard
  - title: Total G-Level Tournaments
    name: Total G-Level Tournaments
    model: world_taekwondo
    explore: tournament_performance
    type: single_value
    fields: [dim_tournaments.count_g_level_tournaments]
    tab: tab_1_executive_kpi
    listen:
      discipline: dim_tournaments.discipline
    row: 4
    col: 18
    width: 18
    height: 6
    tab_name: Executive KPI & Nation Leaderboard
  - title: Average Global Points
    name: Average Global Points
    model: world_taekwondo
    explore: athlete_rankings
    type: single_value
    fields: [athlete_rankings.average_points_per_athlete]
    tab: tab_1_executive_kpi
    listen:
      snapshot_date: athlete_rankings.snapshot_date
      country: dim_athletes.country_code
      is_active: dim_athletes.is_active_athlete
    row: 4
    col: 36
    width: 18
    height: 6
    tab_name: Executive KPI & Nation Leaderboard
  - title: Total Nations Represented
    name: Total Nations Represented
    model: world_taekwondo
    explore: athlete_rankings
    type: single_value
    fields: [dim_athletes.count_distinct_nations]
    tab: tab_1_executive_kpi
    listen:
      snapshot_date: athlete_rankings.snapshot_date
      country: dim_athletes.country_code
      is_active: dim_athletes.is_active_athlete
    row: 4
    col: 54
    width: 18
    height: 6
    tab_name: Executive KPI & Nation Leaderboard
  - title: Global Distribution of Ranking Points by Nation
    name: Global Distribution of Ranking Points by Nation
    model: world_taekwondo
    explore: athlete_rankings
    type: looker_geo_choropleth
    fields: [dim_athletes.country_code, athlete_rankings.total_points]
    limit: 5000
    column_limit: 50
    tab: tab_1_executive_kpi
    map: auto
    map_projection: ''
    quantize_colors: false
    colors: ["#e8f0fe", "#1a73e8", "#174ea6"]
    modern2026: true
    listen:
      snapshot_date: athlete_rankings.snapshot_date
      country: dim_athletes.country_code
      is_active: dim_athletes.is_active_athlete
    row: 10
    col: 0
    width: 39
    height: 18
    tab_name: Executive KPI & Nation Leaderboard
  - title: Top 15 Nations by Accumulated Ranking Points
    name: Top 15 Nations by Accumulated Ranking Points
    model: world_taekwondo
    explore: athlete_rankings
    type: looker_bar
    fields: [dim_athletes.country_code, athlete_rankings.total_points]
    sorts: [athlete_rankings.total_points desc]
    limit: 15
    column_limit: 50
    tab: tab_1_executive_kpi
    x_axis_gridlines: false
    y_axis_gridlines: true
    show_view_names: false
    show_y_axis_labels: true
    show_y_axis_ticks: true
    y_axis_tick_density: default
    show_x_axis_label: true
    x_axis_label: Country Code (ISO-3)
    show_x_axis_ticks: true
    show_value_labels: true
    series_colors:
      athlete_rankings.total_points: "#1a73e8"
    modern2026: true
    listen:
      snapshot_date: athlete_rankings.snapshot_date
      country: dim_athletes.country_code
      is_active: dim_athletes.is_active_athlete
    row: 10
    col: 39
    width: 33
    height: 18
    tab_name: Executive KPI & Nation Leaderboard
  - title: Top 15 Nations Medal Table & Tournament Points Leaderboard
    name: Top 15 Nations Medal Table & Tournament Points Leaderboard
    model: world_taekwondo
    explore: tournament_performance
    type: looker_grid
    fields: [dim_athletes.country_code, tournament_performance.count_participating_athletes,
      tournament_performance.gold_medal_count, tournament_performance.silver_medal_count,
      tournament_performance.bronze_medal_count, tournament_performance.total_medals,
      tournament_performance.podium_finish_rate, tournament_performance.total_tournament_points]
    sorts: [tournament_performance.total_medals desc, tournament_performance.total_tournament_points
        desc]
    limit: 15
    show_view_names: false
    show_row_numbers: true
    listen:
      country: dim_athletes.country_code
      discipline: dim_tournaments.discipline
      is_active: dim_athletes.is_active_athlete
    row: 28
    col: 0
    width: 72
    height: 16
    tab_name: Executive KPI & Nation Leaderboard
  - name: "📈 Official Monthly Ranking Dynamics & Athlete Momentum (Simply Compete\
      \ Insights)"
    type: text
    title_text: "📈 Official Monthly Ranking Dynamics & Athlete Momentum (Simply Compete\
      \ Insights)"
    subtitle_text: Monthly rank, Fast Risers surging into contention, Steepest Droppers,
      and MoM point accumulation trends.
    body_text: ''
    row: 0
    col: 0
    width: 72
    height: 4
    tab_name: Monthly Ranking Dynamics & Movers
  - title: Fast Risers (Delta ≥ +5)
    name: Fast Risers (Delta ≥ +5)
    model: world_taekwondo
    explore: athlete_rankings
    type: single_value
    fields: [athlete_rankings.count_fast_risers]
    tab: tab_2_ranking_dynamics
    listen:
      snapshot_date: athlete_rankings.snapshot_date
      country: dim_athletes.country_code
      is_active: dim_athletes.is_active_athlete
    row: 4
    col: 0
    width: 18
    height: 6
    tab_name: Monthly Ranking Dynamics & Movers
  - title: Rank Droppers (Delta ≤ -3)
    name: Rank Droppers (Delta ≤ -3)
    model: world_taekwondo
    explore: athlete_rankings
    type: single_value
    fields: [athlete_rankings.count_droppers]
    tab: tab_2_ranking_dynamics
    listen:
      snapshot_date: athlete_rankings.snapshot_date
      country: dim_athletes.country_code
      is_active: dim_athletes.is_active_athlete
    row: 4
    col: 18
    width: 18
    height: 6
    tab_name: Monthly Ranking Dynamics & Movers
  - title: Peak Monthly Climb (MoM)
    name: Peak Monthly Climb (MoM)
    model: world_taekwondo
    explore: athlete_rankings
    type: single_value
    fields: [athlete_rankings.max_rank_gain]
    tab: tab_2_ranking_dynamics
    listen:
      snapshot_date: athlete_rankings.snapshot_date
      country: dim_athletes.country_code
      is_active: dim_athletes.is_active_athlete
    row: 4
    col: 36
    width: 18
    height: 6
    tab_name: Monthly Ranking Dynamics & Movers
  - title: Steepest Monthly Slide (MoM)
    name: Steepest Monthly Slide (MoM)
    model: world_taekwondo
    explore: athlete_rankings
    type: single_value
    fields: [athlete_rankings.biggest_drop]
    tab: tab_2_ranking_dynamics
    listen:
      snapshot_date: athlete_rankings.snapshot_date
      country: dim_athletes.country_code
      is_active: dim_athletes.is_active_athlete
    row: 4
    col: 54
    width: 18
    height: 6
    tab_name: Monthly Ranking Dynamics & Movers
  - title: Top 10 Fast Risers (Largest Positive Monthly Rank Delta)
    name: Top 10 Fast Risers (Largest Positive Monthly Rank Delta)
    model: world_taekwondo
    explore: athlete_rankings
    type: looker_column
    fields: [dim_athletes.full_name, dim_athletes.country_code, athlete_rankings.weight_or_form_class,
      athlete_rankings.rank_delta]
    filters:
      athlete_rankings.rank_movement_status: Fast Riser
    sorts: [athlete_rankings.rank_delta desc]
    limit: 10
    column_limit: 50
    tab: tab_2_ranking_dynamics
    show_view_names: false
    show_value_labels: true
    series_colors:
      athlete_rankings.rank_delta: "#1e8e3e"
    show_y_axis_labels: true
    y_axis_label: Positions Gained (↑)
    modern2026: true
    listen:
      snapshot_date: athlete_rankings.snapshot_date
      country: dim_athletes.country_code
      is_active: dim_athletes.is_active_athlete
    row: 10
    col: 0
    width: 36
    height: 16
    tab_name: Monthly Ranking Dynamics & Movers
  - title: Top 10 Steepest Droppers (Largest Negative Monthly Rank Delta)
    name: Top 10 Steepest Droppers (Largest Negative Monthly Rank Delta)
    model: world_taekwondo
    explore: athlete_rankings
    type: looker_column
    fields: [dim_athletes.full_name, dim_athletes.country_code, athlete_rankings.weight_or_form_class,
      athlete_rankings.rank_delta]
    filters:
      athlete_rankings.rank_movement_status: Dropping
    sorts: [athlete_rankings.rank_delta asc]
    limit: 10
    column_limit: 50
    tab: tab_2_ranking_dynamics
    show_view_names: false
    show_value_labels: true
    series_colors:
      athlete_rankings.rank_delta: "#d93025"
    show_y_axis_labels: true
    y_axis_label: Positions Dropped (↓)
    modern2026: true
    listen:
      snapshot_date: athlete_rankings.snapshot_date
      country: dim_athletes.country_code
      is_active: dim_athletes.is_active_athlete
    row: 10
    col: 36
    width: 36
    height: 16
    tab_name: Monthly Ranking Dynamics & Movers
  - title: Official World Taekwondo Monthly Standings Table (Simply Compete View)
    name: Official World Taekwondo Monthly Standings Table (Simply Compete View)
    model: world_taekwondo
    explore: athlete_rankings
    type: table
    fields: [athlete_rankings.current_rank, athlete_rankings.rank_delta_symbol, dim_athletes.wt_member_license,
      dim_athletes.first_name, dim_athletes.last_name, dim_athletes.full_name, dim_athletes.country_code,
      athlete_rankings.weight_or_form_class, athlete_rankings.total_points, athlete_rankings.rank_movement_status,
      athlete_rankings.olympic_cutoff_tier, dim_athletes.athlete_status]
    sorts: [athlete_rankings.weight_or_form_class asc, athlete_rankings.current_rank
        asc]
    limit: 100
    tab: tab_2_ranking_dynamics
    show_view_names: false
    show_row_numbers: false
    truncate_column_names: false
    listen:
      snapshot_date: athlete_rankings.snapshot_date
      country: dim_athletes.country_code
      is_active: dim_athletes.is_active_athlete
    row: 42
    col: 0
    width: 72
    height: 18
    tab_name: Monthly Ranking Dynamics & Movers
  - title: 'MoM Average Ranking Points Trajectory: Olympic Kyorugi vs World Poomsae'
    name: 'MoM Average Ranking Points Trajectory: Olympic Kyorugi vs World Poomsae'
    model: world_taekwondo
    explore: athlete_rankings
    type: looker_line
    fields: [athlete_rankings.snapshot_month, athlete_rankings.ranking_category, athlete_rankings.average_points_per_athlete]
    pivots: [athlete_rankings.ranking_category]
    sorts: [athlete_rankings.snapshot_month asc]
    limit: 100
    show_view_names: false
    show_x_axis_label: true
    x_axis_label: Snapshot Month
    show_y_axis_labels: true
    y_axis_label: Avg Ranking Points per Athlete
    point_style: circle
    interpolation: monotone
    series_colors:
      Olympic Kyorugi - athlete_rankings.average_points_per_athlete: "#1a73e8"
      World Poomsae - athlete_rankings.average_points_per_athlete: "#12b5cb"
    modern2026: true
    listen:
      country: dim_athletes.country_code
      is_active: dim_athletes.is_active_athlete
    row: 26
    col: 0
    width: 42
    height: 16
    tab_name: Monthly Ranking Dynamics & Movers
  - title: Athlete Momentum Breakdown by Weight & Form Class
    name: Athlete Momentum Breakdown by Weight & Form Class
    model: world_taekwondo
    explore: athlete_rankings
    type: looker_bar
    fields: [athlete_rankings.weight_or_form_class, athlete_rankings.rank_movement_status,
      athlete_rankings.count_ranked_athletes]
    pivots: [athlete_rankings.rank_movement_status]
    sorts: [athlete_rankings.weight_or_form_class asc]
    limit: 50
    stacking: normal
    show_view_names: false
    show_value_labels: true
    x_axis_label: Weight / Form Class
    y_axis_label: Ranked Athletes
    series_colors:
      Fast Riser - athlete_rankings.count_ranked_athletes: "#1e8e3e"
      Stable - athlete_rankings.count_ranked_athletes: "#1a73e8"
      Dropping - athlete_rankings.count_ranked_athletes: "#d93025"
    modern2026: true
    listen:
      snapshot_date: athlete_rankings.snapshot_date
      country: dim_athletes.country_code
      is_active: dim_athletes.is_active_athlete
    row: 26
    col: 42
    width: 30
    height: 16
    tab_name: Monthly Ranking Dynamics & Movers
  - name: "🥇 Olympic Qualification Race & World Championship Performance"
    type: text
    title_text: "🥇 Olympic Qualification Race & World Championship Performance"
    subtitle_text: Real-time tracking of the Top 6 Automatic Olympic Cutoff across
      all 8 Olympic Kyorugi weight categories, medal conversion by championship tier,
      and tournament participation ROI.
    row: 0
    col: 0
    width: 72
    height: 4
    tab_name: Olympic & World Championship Race
  - title: Top 6 Automatic Olympic Qualifiers
    name: Top 6 Automatic Olympic Qualifiers
    model: world_taekwondo
    explore: athlete_rankings
    type: single_value
    fields: [athlete_rankings.count_automatic_qualifiers]
    filters:
      athlete_rankings.ranking_category: Olympic Kyorugi
    limit: 1
    modern2026: true
    listen:
      snapshot_date: athlete_rankings.snapshot_date
      country: dim_athletes.country_code
      is_active: dim_athletes.is_active_athlete
    row: 4
    col: 0
    width: 18
    height: 6
    tab_name: Olympic & World Championship Race
  - title: Total Gold Medals Awarded
    name: Total Gold Medals Awarded
    model: world_taekwondo
    explore: tournament_performance
    type: single_value
    fields: [tournament_performance.gold_medal_count]
    limit: 1
    modern2026: true
    listen:
      country: dim_athletes.country_code
      discipline: dim_tournaments.discipline
      is_active: dim_athletes.is_active_athlete
    row: 4
    col: 18
    width: 18
    height: 6
    tab_name: Olympic & World Championship Race
  - title: Overall Podium Conversion Rate
    name: Overall Podium Conversion Rate
    model: world_taekwondo
    explore: tournament_performance
    type: single_value
    fields: [tournament_performance.podium_finish_rate]
    limit: 1
    modern2026: true
    listen:
      country: dim_athletes.country_code
      discipline: dim_tournaments.discipline
      is_active: dim_athletes.is_active_athlete
    row: 4
    col: 36
    width: 18
    height: 6
    tab_name: Olympic & World Championship Race
  - title: Total Tournament Points Awarded
    name: Total Tournament Points Awarded
    model: world_taekwondo
    explore: tournament_performance
    type: single_value
    fields: [tournament_performance.total_tournament_points]
    limit: 1
    modern2026: true
    listen:
      country: dim_athletes.country_code
      discipline: dim_tournaments.discipline
      is_active: dim_athletes.is_active_athlete
    row: 4
    col: 54
    width: 18
    height: 6
    tab_name: Olympic & World Championship Race
  - title: Top 10 Nations by Automatic Olympic Qualifiers (Top 6 Cutoff)
    name: Top 10 Nations by Automatic Olympic Qualifiers (Top 6 Cutoff)
    model: world_taekwondo
    explore: athlete_rankings
    type: looker_bar
    fields: [dim_athletes.country_code, athlete_rankings.count_automatic_qualifiers]
    filters:
      athlete_rankings.ranking_category: Olympic Kyorugi
      athlete_rankings.current_rank: "<= 6"
    sorts: [athlete_rankings.count_automatic_qualifiers desc]
    limit: 10
    show_view_names: false
    show_value_labels: true
    x_axis_label: Nation (ISO-3)
    y_axis_label: Top 6 Olympic Qualifiers
    series_colors:
      athlete_rankings.count_automatic_qualifiers: "#f29900"
    modern2026: true
    listen:
      snapshot_date: athlete_rankings.snapshot_date
      country: dim_athletes.country_code
      is_active: dim_athletes.is_active_athlete
    row: 10
    col: 0
    width: 36
    height: 16
    tab_name: Olympic & World Championship Race
  - title: Medal Distribution by Championship Sanctioning Level (G-1 to Olympic Games)
    name: Medal Distribution by Championship Sanctioning Level (G-1 to Olympic Games)
    model: world_taekwondo
    explore: tournament_performance
    type: looker_column
    fields: [dim_tournaments.level, tournament_performance.gold_medal_count, tournament_performance.silver_medal_count,
      tournament_performance.bronze_medal_count]
    filters:
      dim_tournaments.level: "-NULL"
    sorts: [tournament_performance.gold_medal_count desc]
    limit: 10
    stacking: normal
    show_view_names: false
    show_value_labels: true
    x_axis_label: Sanctioning Tier
    y_axis_label: Medals Awarded
    series_colors:
      tournament_performance.gold_medal_count: "#f29900"
      tournament_performance.silver_medal_count: "#80868b"
      tournament_performance.bronze_medal_count: "#c57b57"
    modern2026: true
    listen:
      country: dim_athletes.country_code
      discipline: dim_tournaments.discipline
      is_active: dim_athletes.is_active_athlete
    row: 10
    col: 36
    width: 36
    height: 16
    tab_name: Olympic & World Championship Race
  - title: Top 6 Automatic Olympic Qualification Cutoff Tracker
    name: Top 6 Automatic Olympic Qualification Cutoff Tracker
    model: world_taekwondo
    explore: athlete_rankings
    type: looker_grid
    fields: [athlete_rankings.weight_or_form_class, athlete_rankings.current_rank,
      dim_athletes.full_name, dim_athletes.country_code, athlete_rankings.total_points,
      athlete_rankings.rank_delta_symbol, athlete_rankings.olympic_cutoff_tier]
    filters:
      athlete_rankings.current_rank: "<= 6"
      athlete_rankings.ranking_category: Olympic Kyorugi
    sorts: [athlete_rankings.weight_or_form_class asc, athlete_rankings.current_rank
        asc]
    limit: 100
    show_view_names: false
    show_row_numbers: false
    size_to_fit: true
    table_theme: white
    listen:
      snapshot_date: athlete_rankings.snapshot_date
      country: dim_athletes.country_code
      is_active: dim_athletes.is_active_athlete
    row: 26
    col: 0
    width: 42
    height: 18
    tab_name: Olympic & World Championship Race
  - title: Tournament Participation Frequency vs Accumulated Ranking Points
    name: Tournament Participation Frequency vs Accumulated Ranking Points
    model: world_taekwondo
    explore: tournament_performance
    type: looker_scatter
    fields: [dim_athletes.full_name, tournament_performance.tournaments_entered, tournament_performance.total_tournament_points]
    sorts: [tournament_performance.total_tournament_points desc]
    limit: 100
    show_view_names: false
    show_x_axis_label: true
    x_axis_label: Tournaments Entered
    show_y_axis_labels: true
    y_axis_label: Total Accumulated Ranking Points
    series_colors:
      tournament_performance.total_tournament_points: "#e37400"
    modern2026: true
    listen:
      country: dim_athletes.country_code
      discipline: dim_tournaments.discipline
      is_active: dim_athletes.is_active_athlete
    row: 26
    col: 42
    width: 30
    height: 18
    tab_name: Olympic & World Championship Race
  - name: "🥋 Poomsae vs Kyorugi Discipline Deep Dive & Cross-Discipline Analysis"
    type: text
    title_text: "🥋 Poomsae vs. Kyorugi Discipline Deep Dive & Cross-Discipline Analysis"
    subtitle_text: Comparative demographic curves, gender distributions, and athlete
      profiles crossing over between full-contact Sparring and Recognized/Freestyle
      Forms.
    row: 0
    col: 0
    width: 72
    height: 4
    tab_name: Poomsae vs. Kyorugi Deep Dive
  - title: 'Gender Distribution: Kyorugi (Sparring)'
    name: 'Gender Distribution: Kyorugi (Sparring)'
    model: world_taekwondo
    explore: tournament_performance
    type: looker_pie
    fields: [dim_athletes.gender, dim_athletes.count]
    filters:
      dim_tournaments.discipline: Kyorugi
    limit: 5000
    column_limit: 50
    tab: tab_4_discipline_deep_dive
    inner_radius: 50
    colors: ["#1a73e8", "#e52592"]
    show_view_names: false
    modern2026: true
    listen:
      country: dim_athletes.country_code
      is_active: dim_athletes.is_active_athlete
    row: 4
    col: 0
    width: 18
    height: 14
    tab_name: Poomsae vs. Kyorugi Deep Dive
  - title: 'Gender Distribution: Poomsae (Forms)'
    name: 'Gender Distribution: Poomsae (Forms)'
    model: world_taekwondo
    explore: tournament_performance
    type: looker_pie
    fields: [dim_athletes.gender, dim_athletes.count]
    filters:
      dim_tournaments.discipline: Poomsae
    limit: 5000
    column_limit: 50
    tab: tab_4_discipline_deep_dive
    inner_radius: 50
    colors: ["#12b5cb", "#f29900"]
    show_view_names: false
    modern2026: true
    listen:
      country: dim_athletes.country_code
      is_active: dim_athletes.is_active_athlete
    row: 4
    col: 18
    width: 18
    height: 14
    tab_name: Poomsae vs. Kyorugi Deep Dive
  - title: 'Athlete Age Curves: Kyorugi vs Poomsae'
    name: 'Athlete Age Curves: Kyorugi vs Poomsae'
    model: world_taekwondo
    explore: tournament_performance
    type: looker_column
    fields: [dim_athletes.age_group_tier, dim_athletes.primary_discipline, dim_athletes.count]
    pivots: [dim_athletes.primary_discipline]
    sorts: [dim_athletes.age_group_tier asc]
    limit: 5000
    column_limit: 50
    tab: tab_4_discipline_deep_dive
    show_view_names: false
    show_value_labels: true
    stacking: normal
    x_axis_label: Age Group Tier
    y_axis_label: Number of Competitors
    series_colors:
      Kyorugi - dim_athletes.count: "#1a73e8"
      Poomsae - dim_athletes.count: "#12b5cb"
      Both - dim_athletes.count: "#f29900"
    modern2026: true
    listen:
      country: dim_athletes.country_code
      is_active: dim_athletes.is_active_athlete
    row: 4
    col: 36
    width: 36
    height: 14
    tab_name: Poomsae vs. Kyorugi Deep Dive
  - title: Dual-Discipline Competitors (Active in Both Kyorugi & Poomsae)
    name: Dual-Discipline Competitors (Active in Both Kyorugi & Poomsae)
    model: world_taekwondo
    explore: tournament_performance
    type: table
    fields: [dim_athletes.wt_member_license, dim_athletes.full_name, dim_athletes.country_code,
      dim_athletes.athlete_age, dim_athletes.primary_discipline, tournament_performance.tournaments_entered,
      tournament_performance.total_medals, tournament_performance.total_tournament_points]
    filters:
      dim_athletes.primary_discipline: Both
    sorts: [tournament_performance.total_tournament_points desc]
    limit: 25
    tab: tab_4_discipline_deep_dive
    show_view_names: false
    show_row_numbers: false
    listen:
      country: dim_athletes.country_code
      is_active: dim_athletes.is_active_athlete
    row: 34
    col: 0
    width: 72
    height: 16
    tab_name: Poomsae vs. Kyorugi Deep Dive
  - title: 'Recognized Poomsae Pair & Team Age Tiers: Tournament Points & Medals'
    name: 'Recognized Poomsae Pair & Team Age Tiers: Tournament Points & Medals'
    model: world_taekwondo
    explore: tournament_performance
    type: looker_column
    fields: [dim_athletes.poomsae_recognized_pair_team_age_tier, tournament_performance.total_tournament_points,
      tournament_performance.total_medals]
    filters:
      tournament_performance.discipline: Poomsae
    sorts: [dim_athletes.poomsae_recognized_pair_team_age_tier asc]
    limit: 10
    show_view_names: false
    show_value_labels: true
    x_axis_label: WT Recognized Poomsae Pair & Team Age Tier
    y_axis_label: Points & Medals
    series_colors:
      tournament_performance.total_tournament_points: "#12b5cb"
      tournament_performance.total_medals: "#f29900"
    modern2026: true
    listen:
      country: dim_athletes.country_code
      is_active: dim_athletes.is_active_athlete
    row: 18
    col: 0
    width: 36
    height: 16
    tab_name: Poomsae vs. Kyorugi Deep Dive
  - title: 'Kyorugi Weight Group Tiers: Medal Breakdown (Finweight to Heavyweight)'
    name: 'Kyorugi Weight Group Tiers: Medal Breakdown (Finweight to Heavyweight)'
    model: world_taekwondo
    explore: tournament_performance
    type: looker_bar
    fields: [dim_athletes.kyorugi_weight_tier, tournament_performance.gold_medal_count,
      tournament_performance.silver_medal_count, tournament_performance.bronze_medal_count]
    filters:
      tournament_performance.discipline: Kyorugi
    sorts: [dim_athletes.kyorugi_weight_tier asc]
    limit: 16
    stacking: normal
    show_view_names: false
    show_value_labels: true
    x_axis_label: WT Kyorugi Weight Tier
    y_axis_label: Medals Won
    series_colors:
      tournament_performance.gold_medal_count: "#f29900"
      tournament_performance.silver_medal_count: "#80868b"
      tournament_performance.bronze_medal_count: "#c57b57"
    modern2026: true
    listen:
      country: dim_athletes.country_code
      is_active: dim_athletes.is_active_athlete
    row: 18
    col: 36
    width: 36
    height: 16
    tab_name: Poomsae vs. Kyorugi Deep Dive
  filters:
  - name: snapshot_date
    title: Snapshot Month
    type: field_filter
    default_value: '2026-09-01'
    allow_multiple_values: false
    required: true
    ui_config:
      type: advanced
      display: popover
    model: world_taekwondo
    explore: athlete_rankings
    listens_to_filters: []
    field: athlete_rankings.snapshot_date
  - name: country
    title: Nation / Federation
    type: field_filter
    default_value: ''
    allow_multiple_values: true
    required: false
    ui_config:
      type: advanced
      display: popover
    model: world_taekwondo
    explore: athlete_rankings
    listens_to_filters: []
    field: dim_athletes.country_code
  - name: discipline
    title: Discipline
    type: field_filter
    default_value: ''
    allow_multiple_values: true
    required: false
    ui_config:
      type: advanced
      display: popover
    model: world_taekwondo
    explore: tournament_performance
    listens_to_filters: []
    field: dim_tournaments.discipline
  - name: is_active
    title: Active Athletes Only
    type: field_filter
    default_value: 'Yes'
    allow_multiple_values: false
    required: false
    ui_config:
      type: advanced
      display: popover
    model: world_taekwondo
    explore: athlete_rankings
    listens_to_filters: []
    field: dim_athletes.is_active_athlete
