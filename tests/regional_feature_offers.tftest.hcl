mock_provider "juju" {}

variables {
  enable-images-sync           = true
  enable-validation            = true
  enable-telemetry             = true
  is-secondary-region          = true
  external-ovsdb-cms-offer-url = "admin/network.ovsdb-cms"
}

run "absent_offer" {
  command = plan
  plan_options {
    target = [
      juju_integration.ceilometer-to-keystone-external,
      juju_integration.openstack-exporter-to-keystone-external,
      juju_integration.tempest-to-keystone-external,
      juju_integration.ceilometer-to-keystone-cacert-external,
      juju_integration.openstack-exporter-to-keystone-cacert-external,
      juju_integration.tempest-to-keystone-cacert-external,
      juju_application.images-sync,
      juju_integration.images-sync-to-keystone-external,
      juju_integration.images-sync-to-keystone-cacert-external,
    ]
  }
  assert {
    condition = (
      length(juju_integration.ceilometer-to-keystone-external) == 0 &&
      length(juju_integration.openstack-exporter-to-keystone-external) == 0 &&
      length(juju_integration.tempest-to-keystone-external) == 0 &&
      length(juju_integration.ceilometer-to-keystone-cacert-external) == 0 &&
      length(juju_integration.openstack-exporter-to-keystone-cacert-external) == 0 &&
      length(juju_integration.tempest-to-keystone-cacert-external) == 0 &&
      length(juju_application.images-sync) == 1 &&
      length(juju_integration.images-sync-to-keystone-external) == 0 &&
      length(juju_integration.images-sync-to-keystone-cacert-external) == 0
    )
    error_message = "Only relations with their corresponding offer URL should be planned."
  }
}

run "credentials_offer" {
  command = plan
  variables {
    external-keystone-offer-url = "admin/identity.keystone"
  }
  plan_options {
    target = [
      juju_integration.ceilometer-to-keystone-external,
      juju_integration.openstack-exporter-to-keystone-external,
      juju_integration.tempest-to-keystone-external,
      juju_integration.ceilometer-to-keystone-cacert-external,
      juju_integration.openstack-exporter-to-keystone-cacert-external,
      juju_integration.tempest-to-keystone-cacert-external,
      juju_application.images-sync,
      juju_integration.images-sync-to-keystone-external,
      juju_integration.images-sync-to-keystone-cacert-external,
    ]
  }
  assert {
    condition = (
      length(juju_integration.ceilometer-to-keystone-external) == 1 &&
      length(juju_integration.openstack-exporter-to-keystone-external) == 0 &&
      length(juju_integration.tempest-to-keystone-external) == 0 &&
      length(juju_integration.ceilometer-to-keystone-cacert-external) == 0 &&
      length(juju_integration.openstack-exporter-to-keystone-cacert-external) == 0 &&
      length(juju_integration.tempest-to-keystone-cacert-external) == 0 &&
      length(juju_application.images-sync) == 1 &&
      length(juju_integration.images-sync-to-keystone-external) == 0 &&
      length(juju_integration.images-sync-to-keystone-cacert-external) == 0
    )
    error_message = "Only relations with their corresponding offer URL should be planned."
  }
}

run "ops_offer" {
  command = plan
  variables {
    external-keystone-ops-offer-url = "admin/identity.keystone-ops"
  }
  plan_options {
    target = [
      juju_integration.ceilometer-to-keystone-external,
      juju_integration.openstack-exporter-to-keystone-external,
      juju_integration.tempest-to-keystone-external,
      juju_integration.ceilometer-to-keystone-cacert-external,
      juju_integration.openstack-exporter-to-keystone-cacert-external,
      juju_integration.tempest-to-keystone-cacert-external,
      juju_application.images-sync,
      juju_integration.images-sync-to-keystone-external,
      juju_integration.images-sync-to-keystone-cacert-external,
    ]
  }
  assert {
    condition = (
      length(juju_integration.ceilometer-to-keystone-external) == 0 &&
      length(juju_integration.openstack-exporter-to-keystone-external) == 1 &&
      length(juju_integration.tempest-to-keystone-external) == 1 &&
      length(juju_integration.ceilometer-to-keystone-cacert-external) == 0 &&
      length(juju_integration.openstack-exporter-to-keystone-cacert-external) == 0 &&
      length(juju_integration.tempest-to-keystone-cacert-external) == 0 &&
      length(juju_application.images-sync) == 1 &&
      length(juju_integration.images-sync-to-keystone-external) == 0 &&
      length(juju_integration.images-sync-to-keystone-cacert-external) == 0
    )
    error_message = "Only relations with their corresponding offer URL should be planned."
  }
}

run "endpoints_offer" {
  command = plan
  variables {
    external-keystone-endpoints-offer-url = "admin/identity.keystone-endpoints"
  }
  plan_options {
    target = [
      juju_integration.ceilometer-to-keystone-external,
      juju_integration.openstack-exporter-to-keystone-external,
      juju_integration.tempest-to-keystone-external,
      juju_integration.ceilometer-to-keystone-cacert-external,
      juju_integration.openstack-exporter-to-keystone-cacert-external,
      juju_integration.tempest-to-keystone-cacert-external,
      juju_application.images-sync,
      juju_integration.images-sync-to-keystone-external,
      juju_integration.images-sync-to-keystone-cacert-external,
    ]
  }
  assert {
    condition = (
      length(juju_integration.ceilometer-to-keystone-external) == 0 &&
      length(juju_integration.openstack-exporter-to-keystone-external) == 0 &&
      length(juju_integration.tempest-to-keystone-external) == 0 &&
      length(juju_integration.ceilometer-to-keystone-cacert-external) == 0 &&
      length(juju_integration.openstack-exporter-to-keystone-cacert-external) == 0 &&
      length(juju_integration.tempest-to-keystone-cacert-external) == 0 &&
      length(juju_application.images-sync) == 1 &&
      length(juju_integration.images-sync-to-keystone-external) == 1 &&
      length(juju_integration.images-sync-to-keystone-cacert-external) == 0
    )
    error_message = "Only relations with their corresponding offer URL should be planned."
  }
}

run "ca_offer" {
  command = plan
  variables {
    external-cert-distributor-offer-url = "admin/identity.cert-distributor"
  }
  plan_options {
    target = [
      juju_integration.ceilometer-to-keystone-external,
      juju_integration.openstack-exporter-to-keystone-external,
      juju_integration.tempest-to-keystone-external,
      juju_integration.ceilometer-to-keystone-cacert-external,
      juju_integration.openstack-exporter-to-keystone-cacert-external,
      juju_integration.tempest-to-keystone-cacert-external,
      juju_application.images-sync,
      juju_integration.images-sync-to-keystone-external,
      juju_integration.images-sync-to-keystone-cacert-external,
    ]
  }
  assert {
    condition = (
      length(juju_integration.ceilometer-to-keystone-external) == 0 &&
      length(juju_integration.openstack-exporter-to-keystone-external) == 0 &&
      length(juju_integration.tempest-to-keystone-external) == 0 &&
      length(juju_integration.ceilometer-to-keystone-cacert-external) == 1 &&
      length(juju_integration.openstack-exporter-to-keystone-cacert-external) == 1 &&
      length(juju_integration.tempest-to-keystone-cacert-external) == 1 &&
      length(juju_application.images-sync) == 1 &&
      length(juju_integration.images-sync-to-keystone-external) == 0 &&
      length(juju_integration.images-sync-to-keystone-cacert-external) == 1
    )
    error_message = "Only relations with their corresponding offer URL should be planned."
  }
}
