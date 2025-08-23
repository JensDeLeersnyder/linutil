#!/bin/sh -e
# TODO: change this script to use git and gh instad of gh desktop
# TODO: dont forget
#  git config --global user.name "JensDeLeersnyder"
# git config --global user.email "jensdeleersnijder@gmail.com"
. ../../common-script.sh

installGithubTools() {
    missing=""
    for tool in git gh; do
        if ! command_exists "$tool"; then
            missing="$missing $tool"
        fi
    done

    if [ -n "$missing" ]; then
        printf "%b\n" "${YELLOW}Installing missing tools:$missing...${RC}"
        case "$PACKAGER" in
            apt-get|nala)
                "$ESCALATION_TOOL" "$PACKAGER" update
                for tool in $missing; do
                    "$ESCALATION_TOOL" "$PACKAGER" install -y "$tool"
                done
                ;;
            *)
                printf "%b\n" "${RED}Unsupported package manager: $PACKAGER${RC}"
                exit 1
                ;;
        esac
    else
        printf "%b\n" "${GREEN}git and gh are already installed.${RC}"
    fi

    # Prompt for git config if git is installed
    if command_exists git; then
        printf "%b" "${YELLOW}Do you want to set your global Git username and email now? (y/N): ${RC}"
        read -r set_git_config
        if [ "$set_git_config" = "y" ] || [ "$set_git_config" = "Y" ]; then
            printf "%b" "${YELLOW}Enter your Git username: ${RC}"
            read -r git_username
            git config --global user.name "$git_username"

            printf "%b" "${YELLOW}Enter your Git email: ${RC}"
            read -r git_email
            git config --global user.email "$git_email"

            printf "%b\n" "${GREEN}Git global config set!${RC}"
        fi
    fi
}

checkEnv
checkEscalationTool
checkAURHelper
installGithubTools
