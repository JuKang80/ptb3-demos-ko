# DriftWaitDemo — waitframes로 프레임 갱신 간격 제어 데모

> 📘 원문 번역본: [DriftWaitDemo — 원문 충실 번역](../../docs-full-ko/PsychDemos/DriftWaitDemo.md)

`Screen('DrawTexture')`와 `Screen('Flip')`의 `waitframes` 매개변수를 이용해 모니터 주사 간격마다 지정한 프레임 수만큼 대기하며 격자 애니메이션을 재생하는 데모입니다. 옛 OS 9 `Screen('WaitBlanking')` 동작을 Psychtoolbox-3 방식으로 구현하는 방법을 보여 줍니다.

## 자주 쓰는 예시

```matlab
DriftWaitDemo;         % 기본값(10초 동안 매 1주사 간격마다 갱신)으로 실행
DriftWaitDemo(15, 2);  % 15초 동안 2주사 간격마다 한 번씩 화면 갱신
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `movieDurationSecs` | 애니메이션 전체 재생 시간(초) | `10` |
| `waitframes` | 다음 프레임을 표시하기 전 유지할 모니터 주사 간격 수 | `1` |

## 주의할 점

- `waitframes`를 `1`보다 크게 설정하면 화면이 `waitframes`번의 모니터 새로고침마다 한 번씩만 갱신됩니다.
- `Screen('DrawTexture')`는 MATLAB 이미지 행렬 표시에 쓰고, 선·사각형·타원 같은 일반 도형은 오프스크린 창 대신 표시 창에 직접 그리는 것을 권장합니다.
- 파일 위치는 `Psychtoolbox/PsychDemos/DriftWaitDemo.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/DriftWaitDemo](https://psychtoolbox.org/docs/DriftWaitDemo) · 확인: 2026-12-26 · 관련: [DriftDemo](DriftDemo.md), [DriftDemo2](DriftDemo2.md), [DrawTexture](../Screen/DrawTexture.md), [Flip](../Screen/Flip.md), [CopyWindow](../Screen/CopyWindow.md)</sub>
