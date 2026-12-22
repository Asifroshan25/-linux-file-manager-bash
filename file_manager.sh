#!/bin/bash

# ==========================================
# FILE MANAGEMENT SYSTEM
# Operating Systems Project
# Language: Bash Shell Scripting
# ==========================================

# Storage directory
BASE_DIR="$HOME/FileManagementSystem/project_files"
LOG_FILE="$BASE_DIR/activity.log"

# Create storage directory if it does not exist
mkdir -p "$BASE_DIR"

# Record activities
log_activity() {
    echo "$(date '+%Y-%m-%d %H:%M:%S') : $1" >> "$LOG_FILE"
}

# Display heading
show_heading() {
    clear
    echo "========================================"
    echo "       FILE MANAGEMENT SYSTEM"
    echo "========================================"
    echo " Storage Location: project_files"
    echo "========================================"
}

# Get and validate a simple filename
get_filename() {
    read -r -p "Enter filename: " filename

    if [[ -z "$filename" || "$filename" == */* ||
          "$filename" == "." || "$filename" == ".." ]]; then
        echo "Invalid filename!"
        return 1
    fi

    return 0
}

# 1. Create a file
create_file() {
    echo
    echo "--- CREATE FILE ---"

    get_filename || return

    if [[ -e "$BASE_DIR/$filename" ]]; then
        echo "File already exists!"
    else
        if touch -- "$BASE_DIR/$filename"; then
            echo "File created successfully!"
            log_activity "Created file: $filename"
        else
            echo "Error creating file!"
        fi
    fi
}

# 2. Read a file
read_file() {
    echo
    echo "--- READ FILE ---"

    get_filename || return

    if [[ -f "$BASE_DIR/$filename" ]]; then
        echo "File contents:"
        echo "----------------------"
        cat -- "$BASE_DIR/$filename"
        echo
        log_activity "Read file: $filename"
    else
        echo "File not found!"
    fi
}

# 3. Write into a file
write_file() {
    echo
    echo "--- WRITE FILE ---"

    get_filename || return

    if [[ -f "$BASE_DIR/$filename" ]]; then
        echo "This will replace existing content."
    else
        echo "A new file will be created."
    fi

    read -r -p "Enter content: " content

    if printf '%s\n' "$content" > "$BASE_DIR/$filename"; then
        echo "Content saved successfully!"
        log_activity "Wrote to file: $filename"
    else
        echo "Error writing file!"
    fi
}

# 4. Append content
append_file() {
    echo
    echo "--- APPEND CONTENT ---"

    get_filename || return

    if [[ ! -f "$BASE_DIR/$filename" ]]; then
        echo "File not found!"
        return
    fi

    read -r -p "Enter content to append: " content

    if printf '%s\n' "$content" >> "$BASE_DIR/$filename"; then
        echo "Content appended successfully!"
        log_activity "Appended to file: $filename"
    else
        echo "Error appending content!"
    fi
}

# 5. Delete a file
delete_file() {
    echo
    echo "--- DELETE FILE ---"

    get_filename || return

    if [[ -f "$BASE_DIR/$filename" ]]; then
        read -r -p "Are you sure? (y/n): " confirm

        if [[ "$confirm" == "y" || "$confirm" == "Y" ]]; then
            if rm -- "$BASE_DIR/$filename"; then
                echo "File deleted successfully!"
                log_activity "Deleted file: $filename"
            else
                echo "Error deleting file!"
            fi
        else
            echo "Deletion cancelled."
        fi
    else
        echo "File not found!"
    fi
}

# 6. Rename a file
rename_file() {
    echo
    echo "--- RENAME FILE ---"

    get_filename || return

    if [[ ! -f "$BASE_DIR/$filename" ]]; then
        echo "File not found!"
        return
    fi

    read -r -p "Enter new filename: " newname

    if [[ -z "$newname" || "$newname" == */* ||
          "$newname" == "." || "$newname" == ".." ]]; then
        echo "Invalid new filename!"
        return
    fi

    if [[ -e "$BASE_DIR/$newname" ]]; then
        echo "A file with that name already exists!"
        return
    fi

    if mv -- "$BASE_DIR/$filename" "$BASE_DIR/$newname"; then
        echo "File renamed successfully!"
        log_activity "Renamed $filename to $newname"
    else
        echo "Error renaming file!"
    fi
}

