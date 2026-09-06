# auto_docker_shell

~/.bashrc
```
if [ -z "$NO_CONTAINER" ] && command -v docker >/dev/null 2>&1; then
    exec bash "$HOME/auto_docker_shell/enter.bash"
fi
```
