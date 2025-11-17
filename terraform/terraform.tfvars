resource_group_name = "{{ values.resource_group_name | hcl:dump }}"
location = "{{ values.location | hcl:dump }}"
app_service_plan_name = "{{ values.app_service_plan_name | hcl:dump }}"
app_service_name = "{{ values.app_service_name | hcl:dump }}"