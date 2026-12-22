package;

import flixel.FlxState;
import flixel.FlxSprite;
import flixel.graphics.frames.FlxAtlasFrames;
import flixel.FlxG;
import flixel.input.keyboard.FlxKey;

/**
 * ...
 * @author CDGOOP
 */

class MainMenuState extends FlxState
{
	override public function create()
	{
		super.create();
		
		//bg ye bg
		var bg = new FlxSprite();
		bg.loadGraphic("assets/images/mainmenu_background.png");
		add(bg);
		
		//bongbin
		var binny = new FlxSprite(100, 100);
		binny.loadGraphic("assets/images/bong.png");
		binny.x = 49;
		binny.y = 49;
		add(binny);	
		
		//uhhhhhh
		var textline = new FlxSprite(100, 100);
		textline.loadGraphic("assets/images/talkson.png");
		textline.x = 210;
		textline.y = 132;
		add(textline);
		
		//title if u cant understand just go die
		var title = new flixel.text.FlxText(28, 28, 0, "Seongbin Love Jia????", 64);
		add(title);
		
		//press enter start slap her ass do u understand bin?
		var ent = new FlxSprite(169, 348);
		ent.frames = FlxAtlasFrames.fromSparrow('assets/images/pressent.png', 'assets/images/pressent.xml');
		ent.animation.addByPrefix('ent', 'enter', 24, true);
		ent.animation.play('ent');
		//ent.x = 169;
		//ent.y = 348;
		add(ent);
		
		
	}


	override public function update(elapsed:Float)
	{
		super.update(elapsed);
		
		if (FlxG.sound.music == null)
		{
			FlxG.sound.playMusic("assets/music/sasugay.ogg", 0.8, true);
		}

		if (FlxG.keys.justPressed.ENTER){
			openSubState(new MainMenuSubstate());
		}
	}
}
