# CountSlotsInGLOperator — GLOperator의 처리 슬롯 개수 조회

> 📘 원문 번역본: [CountSlotsInGLOperator — 원문 충실 번역](../../docs-full-ko/PsychGLImageProcessing/CountSlotsInGLOperator.md)

지정한 `GLOperator`에 등록된 개별 이미지 처리 연산(슬롯)의 개수를 반환합니다.

## 자주 쓰는 예시

```matlab
glop = CreateGLOperator(win, kPsychNeedDualPass);
AddToGLOperator(glop, 'Pass1', shader1);
nrslots = CountSlotsInGLOperator(glop);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `gloperator` | 처리 슬롯 수를 확인할 `GLOperator` 핸들 | 생략 불가 |

반환값 `nrslots`는 `gloperator` 안에 들어 있는 개별 처리 연산의 개수입니다.

## 주의할 점

- `CreateGLOperator`로 생성한 유효한 `GLOperator` 핸들을 전달해야 합니다.
- 다중 패스 연산자를 구성할 때 실제 추가된 연산 수를 점검하거나 디버깅하는 용도로 활용합니다.

---
<sub>출처: [psychtoolbox.org/docs/CountSlotsInGLOperator](https://psychtoolbox.org/docs/CountSlotsInGLOperator) · 확인: 2026-12-26 · 관련: [CreateGLOperator](CreateGLOperator.md), [AddToGLOperator](AddToGLOperator.md)</sub>
