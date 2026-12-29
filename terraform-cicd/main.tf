module "network" {
  source = "./modules/network"

  name_prefix = var.name_prefix
}

module "ecr" {
  source = "./modules/ecr"

  name_prefix     = var.name_prefix
  repository_name = "${var.name_prefix}/myecr"
}

module "iam" {
  source = "./modules/iam"

  name_prefix = var.name_prefix
}

module "alb" {
  source = "./modules/alb"

  name_prefix       = var.name_prefix
  vpc_id            = module.network.vpc_id
  public_subnet_ids = module.network.public_subnet_ids
  security_group_id = module.network.alb_security_group_id
}

module "ecs" {
  source = "./modules/ecs"

  name_prefix            = var.name_prefix
  aws_region             = var.aws_region
  image_uri              = "${module.ecr.repository_url}:initial"
  execution_role_arn     = module.iam.ecs_task_execution_role_arn
  public_subnet_ids      = module.network.public_subnet_ids
  task_security_group_id = module.network.task_security_group_id
  target_group_arn       = module.alb.target_group_arn
  desired_count          = 1

  depends_on = [module.alb]
}

data "aws_caller_identity" "current" {}

module "pipeline" {
  source = "./modules/pipeline"

  name_prefix               = var.name_prefix
  aws_region                = var.aws_region
  account_id                = data.aws_caller_identity.current.account_id
  github_full_repository_id = "hyunuk02/terraform"
  github_branch             = "main"

  ecr_repository_arn = module.ecr.repository_arn
  ecr_repository_url = module.ecr.repository_url
  ecs_cluster_name   = module.ecs.cluster_name
  ecs_service_name   = module.ecs.service_name

  depends_on = [module.ecs]
}

