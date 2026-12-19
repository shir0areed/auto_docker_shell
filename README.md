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
WSL_INTERNAL_LOGIN=false

if grep -qi microsoft /proc/sys/kernel/osrelease 2>/dev/null; then
    if [[ $(ps -o comm= -p "$PPID") == "login" ]] &&
       [[ $(ps -o ppid= -p "$PPID") =~ ^[[:space:]]*2[[:space:]]*$ ]]; then
        WSL_INTERNAL_LOGIN=true
    fi
fi

if [ -z "$NO_CONTAINER" ] &&
   [ "$WSL_INTERNAL_LOGIN" = false ] &&
   command -v docker >/dev/null 2>&1; then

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
