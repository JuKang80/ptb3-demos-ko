# Screen('CopyWindow')

- **원문 URL**: https://psychtoolbox.org/docs/Screen-CopyWindow
- **확인 날짜**: 2026-12-23
- **번역 범위**: 공식 `Screen('CopyWindow')` 문서 전체 요약·재구성 (창 간 이미지 복사, **온스크린 창** 대상 버퍼 규칙, 인자 기본값 및 `copyMode` 무시 안내, `MakeTexture`/`DrawTexture` 권장 대안, 구형 그래픽 카드 제약사항). 단, 복사 영역 크기가 다를 때의 리샘플링 방식, 최신 그래픽 카드별 제약 해제 조건, 알파 블렌딩 적용 여부는 원문 미기재(`미확인`).

## 개요

`Screen('CopyWindow')`는 두 창(**온스크린 창** 또는 오프스크린 창) 사이에서 이미지를 빠르게 복사합니다.

```matlab
Screen('CopyWindow',srcWindowPtr,dstWindowPtr,[srcRect],[dstRect],[copyMode])
```

- **호환성 목적 및 권장 대안**: `CopyWindow`는 주로 PTB-2와의 호환성을 위해 유지되는 함수입니다. 이미지를 매우 빠르게 복사하려면 `Screen('MakeTexture')`와 `Screen('DrawTexture')`를 대신 사용하는 것이 권장되며, 이들은 회전 그리기와 고급 블렌딩(blending) 연산도 지원합니다.

## 인자 및 기본값

| 인자 | 기본값 | 설명 |
|---|---|---|
| `srcWindowPtr` | (필수) | 원본 창 핸들 (**온스크린 창** 또는 오프스크린 창) |
| `dstWindowPtr` | (필수) | 대상 창 핸들 (**온스크린 창** 또는 오프스크린 창) |
| `srcRect` | `srcWindowPtr` 창 전체 크기 | 원본 창에서 복사할 사각형 영역 |
| `dstRect` | `dstWindowPtr` 창 전체 크기 | 대상 창에 붙여 넣을 사각형 영역 |
| `copyMode` | 무시됨 | 입력 인자로 허용되지만 현재는 무시됨 |

## 온스크린 창 복사 시 버퍼 규칙

- 원문 그대로 **온스크린 창**의 내용은 백 버퍼(`"onscreen windows back buffer"`)에서 복사되며, 이미징 파이프라인이 활성화되어 있으면 드로우 버퍼(`"onscreen windows draw buffer"`)에서 복사됩니다. 프론트 버퍼(`"onscreen windows front buffer"`)에서는 절대 복사되지 않습니다.
  - **[역주]** 원문에 `"onscreen windows back buffer"`, `"onscreen windows draw buffer"`, `"onscreen windows front buffer"`로 소유격 아포스트로피가 세 차례 모두 빠져 있습니다(정확한 표기는 `"onscreen window's ..."`).

## 구형 그래픽 카드 제약사항

현재 `CopyWindow` 구현에는 구형 그래픽 카드 기준의 몇 가지 제약이 있으며, 최신 그래픽 카드에서는 더 이상 적용되지 않을 수 있습니다.

1. 오프스크린 창에서 **같은** 오프스크린 창으로는 복사할 수 없습니다.
2. **온스크린 창**에서 **다른** **온스크린 창**으로는 복사할 수 없습니다.
3. **온스크린 창** → 오프스크린 창 복사 시 원문 그대로 `sourceRect`와 `targetRect`의 크기가 서로 일치해야 합니다.
   - **[역주]** 문법 시그니처에서는 인자명이 `srcRect`, `dstRect`인데 본문 제약사항 문장에서는 `sourceRect`, `targetRect`로 다르게 표기했습니다.

## 원문 미확인 사항

- `srcRect`와 `dstRect`의 크기가 다를 때의 확대·축소 필터링 방식: `미확인`
- 최신 그래픽 카드에서 위 3가지 제약사항이 정확히 어떤 하드웨어·드라이버·이미징 파이프라인 조건에서 해제되는지 여부: `미확인`
- 복사 과정에서 현재 설정된 `Screen('BlendFunction')` 알파 블렌딩이 적용되는지 여부: `미확인`

## 관련 함수

- `PutImage`, `GetImage`, `OpenOffscreenWindow`, `MakeTexture`, `DrawTexture`
