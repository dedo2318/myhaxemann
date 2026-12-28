package;

import flixel.FlxState;
import flixel.FlxSprite;
import flixel.util.FlxColor;
import flixel.FlxG;

class PlayState extends FlxState
{
	private var board:FlxSprite;
	private var player:Player;
	
	override public function create()
	{
		super.create();
		board = new FlxSprite(100, 100);
		board.makeGraphic(400, 400, FlxColor.GRAY);
		add(board);
		
		player = new Player();
		add(player);
		add(player.bullets);
		FlxG.mouse.load("assets/images/crosshair.png", 1.2, -19, -21);
	}

	override public function update(elapsed:Float)
	{
		super.update(elapsed);
	}
}
