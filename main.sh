#!/usr/bin/env bash

APP_NAME="GITHUB TERMINAL"
DEVELOPER="Prajwal"
VERSION="0.1.0"

view_profile() {
    echo "Fetching profile for $GITHUB_USERNAME..."
}

view_repos() {
    echo "Viewing repositories for $GITHUB_USERNAME..."
}

explore_public_repos() {
    echo "Exploring public repositories..."
}

view_issues_and_prs() {
    echo "Loading issues and pull requests..."
}

view_notifications() {
    echo "Fetching notifications for $GITHUB_USERNAME..."
}

echo "Welcome to $APP_NAME v$VERSION"
echo "Made by $DEVELOPER"
echo "------------------------------"

read -rp "Enter your Github username: " GITHUB_USERNAME
echo "Accessing Github profile for: $GITHUB_USERNAME"

while true; do
    echo ""
    echo "== $APP_NAME Menu ($GITHUB_USERNAME) =="
    echo "1. View Profile"
    echo "2. View Repositories"
    echo "3. Explore Public Repositories"
    echo "4. Issues and Pull Requests"
    echo "5. Notifications"
    echo "6. Quit"
    
    read -rp "Select an option: " choice
    echo ""
    case "$choice" in
        1)
            view_profile
            ;;
        2)
            view_repos
            ;;
        3)
            explore_public_repos
            ;;
        4)
            view_issues_and_prs
            ;;
        5)
            view_notifications
            ;;
        6)
            echo "Quiting..."
            break
            ;;
        *)
            echo "Invalid option. PLease try again."
            ;;
    esac
done

