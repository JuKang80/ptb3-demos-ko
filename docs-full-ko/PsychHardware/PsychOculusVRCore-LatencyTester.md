# PsychOculusVRCore('LatencyTester') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/PsychOculusVRCore-LatencyTester
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [PsychOculusVRCore('LatencyTester') — Rift DK2 내장 지연 테스터 구동·조회](../../docs/PsychHardware/PsychOculusVRCore-LatencyTester.md)

---

##### Psychtoolbox > PsychOculusVRCore.{mex*} 하위 함수

```matlab
result = PsychOculusVRCore('LatencyTester', oculusPtr, cmd);
```

Oculus Rift DK2 장치 `oculusPtr`의 지연 테스터(latency tester)를 구동하거나 조회합니다.

`cmd`는 명령 코드입니다.

- `0`: 다음 테스트 그리기 색상을 0 ~ 255 범위의 `[r, g, b]` 벡터로 가져옵니다.
- `1`: 가장 최근의 지연 테스트 결과를 초 단위의 5개 성분 벡터 `latency`로 가져옵니다.
  - `latency[1]` = `LatencyRender`: (초) 렌더 IMU 샘플과 스캔아웃(scanout) 사이의 마지막 소요 시간.
  - `latency[2]` = `LatencyTimewarp`: (초) 타임워프 IMU 샘플과 스캔아웃 사이의 마지막 소요 시간.
  - `latency[3]` = `LatencyPostPresent`: (초) Vsync와 스캔아웃 사이의 평균 소요 시간.
  - `latency[4]` = `ErrorRender`: (초) 렌더 예측 스캔아웃 시각의 마지막 오차.
  - `latency[5]` = `ErrorTimewarp`: (초) 타임워프 예측 스캔아웃 시각의 마지막 오차.

`cmd`를 실행할 수 없으면 빈 결과 `[]`를 반환합니다.

### 관련 항목

(없음)
