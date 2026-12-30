# Rush — 지정 우선순위로 MATLAB 코드 실행 (구버전 호환용)

> 📘 원문 번역본: [Rush — 원문 충실 번역](../../docs-full-ko/PsychBasic/Rush.md)

다른 시스템 작업의 간섭을 줄인 우선순위에서 MATLAB 코드 문자열을 실행합니다. 현재 PTB-3에서는 더 이상 필요하지 않으며 오래된 코드의 하위 호환성 유지 목적으로만 남아 있으므로 대신 `Priority`를 사용합니다.

## 자주 쓰는 예시

```matlab
% 구버전 호환 호출 형태 (신규 스크립트는 Priority 사용 권장)
priorityLevel = MaxPriority(window, 'GetSecs', 'WaitSecs');
rushedCode = 'WaitSecs(0.1);';
Rush(rushedCode, priorityLevel);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `rushedCode` | `eval`로 실행할 MATLAB 코드 문자열 (`;` 또는 `,`로 여러 구문 구분, 셀 배열 형태 가능) | 필수 |
| `priorityLevel` | 인터럽트 차단 수준을 정하는 우선순위 단계 (`help Priority` 참고) | 선택 |

## 주의할 점

- **신규 코드 비권장**: 스크립트를 단순하게 유지하려면 `Rush` 대신 `Priority`로 우선순위를 올린 뒤 일반 MATLAB 루프에서 `Screen('Flip')` 등을 직접 실행합니다.
- 기존 `Rush` 코드를 유지할 때는 우선순위 숫자를 직접 하드코딩하지 말고 `MaxPriority`로 현재 환경에 호환되는 최고 우선순위를 구해 전달하며, 실행 전에 MEX 파일 로드와 변수 사전 할당을 마칩니다.

---
<sub>출처: [psychtoolbox.org/docs/Rush](https://psychtoolbox.org/docs/Rush) · 확인: 2026-12-26 · 관련: [Priority](Priority.md), [MaxPriority](MaxPriority.md), [Snd](Snd.md)</sub>
