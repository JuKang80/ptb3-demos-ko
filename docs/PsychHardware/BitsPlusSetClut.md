# BitsPlusSetClut — Bits++ 하드웨어 CLUT 업로드

> 📘 원문 번역본: [BitsPlusSetClut — 원문 충실 번역](../../docs-full-ko/PsychHardware/BitsPlusSetClut.md)

프레임버퍼 로드 모드의 Cambridge Research Systems Bits++ 장치에 256×3 CLUT 행렬이나 미리 인코딩한 CLUT Texture를 그려 하드웨어 룩업 테이블을 갱신하는 함수입니다.

## 자주 쓰는 예시

```matlab
clut = round(linspace(0, 65535, 256)' * [1 1 1]);
BitsPlusSetClut(window, clut);            % CLUT 매직 코드 전송 후 자동 Flip
BitsPlusSetClut(window, clut, [], 0);     % Flip 없이 버퍼에만 기록
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `windowPtr` | Bits++ 출력이 표시되는 온스크린 창 포인터 | 필수 |
| `clutOrTexturePtr` | `[0, 65535]` 범위의 `256×3` CLUT 행렬 또는 미리 만든 CLUT Texture 포인터 | 필수 |
| `rect` | T-Lock 매직 코드를 그릴 위치 사각형(MOGL 커스텀 투영 사용 시 지정) | `[]` (기본 위치) |
| `doFlip` | `1`이면 함수 끝에서 `Screen('Flip')` 호출, `0`이면 호출 안 함 | `1` |

## 주의할 점

- 호출 전에 Bits++ 박스가 프레임버퍼 로드(Bits++) 모드로 전환돼 있어야 합니다.
- 일반적인 2D PTB 실험에서는 `rect`를 비워 두고, MOGL로 투영 행렬을 변경하는 3D 코드에서만 매직 코드가 화면 최상단에 올바르게 배치되도록 `rect`를 조정합니다.

---
<sub>출처: [psychtoolbox.org/docs/BitsPlusSetClut](https://psychtoolbox.org/docs/BitsPlusSetClut) · 확인: 2026-12-24 · 관련: [BitsPlusEncodeClutRow](BitsPlusEncodeClutRow.md), [BitsPlusBlank](BitsPlusBlank.md), [Screen('Flip')](../Screen/Flip.md)</sub>