# 7. Copy a file
copy_file() {
    echo
    echo "--- COPY FILE ---"

    get_filename || return

    if [[ ! -f "$BASE_DIR/$filename" ]]; then
        echo "File not found!"
        return
    fi

    read -r -p "Enter destination filename: " newname

    if [[ -z "$newname" || "$newname" == */* ||
          "$newname" == "." || "$newname" == ".." ]]; then
        echo "Invalid destination filename!"
        return
    fi

    if [[ -e "$BASE_DIR/$newname" ]]; then
        echo "Destination already exists!"
        return
    fi

    if cp -- "$BASE_DIR/$filename" "$BASE_DIR/$newname"; then
        echo "File copied successfully!"
        log_activity "Copied $filename to $newname"
    else
        echo "Error copying file!"
    fi
}

# 8. Move a file
move_file() {
    echo
    echo "--- MOVE FILE ---"

    get_filename || return

    if [[ ! -f "$BASE_DIR/$filename" ]]; then
        echo "File not found!"
        return
    fi

    read -r -p "Enter destination filename: " newname

    if [[ -z "$newname" || "$newname" == */* ||
          "$newname" == "." || "$newname" == ".." ]]; then
        echo "Invalid destination filename!"
        return
    fi

    if [[ -e "$BASE_DIR/$newname" ]]; then
        echo "Destination already exists!"
        return
    fi

    if mv -- "$BASE_DIR/$filename" "$BASE_DIR/$newname"; then
        echo "File moved successfully!"
        log_activity "Moved $filename to $newname"
    else
        echo "Error moving file!"
    fi
}

# 9. List files
list_files() {
    echo
    echo "--- FILE LIST ---"

    ls -lah -- "$BASE_DIR"
    log_activity "Listed project files"
}

# 10. Search for a file
search_file() {
    echo
    echo "--- SEARCH FILE ---"

    read -r -p "Enter filename or search text: " pattern

    if [[ -z "$pattern" ]]; then
        echo "Search text cannot be empty!"
        return
    fi

    find "$BASE_DIR" -maxdepth 1 -type f \
        -iname "*$pattern*" -print

    log_activity "Searched for: $pattern"
}

# 11. Display permissions and file information
file_information() {
    echo
    echo "--- FILE INFORMATION ---"

    get_filename || return

    if [[ -f "$BASE_DIR/$filename" ]]; then
        stat -- "$BASE_DIR/$filename"
        log_activity "Viewed information: $filename"
    else
        echo "File not found!"
    fi
}

# 12. Change file permissions
change_permissions() {
    echo
    echo "--- CHANGE PERMISSIONS ---"

    get_filename || return

    if [[ ! -f "$BASE_DIR/$filename" ]]; then
        echo "File not found!"
        return
    fi

    echo "1. Read and Write (644)"
    echo "2. Read Only (444)"
    echo "3. Full Permission for Owner (700)"

    read -r -p "Choose permission: " choice

    case "$choice" in
        1) permission=644 ;;
        2) permission=444 ;;
        3) permission=700 ;;
        *)
            echo "Invalid choice!"
            return
            ;;
    esac

    if chmod "$permission" "$BASE_DIR/$filename"; then
        echo "Permissions changed successfully!"
        ls -l -- "$BASE_DIR/$filename"
        log_activity "Changed permission of $filename to $permission"
    else
        echo "Error changing permissions!"
    fi
}

# 13. Display storage information
storage_information() {
    echo
    echo "--- STORAGE INFORMATION ---"

    echo "Project directory usage:"
    du -sh "$BASE_DIR"

    echo
    echo "Available disk space:"
    df -h "$BASE_DIR"

    log_activity "Viewed storage information"
}

# 14. View activity log
view_log() {
    echo
    echo "--- ACTIVITY LOG ---"

    if [[ -f "$LOG_FILE" ]]; then
        cat -- "$LOG_FILE"
    else
        echo "No activities recorded yet."
    fi
}

# Main menu
while true
do
    show_heading

    echo "1.  Create File"
    echo "2.  Read File"
    echo "3.  Write to File"
    echo "4.  Append Content"
    echo "5.  Delete File"
    echo "6.  Rename File"
    echo "7.  Copy File"
    echo "8.  Move File"
    echo "9.  List Files"
    echo "10. Search File"
    echo "11. File Information"
    echo "12. Change Permissions"
    echo "13. Storage Information"
    echo "14. View Activity Log"
    echo "15. Exit"

    echo "========================================"

    read -r -p "Enter your choice: " choice

    case "$choice" in
        1) create_file ;;
        2) read_file ;;
        3) write_file ;;
        4) append_file ;;
        5) delete_file ;;
        6) rename_file ;;
        7) copy_file ;;
        8) move_file ;;
        9) list_files ;;
        10) search_file ;;
        11) file_information ;;
        12) change_permissions ;;
        13) storage_information ;;
        14) view_log ;;
        15)
            echo "Thank you for using File Management System!"
            exit 0
            ;;
        *)
            echo "Invalid choice! Please select 1 to 15."
            ;;
    esac

    echo
    read -r -p "Press Enter to continue..."
done