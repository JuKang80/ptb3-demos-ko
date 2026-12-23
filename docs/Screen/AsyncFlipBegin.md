# Screen('AsyncFlipBegin')

- **원문 URL**: https://psychtoolbox.org/docs/Screen-AsyncFlipBegin
- **확인 날짜**: 2026-12-23
- **번역 범위**: 공식 `Screen('AsyncFlipBegin')` 문서 전체 요약·재구성 (비동기 `Flip` 예약 동작, 동기 `Screen('Flip')`과의 차이, 진행 중 호출 시 반환 규칙, 이미지 처리 파이프라인·하드웨어 제약 및 주의사항). 단, `dontclear`·`dontsync`·`multiflip` 세부 의미와 반환값 5개의 개별 정의는 원문에서 `Screen Flip?` 참조로 위임되어 본 문서 기준 `미확인`.

## 개요

`Screen('AsyncFlipBegin')`은 지정한 **온스크린 창**의 전면(front)과 후면(back) 디스플레이 표면을 비동기적으로 교체하는 `Flip`을 예약합니다. 일반적인 동기 `Screen('Flip')`과 달리 `Flip` 완료를 기다리지 않고 즉시 제어권을 코드로 돌려줍니다.

```matlab
[VBLTimestamp StimulusOnsetTime FlipTimestamp Missed Beampos] = ...
    Screen('AsyncFlipBegin', windowPtr [, when] [, dontclear] [, dontsync] [, multiflip]);
```

## 주요 인자 및 반환값

| 항목 | 기본값 | 설명 |
|---|---|---|
| `windowPtr` | (필수) | `Flip` 시점에 내용을 표시할 **온스크린 창**의 ID |
| `when` | `0` 또는 생략 시 다음 가능한 **수직 귀선(vertical retrace)** | 요청하는 **자극 시작 시점**(`stimulus onset time`) |
| `dontclear`, `dontsync`, `multiflip` | `미확인` (`Screen Flip?` 참조) | 나머지 인자 설명은 `Screen Flip?` 도움말 참조. 단, `multiflip`에 `0`이 아닌 값을 전달하는 것은 허용되지 않음 |
| `VBLTimestamp`, `StimulusOnsetTime`, `FlipTimestamp`, `Missed`, `Beampos` | — | 완료된 이전 `Flip`의 타임스탬프 및 진단 결과(세부 정의는 `Screen Flip?` 참조) |

## 동기 `Flip`과의 차이 및 실행 흐름

- **동기 `Screen('Flip')`**: `Flip` 작업이 끝날 때까지, 즉 원문 그대로 최소한 요청한 시작 마감 시각 `when`이 지날 때까지 코드 실행이 멈춥니다(`"ie. at least until the requested onset deadline 'when' has passed"`).
  - **[역주]** 원문에 `"ie."`(`i.e.,`의 두 번째 마침표 누락)가 쓰였습니다.
- **비동기 `Screen('AsyncFlipBegin')`**: 요청한 시각 `when`(생략 시 다음 **수직 귀선(vertical retrace)**)에 `Flip`이 일어나도록 준비만 마친 뒤 즉시 코드로 제어권을 반환합니다. 그사이 스크립트는 다른 **온스크린 창**의 `Flip`을 예약하거나 키보드·마우스 입력을 조회하는 등 다른 작업을 계속 수행할 수 있습니다.
- **진행 확인 및 종료 수집**: 비동기 `Flip`의 진행 상태 확인이나 완료 대기·타이밍 정보 수집에는 `Screen('AsyncFlipCheckEnd')` 또는 `Screen('AsyncFlipEnd')`를 사용합니다.
- **이전 비동기 `Flip`이 남아 있을 때 호출한 경우**:
  - 이전에 예약한 비동기 `Flip`이 아직 진행 중이면 해당 작업이 끝날 때까지 기다린 뒤 그 결과(타임스탬프 등)를 반환합니다.
  - 진행 중인 비동기 `Flip`이 없으면 가장 최근에 완료된 비동기 또는 동기 `Flip`의 결과를 반환합니다.
  - 이 자동 대기·반환 기능은 편의용이며, 스크립트 실행과 `Flip` 타이밍을 더 정밀하게 제어하려면 `Screen('AsyncFlipCheckEnd')`나 `Screen('AsyncFlipEnd')` 같은 종료(finalizer) 명령을 사용하는 편이 권장됩니다.

## 사용 시 제약 및 주의사항

공식 문서는 특별한 이유가 없다면 비동기 `Flip` 대신 일반적인 동기 `Flip`을 사용할 것을 권장하며, 다음과 같은 제약을 명시합니다.

