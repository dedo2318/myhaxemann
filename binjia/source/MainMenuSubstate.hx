package;

import flixel.FlxG;
import flixel.FlxSubState;
import flixel.text.FlxText;
import flixel.util.FlxColor;
import flixel.FlxSprite;
import flixel.graphics.frames.FlxAtlasFrames;

/**
 * ...
 * @author CDGOOP
 */
class MainMenuSubstate extends FlxSubState
{
	public var currentCh = 0;
	private var arrow = new FlxSprite();
	
	public function new() 
	{
		super(0x80000000);
	}
	
	override public function create():Void
	{
		super.create();
		var title = new FlxText(111, 37, 0, "챕터를 골라 주세요", 40);
		var bin = new FlxSprite();
		var bi = new FlxSprite();
		
		title.setFormat("assets/fonts/hehe.ttf", 20, FlxColor.WHITE);
		bin.loadGraphic("assets/images/seongbitch.png");
		bi.loadGraphic("assets/images/danbitch.png");
		
		bin.setPosition(90, 201);
		bi.setPosition(440, 201);
		
		arrow.frames = FlxAtlasFrames.fromSparrow('assets/images/arrow.png', 'assets/images/arrow.xml');
		arrow.animation.addByPrefix('arrow', 'arrow', 24, true);
		arrow.animation.play('arrow');

		arrow.setPosition(167, 124);
		
		add(bin);
		add(bi);
		add(title);
		add(arrow);
		
	}
	
	override public function update(elapsed:Float):Void
	{
		super.update(elapsed);
		
		if (FlxG.keys.justPressed.RIGHT){
			currentCh = 1;
			arrow.setPosition(553, 131);
		}
		
		if (FlxG.keys.justPressed.LEFT){
			currentCh = 0;
			arrow.setPosition(167, 124);
		}
		
		if (FlxG.keys.justPressed.ENTER)
		{
			if (FlxG.sound.music != null)
				FlxG.sound.music.stop();

			if (currentCh == 0)
			{
				FlxG.camera.fade(0xFF000000, 0.3, false, () ->
					FlxG.switchState(new PlayState()));
			}
			else if (currentCh == 1)
			{
				FlxG.camera.fade(0xFF000000, 0.3, false, () ->
					FlxG.switchState(new DanbiState()));
			}
		}
	}
	
}