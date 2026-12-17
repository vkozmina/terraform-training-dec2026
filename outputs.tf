# vm public ip
output "public_ip_vm" {
  value = aws_instance.vm1.public_ip
}

# vm current state
output "vm_state_info" {
  value = aws_instance.vm1.instance_state
}

# public ip you want to store in a file, that file will be created somewhere in the current location
# print the same thing and store the public ip in a file 
resource "local_file" "instance_info" {
  filename = "${path.module}/vm-ip.txt"
  #content  = aws_instance.vm1.public_ip
  content = "Public IP: ${aws_instance.vm1.public_ip}"
}

# name of vm
output "vm_name" {
  value = aws_instance.vm1.tags
}