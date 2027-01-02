# PsychRTBox('Verbosity') — 드라이버 콘솔 출력 수준 설정

`PsychRTBox` 드라이버가 MATLAB/Octave 콘솔에 출력하는 오류·경고·상태 메시지의 상세 수준(`0`~`4`)을 변경하고 이전 값을 반환하는 명령입니다.

## 자주 쓰는 예시

```matlab
oldVerbose = PsychRTBox('Verbosity', boxHandle, 2);  % 오류와 경고만 출력
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `handle` | RTBox 장치 핸들 | 열린 단일 박스 사용 |
| `verbosity` | 출력 수준(`0`=무출력, `1`=오류만, `2`=경고 포함, `3`=상태 정보 포함, `4`=매우 상세) | 필수 (초기 기본값 `3`) |

## 주의할 점

- 실험 중 불필요한 콘솔 출력 지연을 줄이려면 `1` 또는 `2`로 낮추고, 동기화나 통신 문제를 진단할 때는 `4`로 높여 확인합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychRTBox](https://psychtoolbox.org/docs/PsychRTBox) · 확인: 2026-12-24 · 관련: [PsychRTBox](PsychRTBox.md), [PsychRTBox('BoxInfo')](PsychRTBox-BoxInfo.md)</sub>
