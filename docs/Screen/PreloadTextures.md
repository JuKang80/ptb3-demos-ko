# Screen('PreloadTextures')

- **원문 URL**: https://psychtoolbox.org/docs/Screen-PreloadTextures
- **확인 날짜**: 2026-12-24
- **번역 범위**: 공식 `Screen('PreloadTextures')` 문서 전체 요약·재구성 (시행 시작 전 VRAM으로 텍스처 사전 업로드, `texids` 지정 및 생략 시 전체 프리로드 동작, `resident`·`texidresident` 반환 의미, VRAM 부족 시 실패 원인 및 관련 함수). 단, 프리로드 실패 시 `resident`의 정확한 숫자값, `texidresident` 원소 값 형식과 `texids` 생략 시 순서, 빈 벡터 전달 동작, VRAM 상주 지속 보장 여부는 원문 미기재(`미확인`).

## 개요

`Screen('PreloadTextures')`는 빠른 그리기를 위해 **텍스처**를 그래픽 하드웨어의 로컬(고속) **VRAM**에 미리 올려 두려고(preload) 시도합니다. 시행(trial) 시작 전에 **텍스처**를 VRAM으로 업로드해 두면, 실제 그리기 시점의 업로드 지연을 피하여 **텍스처** 그리기 시간을 줄일 수 있습니다.

```matlab
[resident [texidresident]] = Screen('PreloadTextures', windowPtr [, texids]);
```

- **[역주]** 원문 시그니처 `[resident [texidresident]]`에서 선택 반환값 `texidresident` 앞의 쉼표(`,`)가 누락되어 있습니다(표준 MATLAB 문서 표기는 `[resident [, texidresident]]`).

## 인자 및 반환값

| 항목 | 기본값 | 설명 |
|---|---|---|
| `windowPtr` | (필수) | **텍스처**를 프리로드할 대상 **온스크린 창**의 핸들 |
| `texids` | (선택, 생략 시 모든 **텍스처** 대상) | VRAM에 프리로드할 **텍스처** 핸들을 담은 벡터 |
| `resident` | — | 요청한 **모든 텍스처**를 프리로드할 수 있었는지 여부. **`1`**이면 전체 성공 |
| `texidresident` | — | 개별 **텍스처**마다 프리로드 성공 여부를 알려 주는 벡터 |

## 동작 및 실패 원인

- **전체 vs 선택 프리로드**: `texids` 벡터를 전달하면 해당 **텍스처** 핸들만 VRAM에 프리로드를 시도하고, 벡터를 전달하지 않으면 PTB가 모든 **텍스처**를 VRAM에 프리로드하려고 시도합니다.
- **성공 여부 확인**:
  - `resident`는 요청한 모든 **텍스처**가 프리로드되었는지 알려 주며, 값 **`1`**이 전체 성공을 의미합니다.
  - `texidresident` 벡터는 각 **텍스처**별로 해당 **텍스처**가 프리로드되었는지 알려 줍니다.
  - **[역주]** 원문 본문에서 `"“windowPtr” Handle for onscreen window..."`는 동사가 생략된 간략 문구이며, `"tells you, if all requested textures..."`와 `"tells you for each texture, if that specific texture..."`에는 영어 문법상 불필요한 쉼표가 `if` 앞에 들어가 있습니다.
- **VRAM 부족으로 인한 실패**: 그래픽 하드웨어(원문 표기: `gfx-hardware`)에 사용 가능한 여유 VRAM 메모리가 충분하지 않으면 요청한 **텍스처** 프리로드가 실패할 수 있습니다.
  - **[역주]** 원문에 그래픽 하드웨어의 비격식 축약어 `"gfx-hardware"`가 쓰였습니다.

## 원문 미확인 사항

- 일부 또는 전체 프리로드가 실패했을 때 `resident`의 정확한 반환값(예: `0` 여부; 원문은 전체 성공 시 `1`만 명시): `미확인`
- `texidresident` 벡터 각 원소의 정확한 값 형식(예: `1`/`0` 또는 논리형 여부) 및 `texids` 생략 시 원소 정렬 순서: `미확인`
- `texids`에 빈 벡터(`[]`)를 명시적으로 전달했을 때 전체 프리로드와 동일하게 동작하는지 여부: `미확인`
- 프리로드에 성공한 **텍스처**가 이후 드라이버·OS 메모리 관리에 의해 VRAM에서 해제(evict)될 수 있는지 여부: `미확인`

## 관련 함수

- `MakeTexture`
- `DrawTexture`
- `GetMovieImage`
