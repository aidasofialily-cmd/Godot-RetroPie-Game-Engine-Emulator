extends Node2D

var emulator_core = null # This would be your GDExtension bridge
var game_texture = ImageTexture.new()

func _process(_delta):
    if emulator_core and emulator_core.is_running():
        # Get raw pixel data from the emulator core
        var frame_data = emulator_core.get_video_buffer()
        var img = Image.create_from_data(width, height, false, Image.FORMAT_RGB8, frame_data)
        game_texture.set_image(img)
        $ScreenSprite.texture = game_texture

func launch_game(core_path: String, rom_path: String):
    # Cross-platform path handling
    var absolute_core = ProjectSettings.globalize_path(core_path)
    var absolute_rom = ProjectSettings.globalize_path(rom_path)
    emulator_core.load_core(absolute_core)
    emulator_core.load_game(absolute_rom)
