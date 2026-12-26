# MakeTextureTimingTest — 텍스처 생성·업로드·그리기 시간 테스트

- 원문: https://psychtoolbox.org/docs/MakeTextureTimingTest
- 확인 날짜: 2026-12-25
- 번역 범위: 핵심 발췌·설명 재구성

```matlab
MakeTextureTimingTest([screenid=max][,width=1024][,height=1024][,channels=4][,nSamples=100][,preload=1][,specialFlags=0][,precision=0]);
```

특정 `width` x `height` 크기와 `channels` 색 채널(1=휘도, 2=휘도+알파, 3=RGB, 4=RGBA)을 가진 텍스처의 생성 시간을 테스트해요. `preload==1`이면 텍스처 업로드 속도도, `preload==2`이면 그리기 속도도 측정해요. `specialFlags`는 텍스처 생성에 쓰며, 특히 값 4는 평면 텍스처 저장을 사용해 상황에 따라 더 빠를 수 있어요. `precision`은 0(8비트 정수), -1(8비트 정수지만 uint8이 아닌 double() 입력에서 생성), 1(16bpc 부동소수점 또는 폴백으로 16비트 부호 있는 정수), 2(32bpc 부동소수점)예요. `nSamples`개 샘플로 평균 시간을 계산해요.

모든 파라미터는 선택 사항이에요. 기본값은 너비 x 높이 1024 x 1024, 채널 4(RGBA), screenid는 최대 id, 샘플 100개, 미리 올리되 그리지 않음, 표준 저장, 8비트 uint 입력에서 8비트 정수 정밀도예요. 평균 지속 시간을 보여 줘요.

각 실행마다 `Screen('MakeTexture')`로 새 텍스처를 만들고, 그래픽 카드에 미리 올려 그 측면도 측정한 뒤 텍스처를 다시 삭제해요. 이 테스트는 텍스처 관리 시간의 최악 또는 상한 숫자를 줘요. 비슷한 크기 텍스처 처리는 내부 최적화 때문에 더 빠른 경우가 많아요.

원본 파일은 `Psychtoolbox/PsychTests/MakeTextureTimingTest.m`이에요.
