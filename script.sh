# Prepare log directory
mkdir logs &>/dev/null

# Check for wget
if [ ! -f "./wget.exe" ]; then
  echo "Downloading dependency..."
  curl -L -O https://eternallybored.org/misc/wget/1.21.4/64/wget.exe &>logs/curl.txt
  echo "Done!"
fi

# Validate url
if [ ! $1 ]; then
  echo "Please supply a url."
  exit
fi

# Clone website
echo "Cloning $1..."
./wget.exe --recursive --page-requisites --adjust-extension --span-hosts -e robots=off --convert-links --restrict-file-names=windows --domains $1 --no-parent $1 &>logs/wget.txt

# Convert urls to local
echo "Converting URLS..."
find ./$1 -name ".{txt,html,css,js}" -type f -exec sed -i 's/$1/\.\//g' {} + &>./logs/regex0.txt
find ./$1 -name ".{txt,html,css,js}" -type f -exec sed -i 's/www\.$1/\.\//g' {} + &>./logs/regex1.txt
find ./$1 -name ".{txt,html,css,js}" -type f -exec sed -i 's/http:\/\/$1/\.\//g' {} + &>./logs/regex2.txt
find ./$1 -name ".{txt,html,css,js}" -type f -exec sed -i 's/https:\/\/www\.$1/\.\//g' {} + &>./logs/regex3.txt
find ./$1 -name ".{txt,html,css,js}" -type f -exec sed -i 's/http:\/\/$1/\.\//g' {} + &>./logs/regex4.txt
find ./$1 -name ".{txt,html,css,js}" -type f -exec sed -i 's/https:\/\/www\.$1/\.\//g' {} + &>./logs/regex5.txt
find ./$1 -name ".{txt,html,css,js}" -type f -exec sed -i 's/\.\./\./g' {} + &>./logs/regex6.txt

echo "Done!"
