module "networking" {
    source = "./networking"
    project_name = var.project_name
    vpc_cidr = var.vpc_cidr
    private_subnets = 
    public_subnets =
    database_subnets = 
}