#!/bin/bash

add_user() {
read -p "please enter your username: " username
read -s -p "please enter your password: " password
echo

newpassword=$(openssl passwd -1 "$password")

grep -w "^$username" /etc/passwd >/dev/null

if [ $? -eq 0 ];
then
    echo "the $username is already exist"
else
    useradd -m -d /home/$username -p "$newpassword" "$username"

    if [ $? -eq 0 ];
    then
        echo "user created successfully"
    else
        echo "failed to create user"
    fi
fi

}

delete_user() {
read -p "please enter the user you want to delete: " username

grep -w "^$username" /etc/passwd >/dev/null

if [ $? -eq 0 ];
then
      userdel -r "$username"
      echo "user $username deleted successfully"
else
      echo "the user $username does not exist"
fi
}

list_user() {

echo "the users that you have :"

awk -F: '$3 >= 1000 {print $1}' /etc/passwd
}

last_user_added() {

last_user=$(awk -F: '$3 >= 1000 {print $1}' /etc/passwd | tail -n 1)

echo "Last added user: $last_user"
}












