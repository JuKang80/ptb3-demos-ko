# Screen('OpenProxy') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Screen-OpenProxy
> 확인 날짜: 2026-12-29
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Screen('OpenProxy') — 이미징 파이프라인용 프록시 객체 생성](../../docs/Screen/OpenProxy.md)

---

##### Psychtoolbox > Screen.{mex*} 하위 함수

```matlab
proxyPtr = Screen('OpenProxy', windowPtr [, imagingmode]);
```

프록시(proxy) 객체를 생성합니다. 프록시는 텍스처, 오프스크린 창, 또는 온스크린 창과 같은 `windowRecord`이지만 연관된 이미지 콘텐츠가 없습니다. 창이나 텍스처에 연결되는 모든 일반 설정을 담는 컨테이너로 유용합니다. 주된 목적은 이미징 파이프라인(imaging pipeline)과 함께 사용할 추가 훅 함수 체인(hook function chain)을 저장하는 것입니다. 사용자 스크립트는 서로 다른 이미지 처리 하위 작업마다 전용 프록시 객체를 생성하고, 적절한 사용자 정의 훅 체인을 연결한 뒤, 이미지 처리 함수에 서로 다른 프록시 객체를 전달하기만 하면 여러 훅 체인 사이를 손쉽게 전환할 수 있습니다. 이렇게 하면 고정된 개수의 이미징 훅에 제한되지 않고 새 훅을 동적으로 생성할 수 있습니다. 프록시와 파이프라인에 대한 자세한 정보는 `'help PsychGLImageProcessing'`을 참고하십시오.

`'windowPtr'`은 연관된 부모 온스크린 창의 핸들입니다. 이미지 처리를 수행하려는 대상 온스크린 창의 핸들을 전달하면 됩니다. 이 함수는 새 프록시 객체의 핸들 `'proxyPtr'`을 반환합니다. 텍스처나 창과 마찬가지로 일반 `Screen('Close', proxyPtr)` 또는 `Screen('CloseAll');` 명령으로 프록시 객체를 삭제할 수 있습니다. `Screen('Hookfunction', ...)` 하위 함수에 `'proxyPtr'`을 전달하여 훅 함수를 추가하거나 수정할 수 있으며, `Screen('TransformTexture')` 함수를 통해 프록시를 적용할 수 있습니다. `'imagingmode'`는 이미지 처리의 경계 조건(boundary conditions)을 정의하는 플래그입니다.

### 관련 항목 (See also)

[HookFunction](HookFunction.md), `TransformTexture`
