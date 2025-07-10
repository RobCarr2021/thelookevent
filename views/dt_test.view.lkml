
view: dt_test {
  derived_table: {
    sql: SELECT
          COUNT(*) AS order_items_count
      FROM looker-private-demo.ecomm.order_items  AS order_items
      WHERE {% condition date_filter %} created_at {% endcondition %}
      LIMIT 500 ;;
  }

  # measure: count {
  #   type: count
  #   drill_fields: [detail*]
  # }

  filter: date_filter {
    type: date
  }

  dimension: order_items_count {
    type: number
    sql: ${TABLE}.order_items_count ;;
  }

  measure: max_count {
    type: max
    sql: ${order_items_count} ;;
  }

  set: detail {
    fields: [
      order_items_count
    ]
  }
}
