package;

import flixel.FlxState;
import flixel.FlxSprite;
import flixel.graphics.frames.FlxAtlasFrames;
import flixel.FlxG;
import flixel.input.keyboard.FlxKey;

class DanbiState extends FlxState
{
	private var speakerr1 = new FlxSprite();
	private var speakerr2 = new FlxSprite();
	private var dlg:Dialogue;
	private var mld:Medal;
	private var background = new FlxSprite();
	private var medal1Given:Bool = false;
	
	private var chapter:Int = 0;
	
	override public function create()
	{
		#if debug
		FlxG.debugger.visible = true;
		#else
		FlxG.debugger.visible = false;
		#end
		
		FlxG.sound.playMusic("assets/music/newface.ogg", 0.8, true);
		add(background);
		dlg = new Dialogue();
		mld = new Medal();
		add(speakerr1);
		add(speakerr2);
		add(dlg);
		dlg.TextLineMan("assets/data/danbitext.txt");
		add(mld);
		mld.MedalUnlock(2);

	}

	override public function update(elapsed:Float)
	{
		super.update(elapsed);
		switch (dlg.index)
		{
			case 0:
				background.loadGraphic("assets/images/frbg1.png");
			case 19:
				background.loadGraphic("assets/images/mfc.png");
			case 36:
				background.loadGraphic("assets/images/usagi.png");
			case 51:
				background.loadGraphic("assets/images/heri.png");
				if (!medal1Given){
					medal1Given = true;
					mld.MedalUnlock(1);
				}
				
		}
		
		switch (dlg.currentSpeaker)
		{
			case "하은":
				speakerr1.loadGraphic("assets/images/he.png");
				speakerr1.setPosition(37, 61);
				speakerr1.alpha = 100;

				if (!members.contains(speakerr1))
					add(speakerr1);
					
			case "단비":
				speakerr2.loadGraphic("assets/images/danbitch.png");
				speakerr2.setPosition(497, 94);
				speakerr2.alpha = 100;

				if (!members.contains(speakerr2))
					add(speakerr2);
					
			case "":
				speakerr1.alpha = 0;
				speakerr2.alpha = 0;
				
			case "성빈":
				speakerr1.loadGraphic("assets/images/bong.png");
				speakerr1.setPosition(42,26);
				speakerr1.alpha = 100;

				if (!members.contains(speakerr1))
					add(speakerr1);
			
			default:
		}
	}
}
