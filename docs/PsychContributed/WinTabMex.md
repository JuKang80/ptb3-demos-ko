# WinTabMex — WinTab API 태블릿 제어 MEX 드라이버

Microsoft Windows에서 WinTab API를 통해 터치·디지타이저 태블릿의 좌표·필압 등 입력을 읽어 들이는 MEX 드라이버입니다.

## 자주 쓰는 예시

```matlab
% WinTabMex 초기화 및 하위 명령 확인
WinTabMex(0, window);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `cmd` | `WinTabMex` 제어 명령 코드(상세 명령은 `PsychContributed/WinTab` 폴더 내 안내서·데모 참고) | 필수 |
| `varargin` | 명령별 추가 인자(창 핸들 등) | 명령별 상이 |

## 주의할 점

- `PsychContributed/WinTab` 폴더에 C 소스 코드, 기본 사용 안내, Andrew Wilson이 기여한 M-File 데모 2종과 함께 제공됩니다.
- Windows 전용 비공식 지원 드라이버이므로 실험 적용 전 대상 태블릿과 WinTab 드라이버 호환성을 직접 확인해야 합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychContributed](https://psychtoolbox.org/docs/PsychContributed) · 확인: 2026-12-26 · 관련: [WinTab](WinTab.md), [PsychContributed](PsychContributed.md)</sub>
