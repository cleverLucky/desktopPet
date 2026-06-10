using Godot;

public partial class desktop_pet : Node2D
{
	public override void _Ready()
	{
		DisplayServer.WindowSetFlag(DisplayServer.WindowFlag.AlwaysOnTop, true);
		DisplayServer.WindowSetFlag(DisplayServer.WindowFlag.Borderless, true);
	}
}
