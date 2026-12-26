# BitsPlusPackMonoImage — Mono++용 단색 이미지 패킹

- 원문: https://psychtoolbox.org/docs/BitsPlusPackMonoImage
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성

```matlab
[theColorImage, reconNewWay, reconOldWay] = BitsPlusPackMonoImage(theMonoImage)
```

Mono++ 모드에서 Bits++ 박스는 빨강·초록 채널을 써서 픽셀당 14비트 실제 강도 해상도를 제공해요. 파랑 채널은 단색 이미지가 통과하도록 0으로 둬요. 경험적으로 패킹은 왼쪽 정렬(left adjusted)이라고 결론지었다고 해요. 즉 14비트 입력의 상위 8비트(MSB)가 빨강 채널에 들어가고, 하위 6비트(LSB)가 초록 채널에 왼쪽 정렬로 들어가며, 남은 두 비트는 0이에요. 이 루틴이 그 방식에 맞게 비트를 패킹해요.

이력으로는 11/17/03 작성, 8/13/04 패킹 버그 수정, 2/26/07 LSB 변환에 modulo 연산 추가, 3/01/07 MSB 변환에 floor 연산 추가, 3/04/07 디버깅 정보 반환과 신·구 버전 비교가 적혀 있어요.
