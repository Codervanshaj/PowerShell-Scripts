# Define a function to check if a number is Armstrong

try {


  function Armstrong {
 
      # Prompt the user to enter a number
      $num = read-host "Enter the number"
      $number = $null
      <# Check if the input is vallid or not means it will convert the string into 
      integer  and then if success the valid value will be stord through ref to number variable 
      and if not success the error message will be thrown
      Try parse will return the true or false boolean value #>
      $success = [int]::Tryparse($num,[ref]$number)   
      if(-not $success) {
            throw "Invalid input. Please enter a valid integer."
      }
      elseif( $success -and $number -eq $null){
           throw "Please enter a valid integer. Number is null"
      }
      elseif($number -le 0){
           throw "$Number is less than 0, Enter the Number again"
      }
   
# It will count the digits in the number using the log function of math class

$digitCount = [Math]::Log10($number) + 1
  $sum = 0
  $temp = $number

  # Here it will calculate the sum of the digits raised to the power of the number of digits
  while ($temp -gt 0) {
    $digit = $temp % 10      # It will extract the last digit to know the power like the places of the number
    $sum += [Math]::Pow($digit, $digitCount)
    $temp = [Math]::Floor($temp / 10)  # It will modify the number by removing the last digit untill temp becomes 0
  }

#  here the sum is checked to the original number if it is Armstrong or not
  if ($sum -eq $number) {
    write-host "$number is an Armstrong number"
  } else {
    write-host "$number is not an Armstrong number" 
  }
  }

# Calling the function
  Armstrong
  
  
}
catch{
    Write-host "Error Ocurred:   $($_.Exception.Message)"
}
  