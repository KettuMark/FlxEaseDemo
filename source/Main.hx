package;

import flixel.FlxGame;
import lime.app.Application;
import openfl.display.Sprite;

class Main extends Sprite
{
	public function new()
	{
		super();
		
		var updateRate:Int = Application.current.window.displayMode.refreshRate;
		
		addChild(new FlxGame(0, 0, PlayState, updateRate, updateRate, true));
	}
}
