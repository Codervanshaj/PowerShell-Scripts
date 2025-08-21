try{


# Define a function to check if a number is prime
    function prime {
        # Prompt the user to enter a number
        $num = read-host "Enter the number"
        $number = $null

        <# Check if the input is valid or not through parsing the value and storing it in ref variable if it is success
        if not success then error is thrown 
        #>
        $success = [int]::Tryparse($num,[ref]$number)   
      if(-not $success) {
            throw "Invalid input. Please enter a valid integer."
      }
      elseif($number -lt 0 ){
           throw "Number is less than 0, Enter the number greater than 0"
      }
      elseif( $success -and $number -eq $null){
           throw "Please enter a valid integer. Number is null"
      }


  # Initialize a variable to start checking from 2
  $i = 2

  # Use a while loop to check if the number is divisible by any number up to itself
  while (-not ($i -eq $number -or $number -eq 1)) {
    # Check if the number is divisible by the current value of $i
    if ($number % $i -eq 0) {
      # If it is, break out of the loop
      break
    } else {
      # If not, increment $i by 1
      $i++
    }
  }

  # Check if the number is equal to the last value of $i
  if ($i -eq $number) {
    # If it is, the number is prime, so print a message indicating that
    write-host "$number is a prime number"
  }elseif($number -eq 0 ){
      Write-host "The $number is neither prime nor composite "
  } 
else {
    # If not, the number is not prime, so print a message indicating that
    write-host "$number is not a prime number"
  }
}

# Call the prime function to start the program
prime

}

catch{
      Write-host "Error Occurred:   $($_.Exception.Message)"
}