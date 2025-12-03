# Input string
input_str = "programming"

# Empty string to store result
result = ""

# Loop through each character
for char in input_str:
    if char not in result:
        result += char  # Add character if not already in result

# Print the result
print(result)
