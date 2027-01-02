# TextureChannelsTest — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/TextureChannelsTest
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [TextureChannelsTest — 행렬 채널과 RGBA Texture 대응 테스트](../../docs/PsychTests/TextureChannelsTest.md)

---

##### > Psychtoolbox > PsychTests

```matlab
TextureChannelsTest
```

행렬 계층(matrix layers)이 RGBA Texture 채널에 올바르게 할당되는지 테스트합니다.

### 테스트 중 화면에 보여야 하는 순서

- 검은 배경 위의 빨간 사각형. 키 입력!
- 검은 배경 위의 초록 사각형. 키 입력!
- 검은 배경 위의 파란 사각형. 키 입력!
- 검은 화면. 키 입력!

종료.

다른 순서로 다른 색상이 보인다면, 머신 엔디언(endian) 문제 등으로 인해 `Screen('MakeTexture')`의 RGBA 경로에 문제가 있는 것입니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychTests/TextureChannelsTest.m`
