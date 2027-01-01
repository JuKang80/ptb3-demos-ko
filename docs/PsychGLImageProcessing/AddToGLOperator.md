# AddToGLOperator — GLOperator에 GLSL 셰이더 연산 추가

> 📘 원문 번역본: [AddToGLOperator — 원문 충실 번역](../../docs-full-ko/PsychGLImageProcessing/AddToGLOperator.md)

기존 `GLOperator`에 사용자 정의 GLSL 이미지 처리 셰이더를 새 처리 슬롯으로 추가합니다.

## 자주 쓰는 예시

```matlab
glop = CreateGLOperator(win, kPsychNeedDualPass);
AddToGLOperator(glop, 'MyFilterPass1', shader1);
AddToGLOperator(glop, 'MyFilterPass2', shader2, blitterCfg, lutTexId);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `gloperator` | 셰이더를 추가할 대상 `GLOperator` 핸들 | 생략 불가 |
| `opname` | 추가할 셰이더의 디버깅용 이름 문자열 | 생략 불가 |
| `shaderhandle` | 추가할 OpenGL GLSL 셰이더 핸들 | 생략 불가 |
| `blittercfg` | 특수 블리터(blitter) 매개변수를 담은 설정 문자열 | 생략 가능 |
| `luttexid` | 룩업 테이블(LUT)로 사용할 텍스처의 숫자 OpenGL 핸들 | 생략 가능 |

## 주의할 점

- 2개 이상의 연산을 추가할 때는 `CreateGLOperator` 생성 시 `kPsychNeedDualPass`(2패스) 또는 `kPsychNeedMultiPass`(3패스 이상) 플래그를 미리 지정해야 합니다.
- `opname`은 순수 디버깅 식별용이며, 현재 등록된 연산 슬롯 개수는 [CountSlotsInGLOperator](CountSlotsInGLOperator.md)로 확인할 수 있습니다.

---
<sub>출처: [psychtoolbox.org/docs/AddToGLOperator](https://psychtoolbox.org/docs/AddToGLOperator) · 확인: 2026-12-26 · 관련: [CreateGLOperator](CreateGLOperator.md), [CountSlotsInGLOperator](CountSlotsInGLOperator.md), [CreateSinglePassImageProcessingShader](CreateSinglePassImageProcessingShader.md)</sub>
