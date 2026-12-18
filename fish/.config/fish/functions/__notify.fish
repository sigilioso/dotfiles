function __notify --argument-names title message
    if test (uname) = "Darwin"
        osascript -e "display notification \"$message\" with title \"$title\" sound name \"Glass\""
    else if type -q notify-send
        notify-send "$title" "$message"
    else
        # Fallback to terminal bell
        printf '\a'
        echo "[$title] $message"
    end
end