- **기본 `Screen()` / OpenGL 접근 제한**: 비동기 `Flip`이 진행 중인 동안에는 해당 부모 **온스크린 창**에 속한 **텍스처**나 오프스크린 창에 아무 작업도 할 수 없습니다. 비동기 `Flip`에 참여하지 않은 다른 **온스크린 창**만 접근할 수 있습니다.
- **이미지 처리 파이프라인(imaging pipeline) 활성화 시 완화 및 실제 한계**:
  - Psychtoolbox 이미지 처리 파이프라인을 활성화하면 비동기 `Flip` 대기 중에도 대상 창을 포함한 모든 창에 그릴 수 있도록 대부분의 제약이 완화됩니다. 이 경우에도 비동기 `Flip` 중인 **온스크린 창**에서의 `Screen('GetImage')` 호출은 금지되며, 오프스크린 창에서의 사용도 문제를 일으킬 수 있습니다.
  - 그러나 이는 이론적 수준에 가까우며, 실제로는 많은 OS·그래픽 드라이버·그래픽 카드가 시스템 버그나 설계 제약 때문에 병렬 그리기와 비동기 `Flip` 부하를 제대로 감당하지 못합니다. 이로 인해 타이밍 불일치, 성능 저하, 심하면 시각 자극 손상·오작동이나 시스템 강제 종료(원문 예시: `Apple MacOS/X 10.4.11` + `ATI Radeon X1600`)까지 발생할 수 있습니다.
  - **[역주]** 원문에 운영체제 명칭이 `"Apple MacOS/X 10.4.11"`로 표기되어 있습니다(정식 구 명칭은 `Mac OS X`, 현행 명칭은 `macOS`).
- **동시 그래픽 작업 회피 권장**: 안정적으로 동작한다고 허용된 제한적 `Screen`/OpenGL 명령조차 일부 하드웨어·드라이버에서는 **자극 시작 시점** 타이밍 정확도를 떨어뜨릴 수 있습니다. 원문 그대로 마감 누락·타이밍 글리치나 기기·그래픽 카드·OS 버전별 비일관된 동작(`"ie. you may experience more missed stimulus deadlines and timing glitches – or inconsistent behaviour accross different computers and graphics cards or operating system releases"`)이 나타날 수 있으므로, 결국 비동기 `Flip` 중에는 사운드·I/O·키보드 확인 등 `Screen`과 무관한 작업을 수행하는 용도에 적합합니다.
  - **[역주]** 원문에 `"ie."`(`i.e.,`의 마침표 누락)와 `"accross"`(`across`의 오타)가 있습니다.
- **시스템 오버헤드**: 병렬 `Flip` 처리는 CPU·GPU·OS에 추가 부하를 주므로, 동시 부하를 안정적으로 감당하지 못하는 시스템에서는 절대 그리기 성능 저하와 타이밍 오류가 늘어날 수 있습니다.
- **구현·디버깅 난이도**: 원문 그대로 모든 병렬 실행 코드와 마찬가지로(`"as any piece of parallely executing code"`) 올바르게 구현하고 디버깅하기가 더 어렵습니다.
  - **[역주]** 원문에 `"parallely"`(`parallelly`의 오타; 문맥상 `in parallel`)가 있습니다.
- **금지 및 비권장 기능**:
  - `multiflip`에 `0`이 아닌 값 전달 금지
  - 감마 테이블(gamma table)의 비동기 갱신은 안정적으로 동작하지 않을 가능성이 높음
  - `stereomode 10`(독립된 두 **온스크린 창**을 쓰는 스테레오 모드)에서는 신뢰할 수 있는 타이밍을 얻기 어렵거나 화면 찢어짐(tearing) 아티팩트가 발생할 수 있음
  - 이미지 처리 파이프라인의 `'UserspaceBufferDrawingPrepare'` 훅 체인(hook-chain) 사용 금지
- **공식 기본 입장**: 원문 그대로 대부분의 코드는 비동기 `Flip` 없이도 효율적으로 작성할 수 있으며, 이득이 비용을 웃도는 소수의 까다로운 특수 사례(`"the benefits outweight the costs"`)를 위해 제공되는 기능입니다.
  - **[역주]** 원문에 `"outweight"`(`outweigh`의 오타)가 있습니다.

## 원문 미확인 사항

- `dontclear`, `dontsync`, `multiflip` 인자의 기본값과 세부 동작(원문은 `Screen Flip?` 참조만 안내하며, 본 문서에는 `multiflip` 비0 금지와 `when`의 `0`/생략 동작만 명시): `미확인`
- 반환값 5개(`VBLTimestamp`, `StimulusOnsetTime`, `FlipTimestamp`, `Missed`, `Beampos`)의 구체적 정의와 단위: `미확인`
- 비0 `multiflip` 또는 `'UserspaceBufferDrawingPrepare'` 훅 체인을 사용했을 때의 구체적 오류 처리 동작: `미확인`
- 최신 OS·드라이버 환경에서의 병렬 그리기 안정성(원문 예시는 `MacOS/X 10.4.11` 기준): `미확인`

## 관련 함수

- `DrawingFinished`
- `WaitUntilAsyncFlipCertain`
- `AsyncFlipBegin` *(원문 `See also`에 자기 자신이 포함됨)*
- `AsyncFlipCheckEnd`
- `AsyncFlipEnd`
- `Flip`
