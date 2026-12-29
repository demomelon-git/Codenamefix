package funkin.menus;
import funkin.backend.FunkinText;

import funkin.backend.assets.ModsFolder;
import funkin.mobile.input.TouchUtil;

/** "What can mods do" screen, opened from Freeplay. */
class ModInfoSubstate extends MusicBeatSubstate {
	var ready:Bool = false;

	override function create() {
		super.create();

		var bg = new FlxSprite().makeGraphic(FlxG.width, FlxG.height, 0xF0081830);
		bg.scrollFactor.set();
		add(bg);

		var text = new FunkinText(40, 60, FlxG.width - 80, [
			'ЧТО МОГУТ МОДЫ',
			'',
			'- Добавлять песни, недели, персонажей и сцены',
			'- Менять меню и состояния игры скриптами (HScript)',
			'- Добавлять ноты с новой механикой и события в чарты',
			'- Использовать шейдеры, видео и свои шрифты',
			'- Добавлять свои настройки в меню опций',
			'- Заменять картинки, музыку и звуки игры',
			'',
			'Папка модов сейчас: ' + ModsFolder.modsPath,
			'',
			'Нажми, чтобы вернуться'
		].join('\n'), 24);
		text.scrollFactor.set();
		add(text);

		add(new NewYearDecor());
		cameras = [FlxG.cameras.list[FlxG.cameras.list.length - 1]];
	}

	override function update(elapsed:Float) {
		super.update(elapsed);

		if (ready && (controls.BACK || controls.ACCEPT || TouchUtil.justReleased))
			close();
		if (!TouchUtil.pressed && !TouchUtil.justReleased)
			ready = true;
	}
}
