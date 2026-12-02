resource "aws_vpc" "this" {
  cidr_block = var.vpc_cidr

  tags = {
    Name = var.vpc_name
  }
}

resource "aws_subnet" "public" {
  vpc_id                  = aws_vpc.this.id
  cidr_block              = var.public_subnet_cidr
  map_public_ip_on_launch = false

  tags = {
    Name = "${var.vpc_name}-public-subnet"
  }

}

// resource "aws_internet_gateway" "this" {}

// resource "aws_route_table" "this" {}
