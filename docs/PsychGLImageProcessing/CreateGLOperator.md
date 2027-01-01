# CreateGLOperator — GPU 이미지 처리 연산자(GLOperator) 생성

> 📘 원문 번역본: [CreateGLOperator — 원문 충실 번역](../../docs-full-ko/PsychGLImageProcessing/CreateGLOperator.md)

`Screen('TransformTexture')`의 `transformProxy` 인자로 넘겨 텍스처에 GPU 이미지 처리를 적용할 `GLOperator` 핸들을 생성합니다.

## 자주 쓰는 예시

```matlab
% 2패스 + 32비트 부동소수점 정밀도 연산자 생성
mode = mor(kPsychNeedDualPass, kPsychNeed32BPCFloat);
glop = CreateGLOperator(win, mode);
% 사용 종료 후 해제
Screen('Close', glop);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `windowPtr` | 부모 온스크린 창 핸들 | 생략 불가 |
| `imagingmode` | 연산자 동작 플래그 조합 (`kPsychNeedDualPass`, `kPsychNeedMultiPass`, `kPsychNeed16BPCFloat`, `kPsychNeed32BPCFloat` 등을 `mor`로 결합) | 기본 단일 패스 |
| `shaderhandle` | 생성과 동시에 단일 연산으로 등록할 OpenGL GLSL 셰이더 핸들 | 빈 연산자 생성 |
| `opname` | 등록 셰이더의 디버깅용 고유 이름 문자열 | 생략 가능 |
| `...` | 등록할 셰이더에 함께 전달할 추가 옵션 인자 | 생략 가능 |

반환값 `gloperator`는 `Screen('TransformTexture')`나 `PsychImaging('AddGLOperator', ...)`에 전달하는 연산자 핸들입니다.

## 주의할 점

- 음수 출력이나 높은 정밀도가 필요하면 `kPsychNeed16BPCFloat` 또는 `kPsychNeed32BPCFloat`를, 연산이 2개면 `kPsychNeedDualPass`, 3개 이상이면 `kPsychNeedMultiPass`를 `mor()`로 결합해 지정합니다.
- 사용이 끝나면 `Screen('Close', gloperator)`로 직접 해제하는 것이 좋으며, 부모 온스크린 창이 닫히면 자동으로 정리됩니다.
- 여러 연산을 차례로 추가하려면 [AddToGLOperator](AddToGLOperator.md)를 사용하고, 화면 전체 후처리에 연결하려면 [PsychImaging](../PsychImaging.md)의 `'AddGLOperator'` 섹션을 참고합니다.

---
<sub>출처: [psychtoolbox.org/docs/CreateGLOperator](https://psychtoolbox.org/docs/CreateGLOperator) · 확인: 2026-12-26 · 관련: [AddToGLOperator](AddToGLOperator.md), [CountSlotsInGLOperator](CountSlotsInGLOperator.md), [TransformTexture](../Screen/TransformTexture.md), [PsychImaging](../PsychImaging.md)</sub>
