# Screen('HookFunction') — 영상 처리 훅 체인 관리 및 출력 재정의

> 📘 원문 번역본: [Screen('HookFunction') — 원문 충실 번역](../../docs-full-ko/Screen/HookFunction.md)

온스크린 창과 프록시 창에 연결된 영상 처리 파이프라인 훅 체인(hook chain)을 조회·편집·제어하고, 출력 버퍼 텍스처·`Flip` 결과·HDR 스케일링·창 색역을 재정의하는 고급 함수입니다.

## 자주 쓰는 예시

```matlab
Screen('HookFunction', [], 'ListAll');                                                    % 지원되는 모든 훅 지점 목록 출력
Screen('HookFunction', window, 'PrependShader', 'UserDefinedBlit', 'MyFilter', shaderId);
Screen('HookFunction', window, 'Enable', 'UserDefinedBlit');                              % 등록한 훅 체인 활성화
Screen('HookFunction', window, 'Dump', 'UserDefinedBlit');                                % 현재 훅 체인 구성 콘솔 출력
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `windowPtr` | 훅 체인을 제어할 온스크린 창 또는 프록시 창 핸들 (`'ListAll'`에서는 `[]` 가능) | `'ListAll'`만 생략 가능 |
| `'Subcommand'` | 수행할 훅 관리·재정의 하위 명령 문자열 | 생략 불가 |
| `'HookName'` | 대상 훅 체인 이름 (재정의 계열 명령에서는 `''` 또는 `[]` 전달) | 일부 조회 명령에서 생략 가능 |
| `arg1, arg2, ...` | 하위 명령별 추가 인자 (`idString`, `glslid`, `flipFlags`, `colorGamut` 등) | 하위 명령별 상이 |

주요 하위 명령:
- 조회·디버깅: `'ListAll'`, `'Dump'`, `'DumpAll'`, `'Query'`(슬롯 인덱스·이름·GLSL 셰이더·룩업 텍스처 핸들 등 반환).
- 슬롯 편집·제어: `'AppendShader'`/`'PrependShader'`, `'AppendCFunction'`/`'PrependCFunction'`, `'AppendMFunction'`/`'PrependMFunction'`, `'AppendBuiltin'`/`'PrependBuiltin'`, `'InsertAtXXXYYY'`, `'Remove'`, `'Enable'`/`'Disable'`, `'Reset'`.
- 프록시·버퍼·재정의: `'ImagingMode'`, `'SetDisplayBufferTextures'`/`'GetDisplayBufferTextures'`/`'ImportDisplayBufferInteropMemory'`, `'SetOneshotFlipFlags'`/`'SetOneshotFlipResults'`, `'SetWindowBackendOverrides'`, `'SetHDRScalingFactors'`, `'WindowColorGamut'`(`2×4` CIE-1931 색도·백색점 행렬; 미지정 시 HDR은 `BT-2020`, SDR은 `BT-709`).

## 주의할 점

- 훅 체인은 온스크린 창마다 독립적으로 유지되며 내장 체인 일부를 제외하면 기본적으로 비활성화 상태입니다. 구조가 매우 복잡하므로 사용 전 `help PsychGLImageProcessing`과 `PsychDocumentation` 문서를 반드시 읽어야 합니다.
- `'AppendMFunction'`/`'PrependMFunction'`으로 등록한 MATLAB/Octave 함수 안에서는 `Screen()`을 절대 호출하면 안 됩니다(`Screen`은 재진입 불가로 충돌·미정의 동작 유발). 또한 PTB가 체인 끝에 특수 슬롯을 추가할 수 있어 `'AppendShader'`보다 `'PrependShader'`를 권장합니다.
- `'GetDisplayBufferTextures'`로 얻은 내부 생성 텍스처 핸들은 읽기 전용으로만 써야 하며, `'ImportDisplayBufferInteropMemory'`는 예고 없이 바뀔 수 있는 실험적 API입니다. `'SetOneshotFlipResults'`를 쓰려면 사전에 `'SetOneshotFlipFlags'`로 `kPsychSkipTimestampingForFlipOnce`를 설정해야 합니다.

---
<sub>출처: [psychtoolbox.org/docs/Screen-HookFunction](https://psychtoolbox.org/docs/Screen-HookFunction) · 확인: 2026-12-25 · 관련: [OpenProxy](OpenProxy.md), [TransformTexture](TransformTexture.md), [Flip](Flip.md), [AsyncFlipBegin](AsyncFlipBegin.md), [MakeTexture](MakeTexture.md)</sub>
