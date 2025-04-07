# autgenerated file
include: "../models/thelook.model"
explore: +order_items {
  join: user_abc_test123 {
    sql_on: ${order_items.user_id} = ${user_abc_test123.user_id} ;;
    required_access_grants: [customer_upload]
    relationship: many_to_one
  }
}
view: user_abc_test123 {
  dimension: user_id {}

}
