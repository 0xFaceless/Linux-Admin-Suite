#!/bin/bash 

#user_manger

user_management(){
	while true
	do  
		show_header
		echo "============ User Management ============"
		
		echo "1. Add user"
		echo "2. delete user"
		echo "3. modify user"
		echo "4. change password"
		echo "5. Lock user"
		echo "6. unlock user"
		echo "7. view users"
		echo "8. search user"
		echo "9. user information"
		echo "10. Back" 
		
		echo 

		read -rp "select options:" choice

		case $choice in

		1)
   			add_user
    		;;

		2)
		    delete_user
		    ;;

		3)
		    modify_user
		    ;;

		4)
		    change_password
		    ;;

		5)
		    lock_user
		    ;;

		6)
		    unlock_user
		    ;;

		7)
		    view_users
		    ;;

		8)
		    search_user
		    ;;

		9)
		    user_information
		    ;;

		10)
		    break
		    ;;

		*)

		    error "Invalid Option"
		    pause
		    ;;

		esac

		done

		
}

# add user function
add_user() {

	show_header
	read -rp "enter username: " username


	# validate the username
	if ! validate_username "$username"
	then 
	error "Invalid username"
	pause
	return
	fi


	#check if the user already exists
	if id "$username" &> /dev/null
	then
	error "username already exists"
	pause
	return 
	fi


	#add user
	useradd "$username"



	#check the pervious command
	if [[ $? -eq 0 ]]
	then
	success "user created successfully."
	log_activity "user created : $username"
	else
	error "Failed to create user"
	fi
	pause

}

delete_user(){

	show_header
	read -rp "Enter Username: " username

	if ! id "$username" &>/dev/null
	then
    		error "user not found."
    		pause
    		return
	fi
	if confirm_action "delete user '$username'?"
	then
		userdel "$username"
		if [[ $? -eq 0 ]]
		then 
		  success "user deleted "
		  log_activity "Deleted user: $username "
		else
		  error "deletion failed "
		fi
	fi
	pause

}

# view all users 

view_users() {

show_header

echo "System Users"

echo "------------------------"

cut -d: -f1 /etc/passwd

pause

}

search_user(){
	show_header

	read -rp "Enter Username: " username

	if id "$username" &>/dev/null
	then
	    echo
	    id "$username"
	else
	    error "User Not Found"
	fi

	pause


}

user_information() {

	show_header

	read -rp "Enter Username: " username

	if id "$username" &>/dev/null
	then

		echo

		id "$username"

		echo

		groups "$username"

		echo

		finger "$username" 2>/dev/null

		else

		error "User Not Found."

	fi

	pause

}

modify_user() {

	show_header
	echo "========== Modify User =========="
	echo "1. Change Primary Group"
	echo "2. Add to Supplementary Group"
	echo "3. Change Login Shell"
	echo "4. Change Home Directory"
	echo "5. Back"
	echo

	read -rp "Select option: " mod_choice

	case $mod_choice in

	1)
		read -rp "Enter username: " username
		if ! id "$username" &>/dev/null; then
			error "User not found."
			pause
			return
		fi
		read -rp "Enter new primary group: " group
		if usermod -g "$group" "$username"
		then
			success "Primary group changed to '$group' for '$username'."
			log_activity "Modified user: $username | Primary group -> $group"
		else
			error "Failed to change primary group."
		fi
		;;

	2)
		read -rp "Enter username: " username
		if ! id "$username" &>/dev/null; then
			error "User not found."
			pause
			return
		fi
		read -rp "Enter supplementary group to add: " group
		if usermod -aG "$group" "$username"
		then
			success "User '$username' added to group '$group'."
			log_activity "Modified user: $username | Added to group -> $group"
		else
			error "Failed to add user to group."
		fi
		;;

	3)
		read -rp "Enter username: " username
		if ! id "$username" &>/dev/null; then
			error "User not found."
			pause
			return
		fi
		read -rp "Enter new shell (e.g. /bin/bash): " shell
		if usermod -s "$shell" "$username"
		then
			success "Login shell changed to '$shell' for '$username'."
			log_activity "Modified user: $username | Shell -> $shell"
		else
			error "Failed to change login shell."
		fi
		;;

	4)
		read -rp "Enter username: " username
		if ! id "$username" &>/dev/null; then
			error "User not found."
			pause
			return
		fi
		read -rp "Enter new home directory path: " homedir
		if usermod -d "$homedir" -m "$username"
		then
			success "Home directory changed to '$homedir' for '$username'."
			log_activity "Modified user: $username | Home -> $homedir"
		else
			error "Failed to change home directory."
		fi
		;;

	5)
		return
		;;

	*)
		error "Invalid option."
		;;
	esac

	pause

}

change_password() {

	show_header

	read -rp "Enter username: " username

	if ! id "$username" &>/dev/null
	then
		error "User not found."
		pause
		return
	fi

	if passwd "$username"
	then
		success "Password changed successfully for '$username'."
		log_activity "Password changed: $username"
	else
		error "Failed to change password."
	fi

	pause

}

lock_user() {

	show_header

	read -rp "Enter username to lock: " username

	if ! id "$username" &>/dev/null
	then
		error "User not found."
		pause
		return
	fi

	if confirm_action "Lock user '$username'?"
	then
		if usermod -L "$username"
		then
			success "User '$username' locked successfully."
			log_activity "User locked: $username"
		else
			error "Failed to lock user."
		fi
	fi

	pause

}

unlock_user() {

	show_header

	read -rp "Enter username to unlock: " username

	if ! id "$username" &>/dev/null
	then
		error "User not found."
		pause
		return
	fi

	if confirm_action "Unlock user '$username'?"
	then
		if usermod -U "$username"
		then
			success "User '$username' unlocked successfully."
			log_activity "User unlocked: $username"
		else
			error "Failed to unlock user."
		fi
	fi

	pause

}
