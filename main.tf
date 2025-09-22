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

    tunnel1_phase1_dh_group_numbers = var.vpn_connection_tunnel1_phase1_dh_group_numbers
    tunnel1_phase2_dh_group_numbers = var.vpn_connection_tunnel1_phase2_dh_group_numbers
    tunnel1_phase1_encryption_algorithms = var.vpn_connection_tunnel1_phase1_encryption_algorithms
    tunnel1_phase2_encryption_algorithms = var.vpn_connection_tunnel1_phase2_encryption_algorithms   
    tunnel1_phase1_integrity_algorithms = var.vpn_connection_tunnel1_phase1_integrity_algorithms
    tunnel1_phase2_integrity_algorithms = var.vpn_connection_tunnel1_phase2_integrity_algorithms

    tunnel2_dpd_timeout_action = var.vpn_connection_tunnel2_dpd_timeout_action
    tunnel2_ike_versions = var.vpn_connection_tunnel2_ike_versions
    tunnel2_inside_cidr = var.vpn_connection_tunnel2_inside_cidr
    tunnel2_preshared_key = var.vpn_connection_tunnel2_preshared_key
    tunnel2_startup_action = var.vpn_connection_tunnel2_startup_action

    tunnel2_phase1_dh_group_numbers = var.vpn_connection_tunnel2_phase1_dh_group_numbers
    tunnel2_phase2_dh_group_numbers = var.vpn_connection_tunnel2_phase2_dh_group_numbers
    tunnel2_phase1_encryption_algorithms = var.vpn_connection_tunnel2_phase1_encryption_algorithms
    tunnel2_phase2_encryption_algorithms = var.vpn_connection_tunnel2_phase2_encryption_algorithms   
    tunnel2_phase1_integrity_algorithms = var.vpn_connection_tunnel2_phase1_integrity_algorithms
    tunnel2_phase2_integrity_algorithms = var.vpn_connection_tunnel2_phase2_integrity_algorithms  

    tags = module.this.tags
}

resource "aws_ec2_transit_gateway_route_table_propagation" example {
    transit_gateway_attachment_id = aws_vpn_connection.default.transit_gateway_attachment_id
    transit_gateway_route_table_id = var.transit_gateway_route_table
}

resource "aws_ec2_transit_gateway_route_table_association" example {
    transit_gateway_attachment_id = aws_vpn_connection.default.transit_gateway_attachment_id
    transit_gateway_route_table_id = var.transit_gateway_route_table
}