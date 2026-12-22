package;

import openfl.display.Sprite;
import flixel.FlxGame;
import flixel.system.FlxSplash;

class Main extends Sprite
{
	public function new()
	{
		super();
		FlxSplash.nextState = MainMenuState;
		addChild(new FlxGame(0, 0, FlxSplash, 1, 60, 60, true));
	}
}
