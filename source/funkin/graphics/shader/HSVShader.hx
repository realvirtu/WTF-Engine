package funkin.graphics.shader;

/**
 * A shader for adjusting the HSV of a texture.
 */
class HSVShader extends FunkinShader
{
	public var hue(default, set):Float;
	public var saturation(default, set):Float;
	public var value(default, set):Float;

	public function new()
	{
		super('hsv');

		hue = 0;
		saturation = 0;
		value = 0;
	}

	@:noCompletion
	inline function set_hue(value:Float):Float
	{
		setFloat('hue', value);

		return hue = value;
	}

	@:noCompletion
	inline function set_saturation(value:Float):Float
	{
		setFloat('saturation', value);

		return saturation = value;
	}

	@:noCompletion
	inline function set_value(value:Float):Float
	{
		setFloat('value', value);

		return this.value = value;
	}
}
