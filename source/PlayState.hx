package;

import flixel.FlxG;
import flixel.FlxSprite;
import flixel.FlxState;
import flixel.text.FlxText;
import flixel.tweens.FlxEase;
import flixel.tweens.FlxTween;

class PlayState extends FlxState
{
	var tweenDuration:Float = 2.0;
	var pathWidth:Int = 200;
	var blockSize:Int = 20;
	var textSize:Int = 16;

	var easeNames = [
		"back", "bounce", "circ", "cube", "elastic", "expo", "quad", "quart", "quint", "sine", "smoothStep", "smootherStep"
	];

	var easeFunctions:Array<{name:String, easeIn:Float->Float, easeOut:Float->Float, easeInOut:Float->Float}> = [];

	override public function create()
	{
		super.create();
		FlxG.camera.bgColor = 0xFF808080;

		var screenCenter = FlxG.width / 2;
		var columnX = [
			screenCenter / 2 - pathWidth / 2,
			screenCenter - pathWidth / 2,
			screenCenter + (screenCenter / 2) - pathWidth / 2
		];

		var startY = 20;
		var rowSpacing = textSize + blockSize + blockSize;

		for (name in easeNames) {
			easeFunctions.push({
				name: name,
				easeIn: Reflect.field(FlxEase, name + "In"),
				easeOut: Reflect.field(FlxEase, name + "Out"),
				easeInOut: Reflect.field(FlxEase, name + "InOut")
			});
		}

		for (easeGroup in easeFunctions)
		{
			createEaseDemo(columnX[0], startY, easeGroup.name + "In", easeGroup.easeIn);
			createEaseDemo(columnX[1], startY, easeGroup.name + "Out", easeGroup.easeOut);
			createEaseDemo(columnX[2], startY, easeGroup.name + "InOut", easeGroup.easeInOut);
			
			startY += rowSpacing;
		}
	}

	function createEaseDemo(x:Float, y:Float, name:String, ease:Float->Float)
	{
		var label = new FlxText(0, y, 0, name, textSize);
		label.x = x + (pathWidth / 2) - (label.width / 2);
		add(label);

		var trackY = y + label.height + 4;
		var track = new FlxSprite(x, trackY).makeGraphic(pathWidth, blockSize, 0xFF000000);
		add(track);

		var block = new FlxSprite(x, trackY).makeGraphic(blockSize, blockSize, 0xFFFFFFFF);
		block.antialiasing = true;
		add(block);

		var travelDistance = pathWidth - blockSize;
		
		FlxTween.tween(block, { x: x + travelDistance, angle: 360 }, tweenDuration, {
			type: PINGPONG,
			ease: ease
		});
	}
}