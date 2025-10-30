# Prepare log directory
mkdir logs &>/dev/null
cd logs
touch curl.txt
touch wget-auth.txt
touch wget-clone.txt
touch regex0.txt
touch regex1.txt
touch regex2.txt
touch regex3.txt
touch regex4.txt
touch regex5.txt
touch regex6.txt
cd ..



# Download dependencies
mkdir dependencies &>/dev/null
cd dependencies

# Check for wget
if [ ! -f "./wget.exe" ]; then
  echo "Downloading dependency \"wget\"..."
  curl -L -O https://eternallybored.org/misc/wget/1.21.4/64/wget.exe &>../logs/curl.txt
fi

# Return to root directory
cd ..



# Validate url
if [ ! $1 ]; then
  echo "Please supply a url."
  exit
fi

# Move into ./sites directory
mkdir sites &>/dev/null
cd sites

# Clone website
echo "Cloning $1..."
../dependencies/wget.exe --load-cookies ../dependencies/cookies.txt --recursive --page-requisites --adjust-extension --span-hosts -e robots=off --convert-links --restrict-file-names=windows --domains $1 --no-parent $1 &>../logs/wget-clone.txt

# Convert urls to local
echo "Converting URLS..."
find ./$1 -name ".{txt,html,css,js}" -type f -exec sed -i 's/$1/\.\//g' {} + &>../logs/regex0.txt
find ./$1 -name ".{txt,html,css,js}" -type f -exec sed -i 's/www\.$1/\.\//g' {} + &>../logs/regex1.txt
find ./$1 -name ".{txt,html,css,js}" -type f -exec sed -i 's/http:\/\/$1/\.\//g' {} + &>../logs/regex2.txt
find ./$1 -name ".{txt,html,css,js}" -type f -exec sed -i 's/https:\/\/www\.$1/\.\//g' {} + &>../logs/regex3.txt
find ./$1 -name ".{txt,html,css,js}" -type f -exec sed -i 's/http:\/\/$1/\.\//g' {} + &>../logs/regex4.txt
find ./$1 -name ".{txt,html,css,js}" -type f -exec sed -i 's/https:\/\/www\.$1/\.\//g' {} + &>../logs/regex5.txt
find ./$1 -name ".{txt,html,css,js}" -type f -exec sed -i 's/\.\./\./g' {} + &>../logs/regex6.txt

cd ..
rm .dependencies/cookies.txt &>/dev/null
echo "Done!"
