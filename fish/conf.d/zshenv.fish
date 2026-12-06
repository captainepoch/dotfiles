# Go environment
set -gx GOPATH $HOME/Projects/go
set -gx GOPATH_BIN $GOPATH/bin

# Fuck you, Google
set -gx GOPROXY direct
set -gx GOSUMDB off
set -gx GOTELEMETRY off
set -gx GOTOOLCHAIN local

set -gx ADB_MDNS 0

set -l doom_emacs $HOME/.emacs.d/bin

switch (uname -s)
    case Linux
        #set -gx JAVA_HOME /usr/lib/jvm/default
        set -gx ANDROID_HOME $HOME/Android/Sdk

    case Darwin
        set -gx JAVA_HOME (/usr/libexec/java_home)
        set -gx ANDROID_HOME $HOME/Library/Android/sdk

        # Mutt charset
        set -gx LC_ALL es_ES.UTF-8

        set doom_emacs $HOME/.config/emacs/bin

        set -gx NVM_DIR $HOME/.nvm

        fish_add_path -g -a \
            /usr/local/sbin \
            /Library/TeX/texbin \
            $ANDROID_HOME/platform-tools \
            $ANDROID_HOME/build-tools/36.0.2 \
            $HOME/Applications/VSCodium.app/Contents/Resources/app/bin
end

fish_add_path -g -a $GOPATH $GOPATH_BIN $doom_emacs

# Other variables
set -gx TERM xterm-256color

if test (uname -s) = Darwin
    set -gx GPG_TTY (tty)
end
