# auto_docker_shell

```
wget -qO- https://get.docker.com | sudo sh
sudo usermod -aG docker $USER
```

~/.bashrc
```
if [ -z "$NO_CONTAINER" ] && command -v docker >/dev/null 2>&1; then
    exec bash "$HOME/auto_docker_shell/enter.bash"
fi
```
for WSL,
```
if grep -qi microsoft /proc/sys/kernel/osrelease 2>/dev/null; then
    if [[ $(ps -o comm= -p "$PPID") == "login" ]] &&
       [[ $(ps -o ppid= -p "$PPID") =~ ^[[:space:]]*2[[:space:]]*$ ]]; then
        NO_CONTAINER=1
    fi
fi

if [ -z "$NO_CONTAINER" ] && command -v docker >/dev/null 2>&1; then
    exec bash "$HOME/auto_docker_shell/enter.bash"
fi
```

## example

### WSL
```
wsl
```
or
```
wsl NO_CONTAINER=1 bash
```
