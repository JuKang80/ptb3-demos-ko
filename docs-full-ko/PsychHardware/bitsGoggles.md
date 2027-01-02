# bitsGoggles — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/bitsGoggles
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [bitsGoggles — Bits+ 디지털 출력으로 FE1 고글 구동](../../docs/PsychHardware/bitsGoggles.md)

---

##### > Psychtoolbox > PsychHardware > BitsPlusToolbox

```matlab
[encodedDIOdata] = bitsGoggles(left, right [, window])
```

Bits+, Bits# 등의 디지털 출력 비트 4와 비트 5에 연결된 FE1 고글을 구동합니다.

`'left'`와 `'right'`는 왼쪽 및 오른쪽 고글 셔터의 요구 상태를 정의하며, 값의 의미는 다음과 같습니다:
- `0` = 고글 열림(open)
- `1` = 고글 닫힘(closed)

`'window'`가 주어지고 반환 인자 `'encodedDIOdata'`가 주어지지 않으면, 제어 코드가 프레임버퍼에 그려지고 Flip이 수행됩니다.

`'encodedDIOdata'`가 주어지면 `'window'`는 사용되지 않으며, 필요한 T-Lock 코드가 `Screen('PutImage')` 또는 `Screen('DrawTexture')`에 사용할 수 있는 이미지 행렬로 반환됩니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychHardware/BitsPlusToolbox/bitsGoggles.m`
