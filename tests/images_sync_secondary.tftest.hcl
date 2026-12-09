mock_provider "juju" {}

variables {
  enable-images-sync           = true
  is-secondary-region          = true
  external-ovsdb-cms-offer-url = "admin/network.ovsdb-cms"
}

run "manually_integrated_offers" {
  command = plan
  plan_options {
    target = [
      juju_application.images-sync,
      juju_integration.images-sync-to-keystone-external,
      juju_integration.images-sync-to-keystone-cacert-external,
    ]
  }
  assert {
    condition = (
      length(juju_application.images-sync) == 1 &&
      length(juju_integration.images-sync-to-keystone-external) == 0 &&
      length(juju_integration.images-sync-to-keystone-cacert-external) == 0
    )
    error_message = "A secondary region with no offer URLs must still deploy Images Sync and leave both relations to the operator."
  }
}

run "identity_offer_only" {
  command = plan
  variables {
    external-keystone-endpoints-offer-url = "admin/identity.keystone-endpoints"
  }
  plan_options {
    target = [
      juju_integration.images-sync-to-keystone-external,
      juju_integration.images-sync-to-keystone-cacert-external,
    ]
  }
  assert {
    condition = (
      length(juju_integration.images-sync-to-keystone-external) == 1 &&
      length(juju_integration.images-sync-to-keystone-cacert-external) == 0
    )
    error_message = "An identity offer alone must create only the identity integration."
  }
}

run "certificate_offer_only" {
  command = plan
  variables {
    external-cert-distributor-offer-url = "admin/identity.cert-distributor"
  }
  plan_options {
    target = [
      juju_integration.images-sync-to-keystone-external,
      juju_integration.images-sync-to-keystone-cacert-external,
    ]
  }
  assert {
    condition = (
      length(juju_integration.images-sync-to-keystone-external) == 0 &&
      length(juju_integration.images-sync-to-keystone-cacert-external) == 1
    )
    error_message = "A CA offer alone must create only the certificate integration."
  }
}
