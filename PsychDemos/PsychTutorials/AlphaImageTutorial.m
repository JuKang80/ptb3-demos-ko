function AlphaImageTutorial
% AlphaImageTutorial
%
% Screen('DrawTexture') 명령을 사용해, 마우스 커서 위치에 고정된
% 가우시안 마스크 이미지를 표시합니다.
%
% 가우시안 투명도 마스크로 가려진 이미지를 표시하여 OpenGL Alpha 블렌딩을
% 어떻게 활용하는지 보여 줍니다.
%
% 각 프레임마다 먼저 이미지를 그리고, 그 위에 투명도 마스크 역할을 하는
% Texture를 덮어 그려 이미지의 일부만 남깁니다.
%
% 여기서는 이미지를 담은 Texture 하나와 마스크를 정의하는 Texture 하나,
% 이렇게 두 개의 Texture만 사용한다는 점에 유의하세요.
%
% 함께 보기: PsychDemos, MovieDemo, DriftDemo

% HISTORY
%
% mm/dd/yy
%
%  6/28/04    awi     Adapted from Denis Pelli's DriftDemo.m for OS 9
%  7/18/04    awi     Added Priority call.  Fixed.
%  9/8/04     awi     Added Try/Catch, cosmetic changes to comments and see also.
%  1/4/05     mk      Adapted from awi's DriftDemoOSX.
%  24/1/05    fwc     Adapted from AlphaImageDriftDemoOSX, bug in
%                     drawtexture prevents it from doing what I really want
%  28/1/05    fwc     Yeah, works great now after bug was removed from
%                     drawtexture by mk, cleaned up code
%  02/07/05   fwc     slightly simplified demo by removing some options
%                       such as automode
%  3/30/05    awi     Added 'BlendFunction' call to set alpha blending mode
%                     The default alpha blending mode for Screen has
%                     changed, this added call sets it to the previous
%                     default.
%  4/23/05    mk      Small modifications to make it compatible with
%                     "normal" Screen.mexmac.
%  12/31/05   mk      Small modifications to make it compatible with Matlab-5
%  10/14/06   dhb     Rename without OSX bit.  Fewer warnings.
%             dhb     More comments, cleaned.

% PsychDefaultSetup(featurelevel) - Psychtoolbox의 표준 설정을 수행합니다.
% feature level 2는 PTB가 0~1 범위의 색상 값을 클램핑 없이 사용하도록 설정합니다.
PsychDefaultSetup(2);

% Screen은 창을 열 때 구성과 성능을 많이 점검하며, 그 과정에서
% 상세한 정보를 상당히 많이 출력합니다. 아래 명령들은 그런 점검 출력을
% 억제해 데모가 곧바로 실행되도록 합니다. 상세한 점검을 하는 방법은
% ScreenTest를 예로 들어 보세요.
oldVisualDebugLevel = Screen('Preference', 'VisualDebugLevel', 3);
oldSupressAllWarnings = Screen('Preference', 'SuppressAllWarnings', 1);
oldSkipSyncTests = Screen('Preference', 'SkipSyncTests', 2);

