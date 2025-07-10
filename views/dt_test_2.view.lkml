# If necessary, uncomment the line below to include explore_source.
# include: "thelook.model.lkml"

view: dt_test_2 {
  derived_table: {
    explore_source: order_items {
      bind_filters: {to_field:id from_field: order_items.id}
      column: count {}
      column: order_id {}
      # bind_all_filters: yes
    }
  }
  dimension: count {
    description: "Number of order items"
    type: number
  }
  dimension: order_id {
    primary_key: yes
    description: "Date and time the item was added to the order"
    type: number
  }

  measure: sum_count {
    type: sum
    sql: ${count} ;;
  }

}
