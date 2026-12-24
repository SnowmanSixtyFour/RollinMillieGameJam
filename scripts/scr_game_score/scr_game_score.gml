function add_to_score(amount)
{
	new_score = global.score + amount;
	
	// Prevent going over max
	if (new_score <= global.max_score) global.score = new_score;
}