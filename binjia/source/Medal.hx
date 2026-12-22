package;

import flixel.FlxSprite;
import flixel.group.FlxSpriteGroup;
import flixel.math.FlxMath;
#if !js
import sys.io.File;
import sys.FileSystem;
#end

class Medal extends FlxSpriteGroup
{
    private var medal = new FlxSprite();
    private var medalname = new FlxSprite();
    private var bg = new FlxSprite();

    private var medalx = 289;
    private var medaly = 21;

    private var medalnx = 430;
    private var medalny = 57;

    private var bgx = 283;
    private var bgy = 13;

    private var apath:String = "assets/data/savedata.txt";
    private var shit:Int = 0;

    public function new()
    {
        super();

        medal.loadGraphic("assets/images/medals/icon0001.png");
        medalname.loadGraphic("assets/images/medals/MEDALNAME0001.png");
        bg.loadGraphic("assets/images/medals/medal.png");
    }

	public function MedalUnlock(MedalInt:Int):Void
	{
		medal.loadGraphic("assets/images/medals/icon" + StringTools.lpad(Std.string(MedalInt), "0", 4) + ".png");
		medalname.loadGraphic("assets/images/medals/MEDALNAME0" + StringTools.lpad(Std.string(MedalInt), "0", 3) + ".png");

		medal.setPosition(0, 0);
		medalname.setPosition(0, 0);
		bg.setPosition(0, 0);

		if (!members.contains(bg)) add(bg);
		if (!members.contains(medal)) add(medal);
		if (!members.contains(medalname)) add(medalname);
		
		shit = 0;
	}

    override public function update(elapsed:Float):Void
    {
        super.update(elapsed);

        medal.x = FlxMath.lerp(medal.x, medalx, 0.1);
        medal.y = FlxMath.lerp(medal.y, medaly, 0.1);

        medalname.x = FlxMath.lerp(medalname.x, medalnx, 0.1);
        medalname.y = FlxMath.lerp(medalname.y, medalny, 0.1);

        bg.x = FlxMath.lerp(bg.x, bgx, 0.1);
        bg.y = FlxMath.lerp(bg.y, bgy, 0.1);

        shit++;

        if (shit == 90)
        {
            remove(medal, true);
            remove(medalname, true);
            remove(bg, true);
        }
    }
}