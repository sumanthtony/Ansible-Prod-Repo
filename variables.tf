variable "instances" {
    description = "Mapping of instance names to AMI-ID, SSH users and OS family"
    type = map(object({
        ami = string
        user = string
        os_family = string
        instance_type = string

    }))
    # By default value to be put in the variable
    default = {
      "control-node-ubuntu" = {
        ami = "ami-0f5960456b81f5f88"   # UBUNTU 25.04 LTS AMI-ID
        user = "ubuntu"
        os_family = "ubuntu"
        instance_type = "t3.micro"
        
      }
      "worker-ubuntu" = {
        ami = "ami-0f5960456b81f5f88"   # UBUNTU 25.04 LTS AMI-ID
        user = "ubuntu"
        os_family = "ubuntu"
        instance_type = "t3.micro"
        
      }
      "worker-redhat" = {
        ami = "ami-0db708d471913e74"   # ReHat AMI-ID
        user = "ec2-user"
        os_family = "redhat"
        instance_type = "t3.micro"
        
      }
      "worker-amazon" = {
        ami = "ami-00fec33ea4d5a5b0b"   # Amazon Linux AMI-ID
        user = "ec2-user"
        os_family = "amazon"
        instance_type = "t3.micro"
        
      }
    }
}