% 표준 코딩 관행에 따라 try/catch를 사용해 오류가 나도 정리(cleanup)가 되도록 합니다.
try
	% 명령 창에 인사말을 출력합니다
	fprintf('\nAlphaImageDemo\n');
	
	% 화면 목록을 가져와 화면 번호가 가장 큰 화면을 선택합니다.
	% 화면 0은 정의상 메뉴 막대가 있는 디스플레이입니다. 모니터 두 대를 연결한 경우
	% 보통 메뉴 막대가 없는 쪽을 자극 표시용 화면으로 사용합니다. 화면 번호가 가장 큰
	% 디스플레이를 고르는 것이 자극을 어디에 표시할지에 대한 가장 좋은 추정입니다.
	screenNumber=max(Screen('Screens'));
	
	% 더블 버퍼링되는 전체 화면 창을 열고, 회색 배경과
	% 전면/후면 버퍼를 그립니다.
	[w, wRect]=PsychImaging('OpenWindow',screenNumber, 0.5, [], 32, 2);
	
	% 이것이 사용할 Alpha 블렌딩 모드입니다
	Screen(w,'BlendFunction',GL_SRC_ALPHA, GL_ONE_MINUS_SRC_ALPHA);
	
	% 흰색, 회색, 검은색에 해당하는 색상 값을 찾습니다.
	black=BlackIndex(w);
	gray=GrayIndex(w);
	white=WhiteIndex(w);
	
	% 이미지를 불러와 MATLAB 행렬로 저장된 데이터를 'MakeTexture'로
	% Psychtoolbox OpenGL Texture로 변환합니다.
	myimgfile = [ PsychtoolboxRoot 'PsychDemos' filesep 'AlphaImageDemo' filesep 'konijntjes1024x768.jpg'];
	fprintf('Using image ''%s''\n', myimgfile);
	imdata=imread(myimgfile);
	
	% 이미지가 화면 크기보다 크면 잘라 냅니다. MakeTexture에서는
	% 이미지 크기 조정이 되지 않습니다.
	[iy, ix, iz]=size(imdata); %#ok<NASGU>
	[wW, wH]=WindowSize(w);
	if ix>wW || iy>wH
		fprintf('Image size exceeds screen size\n');
		fprintf('Image will be cropped\n');
	end
	if ix>wW
		cl=round((ix-wW)/2);
		cr=(ix-wW)-cl;
	else
		cl=0;
		cr=0;
	end
	if iy>wH
		ct=round((iy-wH)/2);
		cb=(iy-wH)-ct;
	else
		ct=0;
		cb=0;
	end
	
	% Texture와 rect를 준비합니다
	imagetex=Screen('MakeTexture', w, imdata(1+ct:iy-cb, 1+cl:ix-cr,:));
	tRect=Screen('Rect', imagetex);
	[ctRect, dx, dy]=CenterRect(tRect, wRect);
	
	% 투명도 마스크로 사용할 Luminance+Alpha 행렬을 만듭니다:
	% Layer 1(Luminance)은 배경의 휘도 값 'gray'로 채웁니다.
	ms = 100;
	transLayer = 2;
	[x,y] = meshgrid(-ms:ms, -ms:ms);
	maskblob = ones(2*ms+1, 2*ms+1, transLayer) * gray;
	size(maskblob);
	
	% Layer 2(투명도, 즉 Alpha)는 가우시안 투명도 마스크로 채웁니다.
	xsd = ms/2.0;
	ysd = ms/2.0;
	maskblob(:,:,transLayer)= white - exp(-((x/xsd).^2)-((y/ysd).^2))*white;
	
	% 투명도 마스크 Texture 하나를 만듭니다
	masktex=Screen('MakeTexture', w, maskblob);
	mRect=Screen('Rect', masktex);
	fprintf('Size image texture: %d x %d\n', RectWidth(tRect), RectHeight(tRect));
	fprintf('Size  mask texture: %d x %d\n', RectWidth(mRect), RectHeight(mRect));
	
	% 빈 화면으로 지웁니다
	Screen('FillRect',w, gray);
	Screen('Flip', w);
	
	% 마우스 위치를 화면 중앙으로 초기화합니다
	[a,b]=WindowCenter(w);
	SetMouse(a,b,screenNumber);
	HideCursor;
	
	% 속도를 위해 프로세스 우선순위를 높입니다
	priorityLevel=MaxPriority(w);
	Priority(priorityLevel);
	
	% Texture를 미리 불러옵니다
	Screen('DrawTexture', w, imagetex);
	Screen('DrawTexture', w, masktex);
	Screen('FillRect',w, gray);
	Screen('Flip', w);
	
	mode = 0;
	
	% 마우스 추적 메인 루프
	mxold=0;
	myold=0;
	while (1)
		% 실시간 우선순위에서 시스템에 과부하가 걸리지 않도록
		% 매 루프마다 최소 10ms를 기다립니다:
		WaitSecs(0.01);
		
		% 마우스가 움직였을 때만 다시 그립니다:
		[mx, my, buttons]=GetMouse(screenNumber);
		if (mx~=mxold || my~=myold)
			myrect=[mx-ms my-ms mx+ms+1 my+ms+1]; % 현재 마우스 위치를 중심으로 dRect 배치
			dRect = ClipRect(myrect,ctRect);
			sRect=OffsetRect(dRect, -dx, -dy);
			
			if ~IsEmptyRect(dRect)
				
				if mode == 0
					% 이미지 전체를 그립니다:
					Screen('DrawTexture', w, imagetex);
					% 사용자에게 종료 방법을 알려 주는 안내 문구입니다.
					Screen('DrawText', w, 'No mask Visible.  Click mouse to begin...', 20, 20, black);
				end
				
				if mode == 1
					% 이미지 전체를 그립니다:
					Screen('DrawTexture', w, imagetex);
					
					% 선택된 조리개(Aperture) 사각형을 그립니다:
					Screen('FillRect', w, [1 0 0 0.25], dRect);
					% 사용자에게 종료 방법을 알려 주는 안내 문구입니다.
					Screen('DrawText', w, 'Red FillRect with 0.25 alpha.  Click mouse for next mode...', 20, 20, black);
				end
				
				if mode >= 2
					% 현재 프레임의 이미지를 그립니다:
					Screen('DrawTexture', w, imagetex, sRect, dRect);
					if mode==2;Screen('DrawText', w, 'No mask, just destination rect.  Click mouse for next mode...', 20, 20, black);end
				end
				
				if mode == 3
					% 가우시안 Alpha 마스크로 덧그려 Alpha 블렌딩합니다
					Screen('DrawTexture', w, masktex, [], myrect);
					% 사용자에게 종료 방법을 알려 주는 안내 문구입니다.
					Screen('DrawText', w, 'Gaussian mask.  Click mouse to exit...', 20, 20, black);
				end
							
				% 결과를 화면에 표시합니다:
				Screen('Flip', w);
			end
		end
		mxold=mx;
		myold=my;
		
		% 마우스 클릭으로 루프를 빠져나갑니다
		if find(buttons)
			while any(buttons)
				[mx, my, buttons]=GetMouse(screenNumber);
			end
			
			mode = mode + 1;
			
			if mode == 4
				break;
			end
		end
	end
	
	% 화면 창과 오프스크린 창을 닫는 같은 명령으로
	% Texture도 함께 닫힙니다.
	sca;
	ShowCursor;
	Priority(0);
	
	% 환경 설정을 되돌립니다
	Screen('Preference', 'VisualDebugLevel', oldVisualDebugLevel);
	Screen('Preference', 'SuppressAllWarnings', oldSupressAllWarnings);
	Screen('Preference', 'SkipSyncTests', oldSkipSyncTests);
	
	% 이 "catch" 구역은 위 "try" 구역에서 오류가 났을 때 실행됩니다.
	% 중요한 점은 화면 창이 열려 있으면 반드시 닫아 준다는 것입니다.
catch
	
	sca;
	ShowCursor;
	Priority(0);
	
	% 환경 설정을 되돌립니다
	Screen('Preference', 'VisualDebugLevel', oldVisualDebugLevel);
	Screen('Preference', 'SuppressAllWarnings', oldSupressAllWarnings);
	Screen('Preference', 'SkipSyncTests', oldSkipSyncTests);

	psychrethrow(psychlasterror);
end
