# Eyelink('ReceiveFile') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Eyelink-ReceiveFile
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Eyelink('ReceiveFile') — 트래커에서 EDF 데이터 파일 전송받기](../../docs/PsychHardware/Eyelink-ReceiveFile.md)

---

##### Psychtoolbox > Eyelink.{mex*} 하위 함수

```matlab
[status =] Eyelink('ReceiveFile',['filename'], ['dest'], ['dest_is_path'])
```

`<src>`를 생략하면 트래커가 가장 마지막으로 열었던 데이터 파일을 전송합니다.
`<dest>`를 생략하면 원본 파일 이름으로 로컬 파일을 생성합니다. 그렇지 않으면 `<dest>`를 파일 이름으로 사용하여 파일을 생성합니다.
`<dest_is_path>`가 주어지고 0이 아닌 값이면, 원본 파일 이름을 사용하되 `<dest>`를 디렉터리 경로로 덧붙입니다.

반환값: 정상이면 파일 크기, 파일 전송이 취소되었으면 `0`, 음수이면 오류 코드를 반환합니다.
