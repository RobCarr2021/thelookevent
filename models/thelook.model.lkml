# autgenerated file


access_grant: customer_upload {
  user_attribute: looker_user_id
  allowed_values: ["1280"]
}

explore: +order_items {
  join: user_abc_test123 {
    sql_on: ${order_items.user_id} = ${user_abc_test123.user_id} ;;
    required_access_grants: [customer_upload]
  }
}
view: user_abc_test123 {
  dimension: user_id {}
}
