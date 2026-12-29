package funkin.options.categories;

class MobileOptions extends TreeMenuScreen {
	public function new() {
		super('optionsTree.mobile-name', 'optionsTree.mobile-desc', 'MobileOptions.');

		add(new ArrayOption(getNameID('modsFolder'), getDescID('modsFolder'), Options.MODS_FOLDER_NAMES, Options.MODS_FOLDER_NAMES, 'modsFolderName'));
		add(new Checkbox(getNameID('mobileFps'), getDescID('mobileFps'), 'mobileFps', () -> funkin.backend.system.framerate.Framerate.debugMode = Options.mobileFps ? 1 : 0));
		add(new Checkbox(getNameID('keepScreenOn'), getDescID('keepScreenOn'), 'keepScreenOn', () -> lime.system.System.allowScreenTimeout = !Options.keepScreenOn));
		add(new Checkbox(getNameID('pcInput'), getDescID('pcInput'), 'pcInput'));
		add(new ArrayOption(getNameID('hapticsMode'), getDescID('hapticsMode'), funkin.mobile.system.Haptics.MODES, funkin.mobile.system.Haptics.MODES, 'hapticsMode', (_) -> funkin.mobile.system.Haptics.preview()));
		add(new NumOption(getNameID('hapticsIntensity'), getDescID('hapticsIntensity'), funkin.mobile.system.Haptics.MIN_INTENSITY, funkin.mobile.system.Haptics.MAX_INTENSITY, 0.1, 'hapticsIntensity', (_) -> funkin.mobile.system.Haptics.preview()));
	}
}
