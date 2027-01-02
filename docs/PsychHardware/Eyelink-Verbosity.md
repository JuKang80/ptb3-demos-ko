# Eyelink('Verbosity') — 드라이버 메시지 출력 수준 설정

> 📘 원문 번역본: [Eyelink('Verbosity') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Eyelink-Verbosity.md)

EyeLink 드라이버가 명령 창에 출력하는 오류·경고·상태 메시지의 상세도(verbosity)를 조회하거나 변경합니다.

## 자주 쓰는 예시

```matlab
oldLevel = Eyelink('Verbosity', 2);  % 오류와 경고만 출력
% 작업 수행 후 이전 수준 복원
Eyelink('Verbosity', oldLevel);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `level` | 새 출력 수준(`0`=무출력, `1`=오류, `2`=경고 포함, `3`=일부 정보, `4`=유용한 정보, `>5`=드라이버 디버깅용 상세 출력) | 현재 수준만 반환(기본값 `4`) |
| `oldlevel` *(반환)* | 변경 전 출력 수준 | — |

## 주의할 점

- 실험 중 불필요한 콘솔 출력을 줄이려면 `1` 또는 `2`로 낮추고, 연결 문제를 디버깅할 때는 `>5` 값을 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/Eyelink-Verbosity](https://psychtoolbox.org/docs/Eyelink-Verbosity) · 확인: 2026-12-23 · 관련: [Eyelink](Eyelink.md), [Eyelink('Initialize')](Eyelink-Initialize.md)</sub>
