resource "aws_instance" "catalogue" {
  ami                    = local.ami_id
  instance_type          = "t3.micro"
  subnet_id              = local.private_subnet_id
  vpc_security_group_ids = [local.catalogue_sg_id]
  tags = merge(
    local.comman_tags,
    { Name = "${var.project}-${var.environment}-catalogue" }
  )

}
resource "terraform_data" "bootstrap" {
  # Re-run whenever the instance changes
  triggers_replace = [
    aws_instance.catalogue.id
  ]
  connection {
    type     = "ssh"
    user     = "ec2-user"
    password = "DevOps321"
    host     = aws_instance.catalogue.private_ip
  }
  provisioner "file" {
    source      = "${path.module}/bootstrap.sh"
    destination = "/tmp/bootstrap.sh"
  }
  provisioner "remote-exec" {
    inline = [
      "chmod +x /tmp/bootstrap.sh",
      "sudo sh /tmp/bootstrap.sh catalogue ${var.environment} ${var.app_version}"
    ]
  }
}
resource "aws_ec2_instance_state" "catalogue" {
  instance_id = aws_instance.catalogue.id
  state       = "stopped"
  depends_on  = [terraform_data.bootstrap]
}
resource "aws_ami_from_instance" "catalogue" {
  name               = "${var.project}-${var.environment}-catalogue-${var.app_version}-${aws_instance.catalogue.id}" # roboshop-dev-catalogue-v4-instance_id
  source_instance_id = aws_instance.catalogue.id
  depends_on         = [aws_ec2_instance_state.catalogue]
  tags = merge(
    local.comman_tags,
    { Name = "${var.project}-${var.environment}-catalogue" }
  )
}


resource "aws_launch_template" "catalogue" {
  name = "${var.project}-${var.environment}-catalogue"

  image_id = aws_ami_from_instance.catalogue.id

  instance_initiated_shutdown_behavior = "terminate"
  update_default_version               = true
  instance_type                        = "t3.micro"

  vpc_security_group_ids = [local.catalogue_sg_id]

  tag_specifications {
    resource_type = "instance"
    tags = merge(
      local.comman_tags,
      { Name = "${var.project}-${var.environment}-catalogue" }
    )

  }

  tag_specifications {
    resource_type = "volume"
    tags = merge(
      local.comman_tags,
      { Name = "${var.project}-${var.environment}-catalogue" }
    )

  }

}

