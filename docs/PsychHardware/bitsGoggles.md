# bitsGoggles — Bits+ 디지털 출력으로 FE1 고글 구동

> 📘 원문 번역본: [bitsGoggles — 원문 충실 번역](../../docs-full-ko/PsychHardware/bitsGoggles.md)

- 원문: https://psychtoolbox.org/docs/bitsGoggles
- 확인 날짜: 2026-12-26
- 번역 범위: 전문 (짧은 문서라 전체를 설명으로 재구성)

`[encodedDIOdata] = bitsGoggles(left, right [, window])`

Bits+, Bits# 등의 디지털 출력 4번과 5번 비트에 연결된 FE1 고글을 구동해요. `left`와 `right`는 왼쪽과 오른쪽 고글 셔터의 원하는 상태로, 0이면 고글이 열리고 1이면 닫혀요.

`window`를 주고 반환값 `encodedDIOdata`를 받지 않으면, 제어 코드가 프레임버퍼에 그려지고 Flip이 수행돼요. 반대로 `encodedDIOdata`를 받으면 `window`는 쓰이지 않고, 필요한 T-Lock 코드가 이미지 행렬로 반환돼 `Screen('PutImage')`나 `Screen('DrawTexture')`에 쓸 수 있어요.
[역주] 원문은 이 이미지 행렬을 "a image matrix"로 적어 관사가 어긋나 있어요. 뜻은 이미지 행렬이에요.

파일 위치는 `Psychtoolbox/PsychHardware/BitsPlusToolbox/bitsGoggles.m`이에요.
