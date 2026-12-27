welcome = @"Welcome to Rollin' Millie!
In this game, you'll need to move quick.";

if (!global.mobile)
{
	sprint = $"Hold {key_to_string(global.keybinds.run)} to Run!";
}
else
{
	sprint = @"Sprint using the button to
	your bottom right!";
}

present = @"Presents will refill your stamina,
and you'll need to hold onto them!"

coin = "Coins will also refill stamina.";

depth = -12;