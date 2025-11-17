def add(str)
	numbers = str.scan(/-?\d/).map(&:to_i)
 	negative_error_message = numbers.select { |num| num < 0 }
 	if negative_error_message.length > 0
    	return "negative numbers not allowed #{negative_error_message}"
  	else
    	return numbers.inject(0, :+)
    end
end