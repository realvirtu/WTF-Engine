package funkin.assets;

import cpp.vm.Gc;
import flixel.addons.display.FlxRuntimeShader;
import funkin.util.FileUtil;
import lime.utils.Assets as LimeAssets;
import openfl.display3D._internal.ShaderCache;
import openfl.utils.Assets as OpenFlAssets;

/**
 * A class for handling sound and image cache.
 * 
 * For now, its main purpose is clearing the cache... and caching shaders.
 */
class FunkinCache
{
	@:access(flixel.addons.display.FlxRuntimeShader)
	public static function cacheShaders()
	{
		// Precompiles the game's shaders
		// Good for allowing Freeplay to load immediately
		for (shader in FlxG.assets.list(TEXT))
		{
			if (!shader.endsWith('.${Constants.FRAG_EXT}'))
				continue;

			try
			{
				var shader:FlxRuntimeShader = new FlxRuntimeShader(FileUtil.getText(shader));

				shader.__context = FlxG.stage.context3D;
				shader.__processOnly = true;
				shader.__initGL();

				ShaderCache.precompile(FlxG.stage.context3D.bgfx, shader.__processedVertexSource, shader.__processedFragmentSource);

				trace('Caching shader $shader'.info());
			}
			catch (e)
				continue;
		}
	}

	public static function clearCache()
	{
		clear();

		// Runs garbage collector
		// Pffff I don't know what major means
		Gc.run(true);

		trace('Done clearing cache.'.yellow());
	}

	public static function clearStickers()
	{
		clear('sticker/');

		trace('Done clearing sticker cache.'.yellow());
	}

	static function clear(?prefix:String)
	{
		LimeAssets.cache.clear(prefix);
		OpenFlAssets.cache.clear(prefix);
	}
}
