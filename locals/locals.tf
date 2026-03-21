locals  {

final-name = "${var.Project}-${var.environment}-${var.Component}"
ec2_tags = merge(
      var.common_tags,
      {
        environment = "dev"
        version = "1.0"
      }
   )

}