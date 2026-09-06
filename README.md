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

## example

### WSL
```
wsl
```
or
```
wsl NO_CONTAINER=1 bash
```
