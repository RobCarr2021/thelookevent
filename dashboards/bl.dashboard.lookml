- dashboard: bl_overview
  title: BL Overview
  layout: newspaper
  preferred_viewer: dashboards-next
  description: ''
  preferred_slug: T8YcHEpy9fY9IOGpNLDCKB
  elements:
  - title: "$ Value over Time"
    name: "$ Value over Time"
    model: thelook
    explore: order_items
    type: looker_area
    fields: [order_items.created_date, order_items.total_gross_margin]
    fill_fields: [order_items.created_date]
    filters:
      products.category: Blazers & Jackets,Sweaters,Pants,Shorts,Fashion Hoodies &
        Sweatshirts,Accessories
      users.city: ''
      users.gender: ''
      distribution_centers.location: ''
    sorts: [order_items.created_date desc]
    limit: 500
    column_limit: 50
    x_axis_gridlines: false
    y_axis_gridlines: false
    show_view_names: true
    show_y_axis_labels: true
    show_y_axis_ticks: true
    y_axis_tick_density: default
    y_axis_tick_density_custom: 5
    show_x_axis_label: false
    show_x_axis_ticks: true
    y_axis_scale_mode: linear
    x_axis_reversed: false
    y_axis_reversed: false
    plot_size_by_field: false
    trellis: ''
    stacking: normal
    limit_displayed_rows: false
    legend_position: center
    point_style: none
    show_value_labels: false
    label_density: 25
    x_axis_scale: auto
    y_axis_combined: true
    show_null_points: true
    interpolation: monotone
    show_totals_labels: false
    show_silhouette: false
    totals_color: "#808080"
    color_application:
      collection_id: bl
      palette_id: bl-categorical-0
      options:
        steps: 5
    y_axes: [{label: Sales, orientation: left, series: [{axisId: order_items.total_gross_margin,
            id: order_items.total_gross_margin, name: Order Items Total Gross Margin}],
        showLabels: true, showValues: true, unpinAxis: false, tickDensity: default,
        type: linear}]
    y_axis_labels: ["# Order Items"]
    x_axis_zoom: true
    y_axis_zoom: true
    hide_legend: false
    colors: ["#64518A", "#8D7FB9", "#EA8A2F", "#F2B431", "#2DA5DE", "#57BEBE", "#7F7977",
      "#B2A898", "#494C52"]
    series_colors:
      order_items.total_gross_margin: "#5012d6"
    series_labels: {}
    x_axis_datetime_tick_count: 4
    advanced_vis_config: |-
      {
        "chart": {
          "backgroundColor": "rgba(0, 0, 0, 0)",
          "inverted": false,
          "style": {
            "fontFamily": "inherit",
            "fontSize": "12px"
          },
          "type": "area"
        },
        "series": [{
          "dashStyle": "Dash",
          "id": "order_items.total_gross_margin",
          "name": "Order Items <b>Total Gross Margin</b>",
          "type": "areaspline",
          "visible": true
        }],
        "xAxis": {
          "type": "datetime"
        },
        "yAxis": [{
          "type": "linear",
          plotBands: [{
            from: 150,
            to: 10000, // Adjust this as necessary for your data range
            color: '#87CEEB', // Grey color with some transparency
            label: {
              text: 'Target',
              style: {
                color: '#FFFFFF',
                fontSize: '18px'
              },
              verticalAlign: 'top',
              y: 30
            }
          }]
        }]
      }
    x_axis_datetime: true
    hide_points: true
    hidden_fields: []
    defaults_version: 1
    note_state: collapsed
    note_display: hover
    note_text: ''
    hidden_pivots: {}
    listen:
      Traffic Source: users.traffic_source
      Created Date: order_items.created_date
      Country: users.country
      State: users.state
    row: 4
    col: 0
    width: 12
    height: 7
  - title: Transactions by City (top 50)
    name: Transactions by City (top 50)
    model: thelook
    explore: order_items
    type: looker_column
    fields: [users.city, order_items.count, order_items.status]
    pivots: [order_items.status]
    sorts: [order_items.status, order_items.count desc 1]
    limit: 50
    column_limit: 50
    x_axis_gridlines: false
    y_axis_gridlines: true
    show_view_names: false
    show_y_axis_labels: true
    show_y_axis_ticks: true
    y_axis_tick_density: default
    y_axis_tick_density_custom: 5
    show_x_axis_label: true
    show_x_axis_ticks: true
    y_axis_scale_mode: linear
    x_axis_reversed: false
    y_axis_reversed: false
    plot_size_by_field: false
    trellis: ''
    stacking: normal
    limit_displayed_rows: false
    legend_position: center
    point_style: none
    show_value_labels: false
    label_density: 25
    x_axis_scale: auto
    y_axis_combined: true
    ordering: none
    show_null_labels: false
    show_totals_labels: false
    show_silhouette: false
    totals_color: "#808080"
    color_application:
      collection_id: bl
      palette_id: bl-categorical-0
      options:
        steps: 5
    y_axes: [{label: Transactions, orientation: left, series: [{axisId: Cancelled
              - order_items.count, id: Cancelled - order_items.count, name: Cancelled},
          {axisId: Complete - order_items.count, id: Complete - order_items.count,
            name: Complete}, {axisId: Processing - order_items.count, id: Processing
              - order_items.count, name: Processing}, {axisId: Returned - order_items.count,
            id: Returned - order_items.count, name: Returned}, {axisId: Shipped -
              order_items.count, id: Shipped - order_items.count, name: Shipped}],
        showLabels: true, showValues: true, unpinAxis: false, tickDensity: default,
        tickDensityCustom: 5, type: linear}]
    x_axis_zoom: true
    y_axis_zoom: true
    series_colors: {}
    advanced_vis_config: |-
      {
        "chart": {
          "backgroundColor": "rgba(0, 0, 0, 0)",
          "inverted": false,
          "style": {
            "fontFamily": "inherit",
            "fontSize": "12px"
          },
          "type": "column"
        },
        "series": [{
            "borderRadius": 5,
            "id": "Cancelled - order_items.count",
            "name": "Cancelled",
            "type": "column",
            "visible": true
          },
          {
            "borderRadius": 5,
            "id": "Complete - order_items.count",
            "name": "Complete",
            "type": "column",
            "visible": true
          },
          {
            "borderRadius": 5,
            "id": "Processing - order_items.count",
            "name": "Processing",
            "type": "column",
            "visible": true
          },
          {
            "borderRadius": 5,
            "id": "Returned - order_items.count",
            "name": "Returned",
            "type": "column",
            "visible": true
          },
          {
            "borderRadius": 5,
            "id": "Shipped - order_items.count",
            "name": "Shipped",
            "type": "column",
            "visible": true
          }
        ],
        "xAxis": {
          "type": "category",
          "gridLineWidth": 0
        }
      }
    defaults_version: 1
    hidden_pivots: {}
    listen:
      Created Date: order_items.created_date
      State: users.state
    row: 0
    col: 12
    width: 12
    height: 11
  - title: "$ by Category"
    name: "$ by Category"
    model: thelook
    explore: order_items
    type: looker_column
    fields: [order_items.total_sale_price, products.category]
    sorts: [order_items.total_sale_price desc 0]
    limit: 20
    column_limit: 50
    x_axis_gridlines: false
    y_axis_gridlines: true
    show_view_names: false
    show_y_axis_labels: true
    show_y_axis_ticks: true
    y_axis_tick_density: default
    y_axis_tick_density_custom: 5
    show_x_axis_label: true
    show_x_axis_ticks: true
    y_axis_scale_mode: linear
    x_axis_reversed: false
    y_axis_reversed: false
    plot_size_by_field: false
    trellis: ''
    stacking: ''
    limit_displayed_rows: false
    legend_position: center
    point_style: none
    show_value_labels: false
    label_density: 25
    x_axis_scale: auto
    y_axis_combined: true
    ordering: none
    show_null_labels: false
    show_totals_labels: false
    show_silhouette: false
    totals_color: "#808080"
    x_axis_zoom: true
    y_axis_zoom: true
    advanced_vis_config: |-
      {
        "chart": {
          "backgroundColor": "rgba(0, 0, 0, 0)",
          "inverted": false,
          "style": {
            "fontFamily": "inherit",
            "fontSize": "12px"
          },
          "type": "treemap"
        },
        "series": [
          {
            "name": "Total Sale Price",
            "color": "#1A73E8",
            "id": "order_items.total_sale_price",
            "type": "treemap",
            "visible": true
          }
        ],
        "xAxis": {
          "type": "category"
        },
        "yAxis": [
          {
            "type": "linear"
          }
        ]
      }
    defaults_version: 1
    listen:
      Created Date: order_items.created_date
      State: users.state
    row: 11
    col: 0
    width: 24
    height: 10
  - title: Comparison
    name: Comparison
    model: thelook
    explore: order_items
    type: single_value
    fields: [order_items.total_gross_margin, order_items.total_sale_price, order_items.count]
    limit: 500
    column_limit: 50
    custom_color_enabled: true
    show_single_value_title: true
    show_comparison: true
    comparison_type: progress_percentage
    comparison_reverse_colors: false
    show_comparison_label: true
    enable_conditional_formatting: false
    conditional_formatting_include_totals: false
    conditional_formatting_include_nulls: false
    single_value_title: Reconciliations
    comparison_label: Total Value
    hidden_fields: []
    hidden_points_if_no: []
    series_labels: {}
    show_view_names: true
    defaults_version: 1
    listen:
      Created Date: order_items.created_date
      State: users.state
    row: 0
    col: 0
    width: 12
    height: 4
  filters:
  - name: Created Date
    title: Created Date
    type: field_filter
    default_value: 90 days
    allow_multiple_values: true
    required: false
    ui_config:
      type: relative_timeframes
      display: inline
    model: thelook
    explore: order_items
    listens_to_filters: []
    field: order_items.created_date
  - name: Traffic Source
    title: Traffic Source
    type: field_filter
    default_value: ''
    allow_multiple_values: true
    required: false
    ui_config:
      type: advanced
      display: popover
    model: thelook
    explore: order_items
    listens_to_filters: []
    field: users.traffic_source
  - name: Country
    title: Country
    type: field_filter
    default_value: ''
    allow_multiple_values: true
    required: false
    ui_config:
      type: advanced
      display: popover
    model: thelook
    explore: order_items
    listens_to_filters: []
    field: users.country
  - name: State
    title: State
    type: field_filter
    default_value: ''
    allow_multiple_values: true
    required: false
    ui_config:
      type: advanced
      display: popover
    model: thelook
    explore: order_items
    listens_to_filters: []
    field: users.state
