# autgenerated file
include: "../models/thelook.model"
access_grant: customer_upload_user_abc_test123 {
  user_attribute: id
  allowed_values: ["1280", "1261"]
}
explore: +order_items {
  join: user_abc_test123 {
    sql_on: ${order_items.user_id} = ${user_abc_test123.user_id} ;;
    required_access_grants: [customer_upload_user_abc_test123]
    relationship: many_to_one
  }
}
view: user_abc_test123 {
  sql_table_name: user_abc_test123 ;;
  dimension: user_id {primary_key: yes sql: ${TABLE}.user_id ;;}
}
