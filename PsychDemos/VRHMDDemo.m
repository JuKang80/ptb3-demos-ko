function VRHMDDemo(stereoscopic, checkerboard, withGazeTracking, deviceindex)
%
% VRHMDDemo([stereoscopic=1][, checkerboard=0][, withGazeTracking=0][, deviceindex=0])
%
% VR HMD(예: Oculus VR Rift DK2)의 가장 기본적인 설정을 다루는 아주 기초적인
% 데모입니다. 가장 먼저 연결된 HMD를 모노 또는 스테레오 디스플레이로 사용하기
% 위해 필요한 최소한의 단계, 즉 코드 한 줄만 보여줍니다.
%
% 'stereoscopic'을 1(기본값)로 설정하면 HMD를 스테레오(stereoscopic)
% 디스플레이로 구성합니다. 0으로 설정하면 모노스코픽(monoscopic)
% 디스플레이로 구성합니다.
%
% 'checkerboard'를 1로 설정하면 일반 테스트 이미지 대신 체커보드 패턴을
% 그립니다.
%
% 선택적 파라미터 'withGazeTracking'에 0이 아닌 값을 주면, 시선 추적(eye
% tracking)을 지원하는 VR HMD에서 시선 추적 기능을 간단히 시험해 볼 수
% 있습니다. 이 기능은 적어도 v3.0.19.1 기준 공식 Psychtoolbox 릴리즈에는
% 아직 포함되어 있지 않으며, 이 데모에서 사용하는 api는 매우 실험적이고
% 하위 호환되지 않는 변경이 일어날 수 있다는 점에 유의하세요!
%
% 'deviceindex'를 지정하면 해당 인덱스의 HMD를 선택합니다. 지정하지 않으면
% 첫 번째 HMD(deviceindex 0)가 선택됩니다.
%
% 이 데모는 정적인 단순 2D 이미지 하나(스테레오 모드에서는 이미지 쌍)를
% 렌더링한 뒤, 키를 누를 때까지 반복해서 표시하기만 합니다.

% History:
% 05-Sep-2015  mk Written.
% 30-Mar-2017  mk Adapt to the reality of new VR runtimes.

% 통일된 키매핑(keymapping)과 단위 색상 범위를 설정합니다:
PsychDefaultSetup(2);

if nargin < 1 || isempty(stereoscopic)
  stereoscopic = 1;
end

if nargin < 2 || isempty(checkerboard)
  checkerboard = 0;
end

% 기본적으로 시선 추적 시험을 비활성화합니다:
if nargin < 3 || isempty(withGazeTracking)
  withGazeTracking = 0;
end

if withGazeTracking
  % eye tracking이 필요하다고 알립니다:
  reqGazeTracking = 'Eyetracking ';
else
  reqGazeTracking = '';
end

if nargin < 4
  deviceindex = [];
end

% 가장 큰 id의 화면을 Oculus 출력 디스플레이로 선택합니다:
screenid = max(Screen('Screens'));

% 검은색 배경 clear color로 전체 화면 온스크린 창을 엽니다:
PsychImaging('PrepareConfiguration');

% 최종 task 요구사항을 구성합니다:
basicReqs = ['NoTimingSupport NoTimestampingSupport ' reqGazeTracking];

% 벤치마킹을 위해 타임스탬프는 수집하지만, 특별히 정밀하거나 신뢰할 만할 필요는 없습니다:
if ~stereoscopic
  % 양쪽 눈에 같은 이미지를 표시해 HMD가 일반 "모노스코픽(monoscopic)"
  % 디스플레이 모니터처럼 동작하도록 설정합니다:
  hmd = PsychVRHMD('AutoSetupHMD', 'Monoscopic', basicReqs, [], [], deviceindex);
else
  % 스테레오 표시를 위해 설정합니다:
  hmd = PsychVRHMD('AutoSetupHMD', 'Stereoscopic', basicReqs, [], [], deviceindex);
end

if isempty(hmd)
  fprintf('No support for VR, so can not run this demo. Bye.\n');
  return;
end

[win, rect] = PsychImaging('OpenWindow', screenid);
hmdinfo = PsychVRHMD('GetInfo', hmd);

% 설정 환경이 지원하지 않으면 시선 추적 시험을 비활성화합니다:
if withGazeTracking && ~hmdinfo.eyeTrackingSupported
  withGazeTracking = 0;
end

Screen('TextStyle', win, 1);
Screen('TextSize', win, 100);

if checkerboard
  % 일반 체커보드 패턴을 텍스처로 적용합니다:
  bv = zeros(32);
  wv = ones(32);
  myimg = double(repmat([bv wv; wv bv],32,32) > 0.5);
  mytex = Screen('MakeTexture', win, myimg, [], 1);
end

% 스테레오 모드에서는 각 눈마다 하나의 뷰(view)를 렌더링합니다:
vbl = [];
while ~KbCheck
  for eye = 0:stereoscopic
    Screen('SelectStereoDrawBuffer', win, eye);
    Screen('FillRect', win, [0 0 1]);
    if checkerboard
      Screen('DrawTexture', win, mytex);
    end
    Screen('FrameRect', win, [1 1 0], [], 20);
    if ~checkerboard
      Screen('FillOval', win, [0.5 0.5 0.5], CenterRect([0 0 700 700], rect));
      DrawFormattedText(win, sprintf('HELLO\nWORLD!\n%i', eye), 'center', 'center', [0 1 0]);
    end
    Screen('FillOval', win, [mod(GetSecs, 1) 0 0], CenterRect([0 0 10 10], rect));

    if withGazeTracking
      if eye == 0
        state = PsychVRHMD('PrepareRender', hmd, [], 4);
      end

      Screen('FrameArc',win, [0,1,1], CenterRect([0 0 500 500], rect), mod(GetSecs, 10) * 36, 10, 20);
      for i = 1:length(state.gazeStatus)
        % fprintf('Eye %i: status %i pos = %i %i\n', i, state.gazeStatus(i), state.gazePos{i}(1), state.gazePos{i}(2));
        % disp(state.gazeRayLocal{i}.gazeC);
        if state.gazeStatus(i) >= 3
          Screen('DrawDots', win, state.gazePos{i}, 5, [1, 0, i - 1], [], 1);
        end
      end
    end
  end
  vbl(end+1) = Screen('Flip', win); %#ok<AGROW>
end

KbStrokeWait;
sca;

close all;
plot(1000 * diff(vbl));
fps = 1 / mean(diff(vbl)) %#ok<NOPRT,NASGU>

end
