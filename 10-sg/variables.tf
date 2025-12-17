variable "projectname" {
    type = string
    default = "roboshop"

  
}

variable "environment" {
    type = string
    default = "dev"
  
}

variable "sg_names" {
        # databases
        default = ["mongodb", "redis", "mysql", "rabbitmq",  
        # bastion
        "bastion",
        # frontend load balancer
        "ingress_alb",
        #backend 
        "open_vpn",
        "eks_control_plane",
        "eks_node"
       
        ]
}

variable "sg_tags" {
    default = {
    DontDelete = true
    Name = "sg"
}
}

