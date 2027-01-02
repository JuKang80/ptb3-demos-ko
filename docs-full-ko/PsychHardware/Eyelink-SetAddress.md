# Eyelink('SetAddress') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Eyelink-SetAddress
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Eyelink('SetAddress') — 트래커 컴퓨터 IP 주소 설정](../../docs/PsychHardware/Eyelink-SetAddress.md)

---

##### Psychtoolbox > Eyelink.{mex*} 하위 함수

```matlab
[status =] Eyelink('SetAddress', ipaddress);
```

연결할 EyeLink 트래커 컴퓨터의 IP 주소를 설정합니다.
트래커 컴퓨터에 기본값이 아닌 IP 주소를 사용하려는 경우, 트래커 연결을 열기 전에 이 함수를 호출합니다.

- `ipaddress`: 트래커 주소를 담은 문자열입니다.
- 반환값: 정상인 경우 `0`, 오류가 발생한 경우 `-1`

### 참고 항목

- `Initialize`
