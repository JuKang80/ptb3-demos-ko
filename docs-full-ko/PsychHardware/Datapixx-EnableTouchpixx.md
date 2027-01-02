# Datapixx('EnableTouchpixx') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Datapixx-EnableTouchpixx
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Datapixx('EnableTouchpixx') — TOUCHPixx 터치 패널 활성화](../../docs/PsychHardware/Datapixx-EnableTouchpixx.md)

---

##### Psychtoolbox > Datapixx.{mex*} 하위 함수

```matlab
Datapixx('EnableTouchpixx' [, touchPanelMode=0]);
```

TOUCHPixx 터치 패널 하드웨어 서브시스템을 활성화합니다. TOUCHPixx는 저항막 방식(resistive) 터치 패널이거나 정전용량 방식(capacitive) 터치 패널입니다. `touchPanelMode`의 기본값은 `0`이며 저항막 방식 터치 패널에 해당합니다. 정전용량 방식 터치 패널은 `1`로 설정합니다. 이 패널은 VPixx Technologies가 설계한 전용 하드웨어 컨트롤러로 구동됩니다. 컨트롤러는 패널 누름(press)을 기다리며 5 kHz 이상의 속도로 패널을 폴링(polling)합니다. 누름이 감지되면 `GetTouchpixxCoordinates`로 해당 X, Y 좌표를 읽을 수 있습니다. 로깅이 활성화된 경우 터치 타임태그(timetag)가 좌표와 함께 로그 버퍼에 저장됩니다. 연속 로깅(continuous logging)이 활성화된 경우 이어지는 타임태그와 좌표가 200 Hz로 로깅됩니다. 패널 압력이 해제되면 최종 타임태그와 `(0, 0)` 좌표가 로깅됩니다.

TOUCHPixx 서브시스템은 디지털 입력(Digital Input) 리소스의 일부를 사용한다는 점에 유의하십시오. 구체적으로, TOUCHPixx 로깅은 디지털 입력 로깅과 동시에 사용할 수 없습니다.

예시는 `Touchpixx*Demo` 파일들을 참고하십시오.

### 관련 항목 (See also)

`DisableTouchpixx`, `GetTouchpixxCoordinates`, `SetTouchpixxStabilizeDuration`, `SetTouchpixxLog`, `GetTouchpixxStatus`
