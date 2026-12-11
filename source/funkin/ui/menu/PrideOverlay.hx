package funkin.ui.menu;

#if FEATURE_PRIDE_SECRET
import openfl.display.Bitmap;

/**
 * An overlay that displays a pride flag. Why? Because why the hell not.
 */
class PrideOverlay extends Bitmap
{
	static final FLAGS:Array<String> = ['trans', 'nb'];

	public function new()
	{
		final flag:String = FlxG.random.getObject(FLAGS);

		super(FlxG.assets.getBitmapData(Paths.image('ui/menu/pride/$flag')));

		alpha = 0.5;

		FlxG.signals.gameResized.add((_, _) -> onResize());

		onResize();
	}

	function onResize()
	{
		final width:Float = FlxG.scaleMode.gameSize.x;
		final height:Float = FlxG.scaleMode.gameSize.y;

		scaleX = width;
		scaleY = height / 20;
	}
}
#end
