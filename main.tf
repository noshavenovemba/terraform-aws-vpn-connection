locals {
    enabled = module.this.enabled
}

resource "aws_customer_gateway" "default" {
    count = local.enabled ? 1 : 0
    bgp_asn = var.customer_gateway_bgp_asn
    ip_address = var.customer_gateway_ip_address
    type = "ipsec.1"
    tags = module.this.tags
}

resource "aws_vpn_connection" "default" {
    customer_gateway_id = join("", aws_customer_gateway.default.*.id)
    transit_gateway_id = var.transit_gateway_enabled ? var.existing_transit_gateway_id : null
    type = "ipsec.1"
    static_routes_only = var.vpn_connection_static_route_only
    local_ipv4_network_cidr = var.vpn_connection_local_ipv4_network_cidr
    remote_ipv4_network_cidr = var.vpn_connection_remote_ipv4_network_cidr

    tunnel1_dpd_timeout_action = var.vpn_connection_tunnel1_dpd_timeout_action
    tunnel1_ike_versions = var.vpn_connection_tunnel1_ike_versions
    tunnel1_inside_cidr = var.vpn_connection_tunnel1_inside_cidr
    tunnel1_preshared_key = var.vpn_connection_tunnel1_preshared_key
    tunnel1_startup_action = var.vpn_connection_tunnel1_startup_action

    
}