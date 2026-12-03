package funkin;

import flixel.FlxObject;
import flixel.FlxState;
import funkin.assets.FunkinCache;
import funkin.data.character.CharacterRegistry;
import funkin.data.dialogue.ConversationRegistry;
import funkin.data.dialogue.DialogueBoxRegistry;
import funkin.data.dialogue.SpeakerRegistry;
import funkin.data.event.EventRegistry;
import funkin.data.freeplay.album.AlbumRegistry;
import funkin.data.freeplay.player.PlayerRegistry;
import funkin.data.note.kind.NoteKindRegistry;
import funkin.data.note.style.NoteStyleRegistry;
import funkin.data.song.SongRegistry;
import funkin.data.stage.StageRegistry;
import funkin.data.sticker.StickerRegistry;
import funkin.data.story.LevelRegistry;
import funkin.input.Controls;
import funkin.modding.ModHandler;
import funkin.modding.module.ModuleHandler;
import funkin.save.Save;
import funkin.ui.Transition;
import funkin.ui.title.TitleState;
import funkin.util.plugins.ReloadPlugin;
import funkin.util.plugins.StickerPlugin;
#if FEATURE_DISCORD_RPC
import funkin.api.DiscordRPC;
#end
#if FEATURE_SCREENSHOTS
import funkin.util.plugins.ScreenshotPlugin;
#end

/**
 * An `FlxState` for initializing the game.
 * This is what sets up all the save and initializing stuff.
 */
class InitState extends FlxState
{
	#if FEATURE_FOCUS_LOST_VOLUME
	var lastFocusVolume:Null<Float>;
	#end

	override function create()
	{
		super.create();

		// Flixel
		FlxG.fixedTimestep = false;
		FlxG.game.focusLostFramerate = 30;
		FlxG.inputs.resetOnStateSwitch = false;
		FlxG.mouse.visible = false;
		FlxObject.defaultMoves = false;

		@:privateAccess
		FlxG.mouse._visibleWhenFocusLost = false;

		#if FEATURE_FOCUS_LOST_VOLUME
		FlxG.signals.focusLost.add(onLoseFocus);
		FlxG.signals.focusGained.add(onGainFocus);
		#end

		#if FEATURE_DISCORD_RPC
		DiscordRPC.init();
		#end

		Save.instance = new Save();
		Save.instance.load();

		ModHandler.init();

		// Plugins
		StickerPlugin.init();
		ReloadPlugin.init();
		#if FEATURE_SCREENSHOTS
		ScreenshotPlugin.init();
		#end

		FunkinCache.cacheShaders();

		// Instances
		Conductor.instance = new Conductor();
		Controls.instance = new Controls();

		// Registries
		CharacterRegistry.instance = new CharacterRegistry();
		StageRegistry.instance = new StageRegistry();
		SongRegistry.instance = new SongRegistry();
		LevelRegistry.instance = new LevelRegistry();
		PlayerRegistry.instance = new PlayerRegistry();
		EventRegistry.instance = new EventRegistry();
		NoteKindRegistry.instance = new NoteKindRegistry();
		NoteStyleRegistry.instance = new NoteStyleRegistry();
		DialogueBoxRegistry.instance = new DialogueBoxRegistry();
		SpeakerRegistry.instance = new SpeakerRegistry();
		ConversationRegistry.instance = new ConversationRegistry();
		StickerRegistry.instance = new StickerRegistry();
		AlbumRegistry.instance = new AlbumRegistry();

		loadRegistries();

		// Initializes the transition
		// Switches to the title state
		Transition.init();
		Transition.switchState(() -> new TitleState(), NONE);
	}

	#if FEATURE_FOCUS_LOST_VOLUME
	function onLoseFocus()
	{
		if (Preferences.autoPause)
			return;

		lastFocusVolume = FlxG.sound.volume;

		FlxG.sound.volume *= 0.25;
	}

	function onGainFocus()
	{
		if (Preferences.autoPause || lastFocusVolume == null)
			return;

		FlxG.sound.volume = lastFocusVolume;
	}
	#end

	public static function loadRegistries()
	{
		// Loads registries
		CharacterRegistry.instance.load();
		StageRegistry.instance.load();
		SongRegistry.instance.load();
		LevelRegistry.instance.load();
		PlayerRegistry.instance.load();
		EventRegistry.instance.load();
		NoteKindRegistry.instance.load();
		NoteStyleRegistry.instance.load();
		DialogueBoxRegistry.instance.load();
		SpeakerRegistry.instance.load();
		ConversationRegistry.instance.load();
		StickerRegistry.instance.load();
		AlbumRegistry.instance.load();

		// Loads modules
		ModuleHandler.load();
	}
}
