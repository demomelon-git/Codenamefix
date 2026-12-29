package funkin.menus;
import funkin.backend.FunkinText;

import flixel.group.FlxSpriteGroup;

/** Snow, garland and greeting drawn over menus. */
class NewYearDecor extends FlxSpriteGroup {
	static final COLORS:Array<Int> = [0xFFFF4040, 0xFFFFD83D, 0xFF45E06A, 0xFF4AB8FF, 0xFFFF70D0];

	var flakes:Array<FlxSprite> = [];
	var bulbs:Array<FlxSprite> = [];
	var timer:Float = 0;
	var step:Int = 0;

	public function new() {
		super();

		var count = Math.ceil(FlxG.width / 48);
		for (i in 0...count) {
			var bulb = new FlxSprite(i * 48 + 18, (i % 2) * 6 + 2).makeGraphic(12, 18, 0xFFFFFFFF);
			bulb.color = COLORS[i % COLORS.length];
			bulbs.push(bulb);
			add(bulb);
		}

		if (Options.newYearSnow) for (i in 0...(Options.lowMemoryMode ? 30 : 80)) {
			var size = FlxG.random.int(3, 7);
			var flake = new FlxSprite(FlxG.random.float(0, FlxG.width), FlxG.random.float(0, FlxG.height)).makeGraphic(size, size, 0xFFFFFFFF);
			flake.alpha = FlxG.random.float(0.4, 0.95);
			flake.velocity.set(FlxG.random.float(-20, 20), size * 14);
			flakes.push(flake);
			add(flake);
		}

		var year = Date.now().getFullYear();
		if (Date.now().getMonth() == 11) year++;
		var greeting = new FunkinText(0, 30, FlxG.width, 'С Новым ' + year + ' годом!', 24);
		greeting.alignment = CENTER;
		add(greeting);

		scrollFactor.set();
	}

	override function update(elapsed:Float) {
		super.update(elapsed);

		for (flake in flakes) {
			if (flake.y > FlxG.height) flake.y = -8;
			if (flake.x < -8) flake.x = FlxG.width;
			else if (flake.x > FlxG.width) flake.x = -8;
		}

		timer += elapsed;
		if (timer >= 0.5) {
			timer = 0;
			step++;
			for (i => bulb in bulbs)
				bulb.color = COLORS[(i + step) % COLORS.length];
		}
	}
}
