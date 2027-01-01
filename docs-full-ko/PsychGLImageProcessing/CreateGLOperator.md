# CreateGLOperator — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/CreateGLOperator
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [CreateGLOperator — GPU 이미지 처리 연산자(GLOperator) 생성](../../docs/PsychGLImageProcessing/CreateGLOperator.md)

---

##### > Psychtoolbox > PsychGLImageProcessing

```matlab
gloperator = CreateGLOperator(windowPtr [, imagingmode] [, shaderhandle] [, opname] [, ..shader options])
```

`Screen('TransformTexture')` 함수와 함께 사용할 이미지 처리 연산자(image processing operator)를 생성하고(`transformProxy` 인자로 전달됨) 그 핸들 `gloperator`를 반환합니다. 연산자가 더 이상 필요하지 않으면 `Screen('Close', gloperator);`로 해제해야 합니다. 연결된 온스크린 창이 닫힐 때는 자동으로 정리됩니다.

- `windowPtr`: 부모 온스크린 창의 창 핸들입니다.
- `imagingmode` (선택): 이 연산자의 동작 방식에 영향을 주는 이미지 처리 플래그 조합을 지정합니다. 가장 유용한 플래그는 다음과 같습니다:
  - `kPsychNeedDualPass`: 이 연산자가 정확히 두 개의 연산을 포함해야 할 때 사용합니다(예: 두 개의 1D 컨볼루션 패스로 구성된 분리 컨볼루션을 정의하는 경우).
  - `kPsychNeedMultiPass`: 이 연산자가 세 개 이상의 연산을 포함해야 할 때 사용합니다.
  - `kPsychNeed16BPCFloat` 또는 `kPsychNeed32BPCFloat`: 연산자의 결과가 부호가 있거나(signed) 부동소수점 해상도가 필요할 때 유용합니다.
  - `mor`를 사용해 여러 플래그를 조합할 수 있습니다. 예를 들어 `mor(kPsychNeedDualPass, kPsychNeed32BPCFloat)`를 지정하면 부호 있는 결과가 나올 수 있는 2패스 고정밀 처리에 적합한 연산자를 생성합니다.

단일 이미지 처리 연산을 즉시 할당하려면 OpenGL GLSL 셰이더 `shaderhandle`을 지정할 수 있습니다. 이 셰이더에 디버깅 목적의 고유 이름 `opname`을 부여하고 필요한 추가 인자를 함께 제공할 수 있습니다.

연산자에 여러 개의 연산을 추가하려면 `AddToGLOperator()` 명령을 사용합니다.

`GLOperator`는 생성되는 모든 시각 자극에 영향을 주도록 내장 자극 후처리(post-processing) 파이프라인에도 할당할 수 있습니다. 자세한 내용은 `help PsychImaging`의 `'AddGLOperator'` 섹션을 참고합니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychGLImageProcessing/CreateGLOperator.m`
