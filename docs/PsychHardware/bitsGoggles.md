# bitsGoggles — Bits+ 디지털 출력으로 FE1 셔터 고글 구동

> 📘 원문 번역본: [bitsGoggles — 원문 충실 번역](../../docs-full-ko/PsychHardware/bitsGoggles.md)

Bits+/Bits# 디지털 출력 4·5번 비트에 연결된 CRS FE1 셔터 고글의 좌·우 셔터 개폐 상태를 즉시 적용하거나 T-Lock 이미지 행렬로 반환하는 함수입니다.

## 자주 쓰는 예시

```matlab
bitsGoggles(0, 1, window);                % 왼쪽 열고 오른쪽 닫은 뒤 즉시 Flip
tlockImg = bitsGoggles(1, 0);             % PutImage/DrawTexture용 T-Lock 행렬만 생성
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `left` | 왼쪽 고글 셔터 상태(`0`=열림, `1`=닫힘) | 필수 |
| `right` | 오른쪽 고글 셔터 상태(`0`=열림, `1`=닫힘) | 필수 |
| `window` | 제어 코드를 직접 그려 Flip할 온스크린 창 핸들 | 반환값 `encodedDIOdata`만 생성 시 불필요 |

## 주의할 점

- 반환값 `encodedDIOdata`를 받지 않고 `window`를 전달하면 프레임버퍼에 직접 그려 즉시 `Flip`하며, 반환값을 받으면 `window`를 사용하지 않고 `Screen('PutImage')`·`Screen('DrawTexture')`용 이미지 행렬만 돌려줍니다.

---
<sub>출처: [psychtoolbox.org/docs/bitsGoggles](https://psychtoolbox.org/docs/bitsGoggles) · 확인: 2026-12-26 · 관련: [bitsEncodeDIO](bitsEncodeDIO.md), [BitsLutStereoDemo](BitsLutStereoDemo.md), [BitsPlusPlus](../PsychGLImageProcessing/BitsPlusPlus.md)</sub>
