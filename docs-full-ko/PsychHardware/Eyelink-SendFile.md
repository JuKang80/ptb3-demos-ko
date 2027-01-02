# Eyelink('SendFile') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Eyelink-SendFile
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Eyelink('SendFile') — 디스플레이 PC에서 트래커로 파일 전송](../../docs/PsychHardware/Eyelink-SendFile.md)

---

##### Psychtoolbox > Eyelink.{mex*} 하위 함수

```matlab
[status =] Eyelink('SendFile', src, dest, dest_is_path)
```

Eyelink 트래커로 파일을 전송합니다. 원본 파일 이름과 대상 파일 이름을 지정해야 합니다. 이 함수를 사용하면 디스플레이 PC에서 호스트 트래커 PC로 이미지나 비디오를 업로드할 수 있습니다.

- `<src>`: 로컬 파일 이름 (확장자 포함)
- `<dest>`: 아이트래커에 기록할 파일 이름 (확장자 포함)
- `<dest_is_path>`: 0이 아닌 값이면 `<dest>`를 디렉터리 경로로 취급하여 그 뒤에 파일 이름을 덧붙입니다.

반환값:
- 전송된 파일 크기가 실제 파일 크기와 같으면 파일 크기
- 트래커 `ftpd` 연결에 실패하면 `-1`
- 파일 열기에 실패하면 `-2`
- 트래커 `ftpd`로부터 응답을 수신하지 못하면 `-4`
- 전송된 파일 크기가 실제 파일 크기와 다르면 `-5`
