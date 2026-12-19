#!/bin/bash

# Note: The Kali banner was copied from the official Kali Nethunter rootless.
print_banner() {
    clear
    echo "##################################################"
    echo "##                                              ##"
    echo "##  88      a8P         db        88        88  ##"
    echo "##  88    .88'         d88b       88        88  ##"
    echo "##  88   88'          d8''8b      88        88  ##"
    echo "##  88 d88           d8'  '8b     88        88  ##"
    echo "##  8888'88.        d8YaaaaY8b    88        88  ##"
    echo "##  88P   Y8b      d8''''''''8b   88        88  ##"
    echo "##  88     '88.   d8'        '8b  88        88  ##"
    echo "##  88       Y8b d8'          '8b 888888888 88  ##"
    echo "##         CREATED BY BDhaCkers009              ##"
    echo  "################### NetHunter ####################"
}




author_info() {
    print_banner
    echo
    echo "        Creator Info     "
    echo 
    echo "Name: Mustakim Ahmed Sifat (BDhaCkers009)"
    echo
    echo "Github: https://github.com/BDhaCkers009"
    echo
    echo "YouTube: Learn Termux"
    echo
    echo "Telegram: @bdhackers009"
    echo ""
    echo "FaceBook: Mustakim Ahmed Sifat"
    echo 
    echo "Please wait. Your installation will start soon..."
    echo
    echo
    sleep 5
}



  
update() {
    apt update -y 
    apt upgrade -y 
}
check_turmax() {
    if [[ $HOME == /data/data/com.termux/files/home ]]; then
        update
    else
        echo ""
        echo "Error: You are not using Termux."
        echo ""
        exit 1
    fi
}

install_pkg() {
    print_banner
    echo
    echo "Installing required packages..."
    echo
    sleep .9
    pkg install -y python proot git aria2 ncurses-utils || exit 1
}

install_prootd() {
    print_banner
    echo
    echo "Preparing proot-distro checkout..."
    echo
    if [[ -d "$HOME/proot-distro-nh" ]]; then
        git -C "$HOME/proot-distro-nh" pull --ff-only
    else
        git clone https://github.com/BDhackers009/proot-distro.git "$HOME/proot-distro-nh"
    fi
}

create_launcher() {
    mkdir -p "$PREFIX/bin"
    cat > "$PREFIX/bin/kali" <<'EOF'
#!/bin/bash
cd "$HOME/proot-distro-nh" || exit 1
exec python proot-distro.py login kali "$@"
EOF
    chmod +x "$PREFIX/bin/kali"
}

install_nh() {
    echo
    echo "Checking if Kali Nethunter is installed."
    echo
    if (cd "$HOME/proot-distro-nh" && python proot-distro.py list -q | grep -qx kali); then
        read -p "Kali Nethunter is already installed. Do you want to remove and reinstall? (y/N) " choice
        case "$choice" in
            y|Y)
                echo
                echo "Removing Kali Nethunter..."
                echo
                (cd "$HOME/proot-distro-nh" && python proot-distro.py remove kali) || return 1
                (cd "$HOME/proot-distro-nh" && python proot-distro.py clear-cache) || return 1
                ;;
            *)
                echo
                echo "Exiting script."
                echo
                echo "Happy hunting!"
                return 0
                ;;
        esac
    fi

    print_banner
    echo
    echo "Installing Kali Nethunter from the OCI release..."
    echo
    (cd "$HOME/proot-distro-nh" && python -m nethunter.install_oci --name kali)
}

create_user() {
    print_banner
    sleep .6
    echo "Creating user for Kali Nethunter (Required)"
    echo 
    echo
    (cd "$HOME/proot-distro-nh" && python proot-distro.py login kali -- bash user.sh)
    echo
}

main() {
    author_info
    print_banner
    check_turmax
    install_pkg
    install_prootd || exit 1
    create_launcher
    install_nh
}
main
