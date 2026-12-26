function add_to_score(amount)
{
	new_score = global.score + amount;
	
	// Prevent going over max
	if (new_score <= global.max_score) global.score = new_score;
	else global.score = global.max_score;
}

function remove_from_score(amount)
{
	new_score = global.score - amount;
	
	// Prevent going under 0
	if (new_score >= 0) global.score = new_score;
	else global.score = 0;
}