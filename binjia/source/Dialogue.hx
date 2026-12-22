// Dialogue.hx
package;

import flixel.FlxG;
import flixel.FlxSprite;
import flixel.group.FlxSpriteGroup;
import flixel.text.FlxText;
import flixel.util.FlxColor;
import openfl.utils.Assets;

using StringTools;

class Dialogue extends FlxSpriteGroup
{
	private var lines:Array<String> = [];
	private var speakers:Array<String> = [];
	public var index:Int = 0;
	private var isTalking:Bool = false;
	public var currentSpeaker:String = "";

	private var fullLine:String = "";
	private var charCount:Int = 0;
	private var charTimer:Float = 0;
	private var charDelay:Float = 0.04; // 글자 하나당 간격(초)

	private var box:FlxSprite;
	private var nameText:FlxText;
	private var bodyText:FlxText;

	public function new()
	{
		super();

		box = new FlxSprite(11, 313);
		box.loadGraphic("assets/images/textbox.png");
		add(box);

		nameText = new FlxText(30, 322, box.width - 40, "", 20);
		nameText.setFormat("assets/fonts/hehe.ttf", 20, FlxColor.WHITE);
		add(nameText);

		bodyText = new FlxText(30, 352, box.width - 40, "", 24);
		bodyText.setFormat("assets/fonts/hehe.ttf", 20, FlxColor.WHITE);
		add(bodyText);

		visible = false;
	}

	public function TextLineMan(txtPath:String):Void
	{
		lines = [];
		speakers = [];

		if (!Assets.exists(txtPath))
		{
			trace("파일 없음: " + txtPath);
			return;
		}

		var rawLines = Assets.getText(txtPath).replace("\r\n", "\n").split("\n");
		for (raw in rawLines)
		{
			var line = raw.trim();
			if (line == "")
				continue;

			if (line.startsWith(":"))
			{
				var secondColon = line.indexOf(":", 1);
				if (secondColon != -1)
				{
					speakers.push(line.substr(1, secondColon - 1).trim());
					lines.push(line.substr(secondColon + 1).trim());
					continue;
				}
			}

			speakers.push("");
			lines.push(line);
		}

		if (lines.length == 0)
			return;

		index = 0;
		isTalking = true;
		visible = true;
		FlxG.keys.reset();
		startCurrentLine();
	}

	private function startCurrentLine():Void
	{
		nameText.text = speakers[index];
		currentSpeaker = speakers[index];
		fullLine = lines[index].split("\\n").join("\n");
		charCount = 0;
		charTimer = 0;
		bodyText.text = "";
	}

	override public function update(elapsed:Float):Void
	{
		super.update(elapsed);

		if (!isTalking)
			return;

		if (charCount < fullLine.length)
		{
			charTimer += elapsed;
			while (charTimer >= charDelay && charCount < fullLine.length)
			{
				charTimer -= charDelay;
				var ch = fullLine.charAt(charCount);
				if (ch != " " && ch != "\n")
				{
					FlxG.sound.play("assets/sounds/pixelText.ogg", 0.4);
				}
				charCount++;
				bodyText.text = fullLine.substr(0, charCount);
			}
		}

		if (FlxG.keys.anyJustPressed([ENTER, SPACE, Z]))
		{
			if (charCount < fullLine.length)
			{
				charCount = fullLine.length;
				bodyText.text = fullLine;
			}
			else
			{
				index++;
				if (index < lines.length)
				{
					startCurrentLine();
				}
				else
				{
					isTalking = false;
					visible = false;
					FlxG.keys.reset();
				}
			}
		}
	}
}
