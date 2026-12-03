package funkin.util;

import lime.app.Application;
import lime.graphics.bgfx.BGFX;

/**
 * A utility class for handling window-related things.
 */
class WindowUtil
{
	static var BGFX_RESET_FLAGS:Int = BGFX.RESET_FLIP_AFTER_RENDER;

	public static function exit()
	{
		trace('Exiting the game...'.warn());
		trace('This is NOT a crash.'.warn());

		Sys.exit(0);
	}

	public static function setVSync(vsync:Bool)
	{
		if (vsync)
			BGFX_RESET_FLAGS |= BGFX.RESET_VSYNC;
		else
			BGFX_RESET_FLAGS &= ~BGFX.RESET_VSYNC;

		applyResetFlags();
	}

	public static function alert(message:String)
	{
		Application.current.window.alert(message);
	}

	public static function applyResetFlags()
	{
		BGFX.reset(BGFX_RESET_FLAGS);
	}
}
