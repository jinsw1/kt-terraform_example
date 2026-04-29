# terraform_example/bariable02/main.tf

# 여러개의 type을 map 에 담고 싶으면 object type을 사용하면 된다.

variable "member1" {
	type = object({
		num 	= number
		name 	= string
		is_man 	= bool
	})
	# 설명
	description = "회원 한명 정보 입니다."

	# 기본값 대입
	default = {
		num 	= 1
		name 	= "jin"
		is_man 	= true
	}
}

variable "bucket_config" {
	type = object({
		# 반드시 넣어야 하는 값
		name = string
		# 안넣어도 되는 값 optional(type, default 값)
		region = optional(string, "ap-northeast-2")
		# optional 이면서 bool type 이고 넣지 않으면 false로 설정된다.
		versioning = optional(bool, false)
	})
	description = "bucket 기본 설정값 입니다."

	default = {
		name = "나의 기본 s3 bucket 입니다."
		# region 과 versioning 은 생략했으므로 위에서 정의한 optional 기본값이 설정됩니다.
	}
}

# 위에서 선언한 member1, bucket_config object 안에 저장된 내용을 out 을 통해서 출력!!

output "debug01_member1" {
	# map에 저장된 데이터 참조값 ["key"]
	value = "member 정보 / 번호: ${var.member1.num}, 이름: ${var.member1.name}, 남자여부: ${var.member1.is_man}"
}

output "debug02_bucket_config" {
	value = "bucket_config 정보 / 이름: ${var.bucket_config.name}, 리전: ${var.bucket_config.region}, 버저닝: ${var.bucket_config.versioning}"
}