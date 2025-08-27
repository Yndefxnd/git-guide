# Функция для отображения ветки Git
parse_git_branch() {
    git branch 2>/dev/null | grep '^\*' | sed 's/^\* //'
}

# Настройка PS1 (приглашение)
PS1='\[\033[01;32m\]\w\[\033[00m\] \[\033[01;36m\]git:(\$(parse_git_branch))\[\033[00m\] \$ '