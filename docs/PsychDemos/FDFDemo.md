# FDFDemo — moglFDF 형태 없는 점 필드(SFM) 자극 데모

> 📘 원문 번역본: [FDFDemo — 원문 충실 번역](../../docs-full-ko/PsychDemos/FDFDemo.md)

`moglFDF` 함수로 형태 없는 점 필드(formless dot field)를 렌더링해 회전하는 3D 구에서 "움직임에서 오는 구조(structure from motion)" 지각을 유도하는 데모입니다. 실행 중 키보드로 회전 정지, 디버그 시각화, 텍스처 색상, 점 밀도와 수명을 실시간 조절할 수 있습니다.

## 자주 쓰는 예시

```matlab
FDFDemo;             % 기본값(점 10000개, 수명 10프레임)으로 실행
FDFDemo(20000, 15);  % 점 20000개, 점 수명 15프레임으로 실행
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `dotDensity` | 배경과 전경 분포에 사용할 점 개수 | `10000` |
| `dotLifetime` | 각 점의 유지 수명(프레임 수) | `10` |

## 주의할 점

- 실행 중 조작 키: `Esc`(종료), `Space`(구 회전/정지 전환), `d`(디버그 시각화 전환), `t`(물체 텍스처 색으로 전경 점 표시 전환), `r`(빈 상태에서 점진적 재초기화), `h`(완전 무작위 재초기화), 좌/우 화살표(`dotDensity` 5% 증감), 상/하 화살표(`dotLifetime` ±1 조절).
- 세부 렌더링 원리와 옵션은 MATLAB 명령 창에서 `help moglFDF`로 확인합니다.
- 파일 위치는 `Psychtoolbox/PsychDemos/OpenGL4MatlabDemos/FDFDemo.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/FDFDemo](https://psychtoolbox.org/docs/FDFDemo) · 확인: 2026-12-26 · 관련: [DrawDots3DDemo](DrawDots3DDemo.md), [DotDemo](DotDemo.md)</sub>
