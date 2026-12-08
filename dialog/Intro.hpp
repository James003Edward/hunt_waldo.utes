class RscTitles
{
	class IntroDialog {
		idd = 0;
		duration=3;
		name="IntroText";
		movingEnable = false; 
		objects[] = {};
		controls[] = { IntroPicture, IntroText };

		class IntroText : RscText {
			style="16+2+512";
			lineSpacing=0.950000;
			colorBackground[] = { 1, 1, 1, 0 };
			colorText[] = { 1, 1, 1, 1 };
			x = 0.83; y = 0.97;
			w = 0.18; h = 0.2;
			sizeEx = 0.03;
			text = "10th community\npresents\n\nHunt Waldo";
		};

		class IntroPicture : RscPicture {
			idc = 0;
			x = 1; y = 0.95;
			w = 0.11; h = 0.15;
			text = "dialog\images\10th.paa";
		};
	};
};