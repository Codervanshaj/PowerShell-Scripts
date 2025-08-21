try {
# A function for palindrome

function palindrome{
  #Read the input from the console 
  $word = read-host "Enter the word to check palindrome"
  # replace the non-alphanumeric characters( like: sppace or special characters or numbers) to alphanumeric characters
  $word = $word -Replace "[^a-zA-Z0-9]"

  if($word -eq ""){
    throw  "Please enter a valid word"

  }
   $rev1 = "" 

  for($i = $word.length -1;$i -ge 0;$i--){
         $rev1 += $word[$i]     # It is taking character by character from the end and storing it in rev1 as copy of word in reverse
     
      }
# Checking the word is palindrome or not
if($word -eq $rev1){

    Write-Host "It is palindrome"
}
else{
  Write-Host "It is not palindrome"
}


}

# Calling the function

palindrome

}

catch{
    Write-host "Error Ocurred:   $($_.Exception.Message)"
}

