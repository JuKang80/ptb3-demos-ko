# Eyelink('WaitForModeReady') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Eyelink-WaitForModeReady
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Eyelink('WaitForModeReady') — 트래커 모드 전환 완료 대기](../../docs/PsychHardware/Eyelink-WaitForModeReady.md)

---

##### Psychtoolbox > Eyelink.{mex*} 하위 함수

```matlab
[result = ] Eyelink('WaitForModeReady', maxwait)
```

EyeLink 트래커에 모드 변경 명령을 보낸 뒤에는 모드 설정을 완료하는 데 추가로 5~30밀리초가 필요할 수 있습니다.
모드 변경 함수 호출 후 설정이 끝날 때까지 기다리려면 이 함수를 호출합니다.

- `maxwait`: 밀리초 단위로, 모드 변경을 기다릴 최대 시간입니다.
- 반환값: 모드 전환이 완료되면 `0`을 반환하며, 그렇지 않으면 아직 대기 중인 상태입니다(트래커 오류가 발생한 것으로 간주합니다).

### 참고 항목

(없음)
