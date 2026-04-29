
resource "local_file" "student_notes" {

	count = 3
	filename = "${path.module}/student_${count.index + 1}.txt"
	content = "안녕하세요! ${count.index + 1}번 학생의 실습 노트 입니다."
}

output "debug0" {
	value= local_file.student_notes[0].filename
}

output "debug1" {
	value= local_file.student_notes[1].filename
}

output "debug2" {
	value= local_file.student_notes[2].filename
}

output "debug_all" {
	# 모든 파일의 이름을 배열로 가져오기 (*는 splat 연산자 이다)
	value= local_file.student_notes[*].filename
}