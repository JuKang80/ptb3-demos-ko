# EyelinkInit — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/EyelinkInit
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [EyelinkInit — EyeLink 시스템 및 연결 간편 초기화](../../docs/PsychHardware/EyelinkInit.md)

---

##### > Psychtoolbox > PsychHardware > EyelinkToolbox > EyelinkOneLiners

사용법:

```matlab
[result, dummy] = EyelinkInit([dummy=0], [enableCallbacks=1])
```

### EyeLink 시스템 및 연결을 초기화합니다. 선택 인자:

- `dummy`: 생략하거나 `0`으로 설정하면 실제 초기화를 시도합니다. `1`로 설정하면 더미 모드(dummy mode)를 위해 `initializedummy`를 강제로 사용합니다. 일반 초기화에 실패하면 더미 초기화를 선택할 수 있는 옵션을 제공합니다.
- `enableCallbacks`: `0`으로 설정하면 콜백(callback) 없이, 그리고 피험자 PC(Subject PC)에 안구 카메라 영상을 표시하지 않고 동작합니다. 생략하거나 `1`로 설정하면 트래커 설정(tracker setup)과 드리프트 보정(drift correction) 중에 기본 콜백 디스패처 함수인 `PsychEyelinkDispatchCallback.m`을 사용하여 콜백 및 영상 표시 기능을 활성화합니다. 기본값이 아닌 사용자 지정 디스패처로 콜백과 영상 표시를 활성화하려면 해당 디스패처 함수의 이름 문자열을 전달합니다.

### 선택 반환 인자:

- 성공하면 `result=1`, 그렇지 않으면 `0`을 반환합니다.
- 더미 모드로 초기화되면 `dummy=1`, 그렇지 않으면 `0`을 반환합니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychHardware/EyelinkToolbox/EyelinkOneLiners/EyelinkInit.m`
