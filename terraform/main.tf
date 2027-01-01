module "networking" {
  source       = "./modules/networking"
  project_name = var.project_name
  vpc_cidr     = var.vpc_cidr
  aws_region   = var.aws_region
}

module "s3" {
  source       = "./modules/s3"
  project_name = var.project_name
  bucket_name  = var.bucket_name
}
module "alb" {
  source = "./modules/alb"

  project_name          = var.project_name
  vpc_id                = module.networking.vpc_id
  public_subnet_ids     = module.networking.public_subnet_ids
  alb_security_group_id = module.sg.alb_security_group_id
  certificate_arn       = var.certificate_arn
  web_port              = var.web_port
}

module "iam" {
  source                  = "./modules/iam"
  project_name            = var.project_name
  database_url_secret_arn = module.db.database_url_secret_arn
}

module "db" {
  source                      = "./modules/db"
  project_name                = var.project_name
  db_name                     = var.db_name
  db_user_name                = var.db_username
  database_security_group_ids = module.sg.database_security_group_id
  database_subnet_ids         = module.networking.database_subnet_ids
}

module "sg" {
  source       = "./modules/sg"
  project_name = var.project_name
  web_port     = var.web_port
  vpc_id       = module.networking.vpc_id
}

module "ecr" {
  source       = "./modules/ecr"
  project_name = var.project_name
}

module "ecs" {
  source       = "./modules/ecs"
  project_name = var.project_name
  depends_on   = [module.iam]

  aws_region  = var.aws_region
  web_port    = var.web_port
  worker_port = var.worker_port

  web_target_group_arn     = module.alb.web_target_group_arn
  web_image                = "${module.ecr.app_repository_url}:${var.image_tag}"
  worker_image             = "${module.ecr.worker_repository_url}:${var.image_tag}"
  web_task_role_arn        = module.iam.web_task_role_arn
  worker_task_role_arn     = module.iam.worker_task_role_arn
  ecs_execution_role_arn   = module.iam.ecs_execution_role_arn
  web_security_group_id    = module.sg.web_security_group_id
  worker_security_group_id = module.sg.worker_security_group_id
  private_subnet_ids       = module.networking.private_subnet_ids
  public_subnet_ids        = module.networking.public_subnet_ids
  database_url_secret_arn  = module.db.database_url_secret_arn
  s3_bucket_name           = var.bucket_name
}
